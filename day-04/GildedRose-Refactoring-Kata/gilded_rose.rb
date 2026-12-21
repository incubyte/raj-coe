# frozen_string_literal: true

require_relative "item"
require_relative "updater/item_updater"
require_relative "updater/normal_item_updater"
require_relative "updater/aged_brie_updater"
require_relative "updater/backstage_passes_updater"
require_relative "updater/sulfuras_updater"
require_relative "updater/conjured_updater"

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
