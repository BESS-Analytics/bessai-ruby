# frozen_string_literal: true

module BessAI
  module Types
    BatchCallResponse = Struct.new(
      :batch_call_id, :name, :agent_id, :from_number,
      :total_count, :completed_count, :failed_count,
      :max_concurrent, :retry_attempts, :status, :progress_percent,
      :started_at, :completed_at, :created_at,
      keyword_init: true
    )

    BatchCallStatusResponse = Struct.new(
      :batch_call_id, :name, :status,
      :total, :pending, :active, :completed, :failed, :processed,
      :counts, :progress_percent,
      :started_at, :completed_at,
      keyword_init: true
    )

    BatchCallItemResponse = Struct.new(
      :item_id, :phone_number, :status, :attempt_count,
      :call_id, :error_message,
      :started_at, :completed_at,
      keyword_init: true
    )

    BatchCallContact = Struct.new(
      :phone_number, :dynamic_variables,
      keyword_init: true
    )
  end
end
