class MovimentacoesController < ApplicationController
  before_action :set_movimentacao, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!

  def index
    @movimentacoes = Movimentacao.all
  end

  def show
  end

  def new
    @movimentacao = Movimentacao.new
  end

  def edit
  end

  def create
    @movimentacao = Movimentacao.new(movimentacao_params)

    if @movimentacao.save
      redirect_to @movimentacao, notice: 'Movimentação foi criada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @movimentacao.update(movimentacao_params)
      redirect_to @movimentacao, notice: 'Movimentação foi atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @movimentacao.destroy
    redirect_to movimentacoes_url, notice: 'Movimentação foi excluída com sucesso.'
  end

  private

  def set_movimentacao
    @movimentacao = Movimentacao.find(params[:id])
  end

  def movimentacao_params
    params.require(:movimentacao).permit(
      :armeiro,
      :matricula_armeiro,
      :data,
      :hora,
      :tipo,
      :arma_id,
      :quantidade_balas,
      :calibre_municao,
      :quantidade_carregadores,
      :guarda_id,
      :porte_guarda,
      :matricula_guarda,
      :justificativa
    )
  end
end 