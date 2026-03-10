# frozen_string_literal: true

RSpec.describe Gorgias::Object do
  let(:data) do
    {
      "id"       => 1,
      "status"   => "open",
      "active"   => true,
      "customer" => { "id" => 42, "email" => "john@example.com" },
      "tags"     => [{ "id" => 1, "name" => "vip" }, { "id" => 2, "name" => "billing" }]
    }
  end

  subject(:obj) { described_class.new(data) }

  describe "attribute access" do
    it "exposes top-level string keys as methods" do
      expect(obj.id).to eq(1)
      expect(obj.status).to eq("open")
    end

    it "wraps nested hashes as Gorgias::Object" do
      expect(obj.customer).to be_a(Gorgias::Object)
      expect(obj.customer.email).to eq("john@example.com")
    end

    it "wraps array elements that are hashes" do
      tags = obj.tags
      expect(tags).to be_an(Array)
      expect(tags.first).to be_a(Gorgias::Object)
      expect(tags.first.name).to eq("vip")
    end

    it "supports [] access" do
      expect(obj["id"]).to eq(1)
      expect(obj[:status]).to eq("open")
    end
  end

  describe "predicate methods" do
    it "returns a boolean for boolean fields" do
      expect(obj.active?).to be(true)
    end

    it "returns false for falsy fields" do
      obj_with_false = described_class.new("active" => false)
      expect(obj_with_false.active?).to be(false)
    end
  end

  describe "#respond_to_missing?" do
    it "returns true for known keys" do
      expect(obj.respond_to?(:id)).to be(true)
      expect(obj.respond_to?(:active?)).to be(true)
    end

    it "returns false for unknown keys" do
      expect(obj.respond_to?(:nonexistent)).to be(false)
    end
  end

  describe "#method_missing" do
    it "raises NoMethodError for unknown attributes" do
      expect { obj.nonexistent }.to raise_error(NoMethodError)
    end
  end

  describe "#key?" do
    it "returns true for present keys" do
      expect(obj.key?(:id)).to be(true)
      expect(obj.key?("status")).to be(true)
    end

    it "returns false for absent keys" do
      expect(obj.key?(:missing)).to be(false)
    end
  end

  describe "#to_h" do
    it "returns a plain Hash" do
      h = obj.to_h
      expect(h).to be_a(Hash)
      expect(h["id"]).to eq(1)
      expect(h["customer"]).to eq({ "id" => 42, "email" => "john@example.com" })
    end
  end

  describe "#==" do
    it "is equal to another Object with the same data" do
      expect(obj).to eq(described_class.new(data))
    end

    it "is equal to a Hash with the same data" do
      expect(obj).to eq(data)
    end
  end

  describe "symbol key construction" do
    it "accepts symbol keys and normalises to strings" do
      sym_obj = described_class.new(id: 5, name: "Test")
      expect(sym_obj.id).to eq(5)
      expect(sym_obj.name).to eq("Test")
    end
  end
end
