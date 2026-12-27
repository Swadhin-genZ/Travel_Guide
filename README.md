

https://github.com/user-attachments/assets/cf121d89-755c-4202-a469-ea43e6d99211

# Travel Guide

A full-stack travel web application built with plain PHP (MVC), MySQL and JavaScript. Scouts submit destinations, admins review them, and verified travellers browse, search, compare costs, comment and save places to a wishlist.


https://github.com/user-attachments/assets/858d8d95-2a9b-4ce6-961b-c4069690afd7



![Browse page](docs/screenshots/browse.jpg)

## Features

| Role | What they can do |
| --- | --- |
| **Scout** | Submit a destination with a photo, edit or delete it while it is pending, request changes to a published post |
| **Admin** | Verify users, approve or reject submissions, edit posts, moderate comments, see totals on a dashboard |
| **Traveller** | Live search, filter by country, genre and cost, estimate trip cost, comment, keep a wishlist |

**Security:** bcrypt password hashing, prepared statements for every query with user input, escaped output, role checks on every page and API endpoint, file-type checks on uploads, and hashed "Remember me" tokens.

## Screenshots

| Scout submits a place | Admin reviews it |
| --- | --- |
| ![Scout form](docs/screenshots/scout-form.jpg) | ![Admin dashboard](docs/screenshots/admin-dashboard.jpg) |
| **Destination page** | **Cost estimate and comments** |
| ![Destination](docs/screenshots/destination.jpg) | ![Cost and comments](docs/screenshots/cost-comments.jpg) |

## Tech stack

PHP 8 (MVC with a front controller) · MySQL / MariaDB with `mysqli` · HTML and CSS · vanilla JavaScript with AJAX and JSON

## Run it on your computer

You need PHP 8 and MySQL. [XAMPP](https://www.apachefriends.org/) gives you both.

1. Clone into XAMPP's `htdocs` folder. The folder name must be `travel_guide`:

   ```bash
   git clone https://github.com/Swadhin-genZ/Travel_Guide.git travel_guide
   ```

2. Start Apache and MySQL in XAMPP.
3. In phpMyAdmin, import `database/schema.sql`, then `database/sample_data.sql`.
4. Open <http://localhost/travel_guide/>.

If your MySQL user or password is different, change it in `config/db.php`.

### Demo accounts

All of them use the password `Demo@1234`. They are for local testing only.

| Role | Email |
| --- | --- |
| Admin | admin@example.com |
| Scout | scout@example.com |
| Traveller | user@example.com |
| Traveller waiting for approval | visitor@example.com |

## Project structure

```
index.php        front controller: reads ?action= and calls a controller
controllers/     request handling and validation
models/          database queries
views/           pages
api/             JSON endpoints called with XMLHttpRequest
public/          CSS, JavaScript, uploaded images
database/        schema and sample data
```

Six tables: `users`, `posts`, `post_requests`, `comments`, `wishlist`, `cost_estimates`.

## Team

Group project for Web Technologies (CSE 4101), Spring 2025-2026, American International University-Bangladesh.

| Member | Module |
| --- | --- |
| Umma Umara Nasiba | Sign-up, login, profile, home page, wishlist |
| **Md. Rashedul Islam Shadhin** | Scout module: post requests, image upload, change requests. Also the traveller module: browse, search, filters, comments, cost estimate |
| Md. Rokibul Hasan Sourav | Admin dashboard: users, posts and comments |

The pictures in the sample data are illustrations made for the demo.
