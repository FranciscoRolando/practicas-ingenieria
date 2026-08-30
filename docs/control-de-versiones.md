# Control de Versiones (Git, GitHub y SVN)

Convenciones de versionado aplicadas en proyectos enterprise (banca, fintech, gobierno y consultoría) y en la coordinación de equipos.

## Git / GitHub

- **Ramas:** convención descriptiva (`feature/`, `fix/`, `hotfix/`).
- **Commits:** mensajes cortos y orientados a la intención del cambio.
- **Integración:** revisión mediante pull request antes de fusionar.
- **Colaboración:** el flujo Git Flow simplificado o trunk-based según el ciclo del proyecto.
- **Productividad:** apoyo con herramientas de asistencia y revisión (por ejemplo, Git Copilot) para iterar y detectar cambios pendientes.

## SVN

- Estructura estándar `trunk` / `branches` / `tags`.
- Uso de *merge tracking* para mantener ramas sincronizadas.
- Versionado de artefactos además de código cuando el proyecto lo requiere.

## Buenas prácticas

- Nunca versionar secretos, credenciales ni datos sensibles.
- Definir convenciones al inicio del proyecto y documentarlas en el repositorio.
- Garantizar que todo cambio esté asociado a un requerimiento o issue.