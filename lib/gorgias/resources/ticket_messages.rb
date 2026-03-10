# frozen_string_literal: true

module Gorgias
  module Resources
    class TicketMessages < Base
      # Create a message on a ticket.
      #
      # @param ticket_id [Integer, String] Parent ticket ID
      # @param params [Hash] Message attributes:
      #   - :body_text [String] Plain-text body
      #   - :body_html [String] HTML body
      #   - :from_agent [Boolean]
      #   - :channel [String]
      #   - :attachments [Array<Hash>]
      # @return [Gorgias::Object]
      def create(ticket_id, **params)
        post("/api/tickets/#{ticket_id}/messages", params)
      end

      # List messages for a ticket.
      #
      # @param ticket_id [Integer, String]
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(ticket_id, **params)
        get("/api/tickets/#{ticket_id}/messages", params)
      end

      # Retrieve a single message by ID.
      #
      # @param ticket_id [Integer, String]
      # @param id [Integer, String] Message ID
      # @return [Gorgias::Object]
      def retrieve(ticket_id, id)
        get("/api/tickets/#{ticket_id}/messages/#{id}/")
      end

      # Update a ticket message.
      #
      # @param ticket_id [Integer, String]
      # @param id [Integer, String] Message ID
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(ticket_id, id, **params)
        put("/api/tickets/#{ticket_id}/messages/#{id}/", params)
      end

      # Delete a ticket message.
      #
      # @param ticket_id [Integer, String]
      # @param id [Integer, String] Message ID
      # @return [true]
      def delete(ticket_id, id)
        super("/api/tickets/#{ticket_id}/messages/#{id}/")
      end
    end
  end
end
