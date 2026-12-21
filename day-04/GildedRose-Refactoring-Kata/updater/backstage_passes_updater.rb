# frozen_string_literal: true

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
