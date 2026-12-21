# frozen_string_literal: true

require "simplecov"

SimpleCov.start do
  enable_coverage :branch
end

require "rspec"

require File.join(File.dirname(__FILE__), "gilded_rose")

describe GildedRose do
  it "does not change the name" do
    items = [Item.new("foo", 0, 0)]
    described_class.new(items).update_quality
    expect(items[0].name).to eq "foo"
  end

  it "decreases quality by 1 for a normal item" do
    items = [Item.new("foo", 5, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 9
  end

  it "does not decrease quality below zero" do
    items = [Item.new("foo", 5, 0)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 0
  end

  it "does not change Sulfuras quality or sell_in", :aggregate_failures do
    items = [Item.new("Sulfuras, Hand of Ragnaros", 5, 80)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 80
    expect(items[0].sell_in).to eq 5
  end

  it "increases Aged Brie quality by 1" do
    items = [Item.new("Aged Brie", 5, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 11
  end

  it "does not increase Aged Brie quality above 50" do
    items = [Item.new("Aged Brie", 5, 50)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 50
  end

  it "increases Aged Brie quality by 2 after sell-by date" do
    items = [Item.new("Aged Brie", 0, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 12
    expect(items[0].sell_in).to eq(-1)
  end

  it "does not increase expired Aged Brie quality above 50" do
    items = [Item.new("Aged Brie", 0, 50)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 50
    expect(items[0].sell_in).to eq(-1)
  end

  it "increases Backstage passes quality by 1 when sell_in is 11 or more" do
    items = [Item.new("Backstage passes to a TAFKAL80ETC concert", 11, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 11
    expect(items[0].sell_in).to eq 10
  end

  it "increases Backstage passes quality by 2 when sell_in is below 11" do
    items = [Item.new("Backstage passes to a TAFKAL80ETC concert", 10, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 12
    expect(items[0].sell_in).to eq 9
  end

  it "increases Backstage passes quality by 3 when sell_in is below 6" do
    items = [Item.new("Backstage passes to a TAFKAL80ETC concert", 5, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 13
    expect(items[0].sell_in).to eq 4
  end

  it "does not increase Backstage passes quality above 50" do
    items = [Item.new("Backstage passes to a TAFKAL80ETC concert", 5, 49)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 50
  end

  it "sets Backstage passes quality to zero after the concert" do
    items = [Item.new("Backstage passes to a TAFKAL80ETC concert", 0, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 0
    expect(items[0].sell_in).to eq(-1)
  end

  it "decreases normal item quality by 2 after sell-by date" do
    items = [Item.new("foo", 0, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 8
    expect(items[0].sell_in).to eq(-1)
  end

  it "does not decrease expired normal item quality below zero" do
    items = [Item.new("foo", 0, 1)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 0
  end

  it "does not change Sulfuras when sell_in is negative" do
    items = [Item.new("Sulfuras, Hand of Ragnaros", -1, 80)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 80
    expect(items[0].sell_in).to eq(-1)
  end

  it "returns item details as a formatted string" do
    item = Item.new("foo", 5, 10)

    expect(item.to_s).to eq "foo, 5, 10"
  end

  it "decreases Conjured item quality by 2" do
    items = [Item.new("Conjured Mana Cake", 5, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 8
  end

  it "decreases expired Conjured item quality by 4" do
    items = [Item.new("Conjured Mana Cake", 0, 10)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 6
  end

  it "does not decrease Conjured quality below zero" do
    items = [Item.new("Conjured Mana Cake", 0, 2)]

    described_class.new(items).update_quality

    expect(items[0].quality).to eq 0
  end

  it "uses the injected item updater" do
    item = Item.new("foo", 5, 10)
    updater = instance_spy(ItemUpdater)

    described_class.new([item], updater).update_quality

    expect(updater).to have_received(:update).with(item)
  end

  describe NormalItemUpdater do
    it "decreases normal item quality by 1" do
      item = Item.new("foo", 5, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 9
      expect(item.sell_in).to eq 4
    end

    it "decreases quality by 2 after the sell-by date" do
      item = Item.new("foo", 0, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 8
      expect(item.sell_in).to eq(-1)
    end

    it "does not decrease quality below zero" do
      item = Item.new("foo", 5, 0)

      described_class.new.update(item)

      expect(item.quality).to eq 0
    end
  end

  describe AgedBrieUpdater do
    it "increases quality by 1" do
      item = Item.new("Aged Brie", 5, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 11
      expect(item.sell_in).to eq 4
    end

    it "increases quality by 2 after the sell-by date" do
      item = Item.new("Aged Brie", 0, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 12
      expect(item.sell_in).to eq(-1)
    end

    it "does not increase quality above 50" do
      item = Item.new("Aged Brie", 5, 50)

      described_class.new.update(item)

      expect(item.quality).to eq 50
    end

    it "does not increase expired quality above 50" do
      item = Item.new("Aged Brie", 0, 50)

      described_class.new.update(item)

      expect(item.quality).to eq 50
    end
  end

  describe BackstagePassesUpdater do
    it "increases quality by 1 when sell-in is above 10" do
      item = Item.new("Backstage passes to a TAFKAL80ETC concert", 15, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 11
      expect(item.sell_in).to eq 14
    end

    it "increases quality by 2 when sell-in is 10 or below" do
      item = Item.new("Backstage passes to a TAFKAL80ETC concert", 10, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 12
      expect(item.sell_in).to eq 9
    end

    it "increases quality by 3 when sell-in is 5 or below" do
      item = Item.new("Backstage passes to a TAFKAL80ETC concert", 5, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 13
      expect(item.sell_in).to eq 4
    end

    it "sets quality to zero after the concert" do
      item = Item.new("Backstage passes to a TAFKAL80ETC concert", 0, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 0
      expect(item.sell_in).to eq(-1)
    end

    it "does not increase quality above 50" do
      item = Item.new("Backstage passes to a TAFKAL80ETC concert", 5, 50)

      described_class.new.update(item)

      expect(item.quality).to eq 50
    end
  end

  describe SulfurasUpdater do
    it "does not change quality or sell-in" do
      item = Item.new("Sulfuras, Hand of Ragnaros", 5, 80)

      described_class.new.update(item)

      expect(item.quality).to eq 80
      expect(item.sell_in).to eq 5
    end

    it "does not change quality or sell-in when sell-in is negative" do
      item = Item.new("Sulfuras, Hand of Ragnaros", -1, 80)

      described_class.new.update(item)

      expect(item.quality).to eq 80
      expect(item.sell_in).to eq(-1)
    end
  end

  describe ConjuredItemUpdater do
    it "decreases quality by 2" do
      item = Item.new("Conjured Mana Cake", 5, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 8
      expect(item.sell_in).to eq 4
    end

    it "decreases quality by 4 after the sell-by date" do
      item = Item.new("Conjured Mana Cake", 0, 10)

      described_class.new.update(item)

      expect(item.quality).to eq 6
      expect(item.sell_in).to eq(-1)
    end

    it "does not decrease quality below zero" do
      item = Item.new("Conjured Mana Cake", 5, 1)

      described_class.new.update(item)

      expect(item.quality).to eq 0
    end

    it "does not decrease expired quality below zero" do
      item = Item.new("Conjured Mana Cake", 0, 2)

      described_class.new.update(item)

      expect(item.quality).to eq 0
    end
  end
end
