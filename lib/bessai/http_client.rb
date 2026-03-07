# frozen_string_literal: true

require "net/http"
require "json"
require "uri"

module BessAI
  class HttpClient
    RETRYABLE_STATUS_CODES = [429, 500, 502, 503, 504].freeze
    MAX_BACKOFF = 30

    attr_reader :config

    def initialize(config)
      @config = config
    end

    def get(path, params = nil)
      request(:get, path, params: params)
    end

    def post(path, body = nil)
      request(:post, path, body: body)
    end

    def patch(path, body = nil)
      request(:patch, path, body: body)
    end

    def put(path, body = nil)
      request(:put, path, body: body)
    end

    def delete(path)
      request(:delete, path)
    end

    def get_bytes(path, params = nil)
      uri = build_uri(path, params)
      http = create_http(uri)
      req = Net::HTTP::Get.new(uri)
      apply_headers(req)
      response = http.request(req)
      status = response.code.to_i
      unless status >= 200 && status < 300
        raise build_error(status, response.body)
      end
      response.body
    end

    def upload_file(path, file_path, field_name = "file")
      uri = build_uri(path)
      boundary = "BessAI#{SecureRandom.hex(16)}"

      file_content = File.binread(file_path)
      filename = File.basename(file_path)

      body = []
      body << "--#{boundary}\r\n"
      body << "Content-Disposition: form-data; name=\"#{field_name}\"; filename=\"#{filename}\"\r\n"
      body << "Content-Type: application/octet-stream\r\n\r\n"
      body << file_content
      body << "\r\n--#{boundary}--\r\n"

      http = create_http(uri)
      req = Net::HTTP::Post.new(uri)
      apply_headers(req)
      req.delete("Content-Type")
      req["Content-Type"] = "multipart/form-data; boundary=#{boundary}"
      req.body = body.join

      response = http.request(req)
      handle_response(response)
    end

    def request(method, path, body: nil, params: nil)
      uri = build_uri(path, params)
      last_error = nil

      (0..config.max_retries).each do |attempt|
        if attempt > 0
          delay = calculate_backoff(attempt)
          sleep(delay)
        end

        begin
          http = create_http(uri)
          req = build_request(method, uri, body)
          response = http.request(req)

          status = response.code.to_i

          if status >= 200 && status < 300
            return parse_response(response)
          end

          if RETRYABLE_STATUS_CODES.include?(status) && attempt < config.max_retries
            last_error = build_error(status, response.body)
            if status == 429
              retry_after = response["Retry-After"]&.to_f
              sleep(retry_after) if retry_after&.positive?
            end
            next
          end

          raise build_error(status, response.body)
        rescue Net::OpenTimeout, Net::ReadTimeout => e
          raise BessAI::TimeoutError, "Request timed out: #{e.message}"
        rescue Errno::ECONNREFUSED, Errno::ECONNRESET, SocketError => e
          if attempt < config.max_retries
            last_error = BessAI::ConnectionError.new("Connection failed: #{e.message}")
            next
          end
          raise BessAI::ConnectionError, "Connection failed: #{e.message}"
        rescue BessAI::Error
          raise
        end
      end

      raise last_error || BessAI::ConnectionError.new("Request failed after retries")
    end

    private

    def build_uri(path, params = nil)
      url = "#{config.base_url}#{path}"
      if params && !params.empty?
        query = params.compact.map { |k, v| "#{URI.encode_www_form_component(k)}=#{URI.encode_www_form_component(v)}" }.join("&")
        url += "?#{query}" unless query.empty?
      end
      URI.parse(url)
    end

    def create_http(uri)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      http.open_timeout = config.timeout
      http.read_timeout = config.timeout
      http
    end

    def build_request(method, uri, body)
      req_class = {
        get: Net::HTTP::Get,
        post: Net::HTTP::Post,
        patch: Net::HTTP::Patch,
        put: Net::HTTP::Put,
        delete: Net::HTTP::Delete
      }.fetch(method)

      req = req_class.new(uri)
      apply_headers(req)

      if body && ![:get, :delete].include?(method)
        req["Content-Type"] = "application/json"
        req.body = body.is_a?(String) ? body : JSON.generate(body)
      end

      req
    end

    def apply_headers(req)
      req["Authorization"] = "Bearer #{config.api_key}"
      req["Accept"] = "application/json"
      req["User-Agent"] = BessAI::USER_AGENT
      config.headers.each { |k, v| req[k] = v }
    end

    def parse_response(response)
      return {} if response.body.nil? || response.body.empty?

      JSON.parse(response.body)
    rescue JSON::ParserError
      response.body
    end

    def handle_response(response)
      status = response.code.to_i
      raise build_error(status, response.body) unless status >= 200 && status < 300

      parse_response(response)
    end

    def calculate_backoff(attempt)
      delay = 0.5 * (2**(attempt - 1))
      [delay, MAX_BACKOFF].min
    end

    def build_error(status, body_str)
      body = begin
        JSON.parse(body_str)
      rescue StandardError
        nil
      end

      message = body&.dig("detail") || body&.dig("message") || "API error (HTTP #{status})"

      case status
      when 401 then AuthenticationError.new(message, body: body)
      when 403 then PermissionDeniedError.new(message, body: body)
      when 404 then NotFoundError.new(message, body: body)
      when 422
        errors = body&.dig("errors")
        ValidationError.new(message, body: body, errors: errors)
      when 429
        retry_after = body&.dig("retry_after").to_f
        RateLimitError.new(message, body: body, retry_after: retry_after)
      when 500 then InternalServerError.new(message, body: body)
      else Error.new(message, status_code: status, body: body)
      end
    end
  end
end
