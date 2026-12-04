# TiendaTecnologiaBD — Taller Práctico SQL (DDL, DML y DQL)

**Actividad #3 - Introducción al Backend**

Repositorio del taller práctico de fundamentos de bases de datos relacionales desarrollado en **MySQL / MySQL Workbench**, enfocado en el diseño, manipulación y consulta de datos para el catálogo e inventario de una tienda de tecnología-

## Información académica

* **Institución:** Campuslands
* **Programa:** Software
* **Módulo:** Introducción al Backend y Bases de Datos
* **Estudiante:** Oliver Estivemsom Moreno Patiño (`@Olivertus`)
* **Grupo:** A4
* **Docente:** Duvan Yahir Sanabria
* **Fecha de entrega:** 04 de diciembre de 2026

---

## Estructura del repositorio

* `Diseño_de_la_base_de_datos/Modelo_conceptual.png`: Diagrama entidad-relación conceptual de las entidades `Categoria` y `Producto`.
* `Diseño_de_la_base_de_datos/Diagrama_EER_Modelo_relacional.png`: Diagrama EER / modelo relacional generado en MySQL Workbench.
* `Informe_TiendaTecnologiaBD.pdf`: Documento técnico con el contexto, modelado, verificación de formas normales (1FN, 2FN y 3FN) y capturas de ejecución en MySQL Workbench.
* `TiendaTecnologiaBD.sql`: Script SQL completo organizado por **DDL** (Ejercicios 1–4), **DML** (Ejercicios 5–9) y **DQL** (Ejercicios 10–20).
* `README.md`: Documentación del proyecto.

---

## Diseño de la base de datos

El modelo representa una relación **1:N** entre `Categoria` y `Producto` (*una categoría tiene muchos productos; un producto pertenece a una sola categoría*):

* **`Categoria`**: almacena el identificador (`CategoriaID`), el nombre (`NombreCategoria`) y la descripción (`Descripcion`) de cada categoría.
* **`Producto`**: almacena el identificador (`ProductoID`), nombre (`NombreProducto`), marca (`Marca`), precio (`Precio` en `DECIMAL(10,2)`), disponibilidad (`Stock` con valor predeterminado `0`) y la llave foránea `CategoriaID` hacia `Categoria`.

### Verificación de formas normales

* **1FN:** Todos los atributos son atómicos y cada tabla define su clave primaria (`pk_categoria` y `pk_producto`).
* **2FN:** Las claves primarias son simples (`CategoriaID` y `ProductoID`), por lo que no existen dependencias parciales.
* **3FN:** No hay dependencias transitivas; los detalles de la categoría se mantienen en `Categoria` y `Producto` solo referencia `CategoriaID`.

### Diagramas

#### Modelo conceptual
![Modelo conceptual - TiendaTecnologiaBD](Diseño_de_la_base_de_datos/Modelo_conceptual.png)

#### Diagrama EER / Modelo relacional
![Diagrama EER - Modelo relacional](Diseño_de_la_base_de_datos/Diagrama_EER%20_Modelo_relacional.png)

---

## Contenido del taller (20 ejercicios)

1. **Nivel 1 — DDL (Ejercicios 1 al 4):** Creación de `TiendaTecnologiaBD` (`utf8mb4` y `utf8mb4_unicode_ci`), selección del esquema y creación de las tablas `Categoria` y `Producto` con motor `InnoDB`, llaves primarias y llave foránea `fk_producto_categoria`.
2. **Nivel 2 — DML (Ejercicios 5 al 9):** Inserción de 5 categorías y 8 productos, actualización de precio (`Mouse inalámbrico M170` a `$70.000`) y stock (`Router Archer C6` a `10` unidades), eliminación de `Memoria USB 64GB` y verificación de datos (incluyendo el control de `SQL_SAFE_UPDATES`).
3. **Nivel 3 — DQL (Ejercicios 10 al 20):** Consultas con `SELECT`, selección de columnas específicas, filtros con `WHERE` (`>`, `<=`, `=`, `BETWEEN`, `LIKE`, `IN`) y ordenamientos con `ORDER BY` (`ASC` y `DESC`).

---

## Ejecución

1. Clona o descarga el repositorio desde GitHub:
   ```bash
   git clone [https://github.com/Olivertus/TALLER-PR-CTICO-SENTENCIAS-SQL-DDL-DML-Y-DQL.git](https://github.com/Olivertus/TALLER-PR-CTICO-SENTENCIAS-SQL-DDL-DML-Y-DQL.git)
