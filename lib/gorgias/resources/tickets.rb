# frozen_string_literal: true

module Gorgias
  module Resources
    class Tickets < Base
      # Create a new ticket.
      #
      # @param params [Hash] Ticket attributes:
      #   - :subject [String]
      #   - :channel [String] e.g. "email", "chat"
      #   - :status [String] e.g. "open", "closed"
      #   - :customer [Hash] { id: } or { email: }
      #   - :tags [Array<Hash>]
      #   - :assignee_user [Hash]
      #   - :assignee_team [Hash]
      #   - :messages [Array<Hash>] Initial messages
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/tickets", params)
      end

      # List tickets (paginated).
      #
      # @param params [Hash] Filter/pagination options:
      #   - :status [String]
      #   - :customer_id [Integer]
      #   - :assignee_user_id [Integer]
      #   - :channel [String]
      #   - :cursor [String]
      #   - :limit [Integer]
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/tickets", params)
      end

      # Retrieve a single ticket by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/tickets/#{id}/")
      end

      # Update a ticket.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/tickets/#{id}/", params)
      end

      # Close a ticket.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def close(id)
        put("/api/tickets/#{id}/close")
      end

      # Mark a ticket as spam.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def mark_as_spam(id)
        put("/api/tickets/#{id}/spam")
      end

      # Delete a ticket.
      #
      # @param id [Integer, String]
      # @return [true]
      def delete(id)
        super("/api/tickets/#{id}/")
      end
    end
  end
end
