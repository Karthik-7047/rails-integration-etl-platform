class CreateRecords < ActiveRecord::Migration[7.1]
  def change
    create_table :records do |t|
      t.references :upload, null: false, foreign_key: true
      t.jsonb :data

      t.timestamps
    end
  end
end
