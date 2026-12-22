# frozen_string_literal: true

require_relative "../item_constants"

# Handles Backstage Passes updates.
class BackstagePassesUpdater
  def update(item)
    increase_quality(item)
    increase_quality(item) if item.sell_in < ItemConstants::BACKSTAGE_FIRST_THRESHOLD
    increase_quality(item) if item.sell_in < ItemConstants::BACKSTAGE_SECOND_THRESHOLD

    item.sell_in -= 1
    item.quality = 0 if item.sell_in.negative?
  end

  private

  def increase_quality(item)
    item.quality += 1 if item.quality < ItemConstants::MAX_QUALITY
  end
end
