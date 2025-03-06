class CreateArmas < ActiveRecord::Migration[7.0]
  def change
    create_table :armas do |t|
      t.string :modelo, null: false
      t.string :registro, null: false
      t.boolean :emprestada, default: false

      t.timestamps
    end
  end
end 