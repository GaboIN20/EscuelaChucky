#!/usr/bin/env python
import os
import sys

def main():
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'escuelaChucky_X_Y.settings')
    try:
        from django.core.management import execute_from_command_line
    except Exception:
        # placeholder for environment where Django isn't installed
        print('Django not installed in this environment. Use this manage.py in your local env.')
        return
    execute_from_command_line(sys.argv)

if __name__ == '__main__':
    main()
