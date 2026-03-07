# frozen_string_literal: true

module BessAI
  module Resources
    class BatchCallResource
      def initialize(http_client)
        @http = http_client
      end

      def create(**params)
        @http.post("/v1/batch-calls", params)
      end

      def get(batch_call_id)
        @http.get("/v1/batch-calls/#{batch_call_id}")
      end
      alias retrieve get
      alias get_status get

      def list(skip: 0, limit: 20, status: nil)
        params = { skip: skip, limit: limit }
        params[:status] = status if status
        @http.get("/v1/batch-calls", params)
      end

      def list_active
        @http.get("/v1/batch-calls/active")
      end

      def list_items(batch_call_id, status: nil, limit: 100)
        params = { limit: limit }
        params[:status] = status if status
        @http.get("/v1/batch-calls/#{batch_call_id}/items", params)
      end
      alias get_items list_items

      def delete(batch_call_id)
        @http.delete("/v1/batch-calls/#{batch_call_id}")
      end

      def start(batch_call_id)
        @http.post("/v1/batch-calls/#{batch_call_id}/start", {})
      end

      def pause(batch_call_id)
        @http.post("/v1/batch-calls/#{batch_call_id}/pause", {})
      end

      def resume(batch_call_id)
        @http.post("/v1/batch-calls/#{batch_call_id}/resume", {})
      end

      def cancel(batch_call_id)
        @http.post("/v1/batch-calls/#{batch_call_id}/cancel", {})
      end
    end
  end
end
