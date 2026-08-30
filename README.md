# Ingeniería · Prácticas y Estándares de Desarrollo de Software

**Rol:** Transversal (aplicación en equipos liderados y proyectos de la experiencia profesional)

> Documentación práctica de estándares y buenas prácticas aplicadas en equipos de desarrollo: gestión de procesos, modelado, control de versiones, integración continua y calidad. Repositorio documental y de difusión.

## Objetivo

Compartir las prácticas de ingeniería de software aplicadas de forma consistente en proyectos del sector bancario, fintech, gobierno y consultoría: procesos CMMI Dev 2, Scrum, modelado UML/BPMN, control de versiones, CI/CD y garantía de calidad.

## Contenido

| Documento | Tema |
|-----------|------|
| `docs/uml-bpmn.md` | Modelado de requisitos: casos de uso, clases, secuencia y BPMN. |
| `docs/cmmi-dev2.md` | Procesos y artefactos bajo CMMI Dev 2 por fases de desarrollo. |
| `docs/scrum-agil.md` | Scrum: roles, eventos y artefactos en la operación diaria. |
| `docs/control-de-versiones.md` | Git, GitHub y SVN: flujos y convenciones de versionado. |
| `docs/ci-cd.md` | Integración y despliegue continuos (Jenkins, pipelines y calidad). |
| `docs/calidad-y-code-review.md` | Pruebas, auditoría de código y revisión de cambios. |

## Stack tecnológico

`UML` · `BPMN` · `CMMI Dev 2` · `Scrum` · `Git` · `GitHub` · `Git Copilot` · `SVN` · `Jenkins` · `CI/CD` · `Jira` · `Trello` · `Pruebas Unitarias/Integración/E2E` · `Auditoría de código` · `Testing Automatizado` · `Metodologías Ágiles (Scrum/CMMI)` · `Integración Continua`

## Estructura del repositorio

```
├── docs/
│   ├── uml-bpmn.md                 # Modelado UML y BPMN
│   ├── cmmi-dev2.md                # Procesos y artefactos CMMI Dev 2
│   ├── scrum-agil.md               # Scrum en la operación diaria
│   ├── control-de-versiones.md     # Git/GitHub/SVN y convenciones
│   ├── ci-cd.md                    # Jenkins y quality gates
│   ├── calidad-y-code-review.md    # Pruebas y revisión de cambios
│   └── ARCHITECTURE.md             # Cómo se componen las prácticas
├── Jenkinsfile                     # Pipeline declarativo de referencia (Java/Spring)
├── ejemplos/github-actions/
│   ├── ci-java.yaml                # Plantilla de CI en GitHub Actions
│   └── cd-aks.yaml                 # Plantilla de despliegue a AKS
├── git-hooks/
│   ├── pre-commit                  # Gancho: espacios finales + escaneo de secretos
│   └── instalar.sh                 # Instala los ganchos en .git/hooks
├── .editorconfig                   # Convenciones de estilo compartidas
├── README.md
├── LICENSE
├── SECURITY.md
├── CONTRIBUTING.md
└── .gitignore
```

## Cómo usar

1. **Ganchos de git** (en cualquier proyecto del equipo):

   ```bash
   ./git-hooks/instalar.sh
   ```

2. **CI** en GitHub Actions: copia `ejemplos/github-actions/ci-java.yaml`
   a `.github/workflows/ci.yml` del proyecto.

3. **Pipeline en Jenkins**: utiliza `Jenkinsfile` como base declarativa;
   ajusta las herramientas (JDK/Maven) y las credenciales del entorno.

4. **Despliegue a AKS**: `ejemplos/github-actions/cd-aks.yaml` con
   Workload Identity o service principal como secreto en el repositorio.

Los detalles de procesos y estándares están en `docs/` y en
`docs/ARCHITECTURE.md`.