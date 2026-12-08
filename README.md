# Магазин «Тропа»

Учебное Django-приложение для магазина туристического снаряжения. Модели и данные товаров, исполнений и заказов хранятся в SQLite (`Variant1.db`).

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python manage.py migrate
python manage.py runserver
```