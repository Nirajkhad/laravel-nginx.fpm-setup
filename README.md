<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

<p align="center">
<a href="https://github.com/laravel/framework/actions"><img src="https://github.com/laravel/framework/workflows/tests/badge.svg" alt="Build Status"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/dt/laravel/framework" alt="Total Downloads"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/v/laravel/framework" alt="Latest Stable Version"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/l/laravel/framework" alt="License"></a>
</p>

## Laravel FPM-Nginx Docker Setup

This is a Docker-based Laravel application using PHP 8.4 FPM with Nginx as the web server and MySQL 8.0 as the database.

### Architecture Overview

```
┌─────────────────────────────────────────┐
│           Docker Network                │
│                                         │
│  ┌──────────┐    ┌─────────────────┐    │
│  │   Nginx  │───▶│  PHP-FPM (app)  │    │
│  │  :8080   │    │    :9000        │    │
│  └──────────┘    └────────┬────────┘    │
│                           │             │
│                           ▼             │
│                    ┌─────────────┐      │
│                    │    MySQL    │      │
│                    │    :3306    │      │
│                    └─────────────┘      │
└─────────────────────────────────────────┘
```

### Services

| Service | Image                | Port | Description                   |
| ------- | -------------------- | ---- | ----------------------------- |
| `app`   | Custom (PHP 8.4-fpm) | 9000 | PHP-FPM application container |
| `nginx` | nginx:stable-alpine  | 8080 | Web server (reverse proxy)    |
| `db`    | mysql:8.0            | 3306 | MySQL database                |

### Prerequisites

- Docker Engine 20.10+
- Docker Compose v2+

### Quick Start

```bash
# 1. Copy environment file
cp .env.example .env

# 2. Build and start containers
./start.sh

# 3. Access the application
# Open http://localhost:8080
```

### Environment Configuration

Update your `.env` file with these database settings:

```env
DB_CONNECTION=mysql
DB_HOST=db
DB_PORT=3306
DB_DATABASE=laravel
DB_USERNAME=laravel
DB_PASSWORD=secret
```

### Key Files

| File                                           | Purpose                                    |
| ---------------------------------------------- | ------------------------------------------ |
| [`start.sh`](start.sh)                         | Entry point - builds and starts containers |
| [`docker-compose.yml`](docker-compose.yml)     | Service definitions                        |
| [`Dockerfile`](Dockerfile)                     | PHP-FPM container image                    |
| [`docker/nginx.conf`](docker/nginx.conf)       | Nginx configuration                        |
| [`docker/entrypoint.sh`](docker/entrypoint.sh) | Container startup tasks                    |

### Available Commands

```bash
# Start containers (builds if needed)
./start.sh

# Start in detached mode
docker compose up -d

# Stop containers
docker compose down

# View logs
docker compose logs -f

# Run artisan commands
docker compose exec app php artisan <command>

# Access container shell
docker compose exec app sh

# Rebuild containers
docker compose build
```

### What Happens on Startup

The [`entrypoint.sh`](docker/entrypoint.sh) script automatically:

1. Runs `composer install` with optimizations
2. Creates storage symlink if missing
3. Generates application key if not set
4. Clears Laravel caches
5. Runs database migrations
6. Starts PHP-FPM

### Default Credentials

| Service    | Username | Password |
| ---------- | -------- | -------- |
| MySQL Root | root     | secret   |
| MySQL User | laravel  | secret   |

### Project Structure

```
.
├── app/                    # Laravel application code
├── bootstrap/              # Laravel bootstrap files
├── config/                 # Configuration files
├── database/               # Migrations and seeders
├── docker/                 # Docker-specific files
│   ├── entrypoint.sh       # Container startup script
│   └── nginx.conf          # Nginx configuration
├── public/                 # Public web root
├── resources/              # Views, assets, lang
├── routes/                 # Route definitions
├── storage/                # Logs, caches, uploads
├── tests/                  # Test files
├── docker-compose.yml      # Docker services
├── Dockerfile              # PHP image definition
├── start.sh                # Startup script
└── composer.json           # PHP dependencies
```

### Installed PHP Extensions

| Extension     | Purpose                                                                          |
| ------------- | -------------------------------------------------------------------------------- |
| **pdo_mysql** | PDO driver for MySQL - allows PHP to communicate with MySQL databases            |
| **pdo_pgsql** | PDO driver for PostgreSQL - allows PHP to communicate with PostgreSQL databases  |
| **mbstring**  | Multibyte string support - handles multi-byte character encoding (UTF-8)         |
| **bcmath**    | BCMath arbitrary precision mathematics - for accurate decimal calculations       |
| **zip**       | ZIP archive support - enables creating and reading ZIP files                     |
| **intl**      | Internationalization functions - for locale-aware formatting and Unicode support |
| **gd**        | GD graphics library - image manipulation and creation                            |
| **exif**      | EXIF metadata reader - reads metadata from images (camera info, etc.)            |
| **redis**     | Redis client - for Redis cache and session storage                               |

### About Laravel

Laravel is a web application framework with expressive, elegant syntax. We believe development must be an enjoyable and creative experience to be truly fulfilling. Laravel takes the pain out of development by easing common tasks used in many web projects, such as:

- [Simple, fast routing engine](https://laravel.com/docs/routing)
- [Powerful dependency injection container](https://laravel.com/docs/container)
- Multiple back-ends for [session](https://laravel.com/docs/session) and [cache](https://laravel.com/docs/cache) storage
- Expressive, intuitive [database ORM](https://laravel.com/docs/eloquent)
- Database agnostic [schema migrations](https://laravel.com/docs/migrations)
- [Robust background job processing](https://laravel.com/docs/queues)
- [Real-time event broadcasting](https://laravel.com/docs/broadcasting)

## License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
