# Configuração para permitir requisições do browser preview
Rails.application.config.action_controller.forgery_protection_origin_check = false

# Permitir hosts específicos
Rails.application.config.hosts = [
  'localhost',
  '127.0.0.1',
  '0.0.0.0',
  /.*\.ngrok\.io/,
  /.*\.preview\.cascade\.io/
]
