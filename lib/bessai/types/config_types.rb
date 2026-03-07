# frozen_string_literal: true

module BessAI
  module Types
    ProviderConfig = Struct.new(
      :stt, :llm, :tts, :realtime, :analytics, :languages, :defaults,
      keyword_init: true
    )
  end
end
