# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Search do
  let(:client) { Gorgias::Client.new }

  describe "#tickets" do
    before { stub_post("/api/search/tickets", [{ "id" => 1, "subject" => "Refund" }]) }

    it "POST /api/search/tickets" do
      client.search.tickets(query: "refund")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/search/tickets")
        .with(body: hash_including("query" => "refund"))
    end

    it "returns results" do
      expect(client.search.tickets(query: "refund")).to all(be_a(Gorgias::Object))
    end
  end

  describe "#customers" do
    before { stub_post("/api/search/customers", [{ "id" => 42, "name" => "John" }]) }

    it "POST /api/search/customers" do
      client.search.customers(query: "john")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/search/customers")
    end
  end

  describe "#ticket_messages" do
    before { stub_post("/api/search/ticket-messages", [{ "id" => 99, "body_text" => "Hello" }]) }

    it "POST /api/search/ticket-messages" do
      client.search.ticket_messages(query: "hello")
      expect(WebMock).to have_requested(:post,
        "https://testcompany.gorgias.com/api/search/ticket-messages")
    end
  end
end
