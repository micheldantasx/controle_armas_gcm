# Disable the Rails welcome page
Rails.application.config.consider_all_requests_local = false if Rails.env.development? 