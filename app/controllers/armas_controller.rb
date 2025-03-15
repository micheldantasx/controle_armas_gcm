class ArmasController < ApplicationController
  before_action :set_arma, only: [:show, :edit, :update, :destroy]
  before_action :authorize_arma

  # GET /armas or /armas.json
  def index
    @armas = Arma.ativos.includes(:unidade, :user).order(created_at: :desc)
  end

  # GET /armas/1 or /armas/1.json
  def show
  end

  # GET /armas/new
  def new
    @arma = Arma.new
  end

  # GET /armas/1/edit
  def edit
  end

  # POST /armas or /armas.json
  def create
    @arma = Arma.new(arma_params)
    @arma.user = current_user

    if @arma.save
      redirect_to @arma, notice: 'Arma cadastrada com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /armas/1 or /armas/1.json
  def update
    if @arma.update(arma_params)
      redirect_to @arma, notice: 'Arma atualizada com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /armas/1 or /armas/1.json
  def destroy
    @arma.update(ativo: false)
    redirect_to armas_url, notice: 'Arma removida com sucesso.'
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_arma
      @arma = Arma.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def arma_params
      params.require(:arma).permit(
        :numero_serie, :marca, :modelo, :calibre, 
        :capacidade, :status, :unidade_id, :observacoes
      )
    end

    def authorize_arma
      unless current_user.admin? || current_user.arma?
        redirect_to root_path, alert: 'Você não tem permissão para acessar esta área.'
      end
    end
end
