# db/seeds.rb
Usuario.destroy_all
Estudiante.destroy_all
Curso.destroy_all
Inscripcion.destroy_all

# Usuario admin
Usuario.create!(nombre: "Administrador", email: "admin@unelu.edu", password: "123456", password_confirmation: "123456")

# Estudiantes
e1 = Estudiante.create!(nombre: "Ana López", email: "ana@correo.com", fecha_nacimiento: Date.new(2000,5,12), carnet: "2020-001")
e2 = Estudiante.create!(nombre: "Carlos Pérez", email: "carlos@correo.com", fecha_nacimiento: Date.new(1999,8,21), carnet: "2020-002")
e3 = Estudiante.create!(nombre: "María Gómez", email: "maria@correo.com", fecha_nacimiento: Date.new(2001,1,2), carnet: "2021-101")

# Cursos
c1 = Curso.create!(nombre: "Programación I", descripcion: "Fundamentos de programación", codigo: "INF101", fecha_inicio: Date.today, fecha_fin: Date.today + 90)
c2 = Curso.create!(nombre: "Bases de Datos", descripcion: "Modelo relacional y SQL", codigo: "INF201", fecha_inicio: Date.today, fecha_fin: Date.today + 90)
c3 = Curso.create!(nombre: "Web Avanzada", descripcion: "Rails y frontend", codigo: "INF301", fecha_inicio: Date.today, fecha_fin: Date.today + 90)

# Inscripciones iniciales
Inscripcion.create!(estudiante: e1, curso: c1)
Inscripcion.create!(estudiante: e2, curso: c1)
Inscripcion.create!(estudiante: e2, curso: c2)
Inscripcion.create!(estudiante: e3, curso: c3)
