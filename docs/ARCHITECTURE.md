# Arquitectura — Prácticas y Estándares de Ingeniería

## Propósito

Este repositorio no contiene un producto desplegable: contiene la
**caja de herramientas** de ingeniería que se aplica de forma consistente
en los repositorios del portafolio (banca, fintech, gobierno, edtech).
Reúne el *cómo* se desarrolla software en los equipos liderados.

## Componentes ejecutables

| Componente | Qué resuelve |
|------------|--------------|
| `Jenkinsfile` | Pipeline declarativo de referencia para Java/Spring (compilar, probar, calidad, empaquetar). |
| `ejemplos/github-actions/ci-java.yaml` | Plantilla de CI equivalente en GitHub Actions, con artefactos de reportes. |
| `ejemplos/github-actions/cd-aks.yaml` | Plantilla de despliegue a AKS con login de Azure y rollout. |
| `git-hooks/pre-commit` | Gancho que evita espacios finales y secretos en el repo. |
| `git-hooks/instalar.sh` | Instala los ganchos en `.git/hooks`. |
| `.editorconfig` | Convenciones de estilo compartidas (UTF-8, LF, alineación). |

## Documentación de referencia

`docs/` contiene las guías de procesos y estándares:

- **Modelado** (`uml-bpmn.md`): casos de uso, clases, secuencia y BPMN.
- **Procesos** (`cmmi-dev2.md`): fases y artefactos bajo CMMI Dev 2.
- **Metodología** (`scrum-agil.md`): roles, eventos y artefactos Scrum.
- **Versionado** (`control-de-versiones.md`): Git/GitHub/SVN, flujos y convenciones.
- **CD/CI** (`ci-cd.md`): Jenkins, pipelines y quality gates.
- **Calidad** (`calidad-y-code-review.md`): pruebas, auditoría y revisión de cambios.

## Flujo de trabajo recomendado

1. El desarrollador clona el proyecto e instala los ganchos
   (`./git-hooks/instalar.sh`).
2. Cada PR pasa las revisiones de `docs/calidad-y-code-review.md` y los
   checks de CI (plantilla `ci-java.yaml`).
3. En el corte de versión, el pipeline `Jenkinsfile` (o `cd-aks.yaml`)
   entrega el artefacto y, si aplica, despliega en el entorno objetivo.
4. La documentación de proceso se actualiza con los artefactos de
   `docs/cmmi-dev2.md` y `docs/uml-bpmn.md`.