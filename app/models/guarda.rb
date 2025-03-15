class Guarda < ApplicationRecord
  belongs_to :unidade
  belongs_to :equipe, optional: true
  has_many :movimentacoes, dependent: :restrict_with_error
  has_many :armas, through: :movimentacoes

  enum status: {
    ativo: 0,
    inativo: 1,
    afastado: 2
  }, _prefix: true

  validates :nome, presence: { message: "é obrigatório" },
                  length: { minimum: 3, message: "deve ter no mínimo 3 caracteres" }
  validates :matricula, presence: { message: "é obrigatória" },
                       uniqueness: { case_sensitive: false, message: "já está em uso" },
                       length: { minimum: 4, message: "deve ter no mínimo 4 caracteres" }
  validates :unidade_id, presence: { message: "é obrigatória" }
  validates :status, presence: { message: "é obrigatório" },
                    inclusion: { in: statuses.keys }
  validates :observacoes, length: { maximum: 1000 }

  scope :ativos, -> { where(status: :ativo) }
  scope :inativos, -> { where(status: :inativo) }
  scope :afastados, -> { where(status: :afastado) }
  scope :por_unidade, ->(unidade_id) { where(unidade_id: unidade_id) }
  scope :por_equipe, ->(equipe_id) { where(equipe_id: equipe_id) }

  def movimentacao_atual
    movimentacoes.where(status: :pendente).last
  end

  def arma_atual
    movimentacao_atual&.arma
  end

  def disponivel_para_movimentacao?
    status_ativo? && !movimentacao_atual.present?
  end
end 