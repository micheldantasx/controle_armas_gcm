class UnidadesController < ApplicationController
  before_action :set_unidade, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!

  def index
    @unidades = Unidade.all
  end

  def show
  end

  def new
    @unidade = Unidade.new
  end

  def edit
  end

  def create
    @unidade = Unidade.new(unidade_params)

    if @unidade.save
      redirect_to @unidade, notice: 'Unidade foi criada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @unidade.update(unidade_params)
      redirect_to @unidade, notice: 'Unidade foi atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @unidade.destroy
    redirect_to unidades_url, notice: 'Unidade foi excluída com sucesso.'
  end

  private

  def set_unidade
    @unidade = Unidade.find(params[:id])
  end

  def unidade_params
    params.require(:unidade).permit(:nome)
  end
end 