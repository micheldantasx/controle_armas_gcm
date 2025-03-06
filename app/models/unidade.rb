class Unidade < ApplicationRecord
  validates :nome, presence: true, uniqueness: true
  
  has_many :equipes, dependent: :destroy
  has_many :guardas, through: :equipes
end 