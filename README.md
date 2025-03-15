# Sistema de Controle de Armas GCM

Sistema para controle de armas e movimentações da Guarda Civil Municipal.

## Requisitos

- Ruby 3.2.2
- Rails 8.0.1
- Node.js 18.x ou superior
- SQLite3
- Yarn

## Instalação

1. Instalar dependências do sistema:
```bash
sudo apt update
sudo apt install ruby-full ruby-dev nodejs npm sqlite3 libsqlite3-dev
```

2. Instalar rbenv (gerenciador de versões do Ruby):
```bash
git clone https://github.com/rbenv/rbenv.git ~/.rbenv
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc
```

3. Instalar Ruby 3.2.2:
```bash
rbenv install 3.2.2
rbenv global 3.2.2
```

4. Instalar Bundler:
```bash
gem install bundler
```

5. Instalar dependências do projeto:
```bash
bundle install
yarn install
```

6. Configurar banco de dados:
```bash
rails db:create
rails db:migrate
```

7. Compilar assets:
```bash
rails assets:precompile
```

8. Iniciar o servidor:
```bash
rails server
```

## Acesso

Após iniciar o servidor, acesse:
http://localhost:3000

## Funcionalidades

- Cadastro e controle de armas
- Cadastro de guardas
- Controle de movimentações
- Gestão de unidades
- Gestão de equipes
- Controle de acesso por usuário
