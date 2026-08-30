# Modelado UML y BPMN

Aplicado en el análisis y diseño de sistemas bancarios, gubernamentales y empresariales, tanto como documentación técnica como base para la construcción.

## UML

### Diagramas más usados por fase

| Fase | Diagrama | Propósito |
|------|----------|-----------|
| Análisis | Casos de uso | Alcance funcional desde la perspectiva del usuario. |
| Análisis | Clases | Modelo conceptual y responsabilidades del dominio. |
| Diseño | Secuencia | Flujo de mensajes entre objetos para un caso de uso. |
| Diseño | Paquetes / Deploy | Organización de módulos y distribución física. |

### Casos de uso

- Cada caso de uso se documenta con: actores, precondiciones, flujo principal, flujos alternativos y postcondiciones.
- Los casos de uso alimentan el diseño de pruebas funcionales.

### Clase y secuencia

- El diagrama de clases define atributos, operaciones y relaciones (asociación, composición, herencia).
- El diagrama de secuencia valida que el flujo cubra el caso de uso completo antes de codificar.

## BPMN

- Se modela el proceso del negocio (blueprint) para alinear el sistema con la operación real.
- Se identifican responsables (carriles/lanes), eventos, tareas y reglas de decisión antes de la construcción del sistema.

## Relación con la construcción

- Los artefactos UML se traducen a patrones de diseño (DAO, DTO) y al modelo MVC.
- El modelado previo reduce ambigüedad de requisitos y facilita el mantenimiento.