# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_11_16_090000) do
  create_table "cursos", force: :cascade do |t|
    t.string "nombre"
    t.text "descripcion"
    t.string "codigo"
    t.date "fecha_inicio"
    t.date "fecha_fin"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["codigo"], name: "index_cursos_on_codigo", unique: true
  end

  create_table "estudiantes", force: :cascade do |t|
    t.string "nombre"
    t.string "email"
    t.date "fecha_nacimiento"
    t.string "carnet"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["carnet"], name: "index_estudiantes_on_carnet", unique: true
  end

  create_table "inscripcions", force: :cascade do |t|
    t.integer "estudiante_id", null: false
    t.integer "curso_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["curso_id"], name: "index_inscripcions_on_curso_id"
    t.index ["estudiante_id"], name: "index_inscripcions_on_estudiante_id"
  end

  create_table "usuarios", force: :cascade do |t|
    t.string "nombre"
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_usuarios_on_email", unique: true
  end

  add_foreign_key "inscripcions", "cursos"
  add_foreign_key "inscripcions", "estudiantes"
end
