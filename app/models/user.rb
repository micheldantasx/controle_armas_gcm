class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :armas, dependent: :destroy
  has_one :guarda, dependent: :destroy
  
  # Enums
  enum role: {
    user: "user",
    admin: "admin"
  }, _prefix: true

  # Validações
  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :role, presence: true, inclusion: { in: roles.keys }
  validates :password, presence: true, 
                      length: { minimum: 6, maximum: 128 }, 
                      on: :create
  validates :password_confirmation, presence: true, on: :create
  
  # Callbacks
  before_validation :set_default_role

  scope :admins, -> { where(role: :admin) }
  scope :supervisors, -> { where(role: :supervisor) }
  scope :regular_users, -> { where(role: :user) }
  
  def admin?
    role_admin?
  end

  def supervisor?
    role_supervisor?
  end

  # Permissões com CanCanCan
  def abilities
    @abilities ||= begin
      abilities = []
      case role.to_sym
      when :admin
        abilities += [:manage, :all]
      when :supervisor
        abilities += [
          [:read, :all],
          [:create, [Guarda, Movimentacao]],
          [:update, [Guarda, Movimentacao]],
          [:read, Arma]
        ]
      else # user normal
        abilities += [
          [:read, [Guarda, Movimentacao, Arma]],
          [:create, Movimentacao],
          [:update, Movimentacao]
        ]
      end
      abilities
    end
  end

  private
  
  def set_default_role
    self.role ||= :user
  end
end
