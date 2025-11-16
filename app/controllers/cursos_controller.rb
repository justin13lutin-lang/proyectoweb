# app/controllers/cursos_controller.rb
class CursosController < ApplicationController
  before_action :require_login
  before_action :set_curso, only: %i[ show edit update destroy ]

  def index
    @cursos = Curso.order(:codigo)
  end

  def show
    @inscripcion = Inscripcion.new
    @estudiantes = Estudiante.order(:nombre)
  end

  def new
    @curso = Curso.new
  end

  def edit; end

  def create
    @curso = Curso.new(curso_params)
    if @curso.save
      redirect_to @curso, notice: "Curso creado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @curso.update(curso_params)
      redirect_to @curso, notice: "Curso actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @curso.destroy
    redirect_to cursos_url, notice: "Curso eliminado."
  end

  private

  def set_curso
    @curso = Curso.find(params[:id])
  end

  def curso_params
    params.require(:curso).permit(:nombre, :descripcion, :codigo, :fecha_inicio, :fecha_fin)
  end
end
