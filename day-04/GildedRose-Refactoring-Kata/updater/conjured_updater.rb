# frozen_string_literal: true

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
