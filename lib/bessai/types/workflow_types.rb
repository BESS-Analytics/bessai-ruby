# frozen_string_literal: true

module BessAI
  module Types
    WorkflowResponse = Struct.new(
      :workflow_id, :name, :description, :trigger_type,
      :status, :is_active, :execution_mode, :timeout_seconds,
      :n8n_workflow_id, :webhook_slug,
      :created_at, :updated_at, :deployed_at, :last_executed_at,
      keyword_init: true
    )

    WorkflowDetailResponse = Struct.new(
      :workflow_id, :name, :description, :trigger_type,
      :status, :is_active, :execution_mode, :timeout_seconds,
      :n8n_workflow_id, :webhook_slug,
      :trigger_config, :workflow_json, :detected_credentials,
      :original_description, :generation_history,
      :created_at, :updated_at, :deployed_at, :last_executed_at,
      keyword_init: true
    )

    GenerateResponse = Struct.new(
      :workflow_id, :workflow_json, :required_secrets, :visualization,
      keyword_init: true
    )

    DeployResponse = Struct.new(
      :status, :workflow_id, :n8n_workflow_id, :error,
      keyword_init: true
    )

    ExecuteResponse = Struct.new(
      :status, :execution_id, :execution_time_ms, :output, :error,
      keyword_init: true
    )

    CredentialSchemaResponse = Struct.new(
      :credential_type, :fields, :description,
      keyword_init: true
    )

    ScheduleStatusResponse = Struct.new(
      :workflow_id, :cron, :interval_minutes, :timezone,
      :is_active, :next_run_at, :last_run_at,
      keyword_init: true
    )
  end
end
