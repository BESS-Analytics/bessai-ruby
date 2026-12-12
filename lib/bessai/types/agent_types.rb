# frozen_string_literal: true

module BessAI
  module Types
    AgentResponse = Struct.new(
      :agent_id, :agent_name, :description, :is_published, :published_version,
      :agent_type, :agent_mode, :created_at, :updated_at, :versions,
      :linked_workflows,
      keyword_init: true
    )

    AgentVersion = Struct.new(
      :version, :agent_name, :description, :agent_type, :agent_mode,
      :llm_provider, :llm_model, :llm_base_url, :llm_api_key,
      :system_prompt, :greeting_message, :temperature, :max_completion_tokens,
      :voice_provider, :voice_id, :voice_speed, :voice_stability,
      :tts_model, :volume, :emotion, :tts_base_url, :tts_sample_rate, :tts_use_websocket,
      :stt_provider, :stt_model, :stt_base_url, :stt_api_key, :stt_multilingual,
      :realtime_provider, :realtime_model, :realtime_voice,
      :language, :responsiveness, :endpointing_ms, :interruption_sensitivity,
      :enable_backchannel, :response_delay_ms, :end_call_after_silence_ms,
      :max_call_duration_ms, :reminder_trigger_ms, :reminder_max_count,
      :background_sound, :background_sound_volume, :thinking_sound, :analytics_prompt, :analytics_model_provider, :analytics_model,
      :enable_sentiment_analysis, :enable_summary_generation,
      :knowledge_base_ids, :webhook_url, :mcp_config, :analytics_mcp_config, :native_tools_config,
      :post_call_analysis_config,
      keyword_init: true
    )

    LinkedWorkflow = Struct.new(
      :workflow_id, :name, :trigger_type, :priority, :is_enabled,
      keyword_init: true
    )

    AgentWorkflowLinkResponse = Struct.new(
      :agent_id, :workflow_id, :trigger_condition_description,
      :priority, :is_enabled, :execution_mode_override,
      keyword_init: true
    )

    AgentWorkflowListItem = Struct.new(
      :workflow_id, :name, :trigger_type, :status, :priority, :is_enabled,
      keyword_init: true
    )
  end
end
