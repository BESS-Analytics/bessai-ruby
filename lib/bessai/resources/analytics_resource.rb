# frozen_string_literal: true

module BessAI
  module Resources
    class AnalyticsResource
      def initialize(http_client)
        @http = http_client
      end

      def get_summary(from_date: nil, to_date: nil, agent_id: nil)
        params = {}
        params[:from_date] = from_date if from_date
        params[:to_date] = to_date if to_date
        params[:agent_id] = agent_id if agent_id
        @http.get("/v1/analytics/summary", params)
      end

      def get_latency(from_date: nil, to_date: nil, agent_id: nil)
        params = {}
        params[:from_date] = from_date if from_date
        params[:to_date] = to_date if to_date
        params[:agent_id] = agent_id if agent_id
        @http.get("/v1/analytics/latency", params)
      end

      def get_calls_by_day(days: 30, agent_id: nil)
        params = { days: days }
        params[:agent_id] = agent_id if agent_id
        @http.get("/v1/analytics/calls-by-day", params)
      end
    end
  end
end
