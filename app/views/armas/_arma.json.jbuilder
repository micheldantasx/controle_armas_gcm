json.extract! arma, :id, :numero_serie, :marca, :modelo, :calibre, :capacidade, :status, :user_id, :created_at, :updated_at
json.url arma_url(arma, format: :json)
