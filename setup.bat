@echo off
set PATH=C:\Ruby32-x64\bin;%PATH%
set RUBY_HOME=C:\Ruby32-x64
set GEM_HOME=%USERPROFILE%\.gem\ruby\3.2.0
set GEM_PATH=%GEM_HOME%
set BUNDLE_PATH=%GEM_HOME%

echo Ambiente Ruby configurado!
echo Execute 'gem install bundler' e depois 'bundle install' 