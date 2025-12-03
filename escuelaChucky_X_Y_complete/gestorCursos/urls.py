from django.urls import path
from . import views

urlpatterns = [
    path("", views.IndexView.as_view(), name="index"),
    path("cursos/", views.CursoListView.as_view(), name="curso_list"),
    path("cursos/add/", views.CursoCreateView.as_view(), name="curso_create"),
    path("cursos/<int:pk>/edit/", views.CursoUpdateView.as_view(), name="curso_update"),
    path("cursos/<int:pk>/delete/", views.CursoDeleteView.as_view(), name="curso_delete"),
    path("alumnos/", views.AlumnoListView.as_view(), name="alumno_list"),
    path("alumnos/add/", views.AlumnoCreateView.as_view(), name="alumno_create"),
    path("alumnos/<int:pk>/edit/", views.AlumnoUpdateView.as_view(), name="alumno_update"),
    path("alumnos/<int:pk>/delete/", views.AlumnoDeleteView.as_view(), name="alumno_delete"),
]
