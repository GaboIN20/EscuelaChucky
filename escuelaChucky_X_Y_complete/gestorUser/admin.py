from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from .models import CustomUser

@admin.register(CustomUser)
class CustomUserAdmin(UserAdmin):
    model = CustomUser
    fieldsets = UserAdmin.fieldsets + (
        ("Extra", {"fields": ("is_admin_user",)}),
    )
    list_display = ("username", "email", "first_name", "last_name", "is_staff", "is_superuser", "is_admin_user")
