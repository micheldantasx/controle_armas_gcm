class ArmasController < ApplicationController
  before_action :set_arma, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!

  def index
    @armas = Arma.all
  end

  def show
  end

  def new
    @arma = Arma.new
  end

  def edit
  end

  def create
    @arma = Arma.new(arma_params)

    if @arma.save
      redirect_to @arma, notice: 'Arma foi criada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @arma.update(arma_params)
      redirect_to @arma, notice: 'Arma foi atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @arma.destroy
    redirect_to armas_url, notice: 'Arma foi excluída com sucesso.'
  end

  private

  def set_arma
    @arma = Arma.find(params[:id])
  end

  def arma_params
    params.require(:arma).permit(:modelo, :registro, :emprestada)
  end
end 