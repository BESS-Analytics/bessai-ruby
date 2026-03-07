# frozen_string_literal: true

module BessAI
  module Resources
    class PhoneNumberResource
      def initialize(http_client)
        @http = http_client
      end

      def list(skip: 0, limit: 50)
        @http.get("/v1/phone-numbers", skip: skip, limit: limit)
      end

      def get(phone_number_id)
        @http.get("/v1/phone-numbers/#{phone_number_id}")
      end
      alias retrieve get

      def create(**params)
        @http.post("/v1/phone-numbers", params)
      end

      def update(phone_number_id, **params)
        @http.patch("/v1/phone-numbers/#{phone_number_id}", params)
      end

      def delete(phone_number_id)
        @http.delete("/v1/phone-numbers/#{phone_number_id}")
      end

      def update_agents(phone_number_id, inbound_agent_id: nil, outbound_agent_id: nil)
        body = {}
        body[:inbound_agent_id] = inbound_agent_id if inbound_agent_id
        body[:outbound_agent_id] = outbound_agent_id if outbound_agent_id
        @http.put("/v1/phone-numbers/#{phone_number_id}/agents", body)
      end

      # SIP Connections

      def create_sip_connection(phone_number_id, **params)
        @http.post("/v1/phone-numbers/#{phone_number_id}/sip-connections", params)
      end

      def list_sip_connections(phone_number_id)
        @http.get("/v1/phone-numbers/#{phone_number_id}/sip-connections")
      end

      def get_sip_connection(phone_number_id, connection_id)
        @http.get("/v1/phone-numbers/#{phone_number_id}/sip-connections/#{connection_id}")
      end
      alias retrieve_sip_connection get_sip_connection

      def update_sip_connection(phone_number_id, connection_id, **params)
        @http.patch("/v1/phone-numbers/#{phone_number_id}/sip-connections/#{connection_id}", params)
      end

      def delete_sip_connection(phone_number_id, connection_id)
        @http.delete("/v1/phone-numbers/#{phone_number_id}/sip-connections/#{connection_id}")
      end

      def sync_sip_connection(phone_number_id, connection_id)
        @http.post("/v1/phone-numbers/#{phone_number_id}/sip-connections/#{connection_id}/sync", {})
      end
    end
  end
end
