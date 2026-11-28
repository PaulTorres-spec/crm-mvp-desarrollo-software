# Manual de instalación y despliegue — CRM Amazonas v1.0

**Destinatario:** Jefatura de Sistemas de Textil El Amazonas y desarrolladores
**Versión:** 1.0.0 · **Fecha:** noviembre de 2026

Este manual tiene dos partes: la **instalación local** (para desarrollo, pruebas de aceptación y demostraciones) y el **despliegue en producción** en DigitalOcean, el proveedor elegido en la evaluación de adquisiciones del proyecto.

---

## Parte A. Instalación local (Windows)

### A.1 Requisitos

| Software | Versión | Para qué |
|---|---|---|
| Java (JDK) | 21 | Ejecutar el backend |
| Node.js | 20 o superior | Ejecutar y compilar el frontend |
| PostgreSQL | 16 | Base de datos |
| Git | 2.4x | Descargar el repositorio |

### A.2 Descargar el código

```powershell
git clone https://github.com/PaulTorres-spec/crm-mvp-desarrollo-software.git crm-mvp
cd crm-mvp
git switch --detach v1.0.0   # opcional: usar exactamente la versión entregada
```

### A.3 Crear la base de datos

Una sola vez, desde `psql` con el usuario `postgres`:

```sql
CREATE USER crm WITH PASSWORD 'tu-clave';
CREATE DATABASE crm_db OWNER crm;
```

No hace falta crear tablas: Flyway aplica las migraciones `V10` a `V32` al arrancar el backend.

> En Windows, `psql` suele no estar en el PATH. Usa la ruta completa: `& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -U postgres`.

### A.4 Configurar el backend

1. En `backend`, copia `.env.example` como `.env`.
2. Completa `DB_PASSWORD` con la clave del usuario `crm`.
3. Genera una clave propia para `JWT_SECRET`:

```powershell
[Convert]::ToBase64String([System.Security.Cryptography.RandomNumberGenerator]::GetBytes(32))
```

| Variable | Ejemplo | Descripción |
|---|---|---|
| `DB_URL` | `jdbc:postgresql://localhost:5432/crm_db` | Conexión JDBC a la base |
| `DB_USER` | `crm` | Usuario de la base |
| `DB_PASSWORD` | — | Clave del usuario de la base |
| `JWT_SECRET` | — | Base64 de 32 bytes aleatorios para firmar los tokens |

> `.env` contiene secretos: **nunca** se sube al repositorio.

### A.5 Arrancar

```powershell
# Terminal 1: backend (http://localhost:8080)
cd backend
.\mvnw.cmd spring-boot:run
```

```powershell
# Terminal 2: frontend (http://localhost:5173)
cd frontend
npm install      # solo la primera vez
npm run dev
```

Abre **http://localhost:5173** e ingresa con `mquispe@amazonas.com.pe` y `Clave2026!`.

Comprobación rápida: `http://localhost:8080/api/health` debe responder `{"status":"UP"}`.

### A.6 Datos de demostración (opcional)

Para demostraciones y pruebas de aceptación con datos realistas, carga `scripts/datos-demo.sql` **después** de arrancar el backend al menos una vez:

```powershell
& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -U crm -d crm_db -f scripts\datos-demo.sql
```

Agrega 18 clientes y unas 80 ventas de mayo a noviembre de 2026. Todos los clientes de demostración tienen la palabra «Demo» en la dirección, para identificarlos.

### A.7 Ejecutar las pruebas

```powershell
cd backend
.\mvnw.cmd test          # 58 pruebas automatizadas (usa la base configurada en .env)

cd ..\frontend
npm run lint
npm run build
```

### A.8 Problemas frecuentes

| Síntoma | Causa | Solución |
|---|---|---|
| `ECONNREFUSED` en la terminal del frontend | El backend no está corriendo | Arranca el backend en otra terminal |
| El backend no arranca: *password authentication failed* | `DB_PASSWORD` incorrecta | Revisa `backend/.env` |
| *Validate failed: Migration checksum mismatch* | Se editó una migración ya aplicada | Nunca edites migraciones aplicadas; crea una nueva |
| Una migración quedó vacía (checksum 0) | Se creó el archivo con el backend encendido (DevTools reinició) | Detén el backend antes de crear migraciones; borra la fila de `flyway_schema_history` y reinicia |
| 401 en todas las peticiones | Token vencido o `JWT_SECRET` cambiado | Cierra sesión y vuelve a ingresar |

---

## Parte B. Despliegue en producción (DigitalOcean)

Arquitectura elegida en la evaluación de proveedores: **Droplet de 2 GB** (USD 12/mes) para Nginx, el frontend y el backend, y **PostgreSQL administrado** (USD 15/mes) con respaldo diario. Total: **USD 27 al mes**.

```
Usuario ──HTTPS──▶ Nginx (Droplet)
                    ├── /        → /var/www/crm (frontend compilado)
                    └── /api/    → http://127.0.0.1:8080 (backend, servicio systemd)
                                     └──▶ PostgreSQL administrado (respaldo diario)
```

### B.1 Preparar la infraestructura

1. Crear un **Droplet** Ubuntu 24.04 LTS de 2 GB en la región más cercana.
2. Crear un clúster **PostgreSQL 16 administrado**, una base `crm_db` y un usuario `crm`. En *Trusted sources*, permitir solo el Droplet.
3. Apuntar el dominio (por ejemplo `crm.amazonas.com.pe`) a la IP del Droplet con un registro A.

### B.2 Instalar el software en el Droplet

```bash
sudo apt update && sudo apt install -y openjdk-21-jre-headless nginx certbot python3-certbot-nginx
sudo useradd --system --home /opt/crm --shell /usr/sbin/nologin crm
sudo mkdir -p /opt/crm /var/www/crm && sudo chown crm:crm /opt/crm
```

### B.3 Compilar y copiar

En una máquina con el repositorio en `v1.0.0`:

```bash
cd backend && ./mvnw -DskipTests package          # genera target/crm-backend-1.0.0.jar
cd ../frontend && npm ci && npm run build          # genera dist/
scp backend/target/crm-backend-1.0.0.jar root@IP:/opt/crm/crm-backend.jar
scp -r frontend/dist/* root@IP:/var/www/crm/
```

### B.4 Configurar el backend como servicio

`/opt/crm/.env` (permisos 600, dueño `crm`):

```
DB_URL=jdbc:postgresql://<host-administrado>:25060/crm_db?sslmode=require
DB_USER=crm
DB_PASSWORD=<clave>
JWT_SECRET=<clave Base64 de 32 bytes>
```

`/etc/systemd/system/crm.service`:

```ini
[Unit]
Description=CRM Amazonas (backend)
After=network.target

[Service]
User=crm
WorkingDirectory=/opt/crm
ExecStart=/usr/bin/java -jar /opt/crm/crm-backend.jar
Restart=on-failure

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload && sudo systemctl enable --now crm
curl http://127.0.0.1:8080/api/health
```

### B.5 Configurar Nginx y HTTPS

`/etc/nginx/sites-available/crm`:

```nginx
server {
    server_name crm.amazonas.com.pe;
    root /var/www/crm;
    index index.html;

    location /api/ {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    location / {
        try_files $uri /index.html;   # rutas de la SPA (React Router)
    }
}
```

```bash
sudo ln -s /etc/nginx/sites-available/crm /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx
sudo certbot --nginx -d crm.amazonas.com.pe      # certificado gratuito de Let's Encrypt (RNF04)
```

### B.6 Usuarios reales

Los tres usuarios de demostración (`V11`) deben desactivarse o cambiar de contraseña antes de abrir el sistema. Para crear un usuario real, genera su hash BCrypt y agrégalo con una migración nueva en el rango del módulo correspondiente (nunca editando `V11`).

### B.7 Checklist de salida a producción

- [ ] `https://` responde con candado y redirige desde `http://`
- [ ] `/api/health` responde desde el dominio
- [ ] Inicio de sesión con un usuario real; usuarios de demostración desactivados
- [ ] Respaldo diario activo en el PostgreSQL administrado
- [ ] Registro de pruebas de aceptación (`docs/cierre/registro-pruebas-aceptacion.md`) firmado
- [ ] Capacitación al Área Comercial y a la Gerencia realizada

### B.8 Actualizar a una versión nueva

1. Compilar el tag nuevo (B.3) y copiar el jar y `dist/`.
2. `sudo systemctl restart crm` (Flyway aplica las migraciones nuevas al arrancar).
3. Verificar `/api/health` y una prueba rápida por módulo.
