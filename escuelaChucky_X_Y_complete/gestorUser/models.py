from django.contrib.auth.models import AbstractUser
from django.db import models

class CustomUser(AbstractUser):
    is_admin_user = models.BooleanField(default=False)

    def __str__(self):
        return f"{self.username} - {self.first_name} {self.last_name}"
