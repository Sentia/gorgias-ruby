# frozen_string_literal: true

module Gorgias
  module Resources
    class SatisfactionSurveys < Base
      # Create a satisfaction survey.
      #
      # @param params [Hash] Survey attributes (ticket_id, etc.)
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/satisfaction-surveys", params)
      end

      # Retrieve a satisfaction survey by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/satisfaction-surveys/#{id}/")
      end

      # Update a satisfaction survey.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/satisfaction-surveys/#{id}/", params)
      end

      # Accept (submit a response to) a satisfaction survey.
      #
      # @param id [Integer, String]
      # @param params [Hash] Response payload (score, body_text, etc.)
      # @return [Gorgias::Object]
      def accept(id, **params)
        post("/api/satisfaction-surveys/#{id}/accept", params)
      end
    end
  end
end
