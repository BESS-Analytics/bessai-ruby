# frozen_string_literal: true

module BessAI
  module Types
    AnalyticsSummary = Struct.new(
      :total_calls, :completed_calls, :failed_calls,
      :total_duration_seconds, :average_duration_seconds, :success_rate,
      :from_date, :to_date,
      keyword_init: true
    )

    LatencyMetrics = Struct.new(
      :e2e, :stt, :llm, :tts,
      keyword_init: true
    )

    LatencyPercentiles = Struct.new(
      :p50, :p90, :p95, :p99,
      keyword_init: true
    )

    CallsByDay = Struct.new(
      :date, :count,
      keyword_init: true
    )
  end
end
