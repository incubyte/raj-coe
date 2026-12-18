require 'rspec'

require File.join(File.dirname(__FILE__), 'gilded_rose')

describe GildedRose do
  it "does not change the name" do
    items = [Item.new("foo", 0, 0)]
    GildedRose.new(items).update_quality()
    expect(items[0].name).to eq "foo"
  end

  it "decreases quality by 1 for a normal item" do
    items = [Item.new("foo", 5, 10)]

    GildedRose.new(items).update_quality()

    expect(items[0].quality).to eq 9
  end

  it "does not decrease quality below zero" do
    items = [Item.new("foo", 5, 0)]

    GildedRose.new(items).update_quality()

    expect(items[0].quality).to eq 0
  end
end
