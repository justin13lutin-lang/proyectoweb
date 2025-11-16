# app/models/curso.rb
class Curso < ApplicationRecord
  has_many :inscripciones, dependent: :destroy
  has_many :estudiantes, through: :inscripciones

  validates :nombre, presence: true
  validates :codigo, presence: true, uniqueness: true
  validate :rango_fechas_valido

  private

  def rango_fechas_valido
    return if fecha_inicio.blank? || fecha_fin.blank?
    errors.add(:fecha_fin, "debe ser posterior a la fecha de inicio") if fecha_fin < fecha_inicio
  end
end
