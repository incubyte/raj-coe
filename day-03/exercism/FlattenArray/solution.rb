# frozen_string_literal: true

class FlattenArray
  def self.flatten(array)
    array.flat_map do |element|
      element.is_a?(Array) ? element : [element]
    end
  end
end
