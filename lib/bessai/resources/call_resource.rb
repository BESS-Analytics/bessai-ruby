# frozen_string_literal: true

module BessAI
  module Resources
    class CallResource
      def initialize(http_client)
        @http = http_client
      end

      def create_phone_call(**params)
        @http.post("/v1/calls/phone", params)
      end

      def create_web_call(**params)
        @http.post("/v1/calls/web", params)
      end

      def create_test_call(**params)
        @http.post("/v1/calls/test", params)
      end

      def get(call_id)
        @http.get("/v1/calls/#{call_id}")
      end
      alias retrieve get

      def list(skip: 0, limit: 20, agent_id: nil, status: nil, call_type: nil,
               batch_call_id: nil, from_date: nil, to_date: nil)
        params = { skip: skip, limit: limit }
        params[:agent_id] = agent_id if agent_id
        params[:status] = status if status
        params[:call_type] = call_type if call_type
        params[:batch_call_id] = batch_call_id if batch_call_id
        params[:from_date] = from_date if from_date
        params[:to_date] = to_date if to_date
        @http.get("/v1/calls", params)
      end

      def end_call(call_id)
        @http.post("/v1/calls/#{call_id}/end", {})
      end

      def delete(call_id)
        @http.delete("/v1/calls/#{call_id}")
      end

      def get_recording(call_id)
        @http.get_bytes("/v1/calls/#{call_id}/recording")
      end
    end
  end
end
