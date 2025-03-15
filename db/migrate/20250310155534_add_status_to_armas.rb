class AddStatusToArmas < ActiveRecord::Migration[7.1]
  def change
    add_column :armas, :status, :integer
  end
end
