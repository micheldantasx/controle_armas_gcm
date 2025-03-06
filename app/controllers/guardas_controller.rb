class GuardasController < ApplicationController
  before_action :set_guarda, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!

  def index
    @guardas = Guarda.all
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
      redirect_to @guarda, notice: 'Guarda foi criado com sucesso.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @guarda.update(guarda_params)
      redirect_to @guarda, notice: 'Guarda foi atualizado com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @guarda.destroy
    redirect_to guardas_url, notice: 'Guarda foi excluído com sucesso.'
  end

  private

  def set_guarda
    @guarda = Guarda.find(params[:id])
  end

  def guarda_params
    params.require(:guarda).permit(:nome_completo, :matricula, :numeracao_porte, :equipe_id)
  end
end 