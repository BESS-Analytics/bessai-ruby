# frozen_string_literal: true

module BessAI
  module Resources
    class AgentResource
      def initialize(http_client)
        @http = http_client
      end

      def list(skip: 0, limit: 20)
        @http.get("/v1/agents", skip: skip, limit: limit)
      end

      def get(agent_id)
        @http.get("/v1/agents/#{agent_id}")
      end
      alias retrieve get

      def create(**params)
        @http.post("/v1/agents", params)
      end

      def update(agent_id, **params)
        @http.patch("/v1/agents/#{agent_id}", params)
      end

      def delete(agent_id)
        @http.delete("/v1/agents/#{agent_id}")
      end

      def publish(agent_id)
        @http.post("/v1/agents/#{agent_id}/publish", {})
      end

      def get_versions(agent_id)
        @http.get("/v1/agents/#{agent_id}/versions")
      end

      def export(agent_id)
        @http.get("/v1/agents/#{agent_id}/export")
      end

      def import_agent(file_path)
        @http.upload_file("/v1/agents/import", file_path, "file")
      end

      def link_workflow(agent_id, workflow_id, **params)
        @http.post("/v1/workflows/#{workflow_id}/agents/#{agent_id}", params)
      end

      def unlink_workflow(agent_id, workflow_id)
        @http.delete("/v1/workflows/#{workflow_id}/agents/#{agent_id}")
      end

      def list_workflows(agent_id)
        @http.get("/v1/workflows/by-agent/#{agent_id}")
      end
    end
  end
end
