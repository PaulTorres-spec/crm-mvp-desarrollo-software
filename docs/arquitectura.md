# Documento de arquitectura — CRM Amazonas v1.0

**Sistema:** CRM Amazonas (MVP) · **Empresa:** Textil El Amazonas S.A. BIC
**Versión:** 1.0.0 · **Fecha:** noviembre de 2026
**Destinatario:** Jefatura de Sistemas de Textil El Amazonas y desarrolladores que mantengan el sistema

---

## 1. Propósito y alcance

Este documento describe cómo está construido el CRM Amazonas: sus capas, sus módulos, sus datos, su seguridad y cómo se despliega. Sirve para operar el sistema y para extenderlo en versiones futuras.

El MVP cubre siete requerimientos funcionales (RF01 a RF07) y catorce casos de uso (CU01 a CU14):

| Módulo | Requerimientos | Casos de uso | Línea base |
|---|---|---|---|
| M1 · Autenticación y registro de clientes | RF01, RF02 | CU01–CU04 | `LB-M1` |
| M2 · Consulta y edición de clientes | RF03, RF04 | CU05–CU07 | `LB-M2` |
| M3 · Registro y consulta de ventas | RF05, RF06 | CU08–CU11 | `LB-M3` |
| M4 · Dashboard básico | RF07 | CU12–CU14 | `LB-M4` |

## 2. Vista general

Aplicación web **cliente-servidor de tres capas**:

```
┌──────────────────────────────────────────────────────────────┐
│ Presentación · SPA React 19 + Vite 8 + Bootstrap 5.3          │
│ Login · Clientes · Ventas · Dashboard  (escritorio y móvil)   │
└───────────────────────────┬──────────────────────────────────┘
                            │ HTTPS · JSON · token JWT (8 h)
┌───────────────────────────▼──────────────────────────────────┐
│ Aplicación · API REST Spring Boot 4.0.8 (Java 21)             │
│ auth · cliente · producto · venta · dashboard · common · config│
│ Spring Security + OAuth2 Resource Server · @PreAuthorize      │
└───────────────────────────┬──────────────────────────────────┘
                            │ Spring Data JPA (Hibernate 7)
┌───────────────────────────▼──────────────────────────────────┐
│ Datos · PostgreSQL 16 + Flyway                                │
│ usuario · cliente · producto · venta · detalle_venta          │
└──────────────────────────────────────────────────────────────┘
```

El backend es un **monolito modular**: un solo despliegue, con un paquete por dominio. Dentro de cada paquete se respeta la separación en capas: controlador → servicio → repositorio → entidad.

## 3. Pila tecnológica

| Capa | Tecnología | Versión | Uso |
|---|---|---|---|
| Presentación | React + Vite | 19 / 8 | SPA, enrutamiento con React Router 8 y build optimizado |
| Presentación | Bootstrap + Fontsource | 5.3 | Diseño adaptable con el tema SELVATICA (Fira Sans y Montserrat) |
| Aplicación | Java + Spring Boot | 21 / 4.0.8 | API REST, validación, transacciones, Spring Data JPA |
| Seguridad | Spring Security + OAuth2 Resource Server | 7 | JWT HS256 de 8 horas, BCrypt, permisos por rol |
| Datos | PostgreSQL + Flyway | 16 | Base relacional con migraciones versionadas |
| Calidad | JUnit 5, MockMvc, ESLint | — | 58 pruebas automatizadas del backend y análisis estático del frontend |
| Configuración | Git, GitHub, GitHub Actions | — | GitHub Flow, ruleset de `main`, CI y líneas base con tags |

## 4. Backend

### 4.1 Paquetes (`backend/src/main/java/com/textilamazonas/crm`)

| Paquete | Responsabilidad | Clases principales |
|---|---|---|
| `auth` | Inicio de sesión y usuario actual | `AuthControlador`, `AuthServicio`, `Usuario`, `Rol` |
| `cliente` | Registro, búsqueda, detalle y edición de clientes | `ClienteControlador`, `ClienteServicio`, `Cliente`, `DocumentoValidoValidador` |
| `producto` | Catálogo de productos (solo lectura) | `ProductoControlador`, `Producto` |
| `venta` | Registro y consulta de ventas, cálculo del IGV | `VentaControlador`, `VentaServicio`, `Venta`, `DetalleVenta` |
| `dashboard` | Indicadores por periodo | `DashboardControlador`, `DashboardServicio` |
| `common` | Errores estándar, paginación, salud | `ManejadorGlobalErrores`, `ErrorRespuesta`, `PaginaRespuesta` |
| `config` | Seguridad y errores 401/403 | `SecurityConfig`, `ErroresSeguridad` |

### 4.2 API REST

Todos los endpoints viven bajo `/api`. El detalle de cada uno (JSON de entrada y salida, errores y permisos) está en `docs/api/contrato-M1.md` a `contrato-M4.md`.

| Método y ruta | Caso de uso | Roles |
|---|---|---|
| `GET /api/health` | Salud del servicio | Público |
| `POST /api/auth/login` | CU01 | Público |
| `GET /api/auth/yo` | CU01 (sesión actual) | Todos |
| `POST /api/clientes` | CU03, CU04 | Comercial, Administrador |
| `GET /api/clientes` | CU05 | Todos |
| `GET /api/clientes/{id}` | CU06 | Todos |
| `PUT /api/clientes/{id}` | CU07 | Comercial, Administrador |
| `GET /api/productos` | CU08 | Todos |
| `POST /api/ventas` | CU08, CU09 | Comercial, Administrador |
| `GET /api/ventas` | CU10, CU11 | Todos |
| `GET /api/ventas/{id}` | CU10 | Todos |
| `GET /api/dashboard` | CU12, CU13, CU14 | Todos |

Error estándar para todas las respuestas fallidas:

```json
{ "estado": 400, "codigo": "VALIDACION", "mensaje": "...", "errores": [{ "campo": "...", "mensaje": "..." }], "fecha": "..." }
```

Códigos: `VALIDACION` (400), `NO_AUTENTICADO` (401), `SIN_PERMISO` (403), `NO_ENCONTRADO` (404), `DUPLICADO` (409).

### 4.3 Seguridad

- **Autenticación:** `POST /api/auth/login` verifica la contraseña con **BCrypt** y devuelve un **JWT HS256** firmado con `JWT_SECRET`, válido por 8 horas (claims `sub`, `rol`, `nombre`).
- **Sin estado:** el servidor no guarda sesiones; cada petición trae `Authorization: Bearer <token>`.
- **Autorización:** `@PreAuthorize("hasAnyRole('COMERCIAL', 'ADMIN')")` en las operaciones de escritura. El frontend oculta las opciones sin permiso (`RutaConPermiso`), pero la regla real está en el backend.
- **Secretos:** `DB_PASSWORD` y `JWT_SECRET` viven en `backend/.env`, que está en `.gitignore`.
- **Trazabilidad:** cada cliente y cada venta guarda quién la registró (y, en clientes, quién la editó y cuándo).

## 5. Frontend

| Carpeta (`frontend/src`) | Contenido |
|---|---|
| `api/http.js` | Cliente HTTP: agrega el token, convierte errores en `ErrorApi`, detecta sesión vencida |
| `sesion/` | Contexto de sesión, `useSesion` y reglas de permisos por rol |
| `pages/` | Una página por pantalla del prototipo (login, dashboard, clientes, ventas) |
| `components/` | Formularios, selector de cliente, paginación, rutas protegidas, íconos |
| `clientes/`, `ventas/`, `dashboard/` | Funciones puras de validación, formato y periodos (las mismas reglas que el backend) |
| `styles/tema.css` | Tema SELVATICA sobre Bootstrap |

En desarrollo, Vite reenvía `/api` a `http://localhost:8080`. En producción, Nginx sirve el build y reenvía `/api` al backend en el mismo dominio, así que no hace falta CORS.

## 6. Datos

Cinco tablas en tercera forma normal. Las migraciones están en `backend/src/main/resources/db/migration` y Flyway las aplica al arrancar; Hibernate solo **valida** el esquema (`ddl-auto: validate`).

| Tabla | Migración | Claves y restricciones |
|---|---|---|
| `usuario` | V10, V11 (3 usuarios de demostración) | `uk_usuario_correo`, `ck_usuario_rol` |
| `cliente` | V12 | `uk_cliente_numero_documento`, CHECK de tipo de documento y de cliente, FK a `usuario` (registró y editó) |
| `producto` | V30, V31 (catálogo de 6 hilos) | `uk_producto_codigo`, `uk_producto_nombre`, precio > 0 |
| `venta` | V32 | `uk_venta_numero`, FK a `cliente` y `usuario`, CHECK `total = subtotal + igv` |
| `detalle_venta` | V32 | `UNIQUE (venta_id, producto_id)`, CHECK `subtotal = ROUND(cantidad × precio, 2)`, borrado en cascada |

Índices: `cliente(registrado_por_id)`, `venta(cliente_id)`, `venta(fecha)`, `venta(registrado_por_id)`, `detalle_venta(producto_id)`. El número de venta (`V-AAAA-NNNN`) sale de la secuencia `venta_correlativo_seq`.

Rangos de migraciones reservados por módulo: infraestructura V1–V9, M1 V10–V19, M2 V20–V29, M3 V30–V39, M4 V40–V49.

## 7. Decisiones de arquitectura

| N.° | Decisión | Alternativa descartada | Justificación |
|---|---|---|---|
| 1 | Monolito modular en capas | Microservicios | Equipo de cinco personas y un MVP con un solo despliegue; los paquetes por dominio permiten separarlo después |
| 2 | API REST con contrato primero | Acordar los datos durante la programación | Backend, frontend y QA trabajan en paralelo sobre el mismo acuerdo |
| 3 | JWT sin estado, BCrypt y roles | Sesiones guardadas en el servidor | Sesión de 8 horas sin estado y permisos verificados en cada endpoint |
| 4 | Montos y numeración calculados en el servidor con `BigDecimal` | Cálculo en el navegador | Exactitud del IGV; el navegador solo muestra una vista previa |
| 5 | Esquema versionado con Flyway | Creación automática de tablas | Los cambios de la base quedan en el repositorio y en las líneas base |
| 6 | Indicadores con consultas agregadas (`COUNT`, `SUM`, `GROUP BY`) | Sumar en Java | Menos datos transferidos y respuesta rápida |
| 7 | Gráficos con CSS | Librería de gráficos | Sin dependencias nuevas; el build solo creció 8 KB |
| 8 | DigitalOcean con PostgreSQL administrado | Azure o Amazon Lightsail | Mejor puntaje en la evaluación de proveedores (4.45) y USD 27 al mes |

## 8. Requerimientos no funcionales

| RNF | Cómo lo atiende la arquitectura |
|---|---|
| RNF01 Interfaz | Bootstrap adaptable y mensajes de error junto a cada campo |
| RNF02 Autenticación | BCrypt y JWT con expiración de 8 horas |
| RNF03 Autorización | `@PreAuthorize` en el backend y rutas con permiso en el frontend |
| RNF04 HTTPS | Nginx con certificado de Let's Encrypt en producción |
| RNF05 Rendimiento | Paginación, consultas agregadas e índices |
| RNF06 Disponibilidad | PostgreSQL administrado con respaldo diario en producción |
| RNF07 Navegadores | Probado en Chrome, Edge y Firefox |
| RNF08 Mantenibilidad | GitHub Flow, integración continua y 58 pruebas automatizadas |
| RNF09 Datos personales (Ley 29733) | Acceso por rol, datos mínimos y trazabilidad de quién registró y editó |
| RNF10 Usabilidad | Validación inmediata y ayuda en pantalla |

## 9. Integración continua y configuración

- `.github/workflows/backend-ci.yml`: job `test` con PostgreSQL 16 como servicio; ejecuta las 58 pruebas.
- `.github/workflows/frontend-ci.yml`: job `build` con `npm ci` y `npm run build`.
- `main` está protegida: PR con una aprobación, checks `test` y `build` obligatorios y solo *squash merge*.
- Líneas base: tags anotados `LB-INFRA`, `LB-M1` a `LB-M4` y la versión `v1.0.0`, cada una con su Release en GitHub.

## 10. Despliegue

La arquitectura de producción y los pasos están en `docs/instalacion-y-despliegue.md`:

```
Usuario ──HTTPS──▶ Nginx (Droplet DigitalOcean)
                    ├── /        → frontend compilado (dist/)
                    └── /api/    → backend Spring Boot :8080 (servicio systemd)
                                     └──▶ PostgreSQL administrado (respaldo diario)
```
