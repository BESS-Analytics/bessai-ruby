# frozen_string_literal: true

module BessAI
  module Resources
    class ConfigResource
      def initialize(http_client)
        @http = http_client
      end

      def get_providers
        @http.get("/v1/config/providers")
      end

      def get_provider(provider_type)
        @http.get("/v1/config/providers/#{provider_type}")
      end

      def get_defaults
        @http.get("/v1/config/defaults")
      end

      def get_languages
        @http.get("/v1/config/languages")
      end
    end
  end
end
