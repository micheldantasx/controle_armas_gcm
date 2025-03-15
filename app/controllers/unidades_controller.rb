class UnidadesController < ApplicationController
  before_action :set_unidade, only: [:show, :edit, :update, :destroy]
  before_action :authorize_unidade

  def index
    @unidades = Unidade.ativos.order(:nome)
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
      redirect_to @unidade, notice: 'Unidade cadastrada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @unidade.update(unidade_params)
      redirect_to @unidade, notice: 'Unidade atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @unidade.update(ativo: false)
    redirect_to unidades_url, notice: 'Unidade removida com sucesso.'
  end

  private

  def set_unidade
    @unidade = Unidade.find(params[:id])
  end

  def unidade_params
    params.require(:unidade).permit(
      :nome, :endereco, :telefone, :observacoes
    )
  end

  def authorize_unidade
    unless current_user.admin?
      redirect_to root_path, alert: 'Você não tem permissão para acessar esta área.'
    end
  end
end 