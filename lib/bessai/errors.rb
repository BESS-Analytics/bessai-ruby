# frozen_string_literal: true

module BessAI
  # Base error class for all BessAI SDK errors
  class Error < StandardError
    attr_reader :status_code, :body

    def initialize(message = nil, status_code: 0, body: nil)
      @status_code = status_code
      @body = body
      super(message)
    end
  end

  class AuthenticationError < Error
    def initialize(message = nil, body: nil)
      super(message, status_code: 401, body: body)
    end
  end

  class PermissionDeniedError < Error
    def initialize(message = nil, body: nil)
      super(message, status_code: 403, body: body)
    end
  end

  class NotFoundError < Error
    def initialize(message = nil, body: nil)
      super(message, status_code: 404, body: body)
    end
  end

  class ValidationError < Error
    attr_reader :errors

    def initialize(message = nil, body: nil, errors: nil)
      @errors = errors
      super(message, status_code: 422, body: body)
    end
  end

  class RateLimitError < Error
    attr_reader :retry_after

    def initialize(message = nil, body: nil, retry_after: 0)
      @retry_after = retry_after
      super(message, status_code: 429, body: body)
    end
  end

  class InternalServerError < Error
    def initialize(message = nil, body: nil)
      super(message, status_code: 500, body: body)
    end
  end

  class TimeoutError < Error
    def initialize(message = nil)
      super(message, status_code: 0)
    end
  end

  class ConnectionError < Error
    def initialize(message = nil)
      super(message, status_code: 0)
    end
  end
end
