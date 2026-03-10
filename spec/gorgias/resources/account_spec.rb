# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Account do
  let(:client) { Gorgias::Client.new }

  describe "#retrieve" do
    let(:response_body) do
      {
        "domain"             => "testcompany",
        "created_datetime"   => "2017-11-23T15:59:41.966927",
        "deactivated_datetime" => nil,
        "status"             => { "status" => "active" }
      }
    end

    before { stub_get("/api/account", response_body) }

    it "GET /api/account" do
      result = client.account.retrieve
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/account")
    end

    it "returns a Gorgias::Object" do
      result = client.account.retrieve
      expect(result).to be_a(Gorgias::Object)
    end

    it "has the correct domain" do
      expect(client.account.retrieve.domain).to eq("testcompany")
    end

    it "wraps nested status hash" do
      expect(client.account.retrieve.status.status).to eq("active")
    end
  end
end
