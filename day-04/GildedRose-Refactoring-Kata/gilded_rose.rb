# frozen_string_literal: true

# Coordinates updates for all items.
class GildedRose
  def initialize(items, item_updater = ItemUpdater.new)
    @items = items
    @item_updater = item_updater
  end

  def update_quality
    @items.each do |item|
      @item_updater.update(item)
    end
  end
end

# Represents an item with a name, sell-in value, and quality.
class Item
  attr_accessor :name, :sell_in, :quality

  def initialize(name, sell_in, quality)
    @name = name
    @sell_in = sell_in
    @quality = quality
  end

  def to_s
    "#{@name}, #{@sell_in}, #{@quality}"
  end
end

# Handles normal item updates.
class NormalItemUpdater
  def update(item)
    item.quality -= 1
    item.quality = 0 if item.quality.negative?

    item.sell_in -= 1

    return unless item.sell_in.negative?

    item.quality -= 1
    item.quality = 0 if item.quality.negative?
  end
end

# Handles Aged Brie updates.
class AgedBrieUpdater
  MAX_QUALITY = 50

  def update(item)
    increase_quality(item)

    item.sell_in -= 1

    increase_quality(item) if item.sell_in.negative?
  end

  private

  def increase_quality(item)
    item.quality += 1 if item.quality < MAX_QUALITY
  end
end

# Handles Backstage Passes updates.
class BackstagePassesUpdater
  MAX_QUALITY = 50

  def update(item)
    increase_quality(item)
    increase_quality(item) if item.sell_in < 11
    increase_quality(item) if item.sell_in < 6

    item.sell_in -= 1
    item.quality = 0 if item.sell_in.negative?
  end

  private

  def increase_quality(item)
    item.quality += 1 if item.quality < MAX_QUALITY
  end
end

# Handles Sulfuras updates.
class SulfurasUpdater
  def update(_item)
    # Sulfuras never changes.
  end
end

# Handles Conjured item updates.
class ConjuredItemUpdater
  def update(item)
    item.quality -= 2
    item.quality = 0 if item.quality.negative?

    item.sell_in -= 1

    return unless item.sell_in.negative?

    item.quality -= 2
    item.quality = 0 if item.quality.negative?
  end
end

# Delegates updates to the appropriate item updater.
class ItemUpdater
  UPDATERS = {
    "Aged Brie" => AgedBrieUpdater,
    "Backstage passes to a TAFKAL80ETC concert" => BackstagePassesUpdater,
    "Sulfuras, Hand of Ragnaros" => SulfurasUpdater,
    "Conjured Mana Cake" => ConjuredItemUpdater
  }.freeze

  def update(item)
    updater_class = UPDATERS.fetch(item.name, NormalItemUpdater)
    updater_class.new.update(item)
  end
end
