# CineBook – Movie Booking + Registration Websites

This package contains **two separate PHP/MySQL websites**:

1. `Website-1-CineBook/` – movie listing, booking, seat selection, customer registration, confirmation and admin dashboard.
2. `Website-2-Registration/` – standalone online registration form and admin list.

Both folders use the same database schema (`database/cinebook.sql`) and can be deployed as separate folders/subdomains. They are intentionally independent; each has its own `config.php`.

## Requirements
- PHP 8.1+ with PDO MySQL enabled
- MySQL 5.7+ / MariaDB
- Apache hosting (XAMPP is suitable for local development)
- Internet connection for Google Fonts and jQuery CDN (local fallback styling still works without Google Fonts)

## Run locally with XAMPP
1. Install and open XAMPP. Start **Apache** and **MySQL**.
2. Copy `Website-1-CineBook` and `Website-2-Registration` into `C:\xampp\htdocs\`.
3. Open `http://localhost/phpmyadmin`.
4. Create a database named `cinebook`.
5. Import `database/cinebook.sql` from either website folder. Import it only once.
6. Open each folder's `config.php` and set:
   - DB_HOST = `localhost`
   - DB_NAME = `cinebook`
   - DB_USER = `root`
   - DB_PASS = empty string (default XAMPP)
7. Visit:
   - `http://localhost/Website-1-CineBook/`
   - `http://localhost/Website-2-Registration/`

## Create the first admin account
Open the setup page in the website you want to administer:
- `http://localhost/Website-1-CineBook/admin/create_admin.php`
- `http://localhost/Website-2-Registration/admin/create_admin.php`

Create your own username and a strong password. If both folders use the same database, the admin account is shared, so create it only once. If they use separate databases, create one admin in each. Then **delete `admin/create_admin.php` from the server**. Sign in at `/admin/login.php`.

## Cloud deployment (PHP + MySQL hosting)
Netlify and GitHub Pages do not execute PHP. Use a hosting provider that offers PHP and MySQL, such as a cPanel-based PHP hosting plan.

1. Create a PHP hosting account and a MySQL database/user in its hosting control panel.
2. Import `database/cinebook.sql` into that database using phpMyAdmin.
3. Upload the contents of `Website-1-CineBook` to a folder such as `public_html/cinebook/`.
4. Upload the contents of `Website-2-Registration` separately to `public_html/registration/` (or a second subdomain).
5. In **both** `config.php` files, enter the database host, database name, username and password supplied by the host.
6. Open `/admin/create_admin.php` for each deployed website, create admin credentials, then delete each `create_admin.php` file.
7. Test registration, booking and admin access using the public HTTPS URLs.

If both folders use the same database, import the SQL file once and create the admin account once. If your host provides separate databases for separate sites, import the SQL file into each database and create an admin account in each. For a real public deployment, enable HTTPS, use a strong unique admin password, and never leave the admin-creation page on the server.

## Important project notes
- Ticket checkout is a **demo booking flow**. It records bookings; it does not collect payment or connect to a payment gateway.
- Seat availability is checked again on the server when saving a booking. A database unique key prevents two bookings from claiming the same seat for the same show.
- The admin dashboard is protected by a PHP session login.
- For a real commercial service, add a payment gateway, email/SMS notifications, rate limiting, backups, privacy policy and stronger operational monitoring.
