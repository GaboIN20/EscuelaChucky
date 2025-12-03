from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path("admin/", admin.site.urls),
    path("", include("gestorCursos.urls")),
    path("users/", include("gestorUser.urls")),
]
