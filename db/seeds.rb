# Este arquivo garante a existência de registros necessários para rodar a aplicação em qualquer ambiente.
# Os dados podem ser carregados usando bin/rails db:seed

# Criação da unidade principal
puts 'Criando unidade principal...'
unidade = Unidade.find_or_create_by!(
  nome: "Base Central da GCM",
  endereco: "Rua da Guarda Municipal, 100 - Centro",
  status: :ativo
)
puts 'Unidade principal criada com sucesso!'

# Criação da equipe inicial
puts 'Criando equipe inicial...'
equipe = Equipe.find_or_create_by!(
  nome: "Equipe Alfa",
  unidade: unidade,
  status: :ativo
)
puts 'Equipe inicial criada com sucesso!'

# Criação do usuário administrador
puts 'Criando usuário administrador...'
User.find_or_create_by!(email: "admin@gcm.local") do |user|
  user.name = "Administrador"
  user.password = "Admin@123"
  user.password_confirmation = "Admin@123"
  user.role = :admin
end
puts 'Usuário administrador criado com sucesso!'

puts "Dados iniciais criados com sucesso!"
