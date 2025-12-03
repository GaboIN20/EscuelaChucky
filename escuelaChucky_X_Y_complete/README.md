# Escuela Chucky - Proyecto Django (versión completa)

## Qué incluye
- Proyecto Django con apps `gestorUser` y `gestorCursos`.
- Modelos, vistas, formularios, templates con Bootstrap y DataTables.
- Fixtures y script para poblar datos de prueba.
- README con instrucciones.

## Instrucciones rápidas
1. Crear entorno virtual:
   ```
   python -m venv venv
   source venv/bin/activate   # Windows: venv\Scripts\activate
   ```
2. Instalar dependencias:
   ```
   pip install Django==4.2 django-crispy-forms django-tables2
   ```
3. Migrar:
   ```
   python manage.py makemigrations
   python manage.py migrate
   ```
4. Crear superuser:
   ```
   python manage.py createsuperuser
   ```
5. (Opcional) Cargar fixtures:
   ```
   python manage.py loaddata fixtures/initial_data.json
   ```
6. (Opcional) Poblar usuarios y alumnos (ejecutar en shell):
   ```
   python manage.py shell < scripts/populate.py
   ```
7. Ejecutar:
   ```
   python manage.py runserver
   ```

Credenciales de prueba recomendadas (si usas el script):
- user1 / pass1234
- user2 / pass1234

Adjunta `db.sqlite3` si deseas entregar la base de datos ya poblada.
