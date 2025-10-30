class CreateNotes < ActiveRecord::Migration[8.0]
  def change
    create_table :notes do |t|
      t.integer :type
      t.text :content
      t.integer :status

      t.timestamps
    end
  end
end
