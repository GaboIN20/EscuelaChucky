import os
from django.core.wsgi import get_wsgi_application
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "escuelaChucky_X_Y.settings")
application = get_wsgi_application()
