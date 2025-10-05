# Sistema de Ventas Básico con SQL Server (T-SQL)

Este proyecto es un **tutorial práctico y fundamental** de **SQL Server** (usando T-SQL) que guía al aprendiz a través de la creación de una base de datos relacional completa, desde cero, utilizando **solo scripts**.

El objetivo principal es entender la arquitectura de un sistema de ventas sencillo y practicar las consultas SQL esenciales para la toma de decisiones empresariales.

## 🚀 Lo que aprenderás

Este repositorio incluye el script completo (`script_sistema_ventas.sql`) para:

1.  **Crear la Base de Datos:** Usando la instrucción `CREATE DATABASE`.
2.  **Modelar Entidades:** Definir las cuatro tablas clave de un sistema de ventas: **Clientes**, **Productos**, **Venta** y **DetalleVenta**.
3.  **Definir Relaciones:** Establecer correctamente las **Claves Primarias (`PRIMARY KEY`)** y **Claves Foráneas (`FOREIGN KEY`)** para asegurar la integridad de los datos.
4.  **Insertar Datos:** Poblar las tablas con datos de prueba (`INSERT INTO`).
5.  **Realizar Consultas de Negocio:** Resolver escenarios reales mediante consultas `SELECT` avanzadas (`JOIN`, `GROUP BY`, `SUM`, `ORDER BY`, etc.) para entregar reportes a los departamentos de Ventas, Marketing e Inventario.

## 📋 Estructura de la Base de Datos

El sistema se basa en un esquema relacional con las siguientes tablas y relaciones (muchos a muchos resuelta):

| Tabla | Propósito | Relaciones Clave |
| :--- | :--- | :--- |
| **Clientes** | Almacena la información de los compradores. | PK |
| **Productos** | Almacena los ítems disponibles para la venta. | PK |
| **Venta** | El encabezado de la transacción (quién compró, cuándo y el total). | FK a `Clientes` |
| **DetalleVenta** | El corazón de la transacción (qué producto se vendió, cuánto y a qué precio). | FK a `Venta` y a `Productos` (Tabla intermedia) |

## 🛠️ Cómo Empezar

1.  Asegúrate de tener instalado **SQL Server** y **SQL Server Management Studio (SSMS)** o **Azure Data Studio**.
2.  Copia y pega el contenido del archivo `script_sistema_ventas.sql` en una nueva ventana de consulta.
3.  Ejecuta el script de principio a fin.
4.  ¡Explora las consultas al final del script para ver los resultados!

---

¡Siéntete libre de clonar este repositorio, modificar el esquema y crear tus propios escenarios de consulta!
