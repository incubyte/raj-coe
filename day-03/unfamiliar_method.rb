# frozen_string_literal: true

# 1. Hash#deep_merge
# Source: Rails ActiveSupport
# https://github.com/rails/rails/blob/main/activesupport/lib/active_support/core_ext/hash/deep_merge.rb
#
# Explanation:
# Recursively merges two hashes. Nested values are merged
# instead of completely replacing the existing nested hash.

require "active_support/core_ext/hash/deep_merge"

first = { settings: { theme: "dark", notifications: true } }
second = { settings: { theme: "light" } }

puts first.deep_merge(second)
# => {:settings=>{:theme=>"light", :notifications=>true}}

# 2. Array#flatten
# Source: Ruby
# https://docs.ruby-lang.org/en/4.0/Array.html#method-i-flatten
#
# Explanation:
# Converts a nested array into a single-level array.

numbers = [1, [2, [3, 4]], 5]

puts numbers.flatten.inspect
# => [1, 2, 3, 4, 5]

# 3. Enumerable#tally
# Source: Ruby
# https://docs.ruby-lang.org/en/4.0/Enumerable.html#method-i-tally
#
# Explanation:
# Counts how many times each element appears in a collection.

fruits = %w[apple banana apple orange banana apple]

puts fruits.tally
# => {"apple"=>3, "banana"=>2, "orange"=>1}
