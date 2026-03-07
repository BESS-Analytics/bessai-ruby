# frozen_string_literal: true

module BessAI
  module Resources
    class KnowledgeBasesResource
      def initialize(http_client)
        @http = http_client
      end

      def create(**params)
        @http.post("/v1/knowledge-bases", params)
      end

      def list(skip: 0, limit: 20)
        @http.get("/v1/knowledge-bases", skip: skip, limit: limit)
      end

      def get(kb_id)
        @http.get("/v1/knowledge-bases/#{kb_id}")
      end

      def delete(kb_id)
        @http.delete("/v1/knowledge-bases/#{kb_id}")
      end

      def upload_document(kb_id, file_path, filename: nil)
        @http.upload_file("/v1/knowledge-bases/#{kb_id}/documents", file_path, "file")
      end

      def delete_document(kb_id, document_id)
        @http.delete("/v1/knowledge-bases/#{kb_id}/documents/#{document_id}")
      end
    end
  end
end
