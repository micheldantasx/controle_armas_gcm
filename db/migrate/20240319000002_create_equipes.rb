class CreateEquipes < ActiveRecord::Migration[7.0]
  def change
    create_table :equipes do |t|
      t.string :nome, null: false
      t.references :unidade, null: false, foreign_key: true

      t.timestamps
    end
  end
end 