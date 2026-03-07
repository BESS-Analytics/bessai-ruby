# frozen_string_literal: true

module BessAI
  class Client
    attr_reader :http_client, :config

    def initialize(api_key: nil, base_url: nil, timeout: nil, max_retries: nil, headers: {})
      @config = Config.new(
        api_key: api_key,
        base_url: base_url,
        timeout: timeout,
        max_retries: max_retries,
        headers: headers
      )
      @http_client = HttpClient.new(@config)
    end

    def agents
      @agents ||= Resources::AgentResource.new(@http_client)
    end

    def calls
      @calls ||= Resources::CallResource.new(@http_client)
    end

    def phone_numbers
      @phone_numbers ||= Resources::PhoneNumberResource.new(@http_client)
    end

    def batch_calls
      @batch_calls ||= Resources::BatchCallResource.new(@http_client)
    end

    def workflows
      @workflows ||= Resources::WorkflowResource.new(@http_client)
    end

    def analytics
      @analytics ||= Resources::AnalyticsResource.new(@http_client)
    end

    def billing
      @billing ||= Resources::BillingResource.new(@http_client)
    end

    def configuration
      @configuration ||= Resources::ConfigResource.new(@http_client)
    end

    def knowledge_bases
      @knowledge_bases ||= Resources::KnowledgeBasesResource.new(@http_client)
    end

    def api_keys
      @api_keys ||= Resources::APIKeysResource.new(@http_client)
    end
  end
end
