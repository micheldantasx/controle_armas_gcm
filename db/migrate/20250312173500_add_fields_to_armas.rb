class AddFieldsToArmas < ActiveRecord::Migration[7.1]
  def change
    add_column :armas, :marca, :string
    add_column :armas, :capacidade, :integer
  end
end
