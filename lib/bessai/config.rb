# frozen_string_literal: true

module BessAI
  class Config
    attr_reader :api_key, :base_url, :timeout, :max_retries, :headers

    DEFAULT_BASE_URL = "https://api.bess-ai.com"
    DEFAULT_TIMEOUT = 30
    DEFAULT_MAX_RETRIES = 3

    def initialize(api_key: nil, base_url: nil, timeout: nil, max_retries: nil, headers: {})
      @api_key = api_key || ENV["BESSAI_API_KEY"] || raise(
        ArgumentError, "API key is required. Provide via :api_key or BESSAI_API_KEY environment variable."
      )
      @base_url = (base_url || ENV["BESSAI_BASE_URL"] || DEFAULT_BASE_URL).chomp("/")
      @timeout = timeout || DEFAULT_TIMEOUT
      @max_retries = max_retries || DEFAULT_MAX_RETRIES
      @headers = headers.transform_keys(&:to_s)
    end
  end
end
