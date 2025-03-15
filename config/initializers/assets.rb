# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = "1.0"

# Add additional assets to the asset load path.
Rails.application.config.assets.paths << Rails.root.join("node_modules")

# Precompile additional assets.
Rails.application.config.assets.precompile += %w(
  bootstrap.min.js
  popper.js
  application.js
  application.css
  *.js
  *.css
)

# Enable serving of static files from the `/public` folder by default
Rails.application.config.serve_static_files = true
