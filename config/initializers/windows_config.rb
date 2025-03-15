# Configurações específicas para Windows
if Gem.win_platform?
  # Configuração do timezone
  ENV['TZ'] = 'America/Sao_Paulo'
  
  # Configuração do encoding
  Encoding.default_external = Encoding::UTF_8
  Encoding.default_internal = Encoding::UTF_8
end
