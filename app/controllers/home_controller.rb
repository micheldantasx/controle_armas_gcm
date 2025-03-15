class HomeController < ApplicationController
  skip_before_action :authenticate_user!, only: [:index]
  
  def index
    begin
      @armas_count = Arma.ativos.count
      @guardas_count = Guarda.ativos.count
      @movimentacoes_count = Movimentacao.ativos.count
      @unidades_count = Unidade.ativos.count
      @equipes_count = Equipe.ativos.count
      @movimentacoes_pendentes = Movimentacao.pendentes.count
      @armas_disponiveis = Arma.disponiveis.count
      @guardas_ativos = Guarda.ativos.count
    rescue StandardError => e
      Rails.logger.error "Erro ao carregar contagens: #{e.message}"
      @armas_count = 0
      @guardas_count = 0
      @movimentacoes_count = 0
      @unidades_count = 0
      @equipes_count = 0
      @movimentacoes_pendentes = 0
      @armas_disponiveis = 0
      @guardas_ativos = 0
    end
  end
end 