class CreateSpeakers < ActiveRecord::Migration[7.2]
  def change
    create_table :speakers do |t|
      t.string :name
      t.string :designation
      t.string :company
      t.string :image

      t.timestamps
    end
  end
end
