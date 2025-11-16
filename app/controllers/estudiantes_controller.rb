# app/controllers/estudiantes_controller.rb
class EstudiantesController < ApplicationController
  before_action :require_login
  before_action :set_estudiante, only: %i[ show edit update destroy ]

  def index
    @estudiantes = Estudiante.order(:nombre)
  end

  def show; end

  def new
    @estudiante = Estudiante.new
  end

  def edit; end

  def create
    @estudiante = Estudiante.new(estudiante_params)
    if @estudiante.save
      redirect_to @estudiante, notice: "Estudiante creado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @estudiante.update(estudiante_params)
      redirect_to @estudiante, notice: "Estudiante actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @estudiante.destroy
    redirect_to estudiantes_url, notice: "Estudiante eliminado."
  end

  private

  def set_estudiante
    @estudiante = Estudiante.find(params[:id])
  end

  def estudiante_params
    params.require(:estudiante).permit(:nombre, :email, :fecha_nacimiento, :carnet)
  end
end
