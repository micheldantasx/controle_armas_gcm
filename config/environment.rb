require "tzinfo"
ENV["TZ"] = "America/Sao_Paulo"

# Load the Rails application.
require_relative "application"

# Initialize the Rails application.
Rails.application.initialize!
