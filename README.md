# USDK — Digital Grocery & Kiranam Storefront

A full-stack web application for managing grocery/kiranam store inventory, customer orders, cart & checkout workflows, and daily revenue tracking, built as a college project with **Python (Django)** and **MySQL**.

> *Note: The internal Django project package retains the `canteen_management` scaffold name from initial prototyping.*

---

## Tech Stack

* **Backend:** Python, Django 4.1.7
* **Frontend:** HTML5, CSS3, JavaScript, Django Templates
* **Database:** MySQL (`mysql-connector-python`), SQLite (Django default auth/session store)

---

## Key Features

### Customer Portal
* **Authentication & Profile:** Customer registration, login, password recovery, and account editing.
* **Product Catalog & Cart:** Browse categorized store items, add/remove items in cart, and place orders.
* **Checkout & Feedback:** Simulated banking registration/checkout flow, order status tracking, and customer feedback submission.

### Admin Dashboard
* **Inventory & Catalog Management:** Add, edit, and delete store items with image uploads.
* **Order & Revenue Tracking:** View incoming orders, update order statuses, inspect daily revenue, and review customer feedback.

---

## Project Structure

```text
USDK/
├── canteen_management/   # Django project settings, root URLs, WSGI/ASGI (initial scaffold name)
├── adminapp/             # Core application views, URL routes, and models
├── templates/            # HTML templates for customer and admin views
├── static/               # CSS, JavaScript, and static assets
├── media/                # Uploaded store item images
├── usdk.sql              # MySQL database schema and demo seed data
└── manage.py             # Django CLI entry point
```

---

## Local Setup

1. **Create and activate a virtual environment:**
   ```bash
   python -m venv venv
   # Windows
   venv\Scripts\activate
   # macOS/Linux
   source venv/bin/activate
   ```

2. **Install dependencies:**
   ```bash
   pip install django==4.1.7 mysql-connector-python
   ```

3. **Set up MySQL:**
   * Ensure a local MySQL server is running, then import `usdk.sql` (creates the `usdk` database, tables, and demo accounts: admin `admin` / `admin123`, customer `customer1` / `password1`):
     ```bash
     mysql -u root -p < usdk.sql
     ```
   * Update the MySQL connection details in `adminapp/views.py` if your local username/password differs from `root` / empty password.

4. **Run the development server:**
   ```bash
   python manage.py runserver
   ```
   Open `http://127.0.0.1:8000/` in your browser.

---

## Engineering Notes (Retrospective)

> *This project was built during college as an early full-stack learning project. If refactored to modern production standards today, key improvements would include:*
> * Moving raw `mysql.connector` queries into Django ORM models with migrations and parameterized queries.
> * Externalizing `SECRET_KEY`, database credentials, and SMTP settings to environment variables.
> * Adding automated unit/integration tests and a `requirements.txt` / Docker setup.
