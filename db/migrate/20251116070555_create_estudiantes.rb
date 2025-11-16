class CreateEstudiantes < ActiveRecord::Migration[8.0]
  def change
    create_table :estudiantes do |t|
      t.string :nombre
      t.string :email
      t.date :fecha_nacimiento
      t.string :carnet

      t.timestamps
    end
    add_index :estudiantes, :carnet, unique: true
  end
end
