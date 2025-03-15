class Equipe < ApplicationRecord
  belongs_to :unidade
  has_many :guardas, dependent: :restrict_with_error

  enum status: {
    ativa: 0,
    inativa: 1
  }

  validates :nome, presence: { message: "é obrigatório" },
                  uniqueness: { scope: :unidade_id, message: "já existe uma equipe com este nome nesta unidade" },
                  length: { minimum: 3, message: "deve ter no mínimo 3 caracteres" }
  validates :unidade_id, presence: { message: "é obrigatória" }
  validates :status, presence: { message: "é obrigatório" },
                    inclusion: { in: statuses.keys }
  validates :observacoes, length: { maximum: 1000 }

  scope :ativas, -> { where(status: :ativa) }
  scope :inativas, -> { where(status: :inativa) }
  scope :por_unidade, ->(unidade_id) { where(unidade_id: unidade_id) }

  def total_guardas
    guardas.count
  end

  def guardas_ativos
    guardas.ativos.count
  end
end 