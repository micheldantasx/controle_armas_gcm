class Arma < ApplicationRecord
  belongs_to :unidade
  has_many :movimentacoes, dependent: :restrict_with_error
  has_many :guardas, through: :movimentacoes
  
  enum status: {
    disponivel: 0,
    emprestada: 1,
    manutencao: 2,
    inativa: 3
  }, _prefix: true

  validates :numero_serie, presence: { message: "é obrigatório" }, 
                         uniqueness: { case_sensitive: false, message: "já está em uso" }
  validates :marca, presence: { message: "é obrigatória" }
  validates :modelo, presence: { message: "é obrigatório" }
  validates :calibre, presence: { message: "é obrigatório" }
  validates :capacidade, presence: { message: "é obrigatória" },
                       numericality: { greater_than: 0, message: "deve ser maior que zero" }
  validates :status, presence: { message: "é obrigatório" },
                   inclusion: { in: statuses.keys }
  validates :unidade_id, presence: { message: "é obrigatória" }
  validates :observacoes, length: { maximum: 1000 }

  scope :disponiveis, -> { where(status: :disponivel) }
  scope :emprestadas, -> { where(status: :emprestada) }
  scope :em_manutencao, -> { where(status: :manutencao) }
  scope :inativas, -> { where(status: :inativa) }
  scope :por_unidade, ->(unidade_id) { where(unidade_id: unidade_id) }

  def movimentacao_atual
    movimentacoes.where(status: :pendente).last
  end

  def guarda_atual
    movimentacao_atual&.guarda
  end

  def disponivel_para_emprestimo?
    status_disponivel? && !movimentacao_atual.present?
  end

  def atualizar_status_apos_movimentacao
    ultima_movimentacao = movimentacoes.last
    
    if ultima_movimentacao&.tipo_entrada?
      update(status: :disponivel)
    elsif ultima_movimentacao&.tipo_saida? || ultima_movimentacao&.tipo_transferencia?
      update(status: :emprestada)
    end
  end
end
