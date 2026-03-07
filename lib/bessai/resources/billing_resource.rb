# frozen_string_literal: true

module BessAI
  module Resources
    class BillingResource
      def initialize(http_client)
        @http = http_client
      end

      def get_balance
        @http.get("/v1/billing/balance")
      end

      def check_balance(required: 0.0)
        @http.get("/v1/billing/balance/check", required: required)
      end

      def list_transactions(transaction_type: nil, limit: 50, offset: 0)
        params = { limit: limit, offset: offset }
        params[:transaction_type] = transaction_type if transaction_type
        @http.get("/v1/billing/transactions", params)
      end

      def list_usage(event_type: nil, reference_id: nil, start_date: nil,
                     end_date: nil, limit: 50, offset: 0)
        params = { limit: limit, offset: offset }
        params[:event_type] = event_type if event_type
        params[:reference_id] = reference_id if reference_id
        params[:start_date] = start_date if start_date
        params[:end_date] = end_date if end_date
        @http.get("/v1/billing/usage", params)
      end

      def get_usage_summary(start_date: nil, end_date: nil)
        params = {}
        params[:start_date] = start_date if start_date
        params[:end_date] = end_date if end_date
        @http.get("/v1/billing/usage/summary", params)
      end

      def get_daily_usage(days: 30)
        @http.get("/v1/billing/usage/daily", days: days)
      end

      def get_call_usage(call_id)
        @http.get("/v1/billing/usage/call/#{call_id}")
      end

      def get_pricing
        @http.get("/v1/billing/pricing")
      end

      def estimate_pricing(**params)
        @http.post("/v1/billing/pricing/estimate", params)
      end
    end
  end
end
