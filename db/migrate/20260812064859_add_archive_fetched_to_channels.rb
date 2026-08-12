class AddArchiveFetchedToChannels < ActiveRecord::Migration[8.0]
  def change
    add_column :channels, :archive_fetched, :boolean, default: false, null: false
  end
end
