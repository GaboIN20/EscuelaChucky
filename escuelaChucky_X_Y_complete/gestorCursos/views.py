from django.views.generic import TemplateView, ListView, CreateView, UpdateView, DeleteView
from django.urls import reverse_lazy
from django.contrib.auth.mixins import LoginRequiredMixin, UserPassesTestMixin
from .models import Curso, Alumno
from .forms import CursoForm, AlumnoForm

class IndexView(TemplateView):
    template_name = "gestorCursos/index.html"

class IsAdminMixin(UserPassesTestMixin):
    def test_func(self):
        return self.request.user.is_superuser or getattr(self.request.user, "is_admin_user", False)

class CursoListView(LoginRequiredMixin, IsAdminMixin, ListView):
    model = Curso
    template_name = "gestorCursos/curso_list.html"

class CursoCreateView(LoginRequiredMixin, IsAdminMixin, CreateView):
    model = Curso
    form_class = CursoForm
    success_url = reverse_lazy("curso_list")

class CursoUpdateView(LoginRequiredMixin, IsAdminMixin, UpdateView):
    model = Curso
    form_class = CursoForm
    success_url = reverse_lazy("curso_list")

class CursoDeleteView(LoginRequiredMixin, IsAdminMixin, DeleteView):
    model = Curso
    success_url = reverse_lazy("curso_list")

class AlumnoListView(LoginRequiredMixin, ListView):
    model = Alumno
    template_name = "gestorCursos/alumno_list.html"

    def get_queryset(self):
        qs = super().get_queryset().select_related("curso", "creador")
        if self.request.user.is_superuser:
            return qs
        return qs.filter(creador=self.request.user)

class AlumnoCreateView(LoginRequiredMixin, CreateView):
    model = Alumno
    form_class = AlumnoForm
    success_url = reverse_lazy("alumno_list")

    def form_valid(self, form):
        form.instance.creador = self.request.user
        return super().form_valid(form)

class AlumnoUpdateView(LoginRequiredMixin, UpdateView):
    model = Alumno
    form_class = AlumnoForm
    success_url = reverse_lazy("alumno_list")

    def dispatch(self, request, *args, **kwargs):
        obj = self.get_object()
        if not request.user.is_superuser and obj.creador != request.user:
            return self.handle_no_permission()
        return super().dispatch(request, *args, **kwargs)

class AlumnoDeleteView(LoginRequiredMixin, DeleteView):
    model = Alumno
    success_url = reverse_lazy("alumno_list")

    def dispatch(self, request, *args, **kwargs):
        if not request.user.is_superuser:
            return self.handle_no_permission()
        return super().dispatch(request, *args, **kwargs)
