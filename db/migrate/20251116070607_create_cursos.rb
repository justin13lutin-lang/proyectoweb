class CreateCursos < ActiveRecord::Migration[8.0]
  def change
    create_table :cursos do |t|
      t.string :nombre
      t.text :descripcion
      t.string :codigo
      t.date :fecha_inicio
      t.date :fecha_fin

      t.timestamps
    end
    add_index :cursos, :codigo, unique: true
  end
end
