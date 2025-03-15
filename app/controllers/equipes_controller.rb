class EquipesController < ApplicationController
  before_action :set_equipe, only: [:show, :edit, :update, :destroy]
  before_action :authorize_equipe

  def index
    @equipes = Equipe.ativos.includes(:unidade).order(:nome)
  end

  def show
  end

  def new
    @equipe = Equipe.new
  end

  def edit
  end

  def create
    @equipe = Equipe.new(equipe_params)

    if @equipe.save
      redirect_to @equipe, notice: 'Equipe cadastrada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @equipe.update(equipe_params)
      redirect_to @equipe, notice: 'Equipe atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @equipe.update(ativo: false)
    redirect_to equipes_url, notice: 'Equipe removida com sucesso.'
  end

  private

  def set_equipe
    @equipe = Equipe.find(params[:id])
  end

  def equipe_params
    params.require(:equipe).permit(
      :nome, :unidade_id, :observacoes
    )
  end

  def authorize_equipe
    unless current_user.admin?
      redirect_to root_path, alert: 'Você não tem permissão para acessar esta área.'
    end
  end
end 