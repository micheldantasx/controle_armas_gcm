class CreateGuardas < ActiveRecord::Migration[7.0]
  def change
    create_table :guardas do |t|
      t.string :nome_completo, null: false
      t.string :matricula, null: false
      t.string :numeracao_porte, null: false
      t.references :equipe, null: false, foreign_key: true

      t.timestamps
    end
  end
end 