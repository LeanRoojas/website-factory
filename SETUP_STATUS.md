# Estado de preparación
Fecha: 2026-11-25. WF-CORE-001 y subticket histórico WF-CORE-001.1: CERRADOS E INTEGRADOS tras aprobación expresa del Product Owner y verificación del primer commit local en main: f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1. Auditoría independiente favorable: 14/14 criterios, 18/18 regresiones PASS, F01 resuelto y F02/F03 no bloqueantes DIFERIDOS; su contenido detallado no fue aportado y no se corrige aquí. El registro definitivo se integra mediante segundo commit documental autorizado, con validación de su propio delta sin excepción.

Proceso rector: [docs/WORKFLOW.md](docs/WORKFLOW.md), copia literal autorizada del original externo. Su sección 16 describe la situación histórica anterior al bootstrap; este estado y BACKLOG registran el avance posterior sin alterar la copia original. Incorporación, uso y cierre aprobados por el PO, sin crear una nueva versión de la metodología; integración inicial verificada y registro final de cierre autorizado.

- Hardware y limpieza: completados según Product Owner; evidencias previas no adjuntadas al repositorio ni verificadas aquí.
- WF-INFRA-001, WF-INFRA-001.1 y WF-INFRA-001.2: CERRADO histórico informado conforme a WORKFLOW, sección 16; no implica nueva validación local. Los demás tickets futuros: PENDIENTE, sin autorización de ejecución.
- Repositorio: primer commit raíz f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1 en main, 41 archivos autorizados y todos los blobs verificados; working tree limpio tras la integración inicial y sin remotos. Las evidencias históricas se preservan sin sobrescribir. Este documento registra el cierre verificado mediante segundo commit exclusivamente documental, sin amend ni push; el hash final se entrega fuera del repositorio para evitar autorreferencia.
- Laboratorio, VM, SSH, Docker Engine en VM, Coolify y Traefik: no implementados.
- Portfolio y carpintería: planificados, sin repositorios informados.
- Karmica: existente y en desarrollo según Product Owner; sin inspección ni cambios.
- Fábrica, pipelines y operaciones: directorios reservados, sin código ejecutable.
- No hubo instalación, contratación, push ni creación de remoto. Integración local y registro documental de cierre autorizados; sin cambios de infraestructura ni proyectos externos.

Evidencias históricas: audit-results/WF-CORE-001/ y audit-results/WF-CORE-001.1/. Registro final de auditoría: docs/audits/WF-CORE-001-final-audit.md. Revalidación: 41/41 blobs del intento bloqueado coincidentes, 37/37 archivos aprobados preservados y 18/18 regresiones locales PASS. Chequeo global del primer commit: código real 2, no PASS; 292 diagnósticos históricos y cero nuevos, aceptados exclusivamente mediante WF-CORE-001-WE-001. El registro de excepción pasó su propio delta con código 0. Paquete histórico del intento bloqueado preservado: C:\Dev\WebsiteFactory\lab\exports\WF-CORE-001-closeout.zip. Evidencias definitivas: C:\Dev\WebsiteFactory\lab\exports\WF-CORE-001-final-closeout.zip.

Auditoría y aprobación comunicadas por el PO; primer commit integrado y verificado. El segundo commit solo registra este cierre y debe pasar su propio chequeo sin excepción. WF-INFRA-002 permanece PENDIENTE y sin autorización de ejecución. Sin acciones sobre infraestructura o pilotos.

## WF-CORE-002 — Repositorio remoto

Estado: CERRADO Y PUBLICADO por autorización expresa del PO; el cierre se hace efectivo después de publicar y verificar el commit documental de registro. Esta sección actualiza el estado operativo del remoto; las referencias anteriores a ausencia de remotos describen el cierre histórico de WF-CORE-001.

- URL: https://github.com/LeanRoojas/website-factory; origin: https://github.com/LeanRoojas/website-factory.git.
- Propietario y cuenta autenticada: LeanRoojas. Visibilidad PRIVATE, rama predeterminada main, upstream origin/main.
- Baseline publicado y comprobado mediante git ls-remote: 9646ffb59e92786243458a74d3aba2dcba6f4a26; root f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1 preservado. Sin amend ni force push. Ambos mantienen su autoría histórica; el nuevo commit usa LeanRoojas y su correo público configurado localmente.
- Preflight: raíz y rama correctas, working tree/staging limpios, sin remotos antes de crear origin, git fsck --full --strict con salida 0. Un blob no alcanzable informado por fsck no constituye corrupción; se revisó junto con los 35 blobs almacenados, sin detectarse contenido sensible ni artefactos prohibidos. La revisión por patrones es heurística.
- Incidente resuelto: colisión del wrapper PowerShell Git con el ejecutable; reanudación autorizada usando rutas explícitas de git.exe y gh.exe, sin funciones que oculten ejecutables ni cambios globales de PowerShell. Informe bloqueado preservado; no se agregan scripts permanentes.
- Publicación autorizada: push inicial del baseline y un commit documental limitado a README.md, BACKLOG.md, ROADMAP.md y SETUP_STATUS.md; su delta debe superar git diff --cached --check sin excepción. SHA final local/remoto, historial y estado Git se registran fuera del repositorio para evitar autorreferencia.
- Informe definitivo: C:\Dev\WebsiteFactory\lab\exports\WF-CORE-002-final-closeout.md. No se crearon Actions, secrets, deploy keys ni otros repositorios. Sin instalaciones ni cambios de infraestructura o pilotos. WF-INFRA-002 sigue PENDIENTE y sin ejecutar.

