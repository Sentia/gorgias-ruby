# frozen_string_literal: true

module Gorgias
  module Resources
    class Jobs < Base
      # Create a new job.
      #
      # @param params [Hash] Job attributes
      # @return [Gorgias::Object]
      def create(**params)
        post("/api/jobs", params)
      end

      # List jobs.
      #
      # @param params [Hash] Filter/pagination options
      # @return [Array<Gorgias::Object>]
      def list(**params)
        get("/api/jobs", params)
      end

      # Retrieve a single job by ID.
      #
      # @param id [Integer, String]
      # @return [Gorgias::Object]
      def retrieve(id)
        get("/api/jobs/#{id}/")
      end

      # Update a job.
      #
      # @param id [Integer, String]
      # @param params [Hash] Attributes to update
      # @return [Gorgias::Object]
      def update(id, **params)
        put("/api/jobs/#{id}/", params)
      end

      # Cancel a job.
      #
      # @param id [Integer, String]
      # @return [true]
      def cancel(id)
        delete("/api/jobs/#{id}/")
      end
    end
  end
end
