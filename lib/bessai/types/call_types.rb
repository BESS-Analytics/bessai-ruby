# frozen_string_literal: true

module BessAI
  module Types
    CallResponse = Struct.new(
      :call_id, :call_type, :status, :agent_id,
      :from_number, :to_number, :access_token, :room_name, :room_url,
      :start_time, :end_time, :duration_seconds,
      :transcript, :recording_url,
      :call_analysis, :call_summary, :call_sentiment, :call_cost,
      :latency_metrics, :processing_status, :workflow_executions,
      :created_at, :metadata, :dynamic_variables,
      keyword_init: true
    )

    CallListItem = Struct.new(
      :call_id, :call_type, :status, :agent_id,
      :from_number, :to_number,
      :start_time, :end_time, :duration_seconds,
      :created_at,
      keyword_init: true
    )

    WorkflowExecutionSummary = Struct.new(
      :id, :workflow_id, :workflow_name, :status, :trigger_type,
      :trigger_source, :execution_time_ms, :error_message,
      :started_at, :completed_at,
      keyword_init: true
    )
  end
end
