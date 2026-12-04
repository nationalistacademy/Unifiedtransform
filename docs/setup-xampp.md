# XAMPP local setup — AIOU Coaching Management System

This guide runs the existing Laravel application locally on your own computer. It does not require Hostinger or a paid hosting plan.

## Requirements

- Windows with XAMPP (Apache, MySQL and PHP).
- Composer.
- Git.
- Node.js/npm only if you need to rebuild the existing frontend assets.

Use a PHP version supported by this repository's locked Composer dependencies. The application is Laravel 8; if Composer reports a PHP/platform conflict, use a compatible PHP build rather than bypassing platform checks.

## 1. Start local services

1. Install XAMPP.
2. Open the XAMPP Control Panel.
3. Start **Apache** and **MySQL**.
4. Open a terminal and verify PHP is available:
   ```bash
   php -v
   composer --version
   ```
   If `php` is not found, add the XAMPP `php` folder to your Windows PATH or run commands from the XAMPP Shell.

## 2. Get the project

Open a terminal in `C:\\xampp\\htdocs`:

```bash
git clone https://github.com/nationalistacademy/Unifiedtransform.git aiou-coaching-management
cd aiou-coaching-management
git checkout feat/aiou-coaching-xampp-phase1
```

## 3. Create an empty local database

1. Open `http://localhost/phpmyadmin`.
2. Choose **New**.
3. Create a database named `aiou_coaching` using `utf8mb4_unicode_ci`.
4. Keep this database local. Do not import learner records into a shared or public database.

## 4. Configure Laravel

Copy the example environment file:

```bash
copy .env.example .env
```

Set these local values in `.env`:

```dotenv
APP_NAME="AIOU Coaching Management System"
APP_ENV=local
APP_DEBUG=true
APP_URL=http://127.0.0.1:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=aiou_coaching
DB_USERNAME=root
DB_PASSWORD=
```

If you have set a MySQL root password in XAMPP, enter it in `DB_PASSWORD`. Never commit your real `.env` file.

Then install PHP dependencies and generate the local application key:

```bash
composer install
php artisan key:generate
```

## 5. Create the database tables

Only run migrations against the new, empty local database:

```bash
php artisan migrate
```

Do **not** run `migrate:fresh`, `db:wipe`, or any destructive command against a database containing records. Do not use sample/default credentials on a public server. Before running seeders, inspect the seeder contents and change any default credentials.

## 6. Run the application

```bash
php artisan serve --host=127.0.0.1 --port=8000
```

Open `http://127.0.0.1:8000`. Keep the terminal open while using the application. This local address is not publicly accessible by default.

## 7. Troubleshooting

- **Composer dependency error:** check `php -v` and the package's supported PHP version. Do not use `--ignore-platform-reqs` as a shortcut.
- **Database connection refused:** confirm MySQL is running and that `DB_HOST`, `DB_PORT`, and credentials match XAMPP.
- **Missing application key:** run `php artisan key:generate`.
- **Stale configuration:** run `php artisan config:clear`.
- **Storage permission issue:** ensure the `storage` and `bootstrap/cache` folders are writable by your Windows user.
- **Blank/error page:** check `storage/logs/laravel.log`.

## Important boundaries

- XAMPP is a local development setup, not a public production host.
- No paid hosting, domain, email provider, or paid API is needed for this local setup.
- Do not add real learner data until access controls, backups, and privacy practices have been reviewed.
- Internal legacy database identifiers and route names are intentionally retained for compatibility; only visible labels are being rebranded in this phase.
