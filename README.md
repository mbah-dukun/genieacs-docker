# GenieACS Docker

Deploy [GenieACS](https://github.com/genieacs/genieacs) menggunakan Docker dan Docker Compose dengan konfigurasi yang mudah, ringan, dan siap produksi.

Deploy [GenieACS](https://github.com/genieacs/genieacs) using Docker and Docker Compose with an easy, lightweight, and production-ready configuration.

---

# 🇮🇩 Bahasa Indonesia

## Tentang

Repository ini menyediakan environment Docker untuk menjalankan:

- GenieACS CWMP
- GenieACS NBI
- GenieACS FS
- GenieACS UI
- MongoDB
- Redis

Cocok digunakan untuk:

- ISP / WISP
- Monitoring perangkat TR-069
- Auto provisioning ONT/Router
- Lab testing
- Development environment

---

## Fitur

- Docker Compose siap pakai
- Konfigurasi sederhana
- Support deployment cepat
- Isolasi service dengan container
- Mudah di-backup dan dipindahkan
- Support custom provisioning script
- Support reverse proxy (Nginx / Traefik)
- Production ready

---

## Arsitektur

```text
+-------------------+
|     GenieACS UI   |
+-------------------+
          |
+-------------------+
|    GenieACS NBI   |
+-------------------+
          |
+-------------------+
|   GenieACS CWMP   |
+-------------------+
          |
+-------------------+
|    GenieACS FS    |
+-------------------+
          |
+-------------------+
| MongoDB + Redis   |
+-------------------+
```

---

## Persyaratan

Sebelum memulai, pastikan server sudah memiliki:

- Docker Engine
- Docker Compose
- RAM minimal 2GB
- Linux Ubuntu / Debian / Rocky Linux (disarankan)

---

## Instalasi

### 1. Clone Repository

```bash
git clone https://github.com/mbah-dukun/genieacs-docker.git
cd genieacs-docker
```

---

### 2. Jalankan Container

```bash
docker compose up -d
```

---

### 3. Periksa Status

```bash
docker compose ps
```

---

## Port Default

| Service | Port |
|----------|------|
| CWMP     | 7547 |
| NBI      | 7557 |
| FS       | 7567 |
| UI       | 3000 |

---

## Akses Web UI

Buka browser:

```text
http://IP-SERVER:3000
```

Contoh:

```text
http://192.168.1.10:3000
```

---

## Konfigurasi ACS URL

Gunakan URL ACS berikut pada perangkat ONT/router:

```text
http://IP-SERVER:7547
```

Contoh:

```text
http://10.1.1.2:7547
```

---

## Menjalankan Service

### Start

```bash
docker compose up -d
```

### Stop

```bash
docker compose down
```

### Restart

```bash
docker compose restart
```

### Logs

```bash
docker compose logs -f
```

---

## Backup MongoDB

```bash
docker exec -it mongo mongodump --archive=/backup/genieacs.archive
```

---

## Restore MongoDB

```bash
docker exec -it mongo mongorestore --archive=/backup/genieacs.archive
```

---

## Struktur Repository

```text
.
├── docker-compose.yml
├── Dockerfile
├── provisioning/
├── config/
├── scripts/
└── README.md
```

---

## Reverse Proxy (Opsional)

Repository ini dapat digunakan bersama:

- Nginx
- Traefik
- HAProxy

Untuk:

- HTTPS
- SSL termination
- Domain access
- Authentication
- Rate limiting

---

## Keamanan

Disarankan untuk production:

- Gunakan HTTPS
- Ganti password default
- Gunakan firewall
- Batasi akses port management
- Gunakan reverse proxy
- Backup database secara rutin

---

## Troubleshooting

### Container tidak berjalan

Periksa logs:

```bash
docker compose logs
```

---

### Port sudah digunakan

Periksa port:

```bash
ss -tulpn
```

---

### MongoDB gagal start

Periksa volume dan permission Docker.

---

## Kontribusi

Pull request dan issue sangat diterima.

Silakan fork repository ini dan buat improvement sesuai kebutuhan.

---

## Lisensi

Project ini mengikuti lisensi yang digunakan oleh repository utama.

---

# 🇺🇸 English

## About

This repository provides a Docker environment for running:

- GenieACS CWMP
- GenieACS NBI
- GenieACS FS
- GenieACS UI
- MongoDB
- Redis

Suitable for:

- ISP / WISP deployments
- TR-069 device management
- ONT/router auto provisioning
- Lab environments
- Development setups

---

## Features

- Ready-to-use Docker Compose
- Simple configuration
- Fast deployment
- Containerized service isolation
- Easy backup and migration
- Custom provisioning support
- Reverse proxy support
- Production-ready deployment

---

## Architecture

```text
+-------------------+
|     GenieACS UI   |
+-------------------+
          |
+-------------------+
|    GenieACS NBI   |
+-------------------+
          |
+-------------------+
|   GenieACS CWMP   |
+-------------------+
          |
+-------------------+
|    GenieACS FS    |
+-------------------+
          |
+-------------------+
| MongoDB + Redis   |
+-------------------+
```

---

## Requirements

Before starting, ensure your server has:

- Docker Engine
- Docker Compose
- Minimum 2GB RAM
- Linux Ubuntu / Debian / Rocky Linux (recommended)

---

## Installation

### 1. Clone Repository

```bash
git clone https://github.com/mbah-dukun/genieacs-docker.git
cd genieacs-docker
```

---

### 2. Start Containers

```bash
docker compose up -d
```

---

### 3. Verify Services

```bash
docker compose ps
```

---

## Default Ports

| Service | Port |
|----------|------|
| CWMP     | 7547 |
| NBI      | 7557 |
| FS       | 7567 |
| UI       | 3000 |

---

## Access Web UI

Open browser:

```text
http://SERVER-IP:3000
```

Example:

```text
http://192.168.1.10:3000
```

---

## ACS URL Configuration

Use the following ACS URL on ONT/router devices:

```text
http://SERVER-IP:7547
```

Example:

```text
http://10.1.1.2:7547
```

---

## Service Management

### Start

```bash
docker compose up -d
```

### Stop

```bash
docker compose down
```

### Restart

```bash
docker compose restart
```

### Logs

```bash
docker compose logs -f
```

---

## MongoDB Backup

```bash
docker exec -it mongo mongodump --archive=/backup/genieacs.archive
```

---

## MongoDB Restore

```bash
docker exec -it mongo mongorestore --archive=/backup/genieacs.archive
```

---

## Repository Structure

```text
.
├── docker-compose.yml
├── Dockerfile
├── provisioning/
├── config/
├── scripts/
└── README.md
```

---

## Reverse Proxy (Optional)

Compatible with:

- Nginx
- Traefik
- HAProxy

For:

- HTTPS
- SSL termination
- Domain access
- Authentication
- Rate limiting

---

## Security Recommendations

For production deployments:

- Use HTTPS
- Change default passwords
- Enable firewall protection
- Restrict management ports
- Use reverse proxy
- Backup database regularly

---

## Troubleshooting

### Container not starting

Check logs:

```bash
docker compose logs
```

---

### Port already in use

Check ports:

```bash
ss -tulpn
```

---

### MongoDB failed to start

Check Docker volumes and permissions.

---

## Contribution

Pull requests and issues are welcome.

Feel free to fork and improve this repository.

---

## License

This project follows the license used by the upstream repository.
