class Equipe < ApplicationRecord
  # Validações
  validates :nome, presence: true
  validates :nome, uniqueness: { scope: :unidade_id }

  # Associações
  belongs_to :unidade
  has_many :guardas, dependent: :destroy
end 