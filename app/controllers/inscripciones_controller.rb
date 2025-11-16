# app/controllers/inscripciones_controller.rb
class InscripcionesController < ApplicationController
  before_action :require_login
  before_action :set_curso, only: [:create, :destroy]

  def index
    @inscripciones = Inscripcion.includes(:estudiante, :curso).order("cursos.codigo ASC")
  end

  def create
    @inscripcion = Inscripcion.new(inscripcion_params)
    if @inscripcion.save
      respond_to do |format|
        format.html { redirect_to curso_path(@inscripcion.curso), notice: "Inscripción creada." }
        format.turbo_stream
      end
    else
      respond_to do |format|
        format.html do
          redirect_to curso_path(@inscripcion.curso), alert: @inscripcion.errors.full_messages.to_sentence
        end
        format.turbo_stream
      end
    end
  end

  def destroy
    @inscripcion = Inscripcion.find(params[:id])
    @inscripcion.destroy
    respond_to do |format|
      format.html { redirect_to curso_path(@inscripcion.curso), notice: "Inscripción eliminada." }
      format.turbo_stream
    end
  end

  private

  def set_curso
    @curso = Curso.find(params[:curso_id]) if params[:curso_id]
  end

  def inscripcion_params
    params.require(:inscripcion).permit(:estudiante_id, :curso_id)
  end
end
