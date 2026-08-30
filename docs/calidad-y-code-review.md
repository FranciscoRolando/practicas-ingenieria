# Calidad y Code Review

Estrategia de aseguramiento de calidad aplicada al liderar equipos de desarrollo, incluyendo auditoría de microservicios.

## Niveles de calidad

### Pruebas

- **Unitarias:** verifican el comportamiento de unidades aisladas.
- **Integración:** verifican la interacción entre componentes y el acceso a datos.
- **End-to-end:** validan los flujos críticos de negocio.

### Auditoría de código

- Revisión sistemática de los microservicios del equipo para detectar deudas técnicas e inconsistencias.
- Check de estándares: patrones de diseño, SOLID, Clean Code y lineamientos de versionamiento.

### Revisión de cambios (code review)

- Todo cambio se revisa por al menos un par antes de integrarse.
- Checklist mínimo: propósito del cambio, cobertura de pruebas, impacto en datos, cumplimiento de estándares.

## Práctica en equipo

- Definición de lineamientos de desarrollo y versionamiento de servicios al inicio del trabajo.
- Sesiones de auditoría periódica con retroalimentación accionable.
- Automatización de la verificación mínima en el pipeline para liberar la revisión humana a puntos de valor.