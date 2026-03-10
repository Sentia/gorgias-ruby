# frozen_string_literal: true

RSpec.describe Gorgias::Configuration do
  subject(:config) { described_class.new }

  describe "defaults" do
    it "has a 30-second read timeout" do
      expect(config.timeout).to eq(30)
    end

    it "has a 10-second open timeout" do
      expect(config.open_timeout).to eq(10)
    end
  end

  describe "#base_url" do
    it "returns the correct URL for a given domain" do
      config.domain = "acmecorp"
      expect(config.base_url).to eq("https://acmecorp.gorgias.com")
    end

    it "raises ConfigurationError when domain is nil" do
      expect { config.base_url }.to raise_error(Gorgias::ConfigurationError, /domain/)
    end

    it "raises ConfigurationError when domain is blank" do
      config.domain = "   "
      expect { config.base_url }.to raise_error(Gorgias::ConfigurationError, /domain/)
    end
  end

  describe "#validate!" do
    before do
      config.domain   = "myco"
      config.username = "me@example.com"
      config.api_key  = "secret"
    end

    it "does not raise when fully configured" do
      expect { config.validate! }.not_to raise_error
    end

    it "raises when domain is missing" do
      config.domain = nil
      expect { config.validate! }.to raise_error(Gorgias::ConfigurationError, /domain/)
    end

    it "raises when username is missing" do
      config.username = nil
      expect { config.validate! }.to raise_error(Gorgias::ConfigurationError, /username/)
    end

    it "raises when api_key is missing" do
      config.api_key = nil
      expect { config.validate! }.to raise_error(Gorgias::ConfigurationError, /api_key/)
    end
  end
end
