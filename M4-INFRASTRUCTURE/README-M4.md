# CloudWallet — M4 Infrastructure

Bagian M4 untuk infrastruktur CloudWallet (MONEXA).

## Struktur
- `docs/architecture.md`: diagram dan keputusan arsitektur.
- `infra/docker-compose.yml`: lima service dan dua network.
- `infra/nginx/nginx.conf`: reverse proxy ke frontend dan backend.
- `infra/.env.example`: template konfigurasi; salin menjadi `infra/.env`.
- `infra/scripts/gen-self-signed-cert.sh`: sertifikat demo HTTPS opsional.

## Menjalankan
Pastikan repository utama memiliki folder `frontend/` dan `backend/`, masing-masing dengan Dockerfile.
Dari root repository:

```bash
cp infra/.env.example infra/.env
# Edit infra/.env dan ganti seluruh nilai contoh/password.
docker compose -f infra/docker-compose.yml --env-file infra/.env up -d --build
docker compose -f infra/docker-compose.yml --env-file infra/.env ps
```

Buka `http://localhost` untuk frontend dan `http://localhost/api/` untuk backend.
Pemeriksaan proxy: `curl http://localhost/health`.

## Penyesuaian sebelum dijalankan
- Pastikan frontend benar-benar mendengarkan port 80; sesuaikan upstream di `infra/nginx/nginx.conf` jika berbeda.
- Pastikan backend mendengarkan port 8000; ubah upstream jika memakai port lain.
- Pastikan backend membaca nama environment variable dan hostname service yang digunakan di `infra/.env`.
- Jangan commit `infra/.env` atau private key/certificate hasil generate.
