# frozen_string_literal: true

require_relative "../item_constants"

# Handles Aged Brie updates.
class AgedBrieUpdater
  def update(item)
    increase_quality(item)

    item.sell_in -= 1

    increase_quality(item) if item.sell_in.negative?
  end

  private

  def increase_quality(item)
    item.quality += 1 if item.quality < ItemConstants::MAX_QUALITY
  end
end
