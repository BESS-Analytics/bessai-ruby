# frozen_string_literal: true

module BessAI
  module Resources
    class APIKeysResource
      def initialize(http_client)
        @http = http_client
      end

      def create(**params)
        @http.post("/v1/api-keys", params)
      end

      def list(skip: 0, limit: 20, include_inactive: false)
        params = { skip: skip, limit: limit }
        params[:include_inactive] = include_inactive if include_inactive
        @http.get("/v1/api-keys", params)
      end

      def get(key_id)
        @http.get("/v1/api-keys/#{key_id}")
      end

      def update(key_id, **params)
        @http.patch("/v1/api-keys/#{key_id}", params)
      end

      def delete(key_id)
        @http.delete("/v1/api-keys/#{key_id}")
      end

      def rotate(key_id, grace_period_hours: 24)
        @http.post("/v1/api-keys/#{key_id}/rotate", { grace_period_hours: grace_period_hours })
      end

      def get_usage(key_id)
        @http.get("/v1/api-keys/#{key_id}/usage")
      end
    end
  end
end
