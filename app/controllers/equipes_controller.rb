class EquipesController < ApplicationController
  before_action :set_equipe, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!

  def index
    @equipes = Equipe.all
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
      redirect_to @equipe, notice: 'Equipe foi criada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @equipe.update(equipe_params)
      redirect_to @equipe, notice: 'Equipe foi atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @equipe.destroy
    redirect_to equipes_url, notice: 'Equipe foi excluída com sucesso.'
  end

  private

  def set_equipe
    @equipe = Equipe.find(params[:id])
  end

  def equipe_params
    params.require(:equipe).permit(:nome, :unidade_id)
  end
end 