# Sistema de Ventas (Base de Datos)

Este proyecto contiene el modelo lógico y los scripts de creación para una base de datos de ventas. Toda la estructura está optimizada con claves primarias, foráneas y condiciones CHECK para asegurar que los datos sean siempre precisos y válidos.

### Descripción del proyecto
Este backend de datos gestiona el modelo relacional de un Sistema de Ventas y Catálogo de Productos. Su estructura cubre todo el proceso comercial básico: registra a los clientes, administra el inventario de productos y organiza las ventas de forma clara, separando los datos generales de la compra del desglose de cada producto vendido.

Este modelo resuelve esos problemas críticos de la siguiente manera:Eficiencia de Almacenamiento: El uso de 3FN evita repetir datos de clientes o productos en cada comprobante.Protección de Datos: Las llaves foráneas con ON DELETE RESTRICT previenen facturas huérfanas y borrados accidentales de clientes con historial.Validación Automática: Las restricciones CHECK actúan como primera línea de defensa contra errores humanos, prohibiendo cantidades negativas o precios en cero.


### 🛠️ Tecnologías utilizadas
PostgreSQL |
SQL

### 🚀 Instrucciones de uso

Para inicializar y probar el sistema, ejecute los scripts en el orden secuencial que se detalla a continuación utilizando su herramienta preferida (CLI psql, pgAdmin, o DBeaver).

⚠️ Nota: Asegúrese de estar conectado a su instancia de PostgreSQL antes de comenzar.

Ejecutar schema.sql |
Ejecutar seed.sql |
Ejecutar report.sql

## 🏛️ Arquitectura del Modelo (DER)

A continuación se presenta la estructura de la base de datos y cómo se relacionan las tablas entre sí.

```mermaid
erDiagram
    CLIENTES ||--o{ VENTAS : "realiza"
    PRODUCTOS ||--o{ DETALLE_VENTA : "contiene"
    VENTAS ||--|{ DETALLE_VENTA : "posee"

    CLIENTES {
        int id_cliente PK "GENERATED ALWAYS AS IDENTITY"
        string nombre "NOT NULL"
        string email "NOT NULL, UNIQUE"
    }

    PRODUCTOS {
        int id_producto PK "GENERATED ALWAYS AS IDENTITY"
        string nombre "NOT NULL"
        numeric precio "NOT NULL, CHECK (> 0)"
    }

    VENTAS {
        int id_venta PK "GENERATED ALWAYS AS IDENTITY"
        date fecha "NOT NULL"
        int id_cliente FK "NOT NULL"
    }

    DETALLE_VENTA {
        int id_detalle PK "GENERATED ALWAYS AS IDENTITY"
        int id_venta FK "NOT NULL"
        int id_producto FK "NOT NULL"
        int cantidad "NOT NULL, CHECK (> 0)"
    }
