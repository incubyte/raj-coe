class GildedRose
  AGED_BRIE = "Aged Brie"
  BACKSTAGE_PASSES = "Backstage passes to a TAFKAL80ETC concert"
  SULFURAS = "Sulfuras, Hand of Ragnaros"
  MAX_QUALITY = 50
  BACKSTAGE_FIRST_THRESHOLD = 11
  BACKSTAGE_SECOND_THRESHOLD = 6

  def initialize(items)
    @items = items
  end

  def update_quality
    @items.each do |item|
      if item.name == AGED_BRIE || item.name == BACKSTAGE_PASSES
        update_special_item_quality(item)
      else
        decrease_quality(item)
      end

      update_sell_in(item)
      update_expired_item_quality(item) if item.sell_in < 0
    end
  end

  private

  def decrease_quality(item)
    item.quality -= 1 if item.quality > 0 && item.name != SULFURAS
  end

  def update_special_item_quality(item)
    return if item.quality >= MAX_QUALITY

    item.quality += 1

    update_backstage_passes_quality(item) if item.name == BACKSTAGE_PASSES
  end

  def update_backstage_passes_quality(item)
    item.quality += 1 if item.sell_in < BACKSTAGE_FIRST_THRESHOLD && item.quality < MAX_QUALITY
    item.quality += 1 if item.sell_in < BACKSTAGE_SECOND_THRESHOLD && item.quality < MAX_QUALITY
  end

  def update_sell_in(item)
    item.sell_in -= 1 unless item.name == SULFURAS
  end

  def update_expired_item_quality(item)
    if item.name == BACKSTAGE_PASSES
      item.quality = 0
      return
    end

    if item.name == AGED_BRIE
      item.quality += 1 if item.quality < MAX_QUALITY
      return
    end

    decrease_quality(item)
  end
end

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
