json.extract! movimentacao, :id, :arma_id, :guarda_id, :tipo, :data, :observacao, :created_at, :updated_at
json.url movimentacao_url(movimentacao, format: :json)
