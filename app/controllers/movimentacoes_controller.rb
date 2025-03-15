class MovimentacoesController < ApplicationController
  before_action :set_movimentacao, only: [:show, :edit, :update, :destroy]
  before_action :authorize_movimentacao

  def index
    @movimentacoes = Movimentacao.ativos.includes(:arma, :guarda, :user).order(created_at: :desc)
  end

  def show
  end

  def new
    @movimentacao = Movimentacao.new
    @movimentacao.data_movimentacao = Time.current
  end

  def edit
  end

  def create
    @movimentacao = Movimentacao.new(movimentacao_params)
    @movimentacao.user = current_user

    if @movimentacao.save
      redirect_to @movimentacao, notice: 'Movimentação registrada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @movimentacao.update(movimentacao_params)
      redirect_to @movimentacao, notice: 'Movimentação atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @movimentacao.update(ativo: false)
    redirect_to movimentacoes_url, notice: 'Movimentação removida com sucesso.'
  end

  private

  def set_movimentacao
    @movimentacao = Movimentacao.find(params[:id])
  end

  def movimentacao_params
    params.require(:movimentacao).permit(
      :arma_id, :guarda_id, :tipo, :status,
      :data_movimentacao, :data_devolucao, :observacoes
    )
  end

  def authorize_movimentacao
    unless current_user.admin? || current_user.movimentacao?
      redirect_to root_path, alert: 'Você não tem permissão para acessar esta área.'
    end
  end
end 