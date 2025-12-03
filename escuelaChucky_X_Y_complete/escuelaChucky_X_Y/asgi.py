import os
from django.core.asgi import get_asgi_application
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "escuelaChucky_X_Y.settings")
application = get_asgi_application()
