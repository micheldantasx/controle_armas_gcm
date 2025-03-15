@echo off
set MSYS2_PATH_TYPE=inherit
set RUBYOPT=-E UTF-8
set LANG=en_US.UTF-8
set LC_ALL=en_US.UTF-8
set PATH=C:\Ruby32-x64\bin;C:\msys64\mingw64\bin;C:\msys64\usr\bin;%PATH%
set PKG_CONFIG_PATH=C:\msys64\mingw64\lib\pkgconfig
set POSTGRES_LIB=C:\Program Files\PostgreSQL\15\lib
set POSTGRES_INCLUDE=C:\Program Files\PostgreSQL\15\include

echo Installing MSYS2 packages...
C:\msys64\usr\bin\pacman.exe -S --noconfirm mingw-w64-x86_64-libyaml mingw-w64-x86_64-postgresql

echo Installing gems...
gem install bundler
bundle config build.pg --with-pg-lib="C:\Program Files\PostgreSQL\15\lib" --with-pg-include="C:\Program Files\PostgreSQL\15\include"
bundle install 