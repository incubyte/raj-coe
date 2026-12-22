# frozen_string_literal: true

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
