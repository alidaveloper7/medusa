# 🧱 Medusa Store – Local Development Setup

This repository contains a **Dockerized Medusa v2 backend** pre-configured with PostgreSQL and Redis for local development.  
It includes a ready-to-use `.env` template, automatic migrations, and optional seed data.

---

## 🚀 Quick Start (Docker)

### **1. Clone the project**
```bash
git clone https://github.com/alidaveloper7/medusa
cd medusa-store
```

---

### **2. Create the `.env` file**

Copy the environment template and adjust values if needed:
```bash
cp .env.template .env
```

Default `.env` excerpt:
```env
NODE_ENV=development
MEDUSA_PORT=9000

POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
DB_NAME=medusa-store
POSTGRES_PORT=5432
DB_SSL=false
DB_SSLMODE=disable

REDIS_PORT=6379
REDIS_URL=redis://medusa_redis:6379

JWT_SECRET=supersecret
COOKIE_SECRET=supersecret
```

---

### **3. Build and start the stack**

```bash
sudo docker compose up --build
```

This will:
- Pull `postgres:17` and `redis:7` images
- Build the `medusa` container (from `Dockerfile`)
- Run migrations and seed data automatically
- Start the server at [http://localhost:9000](http://localhost:9000)

---

### **4. Verify it’s running**

Open your browser:
```
http://localhost:9000/app
```

If you see the Medusa Admin screen, your backend is up 🎉

---

## 🧑‍💻 Common Commands

You can use these inside the container:

### **Open the container shell**
```bash
sudo docker exec -it medusa bash
```

### **Run Medusa CLI via Yarn**
> ⚠️ Do not use global commands — always use the local binary.

```bash
yarn medusa --help
```

### **Create an admin user**
```bash
yarn medusa user -e admin@example.com -p supersecret
```

---

## 🧰 Local Development Notes

- **Auto Migrations:**  
  On startup, Medusa automatically runs all pending migrations and seed scripts.  
  To disable this behavior (e.g., in production), add:
  ```bash
  MEDUSA_AUTO_MIGRATE=false
  ```

- **Auto Seeding:**  
  The `/src/scripts/seed.ts` script runs once at first launch to populate sample data (store, regions, products, etc.).

- **Hot Reload:**  
  The project is mounted with:
  ```yaml
  volumes:
    - .:/server
    - /server/node_modules
  ```
  so changes in your source files reflect immediately.

---

## 🧩 Useful Docker Commands

| Task | Command |
|------|----------|
| Stop and remove everything | `sudo docker compose down -v --remove-orphans` |
| Rebuild the stack | `sudo docker compose up --build` |
| View logs | `sudo docker compose logs -f medusa` |
| Restart a single service | `sudo docker compose restart medusa` |

---

## 🛠️ Project Structure

```
medusa-store/
│
├── Dockerfile                # Node 22 base image (bash available)
├── docker-compose.yml        # PostgreSQL, Redis, Medusa services
├── medusa-config.ts          # Project configuration (CORS, DB, etc.)
├── start.sh                  # Entry script
├── src/                      # Source code
│   └── scripts/seed.ts       # Optional seeding script
├── package.json
└── .env
```

---

## 🧠 Developer Tips

- Inside Docker: use `yarn medusa` instead of `medusa`
- DB URL: `postgres://postgres:postgres@medusa_postgres:5432/medusa-store`
- Redis URL: `redis://medusa_redis:6379`
- Default port: `9000`
- Health check: `http://localhost:9000/health`

---

## 📚 Documentation

- [Medusa Docs](https://docs.medusajs.com)
- [Module Reference](https://docs.medusajs.com/learn/fundamentals/modules)
- [Medusa GitHub](https://github.com/medusajs/medusa)

---

## 👥 Contributing

Pull requests and issues are welcome.  
Please follow standard [Medusa contributing guidelines](https://github.com/medusajs/medusa/blob/master/CONTRIBUTING.md).

---

## 🧾 License

MIT © 2025 Ali Safari