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

  def update_quality()
    @items.each do |item|
      if item.name != AGED_BRIE && item.name != BACKSTAGE_PASSES
        if item.quality > 0 && item.name != SULFURAS
          item.quality -= 1
        end
      else
        if item.quality < MAX_QUALITY
          item.quality += 1
          if item.name == BACKSTAGE_PASSES
            if item.sell_in < BACKSTAGE_FIRST_THRESHOLD && item.quality < MAX_QUALITY
              item.quality += 1
            end
            if item.sell_in < BACKSTAGE_SECOND_THRESHOLD && item.quality < MAX_QUALITY
              item.quality += 1
            end
          end
        end
      end

      item.sell_in -= 1 unless item.name == SULFURAS

      if item.sell_in < 0
        if item.name != AGED_BRIE
          if item.name == BACKSTAGE_PASSES
            item.quality = 0
          elsif item.quality > 0 && item.name != SULFURAS
            item.quality -= 1
          end
        else
          if item.quality < MAX_QUALITY
            item.quality += 1
          end
        end
      end
    end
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
