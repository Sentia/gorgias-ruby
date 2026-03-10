# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Statistics do
  let(:client) { Gorgias::Client.new }
  let(:params) { { start_datetime: "2024-01-01T00:00:00Z", end_datetime: "2024-12-31T23:59:59Z" } }

  describe "#tickets" do
    before { stub_post("/api/statistics/tickets", { "count" => 1200, "avg_response_time" => 3600 }) }

    it "POST /api/statistics/tickets" do
      client.statistics.tickets(**params)
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/statistics/tickets")
    end

    it "returns statistics object" do
      result = client.statistics.tickets(**params)
      expect(result.count).to eq(1200)
    end
  end

  describe "#customers" do
    before { stub_post("/api/statistics/customers", { "new_customers" => 300 }) }

    it "POST /api/statistics/customers" do
      client.statistics.customers(**params)
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/statistics/customers")
    end
  end

  describe "#customer_satisfaction" do
    before { stub_post("/api/statistics/customer-satisfaction", { "avg_score" => 4.7 }) }

    it "POST /api/statistics/customer-satisfaction" do
      client.statistics.customer_satisfaction(**params)
      expect(WebMock).to have_requested(:post,
        "https://testcompany.gorgias.com/api/statistics/customer-satisfaction")
    end
  end
end
