class AddUniqueIndexes < ActiveRecord::Migration[7.1]
  def change
    add_index :usuarios, :email, unique: true unless index_exists?(:usuarios, :email)
    add_index :estudiantes, :carnet, unique: true unless index_exists?(:estudiantes, :carnet)
    add_index :cursos, :codigo, unique: true unless index_exists?(:cursos, :codigo)

    if table_exists?(:inscripciones)
      add_index :inscripciones, [:estudiante_id, :curso_id], unique: true unless index_exists?(:inscripciones, [:estudiante_id, :curso_id])
    end
  end
end

