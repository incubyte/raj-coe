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

# Handles item-specific quality and sell-in update rules.
class ItemUpdater
  AGED_BRIE = "Aged Brie"
  BACKSTAGE_PASSES = "Backstage passes to a TAFKAL80ETC concert"
  SULFURAS = "Sulfuras, Hand of Ragnaros"
  CONJURED = "Conjured Mana Cake"

  MAX_QUALITY = 50
  BACKSTAGE_FIRST_THRESHOLD = 11
  BACKSTAGE_SECOND_THRESHOLD = 6

  def update(item)
    if aged_brie?(item)
      AgedBrieUpdater.new.update(item)
    elsif backstage_passes?(item)
      BackstagePassesUpdater.new.update(item)
    elsif sulfuras?(item)
      SulfurasUpdater.new.update(item)
    elsif conjured?(item)
      ConjuredItemUpdater.new.update(item)
    else
      NormalItemUpdater.new.update(item)
    end
  end

  private

  def normal_item?(item)
    !aged_brie?(item) &&
      !backstage_passes?(item) &&
      !sulfuras?(item) &&
      !conjured?(item)
  end

  def update_item(item)
    update_quality_for(item)
    update_sell_in(item)
    update_expired_item_quality(item) if item.sell_in.negative?
  end

  def update_quality_for(item)
    if special_item?(item)
      update_special_item_quality(item)
    else
      decrease_quality(item)
    end
  end

  def special_item?(item)
    aged_brie?(item) || backstage_passes?(item)
  end

  def backstage_passes?(item)
    item.name == BACKSTAGE_PASSES
  end

  def aged_brie?(item)
    item.name == AGED_BRIE
  end

  def sulfuras?(item)
    item.name == SULFURAS
  end

  def conjured?(item)
    item.name == CONJURED
  end

  def decrease_quality(item)
    return if sulfuras?(item)

    item.quality -= quality_decrease_amount(item)
    item.quality = 0 if item.quality.negative?
  end

  def quality_decrease_amount(item)
    conjured?(item) ? 2 : 1
  end

  def increase_quality(item)
    item.quality += 1 if item.quality < MAX_QUALITY
  end

  def update_special_item_quality(item)
    increase_quality(item)
    return unless backstage_passes?(item)

    update_backstage_passes_quality(item)
  end

  def update_backstage_passes_quality(item)
    increase_quality(item) if item.sell_in < BACKSTAGE_FIRST_THRESHOLD
    increase_quality(item) if item.sell_in < BACKSTAGE_SECOND_THRESHOLD
  end

  def update_sell_in(item)
    item.sell_in -= 1 unless sulfuras?(item)
  end

  def update_expired_item_quality(item)
    if backstage_passes?(item)
      item.quality = 0
    elsif aged_brie?(item)
      increase_quality(item)
    else
      decrease_quality(item)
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
