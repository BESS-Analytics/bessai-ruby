# frozen_string_literal: true

module BessAI
  module Types
    APIKey = Struct.new(
      :id, :name, :key_prefix, :scopes, :rate_limit_tier,
      :ip_allowlist, :is_active, :usage_count,
      :last_used_at, :last_used_ip, :expires_at,
      :grace_period_ends_at, :created_by,
      :created_at, :updated_at,
      keyword_init: true
    )

    APIKeyCreated = Struct.new(
      :id, :name, :key_prefix, :key, :message,
      :scopes, :rate_limit_tier, :ip_allowlist, :is_active,
      :usage_count, :last_used_at, :last_used_ip,
      :expires_at, :grace_period_ends_at, :created_by,
      :created_at, :updated_at,
      keyword_init: true
    )

    APIKeyUsage = Struct.new(
      :key_id, :key_name, :key_prefix, :total_requests,
      :last_used_at, :last_used_ip, :rate_limit_tier,
      :rate_limits, :is_active, :expires_at,
      keyword_init: true
    )
  end
end
