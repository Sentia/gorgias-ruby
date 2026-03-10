# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Events do
  let(:client) { Gorgias::Client.new }
  let(:event)  { { "id" => 789, "event_type" => "ticket-created", "object_id" => 101 } }

  describe "#list" do
    before { stub_get("/api/events", [event]) }

    it "GET /api/events" do
      client.events.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/events")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.events.list).to all(be_a(Gorgias::Object))
    end

    it "accepts pagination params" do
      stub_get("/api/events", [event], query: { "limit" => "50" })
      client.events.list(limit: 50)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/events")
        .with(query: { "limit" => "50" })
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/events/789/", event) }

    it "GET /api/events/:id/" do
      client.events.retrieve(789)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/events/789/")
    end

    it "returns a Gorgias::Object with correct id" do
      expect(client.events.retrieve(789).id).to eq(789)
    end

    it "returns the event_type" do
      expect(client.events.retrieve(789).event_type).to eq("ticket-created")
    end
  end
end
