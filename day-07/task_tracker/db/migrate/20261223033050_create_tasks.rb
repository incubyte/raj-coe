class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description
      t.string :status, default: "pending", null: false
      t.string :assigned_to

      t.timestamps
    end
  end
end
