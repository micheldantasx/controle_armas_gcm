class Unidade < ApplicationRecord
  has_many :armas, dependent: :restrict_with_error
  has_many :guardas, dependent: :restrict_with_error
  has_many :equipes, dependent: :restrict_with_error
  has_many :movimentacoes, dependent: :restrict_with_error

  enum status: {
    ativa: 0,
    inativa: 1
  }, _prefix: true

  validates :nome, presence: { message: "é obrigatório" },
                 uniqueness: { case_sensitive: false, message: "já está em uso" },
                 length: { minimum: 3, message: "deve ter no mínimo 3 caracteres" }
  validates :endereco, presence: { message: "é obrigatório" },
                     length: { minimum: 5, message: "deve ter no mínimo 5 caracteres" }
  validates :status, presence: { message: "é obrigatório" },
                   inclusion: { in: statuses.keys }
  validates :observacoes, length: { maximum: 1000 }

  scope :ativas, -> { where(status: :ativa) }
  scope :inativas, -> { where(status: :inativa) }

  def total_armas
    armas.count
  end

  def total_guardas
    guardas.count
  end

  def total_equipes
    equipes.count
  end

  def movimentacoes_pendentes
    movimentacoes.where(status: :pendente).count
  end
end