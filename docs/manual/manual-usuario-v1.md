# Manual de usuario — CRM Amazonas v1.0

**Sistema:** CRM Amazonas (MVP) · **Empresa:** Textil El Amazonas S.A. BIC
**Versión:** 1.0.0 · **Fecha:** noviembre de 2026
**Casos de uso cubiertos:** CU01 a CU14 (RF01 a RF07)

Este manual reúne en un solo documento los manuales de uso de los cuatro módulos (`docs/manual/manual-uso-M1.md` a `manual-uso-M4.md`). Está escrito para el **Área Comercial** y la **Gerencia** de Textil El Amazonas. La instalación del sistema está en `docs/instalacion-y-despliegue.md`.

## Contenido

1. Introducción y acceso
2. Roles y permisos
3. Inicio y cierre de sesión (CU01, CU02)
4. Clientes (CU03 a CU07)
5. Ventas (CU08 a CU11)
6. Dashboard comercial (CU12 a CU14)
7. Mensajes generales del sistema
8. Preguntas frecuentes
9. Limitaciones de la versión 1.0
10. Anexo: pruebas de aceptación

---

## 1. Introducción y acceso

**CRM Amazonas** es el sistema web de gestión comercial de Textil El Amazonas S.A. BIC. Permite registrar y consultar a los clientes (confeccionistas, distribuidores y cuentas institucionales), registrar las ventas con el IGV calculado y ver un dashboard con los indicadores comerciales por periodo.

- **Navegadores:** Google Chrome, Microsoft Edge o Mozilla Firefox actualizados. Funciona en computadoras y en celulares.
- **Dirección:** la que entregue la Jefatura de Sistemas. En la instalación local es `http://localhost:5173`.
- **Menú:** a la izquierda están **Dashboard**, **Clientes** y **Ventas**; abajo, **Cerrar sesión**. En el celular, el menú se abre con el botón ☰.

### Usuarios de demostración

Contraseña de los tres usuarios: **`Clave2026!`**

| Nombre | Correo | Rol |
|---|---|---|
| María Quispe | `mquispe@amazonas.com.pe` | Comercial |
| Jorge Salas | `jsalas@amazonas.com.pe` | Gerencia |
| Administrador CRM | `admin@amazonas.com.pe` | Administrador |

> Son usuarios de prueba. En producción, el administrador crea un usuario con contraseña propia para cada persona.

---

## 2. Roles y permisos

| Acción | Comercial | Gerencia | Administrador |
|---|---|---|---|
| Iniciar y cerrar sesión | ✅ | ✅ | ✅ |
| Ver el dashboard y cambiar el periodo | ✅ | ✅ | ✅ |
| Buscar clientes y ver su detalle | ✅ | ✅ | ✅ |
| Registrar clientes | ✅ | ❌ | ✅ |
| Editar clientes | ✅ | ❌ | ✅ |
| Consultar y filtrar ventas, ver su detalle | ✅ | ✅ | ✅ |
| Registrar ventas | ✅ | ❌ | ✅ |

Si un usuario intenta abrir una pantalla para la que su rol no tiene permiso (por ejemplo, escribiendo la dirección en el navegador), el sistema lo devuelve a la pantalla anterior con un **aviso amarillo**. El servidor también rechaza la operación.

---

## 3. Inicio y cierre de sesión
### CU01 — Iniciar sesión

1. Abre el sistema. Si no has iniciado sesión, aparece la pantalla **Iniciar sesión**.
2. Escribe tu **correo** corporativo y tu **contraseña**.
3. Pulsa **Ingresar**.
4. El sistema te lleva al **Dashboard**. Arriba a la derecha verás tus iniciales, tu nombre y tu rol.

**Bueno saber:**

- El correo no distingue mayúsculas ni espacios al inicio o al final.
- La sesión dura **8 horas**. Al vencer, el sistema te lleva de nuevo al inicio de sesión.
- Si intentaste abrir una página interna sin sesión, después de ingresar el sistema te lleva a esa página.
- ¿Olvidaste tu contraseña? Comunícate con el administrador del sistema.

| Mensaje | Qué significa |
|---|---|
| *Ingresa tu correo.* / *Ingresa tu contraseña.* | Dejaste un campo vacío |
| *Ingresa un correo válido, por ejemplo nombre@empresa.com.* | El correo no tiene el formato correcto |
| *Correo o contraseña incorrectos.* | Los datos no coinciden con ningún usuario activo. Por seguridad no se indica cuál de los dos falló |
| *No se pudo conectar con el servidor. Inténtalo de nuevo.* | El backend está apagado o no hay conexión |

### CU02 — Cerrar sesión

1. En el menú lateral, pulsa **Cerrar sesión** (abajo). En el celular, abre primero el menú con el botón ☰.
2. El sistema borra tu sesión de este navegador y vuelve a la pantalla **Iniciar sesión**.

Después de cerrar sesión, ninguna página interna se puede abrir sin volver a ingresar.

---

## 4. Clientes

### CU03 — Registrar cliente

Disponible para **Comercial** y **Administrador**.

1. En el menú, entra a **Clientes**.
2. Pulsa **Registrar cliente**.
3. Completa el formulario. Los campos con **\*** son obligatorios.

| Sección | Campo | Obligatorio | Indicaciones |
|---|---|---|---|
| Identificación | Tipo de documento | Sí | RUC o DNI |
| | N.° de documento | Sí | RUC: 11 dígitos, empieza en 10 o 20. DNI: 8 dígitos |
| | Razón social o nombre completo | Sí | De 3 a 150 caracteres |
| | Tipo de cliente | Sí | Confeccionista, Distribuidor o Institucional |
| Contacto | Persona de contacto | No | Hasta 100 caracteres |
| | Teléfono | Sí | De 7 a 9 dígitos. Puedes escribirlo con espacios (`987 654 321`); el sistema los quita |
| | Correo electrónico | No | Formato `nombre@empresa.com` |
| | Dirección | No | Hasta 200 caracteres |

4. Pulsa **Guardar cliente**.
5. Si todo está correcto, el sistema vuelve a **Clientes** con el mensaje verde *Cliente "…" registrado correctamente.*

El sistema guarda automáticamente **quién registró** al cliente y **la fecha y hora** del registro.

Para salir sin guardar, pulsa **Cancelar** o **Volver a clientes**.

### CU04 — Validación de los datos del cliente

Los datos se revisan **dos veces**:

1. **En el navegador**, al pulsar *Guardar cliente*, para avisarte al instante.
2. **En el servidor**, que vuelve a revisar todo y además comprueba que el documento no exista ya.

Si algo falla, aparece arriba el aviso *"No se pudo guardar el cliente. Corrige los N campos marcados en rojo."*, y cada campo con error se marca en rojo con su mensaje debajo. Al corregir un campo, su mensaje desaparece.

| Regla | Mensaje |
|---|---|
| Tipo de documento obligatorio | *Selecciona el tipo de documento.* |
| N.° de documento obligatorio | *Ingresa el número de documento.* |
| RUC con formato inválido | *El RUC debe tener 11 dígitos y empezar en 10 o 20.* |
| DNI con formato inválido | *El DNI debe tener 8 dígitos.* |
| Documento ya registrado | *Ya existe un cliente registrado con este documento.* |
| Razón social obligatoria | *Este campo es obligatorio.* |
| Razón social muy corta o larga | *La razón social debe tener entre 3 y 150 caracteres.* |
| Tipo de cliente obligatorio | *Selecciona el tipo de cliente.* |
| Teléfono obligatorio | *Ingresa el teléfono.* |
| Teléfono con formato inválido | *El teléfono debe tener entre 7 y 9 dígitos.* |
| Correo con formato inválido | *Ingresa un correo válido, por ejemplo nombre@empresa.com.* |
### CU05 — Buscar cliente

1. En el menú, entra a **Clientes**.
2. Escribe en el buscador parte de la **razón social, el nombre, el RUC o el DNI**. La búsqueda no distingue mayúsculas y se actualiza sola un instante después de dejar de escribir.
3. Si quieres, elige un **tipo de cliente** en el filtro (*Tipo: Todos* muestra todos).
4. La tabla muestra 8 clientes por página, ordenados por razón social. Usa los botones de abajo para cambiar de página.

| Columna | Qué muestra |
|---|---|
| Documento | Tipo y número, por ejemplo *RUC 20601234571* |
| Razón social / Nombre | Nombre de la empresa o de la persona |
| Tipo | Etiqueta de color: Confeccionista, Distribuidor o Institucional |
| Teléfono | Con espacios para leerlo mejor, por ejemplo *987 654 321* |
| Correo | O *—* si no tiene |
| Acciones | 👁 Ver detalle · ✏ Editar (solo Comercial y Administrador) |

| Mensaje | Qué significa |
|---|---|
| *Mostrando 1–8 de N clientes* | Cuántos clientes hay en total con los filtros actuales |
| *No se encontraron clientes con esos filtros.* | Ningún cliente coincide con la búsqueda o el tipo elegido |
| *Aún no hay clientes registrados.* | La base de clientes está vacía |

### CU06 — Ver detalle del cliente

1. En la lista, pulsa el ícono **👁 Ver detalle** del cliente.
2. Verás su nombre con la etiqueta de tipo y la tarjeta **Datos del cliente**: documento, razón social, tipo, contacto, teléfono, correo, dirección, **Registrado por** (usuario y fecha) y **Última edición** (usuario y fecha, o *Sin ediciones*).
3. Para regresar, pulsa **Volver a clientes**.

Si la dirección corresponde a un cliente que no existe, aparece *"No existe un cliente con ese identificador."*

### CU07 — Editar cliente

Disponible para **Comercial** y **Administrador**.

1. Entra a la edición desde el botón **Editar cliente** del detalle o desde el ícono **✏** de la lista.
2. El formulario aparece con los datos actuales y el aviso *"Editando: … · Se aplican las mismas validaciones del registro (CU04)."*
3. El **tipo y el número de documento no se pueden modificar** (aparecen en gris). Si un documento se registró mal, el cliente debe registrarse de nuevo.
4. Cambia los datos necesarios y pulsa **Guardar cambios**.
5. El sistema vuelve al detalle con el aviso *"Cambios guardados en "…"."* y actualiza **Última edición** con tu nombre y la fecha.

Para salir sin guardar, pulsa **Cancelar** o **Volver al detalle**.

#### Validaciones al editar

Son las mismas del registro (CU04):

| Regla | Mensaje |
|---|---|
| Razón social obligatoria | *Este campo es obligatorio.* |
| Razón social muy corta o larga | *La razón social debe tener entre 3 y 150 caracteres.* |
| Tipo de cliente obligatorio | *Selecciona el tipo de cliente.* |
| Teléfono obligatorio | *Ingresa el teléfono.* |
| Teléfono con formato inválido | *El teléfono debe tener entre 7 y 9 dígitos.* |
| Correo con formato inválido | *Ingresa un correo válido, por ejemplo nombre@empresa.com.* |

---

## 5. Ventas

### Catálogo de productos

El catálogo viene cargado con el sistema. Cada producto tiene un **precio referencial** que se propone al elegirlo; el usuario puede cambiarlo en cada venta.

| Código | Producto | Unidad | Precio referencial |
|---|---|---|---|
| HIL-PIMA-301 | Hilo de algodón Pima 30/1 | kg | S/ 28.50 |
| HIL-PIMA-401 | Hilo de algodón Pima 40/1 | kg | S/ 32.00 |
| HIL-POL-402 | Hilo poliéster 40/2 | kg | S/ 18.90 |
| HIL-TANG-301 | Hilo de algodón Tangüis 30/1 | kg | S/ 22.40 |
| HIL-MEZ-301 | Hilo mezcla algodón/poliéster 30/1 | kg | S/ 20.80 |
| HIL-ALP-228 | Hilo de alpaca 2/28 | kg | S/ 96.00 |

### CU08 y CU09 — Registrar venta

Disponible para **Comercial** y **Administrador**.

1. Entra a **Ventas** y pulsa **Registrar venta**. También puedes hacerlo desde el detalle de un cliente: así el formulario se abre con ese cliente ya elegido.
2. En **Cliente**, escribe al menos 2 letras del nombre, RUC o DNI y elige el cliente de la lista. Solo aparecen clientes registrados (CU09). Para elegir otro, pulsa **Cambiar**.
3. Revisa la **Fecha** (por defecto, hoy). No se aceptan fechas futuras.
4. En **Detalle de productos**, para cada fila:
   - elige el **Producto** (el precio referencial se completa solo),
   - escribe la **Cantidad** en kg (acepta coma o punto, hasta 2 decimales),
   - ajusta el **Precio unitario** si corresponde.
   El **Subtotal** de la fila se calcula al instante.
5. Usa **+ Agregar producto** para más filas (hasta 20) y el ícono de papelera para quitar una.
6. Si quieres, escribe **Observaciones** (hasta 300 caracteres).
7. Revisa la tarjeta **Resumen**: cliente, número de ítems y kilos, subtotal, IGV (18 %) y total.
8. Pulsa **Registrar venta**. El sistema vuelve a **Ventas** con el aviso *"Venta V-2026-NNNN registrada a … por S/ …"*.

**Sobre los montos:** el resumen es una vista previa. Al registrar, el **servidor vuelve a calcular** subtotal, IGV y total y genera el número de venta (`V-AAAA-NNNN`); esos son los valores que se guardan.

#### Validaciones al registrar

| Regla | Mensaje |
|---|---|
| Cliente obligatorio | *Selecciona un cliente.* |
| Cliente inexistente | *El cliente no existe.* |
| Fecha obligatoria | *La fecha es obligatoria.* |
| Fecha futura | *La fecha no puede ser futura.* |
| Producto obligatorio en cada fila | *Selecciona un producto.* |
| Mismo producto en dos filas | *El producto está repetido.* |
| Cantidad vacía o con más de 2 decimales | *Ingresa la cantidad con hasta 2 decimales.* |
| Cantidad 0 o negativa | *La cantidad debe ser mayor que 0.* |
| Precio vacío o con más de 2 decimales | *Ingresa el precio con hasta 2 decimales.* |
| Precio 0 o negativo | *El precio debe ser mayor que 0.* |
| Cantidad o precio mayor que 99 999,99 | *… no puede superar 99 999,99.* |
| Observaciones muy largas | *Las observaciones admiten hasta 300 caracteres.* |

### CU10 y CU11 — Consultar y filtrar ventas

1. En el menú, entra a **Ventas**. Por defecto se muestran las ventas del **mes actual**, de la más reciente a la más antigua.
2. Para filtrar (CU11), elige **Desde** y **Hasta**, y si quieres un **Cliente** (búsqueda por nombre, RUC o DNI). Luego pulsa **Filtrar**.
3. **Limpiar** vuelve al mes actual y a todos los clientes.
4. Arriba de la tabla, dos indicadores resumen **todo el rango filtrado** (no solo la página visible): *"N ventas en el rango"* y *"Total: S/ …"*.
5. La tabla muestra 8 ventas por página; usa los botones de abajo para cambiar de página.

| Columna | Qué muestra |
|---|---|
| N.° venta | Número asignado por el sistema, por ejemplo *V-2026-0004* |
| Fecha | Fecha de la venta |
| Cliente | Razón social (enlace al detalle del cliente) |
| Tipo | Etiqueta de color del tipo de cliente |
| Registrado por | Usuario que registró la venta |
| Total | Monto con IGV |
| Ver | 👁 Abre el detalle de la venta |

| Mensaje | Qué significa |
|---|---|
| *La fecha final no puede ser anterior a la inicial.* | El rango está invertido; no se aplica el filtro |
| *No hay ventas con esos filtros.* | Ninguna venta coincide con el rango o el cliente |

#### Detalle de una venta

Desde el ícono 👁 se abre la venta con: cliente (con su documento y tipo), fecha, quién la registró y cuándo, observaciones, la lista de productos (cantidad, precio unitario y subtotal) y el resumen con subtotal, IGV y total guardados.

Si la dirección corresponde a una venta que no existe, aparece *"No existe una venta con ese identificador."*

#### Ventas en el detalle del cliente

En **Clientes → 👁 Ver detalle**, la tarjeta **Ventas del cliente** muestra:

- **Ventas registradas**, **Monto total** y **Última compra**.
- Las **5 ventas más recientes**, con acceso a su detalle.
- Si no tiene ventas: *"Este cliente aún no tiene ventas registradas."*

---

## 6. Dashboard comercial

### CU14 — Elegir el periodo

Arriba de la pantalla, junto a **Periodo**, hay cuatro botones. El elegido se ve en color vino y la caja con el calendario muestra las fechas que se están usando.

| Botón | Fechas que usa | Ejemplo (hoy = 26/10/2026) |
|---|---|---|
| **Hoy** | Solo el día de hoy | 26/10/2026 – 26/10/2026 |
| **Este mes** (por defecto) | Del primer al último día del mes actual | 01/10/2026 – 31/10/2026 |
| **Trimestre** | El trimestre calendario actual (ene–mar, abr–jun, jul–sep u oct–dic) | 01/10/2026 – 31/12/2026 |
| **Año** | Del 1 de enero al 31 de diciembre del año actual | 01/01/2026 – 31/12/2026 |

#### Rango de fechas propio

1. Pulsa la caja del **calendario** (la que muestra las fechas).
2. Elige **Desde** y **Hasta** y pulsa **Aplicar**. **Cancelar** cierra el formulario sin cambiar nada.
3. Al aplicar, ningún botón queda marcado y la caja del calendario se ve en color vino.

| Regla | Mensaje |
|---|---|
| Falta la fecha inicial | *Indica la fecha de inicio del periodo.* |
| Falta la fecha final | *Indica la fecha de fin del periodo.* |
| La fecha final es anterior a la inicial | *La fecha final no puede ser anterior a la inicial.* |
| El rango tiene más de 366 días | *El periodo admite hasta 366 días.* |

Mientras se cargan los indicadores del nuevo periodo, los anteriores se ven un poco más claros.

### CU12 — Número de clientes

**Tarjeta «N.° de clientes»**

- El número grande es el **total de clientes registrados hasta el último día del periodo**. Por ejemplo, con un periodo de 2025 no se cuentan los clientes registrados en 2026.
- Debajo: *"+N nuevos en el periodo"* (clientes registrados entre la fecha inicial y la final) o *"Sin clientes nuevos en el periodo"*.

**Tarjeta «Clientes por tipo»**

- Muestra **Confeccionistas**, **Distribuidores** e **Institucionales** con su cantidad y una barra proporcional al total.
- Las tres cantidades suman lo mismo que la tarjeta «N.° de clientes».
- Al pie: *"Clientes registrados hasta el DD/MM/AAAA."*

### CU13 — Número de ventas y monto total vendido

**Tarjetas «N.° de ventas» y «Monto total vendido»**

- Cuentan y suman las ventas cuya **fecha de venta** está dentro del periodo (no la fecha en que se registraron en el sistema). El monto incluye IGV.
- Debajo de cada número aparece la comparación con el **periodo anterior**, que tiene **la misma cantidad de días** y termina el día antes:

| Periodo elegido | Periodo anterior que se compara |
|---|---|
| Hoy (26/10/2026) | Ayer (25/10/2026) |
| Este mes (01/10 – 31/10, 31 días) | 31/08 – 30/09 |
| Rango 01/10 – 10/10 (10 días) | 21/09 – 30/09 |

- La nota se ve en **verde** si subió (*"+8.1 % frente al periodo anterior"*) y en **rojo** si bajó (*"-5.4 % …"*).
- Si en el periodo anterior no hubo ventas, dice *"Sin ventas en el periodo anterior"* (no se puede calcular un porcentaje).

**Gráfico «Monto vendido por mes (S/)»**

- Muestra **6 meses**: los que terminan en el mes de la fecha final del periodo. Con «Este mes» en octubre, de mayo a octubre; con «Año», de julio a diciembre.
- Encima de cada barra está el monto abreviado (*118*, *12 mil*, *1.5 M*). Al pasar el mouse sobre una barra se ve el monto exacto y la cantidad de ventas.
- La barra del **mes en curso** se ve en **rojo**. Los meses sin ventas aparecen como una línea en la base.

---

## 7. Mensajes generales del sistema

Los mensajes de cada formulario están en su sección. Estos pueden aparecer en cualquier pantalla:

| Mensaje | Qué significa | Qué hacer |
|---|---|---|
| *No se pudo conectar con el servidor. Inténtalo de nuevo.* | El servidor no responde o no hay conexión a internet | Revisa tu conexión; si sigue, avisa a la Jefatura de Sistemas |
| Pantalla de inicio de sesión sin haberla pedido | Tu sesión de 8 horas venció | Vuelve a ingresar; los datos guardados no se pierden |
| Aviso amarillo de permiso | Tu rol no puede usar esa opción | Pide la acción a un usuario Comercial o al administrador |
| *No existe un cliente con ese identificador.* / *No existe una venta con ese identificador.* | La dirección apunta a un registro que no existe | Vuelve a la lista y elige el registro desde ahí |
| *El valor no tiene un formato válido.* | Un filtro o una fecha tiene un formato incorrecto | Corrige el dato y vuelve a intentar |

---

## 8. Preguntas frecuentes

**¿Puedo corregir el RUC o el DNI de un cliente?** No desde la edición: el documento identifica al cliente. Si se registró mal, pide al administrador que lo corrija.

**¿Puedo anular o editar una venta?** No en la versión 1.0. Si una venta se registró con error, avisa al administrador para dejar constancia; la anulación está prevista para una versión futura.

**¿Por qué el número de venta salta de V-2026-0001 a V-2026-0004?** El correlativo es seguro con varios usuarios a la vez y puede tener saltos; no afecta a los montos ni a los indicadores.

**¿Por qué el dashboard compara octubre con el 31/08–30/09?** El periodo anterior tiene siempre la misma cantidad de días que el elegido, justo antes de él.

**¿El dashboard se actualiza solo?** No. Cambia de periodo o recarga la página para ver los datos nuevos.

**Olvidé mi contraseña.** Comunícate con el administrador del sistema.

**¿Funciona en el celular?** Sí. Las tablas se desplazan hacia los lados y el menú se abre con ☰.

---

## 9. Limitaciones de la versión 1.0

- No hay recuperación de contraseña desde el sistema: la gestiona el administrador.
- El tipo y el número de documento del cliente no se pueden corregir desde la edición.
- Si dos usuarios editan el mismo cliente al mismo tiempo, se guarda el último cambio.
- Una venta registrada no se puede editar ni anular.
- El catálogo de productos es fijo: se carga con el sistema y no tiene pantalla de mantenimiento.
- El IGV se calcula siempre al 18 % y todos los montos están en soles.
- No hay indicadores por vendedor, por producto ni por cliente; el dashboard no se exporta a PDF o Excel.
- El periodo del dashboard admite hasta 366 días y no se conserva al recargar la página.
- Los filtros de Ventas no se conservan al recargar la página.

---

## 10. Anexo: pruebas de aceptación

Las 59 pruebas de aceptación para el usuario clave están en `docs/cierre/registro-pruebas-aceptacion.md`, agrupadas por caso de uso.
