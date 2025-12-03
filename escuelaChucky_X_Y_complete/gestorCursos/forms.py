from django import forms
from .models import Curso, Alumno

class CursoForm(forms.ModelForm):
    class Meta:
        model = Curso
        fields = ["nombre", "descripcion", "codigo"]

class AlumnoForm(forms.ModelForm):
    fecha_nacimiento = forms.DateField(widget=forms.DateInput(attrs={"type":"date"}))
    class Meta:
        model = Alumno
        fields = ["curso", "nombre", "apellidos", "fecha_nacimiento"]
