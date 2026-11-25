# Website Factory — Metodología de trabajo

| Campo | Valor |
|---|---|
| Versión | 0.1 |
| Fecha | 2026-11-25 |
| Estado | Baseline inicial propuesta para adopción |
| Responsable de aprobación | Product Owner |
| Ubicación prevista | `docs/WORKFLOW.md` en el repositorio central |
| Ámbito | Negocio, ingeniería, infraestructura y proyectos piloto de Website Factory |

## 1. Propósito

Construir Website Factory como una plataforma de ingeniería para producir, desplegar y mantener sitios web personalizados de manera escalable, con agentes de IA y supervisión humana. La velocidad de ejecución no debe comprometer la calidad, la seguridad, la trazabilidad ni la capacidad de reproducir la infraestructura.

El método separa planificación, implementación, auditoría y aprobación. El objetivo no es maximizar la documentación, sino obtener resultados verificables con el mínimo proceso necesario.

## 2. Roles y responsabilidades

| Rol | Responsabilidad | Límite |
|---|---|---|
| Product Owner (usuario) | Define prioridades, alcance, presupuesto y decisiones de negocio. Aprueba cambios y riesgos. | Es la autoridad final para aceptar trabajo, cambios destructivos y publicaciones. |
| Arquitecto / auditor (proyecto ChatGPT) | Diseña tickets, propone arquitectura, revisa evidencias, identifica riesgos y recomienda aceptación o corrección. | No afirma haber ejecutado pruebas locales ni sustituye la aprobación humana. |
| Agente de implementación (local) | Inspecciona el entorno, implementa el alcance autorizado, ejecuta pruebas y entrega evidencias. | No amplía el alcance, modifica otros proyectos, publica ni realiza commits sin autorización. |
| Git y documentación | Registran versiones, decisiones, estados y cambios aprobados. | No sustituyen evidencias de ejecución ni contienen secretos. |

El mismo agente puede intervenir en varios tickets, pero una revisión del propio agente no sustituye la auditoría independiente. El auditor puede pedir una comprobación adicional y el Product Owner puede exigir revisión manual.

## 3. Espacios de trabajo

```text
C:\Dev\WebsiteFactory\
├── docs\                    # Prospecto fundacional original (PDF y MD)
├── website-factory\         # Repositorio central de ingeniería
│   ├── AGENTS.md
│   ├── README.md
│   ├── ARCHITECTURE.md
│   ├── ROADMAP.md
│   ├── BACKLOG.md
│   ├── SETUP_STATUS.md
│   ├── docs\
│   │   ├── WORKFLOW.md
│   │   ├── business\
│   │   ├── adr\
│   │   └── runbooks\
│   ├── infrastructure\
│   ├── factory\
│   ├── registry\
│   ├── agent-workflows\
│   └── audit-results\
├── client-projects\         # Repositorios independientes, cuando se creen
└── lab\                     # VMs, backups y exports fuera de Git
```

ISO compartida: `C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso`.

Karmica conserva su repositorio y ubicación de trabajo actuales. El repositorio central registra sus referencias y contratos de integración, pero no absorbe ni modifica su código sin un ticket autorizado para ese proyecto.

El proyecto de ChatGPT es el espacio estratégico y de auditoría; el repositorio local es la fuente de verdad técnica una vez aprobados y versionados los cambios. Las conversaciones no reemplazan el historial Git ni las decisiones documentadas.

## 4. Fuentes de verdad y resolución de conflictos

- El prospecto fundacional conserva las hipótesis y objetivos originales de negocio. Las modificaciones posteriores se registran sin alterar silenciosamente el original.
- `ARCHITECTURE.md` y los ADR aceptados gobiernan las decisiones de arquitectura vigentes; `WORKFLOW.md` gobierna el proceso; `AGENTS.md` traduce esas reglas en instrucciones operativas.
- `ROADMAP.md` define prioridades y fases; `BACKLOG.md` contiene los tickets y sus estados; `SETUP_STATUS.md` distingue lo existente, lo verificado y lo pendiente.
- El ticket autorizado delimita el cambio concreto. No puede contradecir decisiones aceptadas sin una revisión explícita.
- Si existe una contradicción, falta un permiso, aparece un riesgo no previsto o se necesita ampliar el alcance: **STOP**, registrar el hallazgo y solicitar decisión humana. No resolver la contradicción por cuenta propia.

## 5. Ciclo de ejecución

```mermaid
flowchart TD
    A[Planificación y diseño del ticket] --> B[Autorización del alcance]
    B --> C[Implementación local]
    C --> D[Validación y entrega de evidencias]
    D --> E[Auditoría independiente]
    E --> F{Resultado}
    F -->|Cambios requeridos| C
    F -->|Bloqueado| G[Resolución humana]
    G --> B
    F -->|Recomendado para aprobación| H[Aprobación del Product Owner]
    H --> I[Commit autorizado]
    I --> J[Verificación y cierre]
```

### 5.1. Planificación

El arquitecto prepara un ticket a partir del backlog y del estado real del proyecto. El Product Owner autoriza su ejecución. Cada ticket debe incluir:

- Identificador único, objetivo, contexto y dependencias.
- Alcance permitido y exclusiones explícitas.
- Archivos o recursos afectados, cuando se conozcan.
- Criterios de aceptación verificables.
- Validaciones requeridas y evidencias proporcionales al riesgo.
- Estrategia de reversión cuando existan cambios operativos o persistentes.

### 5.2. Preflight e implementación

El agente lee `AGENTS.md`, el ticket y los documentos relevantes, confirma directorio y repositorio, rama, estado Git y dependencias. No debe sobreescribir cambios previos ajenos al ticket. Si detecta un árbol de trabajo con modificaciones no relacionadas, debe identificarlas y preservar su contenido; detenerse si no puede aislar el trabajo.

Implementa el cambio más pequeño que satisfaga los criterios. Los scripts de infraestructura deben ser reproducibles, parametrizados cuando sea necesario, con precondiciones claras, manejo de errores y comportamiento seguro ante ejecuciones repetidas. Si una operación no puede ser idempotente, debe declararlo y documentar su recuperación.

### 5.3. Validación y entrega

El agente ejecuta las verificaciones requeridas y registra comandos, códigos de salida, resultados y limitaciones. Debe distinguir pruebas ejecutadas de pruebas no ejecutadas. Entrega los cambios y evidencias con estado **LISTO PARA AUDITORÍA**; eso no significa que el ticket esté aprobado.

### 5.4. Auditoría independiente

El auditor compara el alcance, los criterios y las evidencias con el cambio real. Revisa el diff, incluyendo archivos nuevos, y solicita únicamente las pruebas o correcciones necesarias. Un informe narrativo del agente no basta para certificar un resultado técnico.

Resultados posibles:

| Resultado | Consecuencia |
|---|---|
| RECOMENDADO PARA APROBACIÓN | El Product Owner puede autorizar integración. |
| CAMBIOS REQUERIDOS | Se devuelve el ticket con hallazgos concretos y pruebas de regresión. |
| BLOQUEADO | Falta evidencia, permiso, dependencia o resolución de un riesgo. |

La revisión de una corrección se concentra en el delta y sus regresiones; no se repite una auditoría completa sin motivo.

### 5.5. Aprobación, integración y cierre

El Product Owner aprueba explícitamente el alcance revisado. Solo entonces se autoriza el commit correspondiente; un push, merge o despliegue requiere autorización cuando corresponda. El agente registra hash del commit, estado Git final y actualiza el estado del ticket según el alcance autorizado. Si la integración altera el contenido revisado, debe volver a auditarse el delta.

Un ticket se cierra cuando se cumplieron sus criterios, se resolvieron los hallazgos, existe aprobación y se registró el resultado final. No iniciar el siguiente ticket sin autorización.

## 6. Estados de trabajo

| Estado | Significado |
|---|---|
| PENDIENTE | Identificado en el backlog; no autorizado para ejecución. |
| LISTO PARA EJECUTAR | Alcance y dependencias definidos; autorizado por el Product Owner. |
| EN CURSO | Implementación o validación activa. |
| LISTO PARA AUDITORÍA | Entrega y evidencias disponibles. |
| CAMBIOS REQUERIDOS | Auditoría solicita correcciones. |
| BLOQUEADO | No puede continuar de manera segura o verificable. |
| RECOMENDADO PARA APROBACIÓN | Auditoría favorable; falta aprobación humana. |
| APROBADO | Product Owner acepta el trabajo; integración pendiente si aplica. |
| CERRADO | Integración y registro final verificados, o cierre documental explícito. |
| DIFERIDO / CANCELADO | Decisión explícita de posponer o abandonar el ticket. |

## 7. Convenciones de tickets y Git

Familias iniciales: `WF-CORE-NNN`, `WF-INFRA-NNN`, `WF-P001-NNN` (Karmica), `WF-P002-NNN` (Portfolio), `WF-P003-NNN` (Carpintería), `WF-FACTORY-NNN`. Mantener los identificadores históricos y no reutilizar números. Se permiten subtickets para ajustes aislados, sin renumerar tickets aprobados.

Como convención inicial propuesta, utilizar ramas `work/wf-infra-002-descripcion` y commits `WF-INFRA-002: descripcion breve`. Adaptarse a las reglas ya vigentes de cada repositorio piloto. No crear ramas, cambiar de rama con trabajo ajeno pendiente, hacer staging, commit, push, merge, reset destructivo ni reescribir historial sin la autorización correspondiente. No usar `git add .` indiscriminadamente. Revisar el diff completo antes de integrar.

## 8. Evidencias y criterios de auditoría

Ubicación por defecto: `audit-results/<TICKET>/`.

| Evidencia | Contenido |
|---|---|
| `implementation-report.md` | Cambios, decisiones, alcance, riesgos y pendientes. |
| `validation-report.md` | Comandos ejecutados, resultados y pruebas omitidas con motivo. |
| `files-manifest.txt` | Archivos agregados, modificados y eliminados. |
| `git-status.txt` | Rama, base y estado Git al entregar. |
| `acceptance-checklist.md` | Cada criterio con PASS, FAIL, BLOCKED o N/A justificado. |
| Diff o parche de entrega | Cambios revisables, incluidos archivos nuevos. |

Adjuntar logs focalizados, resultados de pruebas, capturas o métricas cuando aporten evidencia. Para un ticket documental sencillo, combinar informes si el ticket lo autoriza. En WF-CORE-001 se mantienen los cinco informes explícitamente requeridos. El diff debe cubrir archivos nuevos incluso si Git aún no tiene commit inicial; se puede usar un manifiesto con contenidos o `git diff --no-index` de archivos nuevos contra un archivo vacío, sin hacer staging no autorizado. Los archivos de evidencia no deben crecer recursivamente ni duplicar secretos o artefactos masivos.

Revisión por criterio: PASS solo cuando existe evidencia suficiente; FAIL cuando la verificación contradice el criterio; BLOCKED cuando falta una precondición; N/A solo si el criterio realmente no aplica y se justifica. Un criterio obligatorio fallido o bloqueado impide recomendar aprobación.

Severidades propuestas: crítico (riesgo inmediato de pérdida, exposición o daño), alto (incumplimiento funcional, de seguridad o integridad), medio (riesgo relevante o mantenibilidad) y bajo (mejora no bloqueante). Los hallazgos críticos, altos o que incumplan criterios obligatorios bloquean la aceptación hasta resolverse. Las mejoras menores pueden diferirse con registro y aprobación humana.

## 9. Protección del entorno e infraestructura

- No modificar recursos fuera del ticket; no detener contenedores, eliminar VMs, volúmenes o datos, ni alterar redes globales sin autorización específica.
- Preservar Docker Desktop, Ubuntu WSL2 y las dos bases PostgreSQL locales de Karmica. No utilizar limpieza global de Docker como parte del aprovisionamiento del laboratorio.
- No almacenar tokens, claves SSH privadas, contraseñas, `.env` reales, datos de clientes ni logs sensibles en Git o en entregas de auditoría. Usar ejemplos sin secretos y referencias al almacén de credenciales.
- Mantener VHDX, ISO, backups, checkpoints y exportaciones de VMs fuera del repositorio. Definir `.gitignore` y verificar el estado Git.
- No exponer la VM ni servicios al público durante el laboratorio. Las credenciales y accesos de agentes deben aplicar mínimo privilegio.
- Antes de operaciones sobre datos o infraestructura persistente: identificar destino, evaluar impacto, comprobar backups y plan de restauración cuando aplique. No aplicar operaciones destructivas automáticamente.
- Documentar parámetros, comandos y verificaciones de infraestructura. Una futura reconstrucción limpia debe depender de código, configuración, backups y credenciales autorizadas, no de pasos recordados informalmente.

## 10. Baseline actual del laboratorio

Estado informado por el Product Owner: auditoría de hardware y virtualización completada; Hyper-V sin VMs tradicionales después de eliminar el laboratorio obsoleto; 274,46 GB libres en la última medición. WSL2 y Docker Desktop se conservan. Estos valores son una captura histórica, no una garantía de disponibilidad actual.

| Recurso | Objetivo acordado para el laboratorio (pendiente de implementar) |
|---|---|
| VM | `WF-SERVER-01`, Hyper-V generación 2 |
| Sistema | Ubuntu Server 24.04.5 LTS, ISO local existente |
| CPU / RAM | 4 vCPU / 8 GB fija |
| Disco | VHDX dinámico, capacidad máxima 80 GB |
| Ubicación | `C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01` |
| Red | Default Switch, NAT privada; sin exposición pública |
| Arranque | Secure Boot compatible con Linux; sin inicio ni checkpoints automáticos |
| Servicios futuros | SSH, Docker Engine, Coolify y Traefik |

No se ha creado la VM ni instalado servicios como parte de esta metodología. Verificar memoria disponible, ISO, rutas, permisos y red en el ticket de aprovisionamiento. Los 8 GB son un objetivo de prueba sujeto a mediciones, no capacidad certificada.

## 11. Proyectos piloto y decisiones de producto

| ID | Proyecto | Estrategia inicial |
|---|---|---|
| WF-P001 | Karmica E-commerce | Conservar Next.js, React, TypeScript, PostgreSQL, Prisma y pnpm. Auditar y contenerizar en un ticket propio. |
| WF-P002 | Portfolio personal | Landing estática, Astro + Tailwind como propuesta inicial. |
| WF-P003 | Carpintería | Showroom estático, Astro + Tailwind como propuesta inicial. |

Primero construir y desplegar sitios reales, medir el proceso y después extraer componentes y automatizar la generación. No imponer Astro a aplicaciones existentes ni introducir infraestructura distribuida sin necesidad demostrada.

Las hipótesis de precios, leads, conversión y costos del prospecto son hipótesis hasta validación. Los cambios de estrategia comercial se documentan con evidencia, impacto y aprobación. Las demos comerciales no deben confundirse con sitios oficiales ni exponerse sin controles y autorización apropiados.

## 12. Plantilla de ticket

```markdown
# WF-AREA-NNN — Título

## Contexto y objetivo
## Dependencias y precondiciones
## Alcance autorizado
## Fuera de alcance
## Entregables
## Criterios de aceptación verificables
## Validaciones y evidencias requeridas
## Riesgos, impacto y rollback (si aplica)
## Condición de parada
## Estado inicial y autorización
```

## 13. Plantilla de entrega del agente

```markdown
# WF-AREA-NNN — LISTO PARA AUDITORÍA

- Repositorio / rama / base:
- Alcance implementado:
- Archivos modificados, nuevos o eliminados:
- Validaciones ejecutadas y resultados:
- Criterios de aceptación (PASS / FAIL / BLOCKED / N/A):
- Evidencias y ubicación del diff:
- Riesgos, desviaciones y pendientes:
- Operaciones externas o destructivas realizadas (o ninguna):
- Commit / push / despliegue: no ejecutados, salvo autorización explícita.
```

## 14. Plantilla de auditoría

```markdown
# Auditoría — WF-AREA-NNN

## Resultado
RECOMENDADO PARA APROBACIÓN / CAMBIOS REQUERIDOS / BLOQUEADO

## Alcance y evidencias revisadas
## Criterios verificados y limitaciones de la revisión
## Hallazgos (severidad, archivo/recurso, evidencia e impacto)
## Correcciones y regresiones requeridas
## Riesgo residual y recomendación
## Próximo paso autorizado por el Product Owner (si existe)
```

## 15. Definición de terminado (DoD)

- [ ] Alcance implementado sin cambios ajenos.
- [ ] Criterios de aceptación obligatorios satisfechos con evidencia.
- [ ] Pruebas pertinentes ejecutadas y limitaciones declaradas.
- [ ] Documentación y decisiones actualizadas cuando corresponde.
- [ ] Sin secretos ni artefactos indebidos en el cambio.
- [ ] Auditoría independiente favorable y hallazgos bloqueantes resueltos.
- [ ] Aprobación humana explícita.
- [ ] Integración autorizada y estado final registrado (o cierre documental explícito).

## 16. Aplicación inmediata

WF-INFRA-001 (auditoría), WF-INFRA-001.1 (inventario) y WF-INFRA-001.2 (limpieza) se consideran completados según las evidencias aportadas en la conversación; quedan por incorporar al repositorio central. WF-CORE-001 (Project Bootstrap) es el próximo ticket; su ejecución aún no ha sido verificada. WF-INFRA-002 (aprovisionamiento Hyper-V) permanece pendiente hasta la aprobación de WF-CORE-001.

Incorporar este archivo como `docs/WORKFLOW.md` durante WF-CORE-001 mediante autorización expresa de esa ampliación documental; `AGENTS.md` debe referenciarlo y no duplicar reglas contradictorias. El original puede conservarse en el directorio externo de documentos del workspace. No implica ejecutar el aprovisionamiento ni modificar otros repositorios.

## 17. Evolución de la metodología

Modificar esta metodología mediante un ticket documental o de gobernanza, con changelog, justificación y aprobación. Aplicar cambios proporcionalmente al riesgo: un ajuste menor no requiere informes extensos, mientras que un despliegue, migración de datos o cambio de infraestructura exige controles más fuertes. El proceso debe reducir retrabajo y no convertirse en un producto burocrático.

| Versión | Cambio |
|---|---|
| 0.1 | Baseline inicial: roles, tickets, evidencias, auditoría, integración y límites del laboratorio. |
