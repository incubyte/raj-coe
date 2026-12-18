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
      if special_item?(item)
        update_special_item_quality(item)
      else
        decrease_quality(item)
      end

      update_sell_in(item)
      update_expired_item_quality(item) if item.sell_in < 0
    end
  end

  private

  def special_item?(item)
    item.name == AGED_BRIE || item.name == BACKSTAGE_PASSES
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

  def decrease_quality(item)
    item.quality -= 1 if item.quality > 0 && !sulfuras?(item)
  end

  def update_special_item_quality(item)
    return if item.quality >= MAX_QUALITY

    item.quality += 1
    update_backstage_passes_quality(item) if backstage_passes?(item)
  end

  def update_backstage_passes_quality(item)
    item.quality += 1 if item.sell_in < BACKSTAGE_FIRST_THRESHOLD && item.quality < MAX_QUALITY
    item.quality += 1 if item.sell_in < BACKSTAGE_SECOND_THRESHOLD && item.quality < MAX_QUALITY
  end

  def update_sell_in(item)
    item.sell_in -= 1 unless sulfuras?(item)
  end

  def update_expired_item_quality(item)
    if backstage_passes?(item)
      item.quality = 0
      return
    end

    if aged_brie?(item)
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
