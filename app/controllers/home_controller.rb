class HomeController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @total_unidades = Unidade.count
    @total_equipes = Equipe.count
    @total_guardas = Guarda.count
    @total_armas = Arma.count
    @total_movimentacoes = Movimentacao.count
    @armas_emprestadas = Arma.where(emprestada: true).count
  end
end 