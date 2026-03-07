# frozen_string_literal: true

require_relative "bessai/version"
require_relative "bessai/config"
require_relative "bessai/errors"
require_relative "bessai/http_client"
require_relative "bessai/streaming_client"
require_relative "bessai/types/agent_types"
require_relative "bessai/types/call_types"
require_relative "bessai/types/batch_call_types"
require_relative "bessai/types/phone_number_types"
require_relative "bessai/types/workflow_types"
require_relative "bessai/types/analytics_types"
require_relative "bessai/types/billing_types"
require_relative "bessai/types/config_types"
require_relative "bessai/types/knowledge_base_types"
require_relative "bessai/types/api_key_types"
require_relative "bessai/resources/agent_resource"
require_relative "bessai/resources/call_resource"
require_relative "bessai/resources/phone_number_resource"
require_relative "bessai/resources/batch_call_resource"
require_relative "bessai/resources/workflow_resource"
require_relative "bessai/resources/analytics_resource"
require_relative "bessai/resources/billing_resource"
require_relative "bessai/resources/config_resource"
require_relative "bessai/resources/knowledge_bases_resource"
require_relative "bessai/resources/api_keys_resource"
require_relative "bessai/client"

module BessAI
  class << self
    # Shorthand: BessAI.new("api-key")
    def new(api_key = nil, **options)
      Client.new(api_key: api_key, **options)
    end
  end
end
