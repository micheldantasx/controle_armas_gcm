require 'bundler'
Bundler.settings.set_local("mirror.https://rubygems.global.ssl.fastly.net/", "https://rubygems.org/")
Bundler.settings.set_local("mirror.https://rubygems.org/", "https://rubygems.org/")
Bundler.settings.set_local("path", "vendor/bundle")
Bundler.settings.set_local("force_ruby_platform", true) 