# 🏨 Sistema de Hotel – Backend (Grupo 05)

Backend del sistema de hotel desarrollado como proyecto académico con una arquitectura cliente-servidor.

* **Backend:** Java + Spring Boot (entregado terminado por el docente)
* **Frontend:** Angular (lo desarrolla cada alumno)
* **Base de datos:** MySQL
* **Pruebas de API:** Postman

## 📋 Descripción

El docente entrega el backend terminado (API REST). Cada alumno desarrolla en **Angular** el módulo de **una tabla** (listar, registrar, editar y eliminar), consumiendo los endpoints de este documento y cargando los combos (selectores) de los campos foráneos con los endpoints de `/api/util`.

Los endpoints de estas tablas **no usan token**: no hace falta hacer login ni enviar el header `Authorization`.

## 🛠️ Tecnologías utilizadas

### Backend

* Java 25
* Spring Boot 4.1.1
* Spring Data JPA
* Spring Security (los endpoints de este documento están abiertos con `permitAll`)
* Maven (incluye `mvnw`)
* MySQL

### Frontend (a cargo de los alumnos)

* Angular
* TypeScript
* HTML5 y CSS3

### Herramientas

* Postman
* Git

## ▶️ Ejecución del backend

1. Crear la base de datos ejecutando el script `SQL_Grupo05_Sistema_Hotel.sql` en MySQL. Crea la base `grupo05_sistema_hotel` con datos de ejemplo.
2. Revisar `src/main/resources/application.properties` y ajustar el usuario y la contraseña de MySQL a tu máquina (por defecto `root` / `mysql`).
3. Levantar el backend:

```bash
./mvnw spring-boot:run
```

En Windows: `mvnw.cmd spring-boot:run`.

El servidor estará disponible en:

```
http://localhost:8091
```

El backend acepta peticiones del frontend solo desde `http://localhost:4200` (CORS). Levanta Angular con `ng serve` en ese puerto.

## 👥 Asignación de tablas

| N° | Código | Alumno | Tabla asignada | Ruta base |
| -- | ------ | ------ | -------------- | --------- |
| 1 | N04435183 | Cermeño Yance Gabriel | `Estancia` | `/url/estancia` |
| 2 | N04437581 | Capellan Solis Leonel Diesel | `Habitacion` | `/url/habitacion` |
| 3 | N04440564 | Arias Hernandez Cristhian Sebastian | `Huesped` | `/url/huesped` |
| 4 | N04078200 | Diaz Corzano Favio Stephano (**Coordinador**) | `PagoServicio` | `/url/pagoServicio` |
| 5 | N00826514 | Armas Trujillo Mauricio Alonso | `Reserva` | `/url/reserva` |

Cada alumno trabaja **solo su tabla**, pero puede ver el resto de secciones para entender cómo se relacionan.

## 📌 Reglas generales para consumir la API

**URL base:** `http://localhost:8091`

> ⚠️ Las rutas de las tablas empiezan con **`/url/`** (no `/api/`). Los combos sí usan `/api/util`.

### Operaciones de cada tabla

Las cinco tablas tienen exactamente los mismos endpoints. Reemplaza `{ruta}` por la ruta base de tu tabla (por ejemplo `huesped`).

| Operación | Método | Endpoint | Cuerpo | Respuesta |
| --------- | ------ | -------- | ------ | --------- |
| Listar | `GET` | `/url/{ruta}` | — | `200` y lista de registros |
| Obtener por id | `GET` | `/url/{ruta}/{id}` | — | `200` y el registro, o `404` si no existe |
| **Registrar** | `POST` | `/url/{ruta}` | JSON **sin** el id | `200` y el registro creado (con su id) |
| Actualizar | `PUT` | `/url/{ruta}` | JSON **con** el id | `200` y el registro actualizado |
| Eliminar | `DELETE` | `/url/{ruta}/{id}` | — | `200` sin contenido |

### Cómo enviar los campos foráneos

Los campos foráneos se envían como **objeto con solo su id**, no como número suelto:

```json
"usuario": { "idUsuario": 1 },
"tipoHuesped": { "idDataCatalogo": 19 }
```

* Si la clave foránea apunta a un **usuario**, el id se llama `idUsuario`.
* Si apunta a un **catálogo** (tipo, estado, método de pago, etc.), el id se llama `idDataCatalogo`.
* Si apunta a otra tabla, el id lleva el nombre de esa tabla: `idReserva`, `idHuesped`, `idHabitacion`, `idEstancia`.

### Formatos de datos

| Tipo | Formato | Ejemplo |
| ---- | ------- | ------- |
| Fecha | `yyyy-MM-dd` | `"2026-12-10"` |
| Fecha y hora | `yyyy-MM-dd'T'HH:mm:ss` | `"2026-12-01T14:00:00"` |
| Decimal | número JSON con punto | `180.00` |
| Entero | número JSON | `4` |
| Estado | texto; `"1"` = activo | `"1"` |

### Puntos importantes

* En el **PUT** el id debe ir dentro del JSON (no en la URL). Si lo omites, el backend crea un registro nuevo en lugar de actualizar.
* En el **POST** no envíes el id: lo genera la base de datos.
* Siempre envía el header `Content-Type: application/json` en `POST` y `PUT`.
* Si un campo obligatorio de la base de datos (`NOT NULL`) llega vacío, el backend responde con error `500`.
* Los valores por defecto de la base de datos **no se aplican** si omites el campo: envía siempre los campos que quieras guardar (`piso`, `estado`, `fechaReserva`, `checkInReal`, `fechaPago`, etc.).
* Solo `Huesped` tiene campo `estado`. Las demás tablas no lo tienen.

## 🔗 Endpoints para cargar los combos (campos foráneos)

Todos son `GET`, no necesitan token y se cargan **al abrir el formulario**.

| Endpoint | Qué devuelve | Valor del combo | Texto a mostrar |
| -------- | ------------ | --------------- | --------------- |
| `/api/util/listaUsuarios` | Usuarios | `idUsuario` | `nombreCompleto` |
| `/api/util/listaHuespedes` | Huéspedes | `idHuesped` | `usuario.nombreCompleto` |
| `/api/util/listaHabitaciones` | Habitaciones | `idHabitacion` | `numero` |
| `/api/util/listaReservas` | Reservas | `idReserva` | `idReserva` y `huesped.usuario.nombreCompleto` |
| `/api/util/listaEstancias` | Estancias | `idEstancia` | `idEstancia` y `observaciones` |
| `/api/util/listaTipoHabitacion` | Catálogo: tipo de habitación | `idDataCatalogo` | `descripcion` |
| `/api/util/listaEstadoHabitacion` | Catálogo: estado de habitación | `idDataCatalogo` | `descripcion` |
| `/api/util/listaEstadoReserva` | Catálogo: estado de reserva | `idDataCatalogo` | `descripcion` |
| `/api/util/listaMetodoPago` | Catálogo: método de pago | `idDataCatalogo` | `descripcion` |
| `/api/util/listaTipoServicioHotel` | Catálogo: tipo de servicio de hotel | `idDataCatalogo` | `descripcion` |
| `/api/util/listaEstadoEstancia` | Catálogo: estado de estancia | `idDataCatalogo` | `descripcion` |
| `/api/util/listaTipoHuesped` | Catálogo: tipo de huésped | `idDataCatalogo` | `descripcion` |

> `listaUsuarios` devuelve **todos** los usuarios (sin filtrar por rol).

Ejemplo de respuesta de un combo de catálogo (`/api/util/listaTipoHuesped`):

```json
[
  { "idDataCatalogo": 19, "descripcion": "Nacional", "estado": "1", "catalogo": { "idCatalogo": 7, "descripcion": "Tipo Huésped", "estado": "1" } },
  { "idDataCatalogo": 20, "descripcion": "Extranjero", "estado": "1", "catalogo": { "idCatalogo": 7, "descripcion": "Tipo Huésped", "estado": "1" } }
]
```

Ejemplo de respuesta de un combo de usuarios (`/api/util/listaUsuarios`):

```json
[
  { "idUsuario": 1, "nombreCompleto": "…", "dni": "…", "correo": "…" }
]
```

### Ejemplo en Angular

```typescript
// util.service.ts
import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';

@Injectable({ providedIn: 'root' })
export class UtilService {
  private api = 'http://localhost:8091/api/util';
  constructor(private http: HttpClient) {}

  listaUsuarios()    { return this.http.get<any[]>(`${this.api}/listaUsuarios`); }
  listaTipoHuesped() { return this.http.get<any[]>(`${this.api}/listaTipoHuesped`); }
}
```

```html
<!-- el valor del combo es el objeto con su id -->
<select [(ngModel)]="huesped.tipoHuesped" name="tipoHuesped">
  <option *ngFor="let t of tipos" [ngValue]="{ idDataCatalogo: t.idDataCatalogo }">{{ t.descripcion }}</option>
</select>
```

---

## 1️⃣ Alumno 1 – `Estancia`

**Alumno:** Cermeño Yance Gabriel (N04435183)
**Ruta base:** `/url/estancia`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idEstancia` | número | — | Lo genera la base de datos |
| `reserva` | objeto | ✅ | Clave foránea a reserva |
| `estadoEstancia` | objeto | ✅ | Clave foránea a catálogo (En curso, Finalizada, Cancelada) |
| `checkInReal` | fecha y hora | No | `yyyy-MM-dd'T'HH:mm:ss` |
| `checkOutReal` | fecha y hora | No | Puede quedar vacío mientras el huésped siga alojado |
| `observaciones` | texto | No | Texto libre |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `reserva` | `GET /api/util/listaReservas` | `idReserva` | `idReserva` y `huesped.usuario.nombreCompleto` |
| `estadoEstancia` | `GET /api/util/listaEstadoEstancia` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/estancia`

```json
{
  "reserva": { "idReserva": 1 },
  "estadoEstancia": { "idDataCatalogo": 16 },
  "checkInReal": "2026-12-01T14:00:00",
  "checkOutReal": "2026-12-03T11:00:00",
  "observaciones": "Check-in sin novedades"
}
```

### Actualizar – `PUT /url/estancia`

Mismo JSON, agregando `"idEstancia": 1` como primer campo.

---

## 2️⃣ Alumno 2 – `Habitacion`

**Alumno:** Capellan Solis Leonel Diesel (N04437581)
**Ruta base:** `/url/habitacion`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idHabitacion` | número | — | Lo genera la base de datos |
| `tipoHabitacion` | objeto | ✅ | Clave foránea a catálogo (Simple, Doble, Suite Executive) |
| `estadoHabitacion` | objeto | ✅ | Clave foránea a catálogo (Disponible, Ocupada, Mantenimiento) |
| `numero` | texto | ✅ | **Único**. Hasta 10 caracteres, por ejemplo `"401"` |
| `piso` | número | No | Entero. Envíalo siempre (la BD usa 1 por defecto) |
| `precioNoche` | decimal | ✅ | Máximo `99999999.99` |

> ⚠️ `numero` no se puede repetir. Si registras uno que ya existe, el backend responde con error `500`.

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `tipoHabitacion` | `GET /api/util/listaTipoHabitacion` | `idDataCatalogo` | `descripcion` |
| `estadoHabitacion` | `GET /api/util/listaEstadoHabitacion` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/habitacion`

```json
{
  "tipoHabitacion": { "idDataCatalogo": 1 },
  "estadoHabitacion": { "idDataCatalogo": 4 },
  "numero": "401",
  "piso": 4,
  "precioNoche": 180.00
}
```

### Actualizar – `PUT /url/habitacion`

Mismo JSON, agregando `"idHabitacion": 1` como primer campo.

---

## 3️⃣ Alumno 3 – `Huesped`

**Alumno:** Arias Hernandez Cristhian Sebastian (N04440564)
**Ruta base:** `/url/huesped`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idHuesped` | número | — | Lo genera la base de datos |
| `usuario` | objeto | ✅ | Clave foránea a usuario |
| `tipoHuesped` | objeto | ✅ | Clave foránea a catálogo (Nacional, Extranjero) |
| `nacionalidad` | texto | No | Hasta 50 caracteres |
| `telefono` | texto | No | Hasta 20 caracteres |
| `estado` | texto | No | `"1"` = activo |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `usuario` | `GET /api/util/listaUsuarios` | `idUsuario` | `nombreCompleto` |
| `tipoHuesped` | `GET /api/util/listaTipoHuesped` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/huesped`

```json
{
  "usuario": { "idUsuario": 1 },
  "tipoHuesped": { "idDataCatalogo": 19 },
  "nacionalidad": "Peruana",
  "telefono": "987000111",
  "estado": "1"
}
```

### Actualizar – `PUT /url/huesped`

Mismo JSON, agregando `"idHuesped": 1` como primer campo.

---

## 4️⃣ Alumno 4 (Coordinador) – `PagoServicio`

**Alumno:** Diaz Corzano Favio Stephano (N04078200) – **Coordinador del grupo**
**Ruta base:** `/url/pagoServicio`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idPago` | número | — | Lo genera la base de datos |
| `estancia` | objeto | ✅ | Clave foránea a estancia |
| `metodoPago` | objeto | ✅ | Clave foránea a catálogo (Efectivo, Tarjeta, Transferencia) |
| `tipoServicio` | objeto | ✅ | Clave foránea a catálogo (Alojamiento, Consumo, Adelanto) |
| `concepto` | texto | ✅ | Hasta 100 caracteres |
| `monto` | decimal | ✅ | Máximo `99999999.99` |
| `fechaPago` | fecha y hora | No | `yyyy-MM-dd'T'HH:mm:ss`. Si no la envías queda vacía |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `estancia` | `GET /api/util/listaEstancias` | `idEstancia` | `idEstancia` y `observaciones` |
| `metodoPago` | `GET /api/util/listaMetodoPago` | `idDataCatalogo` | `descripcion` |
| `tipoServicio` | `GET /api/util/listaTipoServicioHotel` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/pagoServicio`

```json
{
  "estancia": { "idEstancia": 1 },
  "metodoPago": { "idDataCatalogo": 10 },
  "tipoServicio": { "idDataCatalogo": 13 },
  "concepto": "Alojamiento 2 noches",
  "monto": 350.00,
  "fechaPago": "2026-12-01T12:00:00"
}
```

### Actualizar – `PUT /url/pagoServicio`

Mismo JSON, agregando `"idPago": 1` como primer campo.

---

## 5️⃣ Alumno 5 – `Reserva`

**Alumno:** Armas Trujillo Mauricio Alonso (N00826514)
**Ruta base:** `/url/reserva`

### Campos

| Campo | Tipo | Obligatorio | Detalle |
| ----- | ---- | ----------- | ------- |
| `idReserva` | número | — | Lo genera la base de datos |
| `huesped` | objeto | ✅ | Clave foránea a huésped |
| `habitacion` | objeto | ✅ | Clave foránea a habitación |
| `estadoReserva` | objeto | ✅ | Clave foránea a catálogo (Confirmada, Cancelada, Completada) |
| `fechaReserva` | fecha y hora | No | `yyyy-MM-dd'T'HH:mm:ss` |
| `fechaEntrada` | fecha | ✅ | `yyyy-MM-dd` |
| `fechaSalida` | fecha | ✅ | `yyyy-MM-dd` |

### Combos que debe cargar

| Campo foráneo | Endpoint | Valor | Texto |
| ------------- | -------- | ----- | ----- |
| `huesped` | `GET /api/util/listaHuespedes` | `idHuesped` | `usuario.nombreCompleto` |
| `habitacion` | `GET /api/util/listaHabitaciones` | `idHabitacion` | `numero` |
| `estadoReserva` | `GET /api/util/listaEstadoReserva` | `idDataCatalogo` | `descripcion` |

### Registrar – `POST /url/reserva`

```json
{
  "huesped": { "idHuesped": 1 },
  "habitacion": { "idHabitacion": 1 },
  "estadoReserva": { "idDataCatalogo": 7 },
  "fechaReserva": "2026-12-01T10:00:00",
  "fechaEntrada": "2026-12-10",
  "fechaSalida": "2026-12-12"
}
```

### Actualizar – `PUT /url/reserva`

Mismo JSON, agregando `"idReserva": 1` como primer campo.

---

## 🧪 Pruebas con Postman

El proyecto incluye la colección **`Grupo05_Sistema_Hotel.postman_collection.json`**.

1. En Postman: **Import** y selecciona el archivo.
2. La colección ya trae la variable `baseUrl` con el valor `http://localhost:8091`. Cámbiala si tu backend usa otro puerto.
3. Con el backend levantado, abre la carpeta de **tu alumno**. Cada carpeta contiene, en este orden:
   * **Combos:** los `GET` de `/api/util` que llenan tus selectores. Guardan automáticamente el primer id de cada lista para usarlo en el registro.
   * **1. Registrar** (`POST`): crea un registro con esos ids y guarda el id creado.
4. Para correr toda una carpeta de una vez: clic derecho sobre ella, **Run folder**.

Cada petición incluye pruebas automáticas (pestaña **Tests**) que verifican el código de respuesta esperado (`200`) y que la lista de cada combo no esté vacía.

En la carpeta de `Habitacion`, el número se genera automáticamente en cada ejecución (es único), por lo que se puede correr varias veces.

> Cada vez que ejecutas **Registrar** se crea un registro nuevo en la base. Para repetir la prueba sin acumular datos, bórralo con `DELETE /url/{ruta}/{id}` o vuelve a ejecutar el script SQL.

### 📎 IDs de referencia (datos de ejemplo del script)

| Dato | Ids |
| ---- | --- |
| Usuarios, Huéspedes, Habitaciones, Reservas, Estancias | `1` a `5` en cada tabla |
| Tipo de habitación | `1` Simple, `2` Doble, `3` Suite Executive |
| Estado de habitación | `4` Disponible, `5` Ocupada, `6` Mantenimiento |
| Estado de reserva | `7` Confirmada, `8` Cancelada, `9` Completada |
| Método de pago | `10` Efectivo, `11` Tarjeta, `12` Transferencia |
| Tipo de servicio de hotel | `13` Alojamiento, `14` Consumo, `15` Adelanto |
| Estado de estancia | `16` En curso, `17` Finalizada, `18` Cancelada |
| Tipo de huésped | `19` Nacional, `20` Extranjero |

Estos ids sirven para probar rápido, pero en Angular **siempre carga los combos desde `/api/util`**; no escribas ids fijos en el código.

## ❗ Errores comunes

| Síntoma | Causa probable |
| ------- | -------------- |
| `401` | Estás llamando a una ruta que no es de este documento, o con la ruta mal escrita (recuerda `/url/` para las tablas y `/api/util` para los combos). |
| Error de CORS en el navegador | Angular no está corriendo en `http://localhost:4200`. |
| `500` al registrar | Falta un campo obligatorio, o enviaste un campo foráneo como número suelto en vez de objeto `{ "idXxx": n }`. |
| `500` al registrar `Habitacion` | El `numero` ya existe o tiene más de 10 caracteres. |
| El PUT crea un registro nuevo | Falta el id dentro del JSON. |
| `fechaEntrada` o `fechaSalida` rechazadas | Deben ir como `yyyy-MM-dd` (sin hora). |
| `404` al obtener por id | El registro no existe. |

## 📄 Licencia

Proyecto desarrollado con fines académicos.
