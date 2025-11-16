# app/models/inscripcion.rb
class Inscripcion < ApplicationRecord
  belongs_to :estudiante
  belongs_to :curso

  validates :estudiante_id, uniqueness: { scope: :curso_id, message: "ya está inscrito en este curso" }
end
