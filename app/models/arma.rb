class Arma < ApplicationRecord
  validates :modelo, presence: true
  validates :registro, presence: true, uniqueness: true
  validates :emprestada, inclusion: { in: [true, false] }
  
  has_many :movimentacoes, dependent: :destroy
  
  before_validation :set_emprestada_default
  
  private
  
  def set_emprestada_default
    self.emprestada = false if emprestada.nil?
  end
end 