# frozen_string_literal: true

module Gorgias
  # Wraps a Gorgias API response hash providing convenient attribute-style
  # access, nested object wrapping, and predicate helpers.
  #
  # @example
  #   ticket = Gorgias::Object.new({ "id" => 1, "status" => "open", "customer" => { "email" => "a@b.com" } })
  #   ticket.id        # => 1
  #   ticket.status    # => "open"
  #   ticket.customer  # => #<Gorgias::Object ...>
  #   ticket.customer.email  # => "a@b.com"
  #   ticket[:id]      # => 1
  #   ticket.to_h      # => { "id" => 1, ... }
  class Object
    attr_reader :data

    def initialize(data = {})
      @data = stringify_keys(data)
    end

    # Hash-style key access.
    def [](key)
      val = @data[key.to_s]
      coerce(val)
    end

    def []=(key, value)
      @data[key.to_s] = value
    end

    # Checks if the key is present.
    def key?(key)
      @data.key?(key.to_s)
    end

    alias_method :has_key?, :key?

    # Returns all keys as symbols.
    def keys
      @data.keys.map(&:to_sym)
    end

    # Returns a plain Ruby Hash with nested objects recursively converted.
    def to_h
      deep_to_h(@data)
    end

    alias_method :to_hash, :to_h

    def to_s
      inspect
    end

    def inspect
      attrs = @data.map { |k, v| "#{k}=#{v.inspect}" }.join(", ")
      "#<#{self.class.name} #{attrs}>"
    end

    def ==(other)
      case other
      when Gorgias::Object then @data == other.data
      when Hash            then @data == stringify_keys(other)
      else false
      end
    end

    def respond_to_missing?(name, include_private = false)
      key = attribute_key(name)
      @data.key?(key) || super
    end

    def method_missing(name, *args, &block)
      key = attribute_key(name)

      if @data.key?(key)
        val = @data[key]
        name.to_s.end_with?("?") ? !!val : coerce(val)
      else
        super
      end
    end

    private

    # Strip trailing "?" for predicate methods
    def attribute_key(name)
      name.to_s.delete_suffix("?")
    end

    def coerce(val)
      case val
      when ::Hash  then self.class.new(val)
      when ::Array then val.map { |e| e.is_a?(::Hash) ? self.class.new(e) : e }
      else val
      end
    end

    def stringify_keys(hash)
      hash.transform_keys(&:to_s)
    rescue NoMethodError
      hash
    end

    def deep_to_h(obj)
      case obj
      when ::Hash  then obj.transform_values { |v| deep_to_h(v) }
      when ::Array then obj.map { |v| deep_to_h(v) }
      else obj
      end
    end
  end
end
