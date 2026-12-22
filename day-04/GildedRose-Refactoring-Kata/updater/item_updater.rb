# frozen_string_literal: true

require_relative "normal_item_updater"
require_relative "aged_brie_updater"
require_relative "backstage_passes_updater"
require_relative "sulfuras_updater"
require_relative "conjured_updater"

# Delegates updates to the appropriate item updater.
class ItemUpdater
  UPDATERS = {
    "Aged Brie" => AgedBrieUpdater,
    "Backstage passes to a TAFKAL80ETC concert" => BackstagePassesUpdater,
    "Sulfuras, Hand of Ragnaros" => SulfurasUpdater,
    "Conjured Mana Cake" => ConjuredItemUpdater
  }.freeze

  def update(item)
    updater_class = UPDATERS.fetch(item.name, NormalItemUpdater)
    updater_class.new.update(item)
  end
end
