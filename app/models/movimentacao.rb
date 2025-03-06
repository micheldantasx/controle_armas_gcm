class Movimentacao < ApplicationRecord
  belongs_to :arma
  belongs_to :guarda
  
  enum tipo: {
    emprestimo: 0,
    devolucao: 1
  }
  
  validates :armeiro, presence: true
  validates :matricula_armeiro, presence: true
  validates :data, presence: true
  validates :hora, presence: true
  validates :tipo, presence: true, inclusion: { in: tipos.keys }
  validates :quantidade_balas, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :calibre_municao, presence: true
  validates :quantidade_carregadores, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :porte_guarda, presence: true
  validates :matricula_guarda, presence: true
  validates :justificativa, presence: true, length: { minimum: 10 }
  
  validate :arma_disponivel_para_emprestimo
  validate :arma_emprestada_para_devolucao
  validate :justificativa_necessaria
  validate :data_nao_pode_ser_futura
  validate :hora_nao_pode_ser_futura
  
  after_create :atualizar_status_arma
  
  private
  
  def arma_disponivel_para_emprestimo
    if tipo == 'emprestimo' && arma.emprestada
      errors.add(:arma, 'já está emprestada')
    end
  end
  
  def arma_emprestada_para_devolucao
    if tipo == 'devolucao' && !arma.emprestada
      errors.add(:arma, 'não está emprestada')
    end
  end
  
  def justificativa_necessaria
    if tipo == 'devolucao' && quantidade_balas < arma.movimentacoes.last.quantidade_balas
      errors.add(:justificativa, 'é necessária para a devolução com menos balas')
    end
  end
  
  def data_nao_pode_ser_futura
    if data.present? && data > Date.current
      errors.add(:data, "não pode ser futura")
    end
  end
  
  def hora_nao_pode_ser_futura
    if hora.present? && data == Date.current && hora > Time.current
      errors.add(:hora, "não pode ser futura")
    end
  end
  
  def atualizar_status_arma
    arma.update(emprestada: tipo == 'emprestimo')
  end
end 