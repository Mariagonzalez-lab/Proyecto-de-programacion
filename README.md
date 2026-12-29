## Resumen de Base de Datos y Evidencias

Este proyecto integra un formulario web interactivo en HTML5 para la captura de clientes y solicitudes de crédito[span_0](start_span)[span_0](end_span), respaldado por un modelo relacional de tres tablas (`clientes`, `solicitudes_credito` y `evaluaciones_credito`) y evidencias de prueba consolidadas en `unidad-1/`[span_1](start_span)[span_1](end_span).

* **Modelo relacional:** Relación `1:N` entre `clientes` y `solicitudes_credito`, y registro de evaluación en `evaluaciones_credito`.
* **Archivos SQL y esquema:** [`base-de-datos/schema.sql`](base-de-datos/schema.sql) y [`base-de-datos/esquema-tablas.md`](base-de-datos/esquema-tablas.md).
* **Evidencias de prueba:** [`unidad-1/resumen-unidad-1.md`](unidad-1/resumen-unidad-1.md).

```mermaid
erDiagram
    clientes ||--o{ solicitudes_credito : solicita
    solicitudes_credito ||--o{ evaluaciones_credito : genera

    clientes {
        int id_cliente PK
        string documento UK
        string nombre_completo
        string correo
        string telefono
        string tipo_cliente
        decimal ingresos_mensuales
    }

    solicitudes_credito {
        int id_solicitud PK
        int id_cliente FK
        string destino_credito
        decimal monto_solicitado
        int plazo_meses
        string estado
    }

    evaluaciones_credito {
        int id_evaluacion PK
        int id_solicitud FK
        decimal cuota_referencial
        boolean validacion_ok
    }
