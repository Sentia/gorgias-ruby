# frozen_string_literal: true

module Gorgias
  module Resources
    class Search < Base
      # Search customers.
      #
      # @param params [Hash] Search parameters (query, filters, etc.)
      # @return [Array<Gorgias::Object>]
      def customers(**params)
        post("/api/search/customers", params)
      end

      # Search tickets.
      #
      # @param params [Hash] Search parameters
      # @return [Array<Gorgias::Object>]
      def tickets(**params)
        post("/api/search/tickets", params)
      end

      # Search ticket messages.
      #
      # @param params [Hash] Search parameters
      # @return [Array<Gorgias::Object>]
      def ticket_messages(**params)
        post("/api/search/ticket-messages", params)
      end
    end
  end
end
