# Registro de pruebas de aceptación — CRM Amazonas v1.0.0

**Proyecto:** MVP de CRM para Textil El Amazonas S.A. BIC
**Versión probada:** `v1.0.0` (rama `main`)
**Origen de los casos:** sección «Pruebas rápidas» de los manuales de uso M1 a M4 (59 casos, CU01 a CU14)

## Datos de la ejecución

| Campo | Valor |
|---|---|
| Fecha de ejecución | ____/____/2026 |
| Entorno | Instalación local según `docs/instalacion-y-despliegue.md` (backend :8080, frontend :5173, PostgreSQL 16) |
| Ejecuta (QA independiente) | Deyvis Tantalean (DT) · suplente: Abigail Acevedo (AA) |
| Acompaña (usuario clave) | Representante del Área Comercial de Textil El Amazonas |
| Revisa (Product Owner) | Anthony Vargas (AV) |

## Cómo llenar este registro

1. Instalar y arrancar el sistema según el manual de instalación. Para tener datos de ejemplo se puede cargar `scripts/datos-demo.sql`.
2. Ejecutar cada caso con el usuario indicado (contraseña `Clave2026!`).
3. En **Resultado** escribir **OK** si se obtiene exactamente lo esperado, o **Falla** y describirla en **Observaciones**.
4. Toda falla se registra como Issue con la etiqueta `tipo:bug` y su criticidad. La versión se acepta con **0 fallas altas** (criterio MTR-IP03).

## Módulo 1 · Autenticación y registro de clientes (sprint 1)

| N.° | CU | Prueba | Resultado esperado | Resultado | Observaciones |
|---|---|---|---|---|---|
| 1 | CU01 | Ingresar como María con `Clave2026!` | Entra al Dashboard; arriba muestra "María Quispe · Comercial" |  |  |
| 2 | CU01 | Ingresar con una contraseña incorrecta | *Correo o contraseña incorrectos.* |  |  |
| 3 | CU01 | Abrir `http://localhost:5173/clientes` sin sesión | Lleva al inicio de sesión; tras ingresar, vuelve a Clientes |  |  |
| 4 | CU02 | Pulsar **Cerrar sesión** | Vuelve al inicio de sesión |  |  |
| 5 | CU02 | Tras cerrar sesión, abrir `/dashboard` | Lleva al inicio de sesión |  |  |
| 6 | CU03 | Como María, registrar RUC `20512345678`, razón social, tipo y teléfono válidos | Vuelve a Clientes con el mensaje verde |  |  |
| 7 | CU03 | Como Administrador, registrar un cliente válido | Igual que el anterior |  |  |
| 8 | CU03 | Como Jorge (Gerencia), entrar a Clientes | No aparece el botón **Registrar cliente** |  |  |
| 9 | CU03 | Como Jorge, abrir `/clientes/nuevo` | Vuelve a Clientes con el aviso amarillo de permiso |  |  |
| 10 | CU04 | Pulsar **Guardar cliente** con el formulario vacío | 4 campos en rojo y el aviso "Corrige los 4 campos…" |  |  |
| 11 | CU04 | RUC `2051234567` (10 dígitos) | *El RUC debe tener 11 dígitos y empezar en 10 o 20.* |  |  |
| 12 | CU04 | DNI `1234567` (7 dígitos) | *El DNI debe tener 8 dígitos.* |  |  |
| 13 | CU04 | Teléfono `12345` | *El teléfono debe tener entre 7 y 9 dígitos.* |  |  |
| 14 | CU04 | Correo `ventas@empresa` | *Ingresa un correo válido…* |  |  |
| 15 | CU04 | Repetir el RUC de un cliente ya registrado | *Ya existe un cliente registrado con este documento.* |  |  |

## Módulo 2 · Consulta y edición de clientes (sprint 2)

| N.° | CU | Prueba | Resultado esperado | Resultado | Observaciones |
|---|---|---|---|---|---|
| 16 | CU05 | Como María, entrar a Clientes | Tabla con los clientes y "Mostrando 1–N de N clientes" |  |  |
| 17 | CU05 | Buscar "gam" | Solo los clientes cuya razón social o documento contiene "gam" |  |  |
| 18 | CU05 | Buscar por parte de un RUC | Aparece el cliente con ese documento |  |  |
| 19 | CU05 | Filtrar por Distribuidor | Solo distribuidores |  |  |
| 20 | CU05 | Buscar "zzz" | *No se encontraron clientes con esos filtros.* |  |  |
| 21 | CU05 | Con más de 8 clientes, ir a la página 2 | Muestra los siguientes clientes |  |  |
| 22 | CU06 | Pulsar 👁 en un cliente | Detalle con sus datos y "Registrado por" |  |  |
| 23 | CU06 | Abrir `/clientes/999999` | *No existe un cliente con ese identificador.* |  |  |
| 24 | CU07 | Como María, editar la persona de contacto y guardar | Vuelve al detalle con el aviso verde y "Última edición: María Quispe" |  |  |
| 25 | CU07 | Editar y borrar el teléfono | *Ingresa el teléfono.* bajo el campo |  |  |
| 26 | CU07 | Verificar el documento en la edición | Tipo y número en gris, no editables |  |  |
| 27 | CU07 | Como Jorge, entrar a Clientes | No aparecen los íconos ✏ ni el botón Editar cliente |  |  |
| 28 | CU07 | Como Jorge, abrir `/clientes/1/editar` | Vuelve a Clientes con el aviso de permiso |  |  |

## Módulo 3 · Registro y consulta de ventas (sprint 3)

| N.° | CU | Prueba | Resultado esperado | Resultado | Observaciones |
|---|---|---|---|---|---|
| 29 | CU08 | Como María, Ventas → Registrar venta | Formulario con la fecha de hoy y una fila vacía |  |  |
| 30 | CU08 | Pima 30/1 × 120 y Poliéster 40/2 × 80 | Precios 28.50 y 18.90; subtotal S/ 4,932.00, IGV S/ 887.76, total S/ 5,819.76 |  |  |
| 31 | CU08 | Repetir un producto y registrar | *El producto está repetido.* y no se envía |  |  |
| 32 | CU08 | Dejar la cantidad vacía | *Ingresa la cantidad con hasta 2 decimales.* |  |  |
| 33 | CU08 | Registrar una venta válida | Vuelve a Ventas con el aviso verde y el número V-2026-NNNN |  |  |
| 34 | CU09 | Buscar un cliente escribiendo "gam" | Solo aparecen clientes registrados que coinciden |  |  |
| 35 | CU09 | Desde el detalle de un cliente → Registrar venta | El formulario abre con ese cliente elegido |  |  |
| 36 | CU09 | Como Jorge, abrir `/ventas/nueva` | Vuelve a Ventas con el aviso de permiso |  |  |
| 37 | CU10 | Como María, entrar a Ventas | Ventas del mes, la más reciente primero, con los indicadores |  |  |
| 38 | CU10 | Pulsar 👁 en una venta | Detalle con productos y montos |  |  |
| 39 | CU10 | Abrir `/ventas/999999` | *No existe una venta con ese identificador.* |  |  |
| 40 | CU10 | Detalle de un cliente con ventas | Indicadores y últimas 5 ventas |  |  |
| 41 | CU11 | Filtrar del 01/10 al 10/10 | Solo ventas de ese rango; indicadores del rango |  |  |
| 42 | CU11 | Filtrar por un cliente | Solo ventas de ese cliente |  |  |
| 43 | CU11 | Desde posterior a Hasta | *La fecha final no puede ser anterior a la inicial.* |  |  |
| 44 | CU11 | Pulsar Limpiar | Vuelve al mes actual y todos los clientes |  |  |
| 45 | CU10 | Como Jorge, entrar a Ventas | Ve la consulta, sin el botón Registrar venta |  |  |

## Módulo 4 · Dashboard básico (sprint 4)

| N.° | CU | Prueba | Resultado esperado | Resultado | Observaciones |
|---|---|---|---|---|---|
| 46 | CU12 | Como Jorge (Gerencia), iniciar sesión | Se abre el Dashboard con «Este mes» marcado y las fechas del mes actual |  |  |
| 47 | CU12 | Comparar «Clientes por tipo» con «N.° de clientes» | Las 3 cantidades suman el total |  |  |
| 48 | CU12 | Como María, registrar un cliente Institucional y volver al Dashboard | N.° de clientes +1, nuevos +1 e Institucionales +1 |  |  |
| 49 | CU12 | Rango 01/01/2025 – 31/12/2025 | Clientes 0 (todos se registraron en 2026) |  |  |
| 50 | CU13 | Comparar «Este mes» con Ventas → Filtrar el mismo rango | Igual cantidad de ventas e igual total que los indicadores de Ventas |  |  |
| 51 | CU13 | Como María, registrar una venta con fecha de hoy y volver al Dashboard → Hoy | N.° de ventas +1 y el monto sube en el total de esa venta |  |  |
| 52 | CU13 | Rango sin ventas (por ejemplo 01/01/2025 – 31/01/2025) | Ventas 0, S/ 0.00 y *"Sin ventas en el periodo anterior"* |  |  |
| 53 | CU13 | Gráfico con «Este mes» | 6 meses que terminan en el mes actual; el mes actual en rojo |  |  |
| 54 | CU13 | Gráfico con «Año» | Julio a diciembre; la barra roja sigue siendo la del mes actual |  |  |
| 55 | CU14 | Pulsar Hoy, Trimestre y Año | Cambian el botón marcado, las fechas de la caja y los indicadores |  |  |
| 56 | CU14 | Calendario → 31/10/2026 a 01/10/2026 → Aplicar | *La fecha final no puede ser anterior a la inicial.* |  |  |
| 57 | CU14 | Calendario → 01/01/2025 a 02/01/2026 → Aplicar | *El periodo admite hasta 366 días.* |  |  |
| 58 | CU14 | Calendario → rango válido → Aplicar | Ningún botón marcado, caja en vino, indicadores del rango |  |  |
| 59 | CU14 | Vista móvil (390 px) | Tarjetas una debajo de otra y gráfico legible |  |  |

## Resumen

| Módulo | Casos | OK | Falla |
|---|---|---|---|
| M1 · CU01–CU04 | 15 |  |  |
| M2 · CU05–CU07 | 13 |  |  |
| M3 · CU08–CU11 | 17 |  |  |
| M4 · CU12–CU14 | 14 |  |  |
| **Total** | **59** |  |  |

**Resultado:** ☐ Aceptado sin observaciones · ☐ Aceptado con observaciones menores · ☐ No aceptado

| Rol | Nombre | Firma |
|---|---|---|
| QA independiente | Deyvis Tantalean |  |
| Product Owner | Anthony Vargas |  |
| Usuario clave (Área Comercial) |  |  |
