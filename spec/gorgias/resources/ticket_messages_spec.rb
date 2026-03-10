# frozen_string_literal: true

RSpec.describe Gorgias::Resources::TicketMessages do
  let(:client)  { Gorgias::Client.new }
  let(:message) { { "id" => 501, "body_text" => "Hello!", "from_agent" => true } }

  describe "#list" do
    before { stub_get("/api/tickets/101/messages", [message]) }

    it "GET /api/tickets/:ticket_id/messages" do
      client.ticket_messages.list(101)
      expect(WebMock).to have_requested(:get,
        "https://testcompany.gorgias.com/api/tickets/101/messages")
    end

    it "returns an array" do
      expect(client.ticket_messages.list(101)).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/tickets/101/messages/501/", message) }

    it "GET /api/tickets/:ticket_id/messages/:id/" do
      client.ticket_messages.retrieve(101, 501)
      expect(WebMock).to have_requested(:get,
        "https://testcompany.gorgias.com/api/tickets/101/messages/501/")
    end

    it "returns the message" do
      expect(client.ticket_messages.retrieve(101, 501).id).to eq(501)
    end
  end

  describe "#create" do
    before { stub_post("/api/tickets/101/messages", message) }

    it "POST /api/tickets/:ticket_id/messages" do
      client.ticket_messages.create(101, body_text: "Hello!", from_agent: true)
      expect(WebMock).to have_requested(:post,
        "https://testcompany.gorgias.com/api/tickets/101/messages")
        .with(body: hash_including("body_text" => "Hello!"))
    end
  end

  describe "#update" do
    before { stub_put("/api/tickets/101/messages/501/", message.merge("body_text" => "Updated")) }

    it "PUT /api/tickets/:ticket_id/messages/:id/" do
      client.ticket_messages.update(101, 501, body_text: "Updated")
      expect(WebMock).to have_requested(:put,
        "https://testcompany.gorgias.com/api/tickets/101/messages/501/")
    end
  end

  describe "#delete" do
    before { stub_delete("/api/tickets/101/messages/501/") }

    it "DELETE /api/tickets/:ticket_id/messages/:id/" do
      client.ticket_messages.delete(101, 501)
      expect(WebMock).to have_requested(:delete,
        "https://testcompany.gorgias.com/api/tickets/101/messages/501/")
    end

    it "returns true" do
      expect(client.ticket_messages.delete(101, 501)).to be(true)
    end
  end
end
