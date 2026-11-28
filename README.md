# CRM Amazonas — MVP de CRM para Textil El Amazonas S.A. BIC

Sistema web de gestión comercial: **clientes**, **ventas** y **dashboard** de indicadores por periodo. Proyecto integrador del curso **Desarrollo de Software I** (UTP, sección 21836), construido con **CMMI Nivel 2** y **Scrum** dentro de un enfoque híbrido.

**Versión actual:** `v1.0.0` · Spring Boot + React + PostgreSQL

---

## Qué hace

| Módulo | Casos de uso | Qué permite |
|---|---|---|
| M1 · Autenticación y registro | CU01–CU04 | Iniciar y cerrar sesión por rol; registrar clientes con validación de RUC/DNI y sin duplicados |
| M2 · Consulta y edición | CU05–CU07 | Buscar y filtrar clientes, ver su detalle y editarlos |
| M3 · Ventas | CU08–CU11 | Registrar ventas con varios productos e IGV, asociarlas a un cliente, consultarlas y filtrarlas |
| M4 · Dashboard | CU12–CU14 | N.° de clientes, N.° de ventas y monto vendido por periodo, con comparación y gráfico de 6 meses |

Roles: **Comercial** (registra y consulta), **Gerencia** (consulta e indicadores) y **Administrador**.

## Tecnología

| Capa | Tecnología |
|---|---|
| Frontend | React 19 · Vite 8 · Bootstrap 5.3 · React Router 8 |
| Backend | Java 21 · Spring Boot 4.0.8 · Spring Security (JWT) · Spring Data JPA |
| Datos | PostgreSQL 16 · Flyway |
| Calidad | 58 pruebas automatizadas (JUnit 5 + MockMvc) · ESLint · GitHub Actions |

## Puesta en marcha rápida

Requisitos: Java 21, Node.js 20+, PostgreSQL 16 con una base `crm_db` y un usuario `crm`.

```powershell
# 1. Backend
cd backend
copy .env.example .env      # completar DB_PASSWORD y JWT_SECRET
.\mvnw.cmd spring-boot:run  # http://localhost:8080 (Flyway crea las tablas)

# 2. Frontend (otra terminal)
cd frontend
npm install
npm run dev                 # http://localhost:5173
```

Usuarios de demostración (contraseña `Clave2026!`): `mquispe@amazonas.com.pe` (Comercial), `jsalas@amazonas.com.pe` (Gerencia) y `admin@amazonas.com.pe` (Administrador).

Datos de ejemplo para demostraciones: `psql -U crm -d crm_db -f scripts/datos-demo.sql`.

El paso a paso completo, con el despliegue en producción, está en [`docs/instalacion-y-despliegue.md`](docs/instalacion-y-despliegue.md).

## Documentación

| Documento | Para quién |
|---|---|
| [Manual de usuario v1.0](docs/manual/manual-usuario-v1.md) | Área Comercial y Gerencia |
| [Manual de instalación y despliegue](docs/instalacion-y-despliegue.md) | Jefatura de Sistemas |
| [Documento de arquitectura](docs/arquitectura.md) | Desarrolladores y Jefatura de Sistemas |
| [Contratos de API](docs/api/) (M1 a M4) | Desarrolladores |
| [Manuales de uso por módulo](docs/manual/) (M1 a M4) | Usuarios y QA |
| [Registro de pruebas de aceptación](docs/cierre/registro-pruebas-aceptacion.md) | QA y usuario clave |
| [Acta de entrega y aceptación](docs/cierre/acta-entrega-aceptacion.md) | Patrocinador |
| [Guía de contribución](CONTRIBUTING.md) | Equipo |
| [Historial de versiones](CHANGELOG.md) | Todos |

## Estructura del repositorio

```
backend/    API REST (Spring Boot): auth, cliente, producto, venta, dashboard
frontend/   SPA (React + Vite)
docs/       contratos de API, manuales, arquitectura, instalación y cierre
scripts/    datos de demostración
.github/    integración continua, plantillas de PR e Issues
```

## Líneas base

| Tag | Contenido |
|---|---|
| `LB-INFRA` | Repositorio, integración continua y base del backend y el frontend |
| `LB-M1` | Inicio de sesión y registro de clientes (CU01–CU04) |
| `LB-M2` | Consulta y edición de clientes (CU05–CU07) |
| `LB-M3` | Registro y consulta de ventas (CU08–CU11) |
| `LB-M4` | Dashboard básico (CU12–CU14) |
| `v1.0.0` | Versión entregada: los 14 casos de uso y la documentación de cierre |

## Equipo

Paúl Torres (Director del Proyecto · Scrum Master) · Anthony Vargas (Analista Funcional · Product Owner) · Samuel Martinez (Líder de Desarrollo) · Abigail Acevedo (Frontend · QA suplente) · Deyvis Tantalean (Responsable de QA).
