# app/models/estudiante.rb
class Estudiante < ApplicationRecord
  has_many :inscripciones, dependent: :destroy
  has_many :cursos, through: :inscripciones

  validates :nombre, presence: true
  validates :email, presence: true, format: { with: /\A[^@\s]+@[^@\s]+\z/ }
  validates :carnet, presence: true, uniqueness: true
  validate :fecha_nacimiento_pasada

  private

  def fecha_nacimiento_pasada
    return if fecha_nacimiento.blank?
    errors.add(:fecha_nacimiento, "debe ser en el pasado") if fecha_nacimiento >= Date.today
  end
end
