# app/models/usuario.rb
class Usuario < ApplicationRecord
  has_secure_password
  # opcional: enum o string para rol
  # enum role: { admin: 0, estudiante: 1, docente: 2 }
end
