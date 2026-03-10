# frozen_string_literal: true

RSpec.describe Gorgias::Resources::Customers do
  let(:client)   { Gorgias::Client.new }
  let(:customer) { { "id" => 3924, "name" => "John Smith", "email" => "john@example.com" } }

  describe "#list" do
    before { stub_get("/api/customers", [customer]) }

    it "GET /api/customers" do
      client.customers.list
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/customers")
    end

    it "returns an array of Gorgias::Object" do
      result = client.customers.list
      expect(result).to be_an(Array)
      expect(result.first).to be_a(Gorgias::Object)
    end

    it "returns customer attributes" do
      expect(client.customers.list.first.name).to eq("John Smith")
    end
  end

  describe "#retrieve" do
    before { stub_get("/api/customers/3924/", customer) }

    it "GET /api/customers/:id/" do
      client.customers.retrieve(3924)
      expect(WebMock).to have_requested(:get, "https://testcompany.gorgias.com/api/customers/3924/")
    end

    it "returns a Gorgias::Object" do
      expect(client.customers.retrieve(3924)).to be_a(Gorgias::Object)
    end

    it "returns the customer id" do
      expect(client.customers.retrieve(3924).id).to eq(3924)
    end
  end

  describe "#create" do
    before { stub_post("/api/customers", customer) }

    it "POST /api/customers" do
      client.customers.create(name: "John Smith", email: "john@example.com")
      expect(WebMock).to have_requested(:post, "https://testcompany.gorgias.com/api/customers")
        .with(body: hash_including("name" => "John Smith"))
    end

    it "returns the created customer" do
      result = client.customers.create(name: "John Smith", email: "john@example.com")
      expect(result.id).to eq(3924)
    end
  end

  describe "#update" do
    before { stub_put("/api/customers/3924/", customer.merge("name" => "Johnny")) }

    it "PUT /api/customers/:id/" do
      client.customers.update(3924, name: "Johnny")
      expect(WebMock).to have_requested(:put, "https://testcompany.gorgias.com/api/customers/3924/")
        .with(body: hash_including("name" => "Johnny"))
    end

    it "returns the updated customer" do
      result = client.customers.update(3924, name: "Johnny")
      expect(result).to be_a(Gorgias::Object)
    end
  end

  describe "#delete" do
    before { stub_delete("/api/customers/3924/") }

    it "DELETE /api/customers/:id/" do
      client.customers.delete(3924)
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/customers/3924/")
    end

    it "returns true" do
      expect(client.customers.delete(3924)).to be(true)
    end
  end

  describe "#delete_many" do
    before { stub_delete("/api/customers") }

    it "DELETE /api/customers with ids" do
      client.customers.delete_many([3924, 3925])
      expect(WebMock).to have_requested(:delete, "https://testcompany.gorgias.com/api/customers")
        .with(body: hash_including("ids" => [3924, 3925]))
    end
  end
end
