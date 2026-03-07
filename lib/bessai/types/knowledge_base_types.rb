# frozen_string_literal: true

module BessAI
  module Types
    KnowledgeBase = Struct.new(
      :id, :name, :description, :documents, :created_at,
      keyword_init: true
    )

    Document = Struct.new(
      :id, :filename, :file_type, :file_size_bytes,
      :status, :chunk_count, :created_at,
      keyword_init: true
    )
  end
end
