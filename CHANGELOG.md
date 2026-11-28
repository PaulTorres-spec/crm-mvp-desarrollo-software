# Historial de versiones

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/). Cada versión corresponde a una línea base (tag anotado y Release en GitHub).

## [v1.0.0] — noviembre de 2026

Versión entregada a Textil El Amazonas S.A. BIC. Incluye los 14 casos de uso del MVP (RF01 a RF07).

### Agregado
- Manual de usuario consolidado (`docs/manual/manual-usuario-v1.md`).
- Documento de arquitectura (`docs/arquitectura.md`).
- Manual de instalación y despliegue en DigitalOcean (`docs/instalacion-y-despliegue.md`).
- Registro de las 59 pruebas de aceptación y acta de entrega (`docs/cierre/`).
- Script de datos de demostración (`scripts/datos-demo.sql`).
- README con la puesta en marcha y el índice de la documentación.

### Cambiado
- Versión del backend (`pom.xml`) y del frontend (`package.json`) a `1.0.0`.

## [LB-M4] — 26/10/2026 · Dashboard básico
- Contrato de API del dashboard; `GET /api/dashboard` con periodo, periodo anterior, clientes por tipo y ventas de 6 meses (CU12–CU14).
- Pantalla del dashboard con selector de periodo, tarjetas y gráfico con CSS; manual de uso M4.
- 58 pruebas automatizadas.

## [LB-M3] — 25/10/2026 · Registro y consulta de ventas
- Catálogo de productos; registro de ventas con IGV 18 % y numeración V-AAAA-NNNN (CU08, CU09).
- Consulta de ventas con filtros, detalle de venta y ventas en la ficha del cliente (CU10, CU11, SC-02).
- Manual de uso M3 y contrato M2 completo.

## [LB-M2] — 23/10/2026 · Consulta y edición de clientes
- Búsqueda paginada y filtro por tipo, detalle del cliente y edición con trazabilidad (CU05–CU07).
- Manual de uso M2.

## [LB-M1] — 07/10/2026 · Autenticación y registro de clientes
- Inicio y cierre de sesión con JWT y roles (CU01, CU02).
- Registro de clientes con validación de RUC/DNI y control de duplicados (CU03, CU04).
- Manual de uso M1.

## [LB-INFRA] — 02/10/2026 · Infraestructura
- Repositorio con GitHub Flow, ruleset de `main` y plantillas.
- Integración continua del backend (`test`) y del frontend (`build`).
- Base del backend (Spring Boot) y del frontend (React + Vite) con el tema SELVATICA.
