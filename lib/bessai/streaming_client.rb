# frozen_string_literal: true

require "websocket/driver"
require "socket"
require "uri"

module BessAI
  class StreamingClient
    attr_reader :connected

    def initialize(http_client)
      @http_client = http_client
      @connected = false
      @socket = nil
      @driver = nil
      @thread = nil
    end

    def connected?
      @connected
    end

    def connect(call_id, on_message:, on_error: nil, on_close: nil)
      base_url = @http_client.config.base_url
        .sub("https://", "wss://")
        .sub("http://", "ws://")

      url = "#{base_url}/api/v1/calls/#{call_id}/stream?token=#{@http_client.config.api_key}"
      uri = URI.parse(url)

      port = uri.port || (uri.scheme == "wss" ? 443 : 80)
      @socket = TCPSocket.new(uri.host, port)

      if uri.scheme == "wss"
        require "openssl"
        ctx = OpenSSL::SSL::SSLContext.new
        @socket = OpenSSL::SSL::SSLSocket.new(@socket, ctx)
        @socket.connect
      end

      @driver = WebSocket::Driver.client(SocketWrapper.new(@socket, url))

      @driver.on :message do |event|
        on_message.call(event.data)
      rescue StandardError => e
        on_error&.call(e)
      end

      @driver.on :close do |_event|
        @connected = false
        on_close&.call
      end

      @driver.on :error do |event|
        @connected = false
        on_error&.call(BessAI::ConnectionError.new("WebSocket error: #{event.message}"))
      end

      @driver.on :open do |_event|
        @connected = true
      end

      @driver.start

      @thread = Thread.new do
        loop do
          break unless @connected || !@driver.nil?

          begin
            data = @socket.readpartial(4096)
            @driver.parse(data)
          rescue EOFError, IOError
            @connected = false
            on_close&.call
            break
          rescue StandardError => e
            @connected = false
            on_error&.call(BessAI::ConnectionError.new("WebSocket read error: #{e.message}"))
            break
          end
        end
      end
    end

    def send_message(message)
      raise BessAI::ConnectionError, "WebSocket is not connected" unless @connected && @driver

      @driver.text(message)
    end

    def close
      return unless @driver

      @driver.close
      @connected = false
      @thread&.join(5)
      @socket&.close
    rescue StandardError
      # Ignore close errors
    ensure
      @connected = false
    end

    # Minimal wrapper for websocket-driver
    class SocketWrapper
      attr_reader :url

      def initialize(socket, url)
        @socket = socket
        @url = url
      end

      def write(data)
        @socket.write(data)
      end
    end
  end
end
