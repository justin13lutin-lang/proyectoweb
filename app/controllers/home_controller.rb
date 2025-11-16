# app/controllers/home_controller.rb
class HomeController < ApplicationController
  before_action :require_login

  def index
    @estudiantes_count = Estudiante.count
    @cursos_count = Curso.count
    @inscripciones_count = Inscripcion.count
  end
end

