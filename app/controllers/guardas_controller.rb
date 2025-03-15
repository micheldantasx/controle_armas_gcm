class GuardasController < ApplicationController
  before_action :set_guarda, only: [:show, :edit, :update, :destroy]
  before_action :authorize_guarda

  def index
    @guardas = Guarda.ativos.includes(:unidade, :equipe).order(:nome)
  end

  def show
  end

  def new
    @guarda = Guarda.new
  end

  def edit
  end

  def create
    @guarda = Guarda.new(guarda_params)

    if @guarda.save
      redirect_to @guarda, notice: 'Guarda cadastrado com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @guarda.update(guarda_params)
      redirect_to @guarda, notice: 'Guarda atualizado com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @guarda.update(ativo: false)
    redirect_to guardas_url, notice: 'Guarda removido com sucesso.'
  end

  private

  def set_guarda
    @guarda = Guarda.find(params[:id])
  end

  def guarda_params
    params.require(:guarda).permit(
      :nome, :matricula, :unidade_id, :equipe_id,
      :status, :observacoes
    )
  end

  def authorize_guarda
    unless current_user.admin? || current_user.guarda?
      redirect_to root_path, alert: 'Você não tem permissão para acessar esta área.'
    end
  end
end 