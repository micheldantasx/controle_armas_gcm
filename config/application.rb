require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module ControleArmasGcm
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # Configuração do timezone
    config.time_zone = 'America/Sao_Paulo'
    config.active_record.default_timezone = :local
    
    # Configuração do locale
    config.i18n.default_locale = :'pt-BR'
    config.i18n.available_locales = [:'pt-BR']
    config.i18n.load_path += Dir[Rails.root.join('config', 'locales', '**', '*.{rb,yml}')]
    
    # Configuração do encoding
    config.encoding = "utf-8"
    
    # Configurações de segurança
    config.action_controller.permit_all_parameters = false

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w(assets tasks))

    # Enable static file serving
    config.public_file_server.enabled = true
    config.public_file_server.headers = {
      'Cache-Control' => "public, max-age=#{1.year.to_i}"
    }
    
    # Force SSL in production only
    config.force_ssl = Rails.env.production?
    
    # Configure session store
    config.session_store :cookie_store, key: '_controle_armas_gcm_session'
    
    # Configure generators
    config.generators do |g|
      g.orm :active_record
      g.template_engine :erb
      g.test_framework :rspec
      g.fixture_replacement :factory_bot, dir: "spec/factories"
      g.stylesheets false
      g.javascripts false
    end

    # Configure custom error pages
    config.exceptions_app = self.routes

    config.api_only = false
  end
end
