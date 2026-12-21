# frozen_string_literal: true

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
