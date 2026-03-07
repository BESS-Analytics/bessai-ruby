# frozen_string_literal: true

module BessAI
  module Types
    PhoneNumberResponse = Struct.new(
      :phone_number_id, :phone_number, :nickname, :provider,
      :inbound_agent_id, :outbound_agent_id,
      :created_at, :updated_at,
      keyword_init: true
    )

    PhoneNumberDetailResponse = Struct.new(
      :phone_number_id, :phone_number, :nickname, :provider,
      :inbound_agent_id, :outbound_agent_id,
      :inbound_agent_name, :outbound_agent_name,
      :allowed_inbound_countries, :allowed_outbound_countries,
      :inbound_webhook_url,
      :sip_connections, :dispatch_rules,
      :created_at, :updated_at,
      keyword_init: true
    )

    SIPConnectionResponse = Struct.new(
      :sip_connection_id, :phone_number_id, :termination_uri,
      :username, :nickname, :connection_type, :transport,
      :livekit_trunk_id, :sync_status, :sync_error,
      :created_at, :updated_at,
      keyword_init: true
    )

    SIPDispatchRuleResponse = Struct.new(
      :id, :phone_number_id, :rule_type, :config,
      :created_at, :updated_at,
      keyword_init: true
    )
  end
end
