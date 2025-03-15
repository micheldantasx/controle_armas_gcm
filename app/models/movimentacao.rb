class Movimentacao < ApplicationRecord
  belongs_to :arma
  belongs_to :guarda
  belongs_to :unidade

  enum tipo: {
    entrada: 0,
    saida: 1,
    transferencia: 2
  }, _prefix: true

  enum status: {
    pendente: 0,
    finalizada: 1,
    cancelada: 2
  }, _prefix: true

  validates :data_movimentacao, presence: { message: "é obrigatória" }
  validates :arma_id, presence: { message: "é obrigatória" }
  validates :guarda_id, presence: { message: "é obrigatório" }
  validates :unidade_id, presence: { message: "é obrigatória" }
  validates :tipo, presence: { message: "é obrigatório" }, inclusion: { in: tipos.keys }
  validates :status, presence: { message: "é obrigatório" }, inclusion: { in: statuses.keys }
  validates :observacao, length: { maximum: 1000 }
  
  validate :guarda_disponivel_para_movimentacao
  validate :arma_disponivel_para_movimentacao
  validate :data_devolucao_maior_que_movimentacao
  
  scope :pendentes, -> { where(status: :pendente) }
  scope :finalizadas, -> { where(status: :finalizada) }
  scope :canceladas, -> { where(status: :cancelada) }
  scope :do_periodo, ->(inicio, fim) { where(data_movimentacao: inicio..fim) }
  scope :por_tipo, ->(tipo) { where(tipo: tipo) }
  
  before_save :atualizar_status_arma
  after_save :registrar_historico
  
  private

  def data_devolucao_maior_que_movimentacao
    return unless data_devolucao && data_movimentacao
    if data_devolucao < data_movimentacao
      errors.add(:data_devolucao, "não pode ser anterior à data da movimentação")
    end
  end

  def guarda_disponivel_para_movimentacao
    return unless guarda
    unless guarda.disponivel_para_movimentacao?
      errors.add(:guarda_id, "não está disponível para movimentação")
    end
  end

  def arma_disponivel_para_movimentacao
    return unless arma && tipo
    
    if tipo_saida? || tipo_transferencia?
      unless arma.disponivel_para_emprestimo?
        errors.add(:arma_id, "não está disponível para movimentação")
      end
    end
  end

  def atualizar_status_arma
    arma.atualizar_status_apos_movimentacao if arma
  end

  def registrar_historico
    # TODO: Implementar registro de histórico de movimentações
  end
end
