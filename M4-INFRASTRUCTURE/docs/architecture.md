# CloudWallet - Arsitektur Cloud

Dokumen ini dibuat oleh **M4 (Cloud Infrastructure Engineer)**.

## Diagram

```mermaid
flowchart TD
    U[User / Internet] -->|HTTP/HTTPS| P[Nginx Reverse Proxy]
    P -->|/| F[Frontend]
    P -->|/api/| B[Backend API]
    B -->|SQL + COMMIT/ROLLBACK| D[(PostgreSQL)]
    B -->|simpan receipt| S[(MinIO Object Storage)]
    D -.->|backup - M6| K[(Backup Storage)]
    subgraph public-net
        P
        F
        B
    end
    subgraph private-net [private-net - internal]
        D
        S
    end
```

## Penjelasan

| Komponen | Fungsi | Container |
| --- | --- | --- |
| Reverse proxy | Satu-satunya pintu masuk. Mengarahkan `/` ke frontend dan `/api/` ke backend | `cloudwallet-proxy` |
| Frontend | Antarmuka pengguna | `cloudwallet-frontend` |
| Backend API | Logika wallet, autentikasi, transaksi | `cloudwallet-backend` |
| Database | PostgreSQL, service terpisah dari backend (R12) | `cloudwallet-database` |
| Object storage | Menyimpan digital receipt (MinIO) | `cloudwallet-object-storage` |

## Keputusan desain

- **Dua network.** `public-net` dijangkau reverse proxy. `private-net` bersifat `internal`, sehingga database dan object storage tidak bisa diakses langsung dari luar.
- **Hanya Nginx yang membuka port** ke host. Frontend, backend, database, dan storage tidak diekspos.
- **Secret lewat environment variable** (`infra/.env`, tidak masuk Git). Template ada di `infra/.env.example`.
- **Healthcheck** pada database dan storage supaya backend baru jalan saat keduanya siap.
- **Data persisten** lewat volume `db-data` dan `storage-data`.

## Pemetaan requirement

| Requirement | Pemenuhan |
| --- | --- |
| R12 Database service terpisah | `cloudwallet-database` |
| R13 Container terpisah | frontend, backend, database, object-storage |
| R14 Reverse proxy | Nginx (`infra/nginx/nginx.conf`) |

## Belum dicakup (dikerjakan anggota lain)

- Dockerfile frontend dan backend (M5, M1, M2)
- Container monitoring dan logging: Prometheus, Grafana, Loki (M8, Minggu 6)
- Backup dan restore (M6)
