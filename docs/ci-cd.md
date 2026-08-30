# Integración y Despliegue Continuos (CI/CD)

Práctica aplicada para automatizar build, pruebas y despliegues de microservicios en plataformas empresariales.

## Componentes de un pipeline

1. **Compilación:** build reproducible del artefacto.
2. **Pruebas:** unitarias, de integración y estáticas.
3. **Empaquetado:** imagen de contenedor (Docker) o artefacto desplegable.
4. **Despliegue:** a ambientes controlados (OpenShift/Kubernetes, servidores de aplicación).
5. **Notificación:** retroalimentación inmediata al equipo.

## Herramientas usadas

- **Jenkins:** pipelines para CI/CD de microservicios con despliegue automatizado.
- **GitHub Actions / Azure DevOps:** pipelines como código para integración continua.
- **Docker + OpenShift/Kubernetes:** empaquetado y orquestación de despliegues.

## Reglas prácticas

- Los pipelines son parte del repositorio (configuración como código).
- El despliegue a producción se gatilla de forma controlada (aprobación o envariación).
- Cada cambio pasa por las mismas etapas sin excepción: "si no pasan las pruebas, no se despliega".