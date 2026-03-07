# frozen_string_literal: true

module BessAI
  module Resources
    class WorkflowResource
      def initialize(http_client)
        @http = http_client
      end

      # CRUD

      def create(**params)
        @http.post("/v1/workflows", params)
      end

      def generate(**params)
        @http.post("/v1/workflows/generate", params)
      end

      def refine(workflow_id, **params)
        @http.post("/v1/workflows/#{workflow_id}/refine", params)
      end

      def get(workflow_id)
        @http.get("/v1/workflows/#{workflow_id}")
      end
      alias retrieve get

      def list(trigger_type: nil, status: nil, agent_id: nil,
               include_deleted: false, page: 1, per_page: 20)
        params = { page: page, per_page: per_page }
        params[:trigger_type] = trigger_type if trigger_type
        params[:status] = status if status
        params[:agent_id] = agent_id if agent_id
        params[:include_deleted] = include_deleted if include_deleted
        @http.get("/v1/workflows", params)
      end

      def update(workflow_id, **params)
        @http.patch("/v1/workflows/#{workflow_id}", params)
      end

      def delete(workflow_id, hard: false)
        params = hard ? { hard: true } : {}
        @http.delete("/v1/workflows/#{workflow_id}", params)
      end

      def restore(workflow_id)
        @http.post("/v1/workflows/#{workflow_id}/restore", {})
      end

      # Secrets & Credentials

      def save_secrets(workflow_id, **params)
        @http.post("/v1/workflows/#{workflow_id}/secrets", params)
      end

      def get_credential_schema(credential_type)
        @http.get("/v1/workflows/credential-schema/#{credential_type}")
      end

      # Deploy & Execute

      def deploy(workflow_id)
        @http.post("/v1/workflows/#{workflow_id}/deploy", {})
      end

      def test(workflow_id, test_data: nil)
        body = {}
        body[:test_data] = test_data if test_data
        @http.post("/v1/workflows/#{workflow_id}/test", body)
      end

      def execute(workflow_id, **params)
        @http.post("/v1/workflows/#{workflow_id}/execute", params)
      end

      def list_executions(workflow_id, status: nil, page: 1, per_page: 20)
        params = { page: page, per_page: per_page }
        params[:status] = status if status
        @http.get("/v1/workflows/#{workflow_id}/executions", params)
      end

      # Import / Export

      def export(workflow_id)
        @http.get("/v1/workflows/#{workflow_id}/export")
      end

      def import_workflow(file_path)
        @http.upload_file("/v1/workflows/import", file_path, "file")
      end

      # Agent Links

      def link_agent(workflow_id, agent_id, **params)
        @http.post("/v1/workflows/#{workflow_id}/agents/#{agent_id}", params)
      end

      def update_agent_link(workflow_id, agent_id, **params)
        @http.patch("/v1/workflows/#{workflow_id}/agents/#{agent_id}", params)
      end

      def unlink_agent(workflow_id, agent_id)
        @http.delete("/v1/workflows/#{workflow_id}/agents/#{agent_id}")
      end

      def list_agents(workflow_id)
        @http.get("/v1/workflows/#{workflow_id}/agents")
      end

      def list_by_agent(agent_id)
        @http.get("/v1/workflows/by-agent/#{agent_id}")
      end

      # Scheduling

      def set_schedule(workflow_id, cron: nil, interval_minutes: nil, timezone: "UTC")
        body = { timezone: timezone }
        body[:cron] = cron if cron
        body[:interval_minutes] = interval_minutes if interval_minutes
        @http.post("/v1/workflows/#{workflow_id}/schedule", body)
      end

      def remove_schedule(workflow_id)
        @http.delete("/v1/workflows/#{workflow_id}/schedule")
      end

      def get_schedule(workflow_id)
        @http.get("/v1/workflows/#{workflow_id}/schedule")
      end

      def list_schedules
        @http.get("/v1/workflows/schedules/all")
      end
    end
  end
end
