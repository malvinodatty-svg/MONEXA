# Panduan Integrasi M4 ke Repository Kelompok

## 1. Tujuan
Arsip ini sudah diratakan: isi folder `docs/` dan `infra/` berada langsung di root repository. Jangan menaruhnya sebagai `cloudwallet-infra/infra/`, karena path build Compose mengasumsikan `frontend/` dan `backend/` berada sejajar dengan folder `infra/`.

## 2. Masukkan file
1. Extract ZIP ini.
2. Salin/merge folder `docs/` dan `infra/` ke root repository kelompok.
3. Salin `README-M4.md` ke repository (boleh dipertahankan sebagai dokumentasi M4 terpisah).
4. Jangan menimpa README utama atau `.gitignore` kelompok.
5. Tambahkan aturan berikut ke `.gitignore` kelompok:

```gitignore
.env
infra/.env
infra/nginx/certs/*
!infra/nginx/certs/.gitkeep
*.log
backups/
```

Jika `.gitignore` kelompok sudah punya aturan yang setara, jangan gandakan.

## 3. Branch dan commit
Jalankan dari Git Bash pada root repository kelompok:

```bash
git status
git checkout -b feature/m4-infrastructure
git add docs/architecture.md infra/ README-M4.md
git add .gitignore
git status
git commit -m "feat(infra): add M4 infrastructure, reverse proxy, and architecture docs"
git push -u origin feature/m4-infrastructure
```

Jika branch sudah ada, gunakan `git checkout feature/m4-infrastructure` dan jangan membuat branch baru.

## 4. Pull Request
Di GitHub, buka repository kelompok, pilih Compare & pull request untuk branch `feature/m4-infrastructure`, lalu buat PR menuju branch utama yang disepakati kelompok. Jelaskan bahwa PR menambahkan konfigurasi infrastruktur M4.

## 5. Validasi setelah digabung
Sebelum menjalankan Compose, pastikan folder `frontend/` dan `backend/` beserta Dockerfile-nya sudah tersedia. Isi `infra/.env` dari template dan ganti semua password/secret contoh. Kemudian jalankan:

```bash
docker compose -f infra/docker-compose.yml --env-file infra/.env config
docker compose -f infra/docker-compose.yml --env-file infra/.env up -d --build
docker compose -f infra/docker-compose.yml --env-file infra/.env ps
```

Ambil screenshot hasil `ps` dan `http://localhost/health` sebagai bukti. Jika service gagal, periksa log dengan:

```bash
docker compose -f infra/docker-compose.yml --env-file infra/.env logs
```

## Catatan batas pengerjaan
Arsip ini berisi konfigurasi M4. Keberhasilan menjalankan seluruh stack belum dapat dijamin hanya dari arsip ini karena Dockerfile dan source frontend/backend milik anggota lain tidak disertakan. Sesuaikan port upstream Nginx dengan port aplikasi sebenarnya.
