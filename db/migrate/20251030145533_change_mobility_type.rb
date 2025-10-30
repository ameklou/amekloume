class ChangeMobilityType < ActiveRecord::Migration[8.0]
  def change
    rename_column :notes, :type, :tag
  end
end
