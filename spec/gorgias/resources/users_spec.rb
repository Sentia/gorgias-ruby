# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Users do
  let(:client) { Gorgias::Client.new }
  let(:user)   { { "id" => 7, "name" => "Alice Agent", "email" => "alice@testcompany.com", "role" => "agent" } }

  describe "#list" do
    before { stub_get("/api/users", [user]) }

    it "GET /api/users" do
      client.users.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/users")
    end

    it "returns an array of Gorgias::Object" do
      expect(client.users.list).to all(be_a(Gorgias::Object))
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/users/7/", user) }

    it "returns a user" do
      expect(client.users.retrieve(7).email).to eq("alice@testcompany.com")
    end
  end

  describe "#create" do
    before { stub_post("/api/users", user) }

    it "POST /api/users" do
      client.users.create(name: "Alice Agent", email: "alice@testcompany.com")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/users")
    end
  end

  describe "#update" do
    before { stub_put("/api/users/7/", user.merge("name" => "Alice Updated")) }

    it "PUT /api/users/:id/" do
      client.users.update(7, name: "Alice Updated")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/users/7/")
    end
  end

  describe "#delete" do
    before { stub_delete("/api/users/7/") }

    it "DELETE /api/users/:id/" do
      client.users.delete(7)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/users/7/")
    end

    it "returns true" do
      expect(client.users.delete(7)).to be(true)
    end
  end
end
