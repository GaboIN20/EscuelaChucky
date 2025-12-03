# Script to populate users and alumnos (run inside Django shell or adapt)
# Example: python manage.py shell < scripts/populate.py
from gestorUser.models import CustomUser
from gestorCursos.models import Curso, Alumno
# Create two normal users (only if they don't exist)
u1, created = CustomUser.objects.get_or_create(username="user1", defaults={"email":"u1@example.com", "first_name":"User","last_name":"One"})
if created:
    u1.set_password("pass1234"); u1.save()
u2, created = CustomUser.objects.get_or_create(username="user2", defaults={"email":"u2@example.com", "first_name":"User","last_name":"Two"})
if created:
    u2.set_password("pass1234"); u2.save()

# Ensure there are courses
if Curso.objects.count() == 0:
    Curso.objects.create(nombre="Matemáticas", descripcion="Curso de matemática", codigo="MAT101")
    Curso.objects.create(nombre="Historia", descripcion="Curso de historia", codigo="HIS101")

cursos = list(Curso.objects.all())
# Create 5 alumnos per user
for i in range(1,6):
    Alumno.objects.get_or_create(creador=u1, curso=cursos[0], nombre=f"AlumnoU1_{i}", apellidos="Apellido", fecha_nacimiento="2010-01-01")
for i in range(1,6):
    Alumno.objects.get_or_create(creador=u2, curso=cursos[-1], nombre=f"AlumnoU2_{i}", apellidos="Apellido", fecha_nacimiento="2009-02-02")

print("Populate finished.")
