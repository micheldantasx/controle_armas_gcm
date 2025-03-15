class CreateUnidades < ActiveRecord::Migration[7.1]
  def change
    create_table :unidades do |t|
      t.string :nome, null: false
      t.string :endereco

      t.timestamps
    end
  end
end
