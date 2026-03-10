# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Tickets do
  let(:client) { Gorgias::Client.new }
  let(:ticket) { { "id" => 101, "subject" => "Help me!", "status" => "open", "channel" => "email" } }

  describe "#list" do
    before { stub_get("/api/tickets", [ticket]) }

    it "GET /api/tickets" do
      client.tickets.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/tickets")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.tickets.list).to all(be_a(Gorgias::Object))
    end

    it "accepts filter params" do
      stub_get("/api/tickets", [ticket], query: { "status" => "open" })
      client.tickets.list(status: "open")
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/tickets")
        .with(query: { "status" => "open" })
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/tickets/101/", ticket) }

    it "GET /api/tickets/:id/" do
      client.tickets.retrieve(101)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/tickets/101/")
    end

    it "returns a Gorgias::Object with correct id" do
      expect(client.tickets.retrieve(101).id).to eq(101)
    end
  end

  describe "#create" do
    before { stub_post("/api/tickets", ticket) }

    it "POST /api/tickets" do
      client.tickets.create(subject: "Help me!", channel: "email")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/tickets")
        .with(body: hash_including("subject" => "Help me!"))
    end

    it "returns the created ticket" do
      result = client.tickets.create(subject: "Help me!", channel: "email")
      expect(result.status).to eq("open")
    end
  end

  describe "#update" do
    before { stub_put("/api/tickets/101/", ticket.merge("status" => "closed")) }

    it "PUT /api/tickets/:id/" do
      client.tickets.update(101, status: "closed")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/tickets/101/")
        .with(body: hash_including("status" => "closed"))
    end
  end

  describe "#close" do
    before { stub_put("/api/tickets/101/close", ticket.merge("status" => "closed")) }

    it "PUT /api/tickets/:id/close" do
      client.tickets.close(101)
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/tickets/101/close")
    end
  end

  describe "#mark_as_spam" do
    before { stub_put("/api/tickets/101/spam", ticket.merge("spam" => true)) }

    it "PUT /api/tickets/:id/spam" do
      client.tickets.mark_as_spam(101)
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/tickets/101/spam")
    end
  end

  describe "#delete" do
    before { stub_delete("/api/tickets/101/") }

    it "DELETE /api/tickets/:id/" do
      client.tickets.delete(101)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/tickets/101/")
    end

    it "returns true" do
      expect(client.tickets.delete(101)).to be(true)
    end
  end
end
