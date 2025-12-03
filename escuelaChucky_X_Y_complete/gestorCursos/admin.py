from django.contrib import admin
from .models import Curso, Alumno

@admin.register(Curso)
class CursoAdmin(admin.ModelAdmin):
    list_display = ("nombre", "codigo")
    search_fields = ("nombre", "codigo")

@admin.register(Alumno)
class AlumnoAdmin(admin.ModelAdmin):
    list_display = ("nombre", "apellidos", "curso", "creador", "fecha_nacimiento")
    list_filter = ("curso",)
    search_fields = ("nombre", "apellidos")
