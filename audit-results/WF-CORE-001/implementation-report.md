# Implementación WF-CORE-001

Fecha: 2026-11-25. Alcance: bootstrap documental local para auditoría externa, sin aprobación de cierre.

Se crearon README, AGENTS, ARCHITECTURE, ROADMAP, BACKLOG, SETUP_STATUS, .gitignore, registro de tres pilotos, seis ADR, documento de hipótesis y directorios reservados con .gitkeep. El manifiesto contiene el inventario final. El prospecto fue leído íntegramente antes de comenzar la redacción; validate.ps1 realiza copia literal y comparación SHA256 con el original externo. No se modifica el original ni se copia el PDF.

Decisiones: el ticket concreto gobierna la estructura, laboratorio privado y numeración. El prospecto conserva su carácter estratégico. Coolify continúa propuesto; Hyper-V y conservación del stack de Karmica se documentan como decisiones de planificación. Nuevos repositorios se representan con null; no se inventan URLs. Backups preceden al despliegue dinámico. Los directorios de fábrica e infraestructura no contienen implementaciones.

Inspección inicial: carpeta vacía; git rev-parse informó que no existía repositorio en carpeta ni ancestros. No se encontraron AGENTS.md en C:\, C:\Dev ni C:\Dev\WebsiteFactory. El ejecutor restringido falló con setup refresh had errors; las lecturas y la ejecución final se solicitaron mediante escalación explícita. apply_patch creó archivos dentro del repositorio.

Validaciones y resultados ejecutados: consultar validation-report.md y git-status.txt. La primera ejecución copió el prospecto e inicializó Git, pero falló al contar tickets porque Windows PowerShell interpretó el guion Unicode del script UTF-8 sin BOM con otra codificación. Se corrigió el patrón para usar solo ASCII y se repitió la validación. validate.ps1 conserva el procedimiento; si Git existe valida su raíz sin reinicializarlo. El manifiesto incluye su propia ruta y la del estado Git mediante archivos reservados antes de capturarlo; no incluye metadatos .git.

Limitaciones: no se incorporaron las evidencias externas de hardware; su estado es informado por PO. No se inspeccionó Karmica, WSL2, Docker, Hyper-V ni bases. No se verificaron ISO, versiones de productos, fuentes comerciales ni referencias web. Sin pruebas operativas: no hay aplicación o infraestructura implementada. No se instalaron herramientas ni se hicieron commits, pushes, staging o remotos.

Riesgos: capacidad no medida, host único, direcciones NAT variables, compatibilidad pendiente, hipótesis económicas sin validación. No se promete disponibilidad ni rentabilidad. La exclusión de archivos sensibles requiere revisión continua; no es garantía contra secretos insertados en texto.

Recuperación: los cambios son archivos nuevos y metadatos Git locales; no hay servicios ni datos que restaurar. Cualquier eliminación posterior requiere autorización y selección explícita de archivos. Pendiente: auditoría del arquitecto y aprobación del Product Owner. No continuar con otro ticket sin autorización expresa.

## Ampliación documental de metodología — 2026-11-25
- Lectura íntegra del original externo y de AGENTS/BACKLOG/ROADMAP/SETUP_STATUS realizada antes de editar.
- Se copió literalmente WORKFLOW y se alinearon referencias, estados y separación de roles. La sección 16 de la copia se conserva como snapshot histórico; BACKLOG y SETUP_STATUS registran el avance.
- Changelog de esta ampliación: incorporación de metodología v0.1 sin editarla; reglas operativas subordinadas al proceso; estados canónicos; flujo de auditoría/aprobación/integración; cuatro criterios adicionales y evidencias revisables de archivos nuevos. No se crea una nueva versión de la metodología ni se declara su aprobación final.
- WF-INFRA-001 y sus subtickets .1/.2: CERRADO histórico informado según WORKFLOW; incorporación de evidencia previa pendiente, sin nueva certificación local.
- No se efectuaron operaciones de infraestructura, cambios externos, staging, ramas nuevas, commits, pushes ni integración. Auditoría independiente y aprobación siguen pendientes.
- Evidencia revisable completa: delivery-contents.txt contiene rutas y contenido de todos los archivos de producto y scripts; excluye informes generados para evitar recursión. Es el manifiesto con contenidos previsto en WORKFLOW sección 8 para archivos sin commit inicial.
