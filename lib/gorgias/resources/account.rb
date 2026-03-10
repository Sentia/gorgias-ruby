# frozen_string_literal: true

module Gorgias
  module Resources
    class Account < Base
      # Retrieve the account associated with the configured domain.
      #
      # @return [Gorgias::Object]
      def retrieve
        get("/api/account")
      end
    end
  end
end
