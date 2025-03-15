class CreateGuardas < ActiveRecord::Migration[7.1]
  def change
    create_table :guardas do |t|
      t.string :nome
      t.string :matricula
      t.references :equipe, null: false, foreign_key: true

      t.timestamps
    end
  end
end
