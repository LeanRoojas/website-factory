# WF-INFRA-004.A — Auditoría favorable e integración autorizada

El Product Owner aprobó expresamente la auditoría independiente mediante el ticket «Integrate Architecture A & Docker Engine Installation B». Resultado: 15/15 criterios de preparación conformes, 57/57 archivos íntegros, 56/56 hashes comprobados y 52/52 archivos reconstruidos mediante git apply. Reconstrucción: 28 coincidencias exactas y 24 diferencias exclusivamente CRLF, sin diferencias de contenido. Sin hallazgos bloqueantes para cerrar A. La verificación del agente no sustituye esa auditoría.

Baseline anterior: main/origin/main, 1ad7b58cc7abdc4ea658f09312ad536f94e665ef, remoto privado LeanRoojas/website-factory. Paquete aprobado externo WF-INFRA-004.A-audit.zip: 203916bytes, 57archivos, SHA256 D2231ABC258B5736DF25E981DF05378E731268520FD4081D5F30F74D0B99E700. SHA256 del manifiesto: 422FFAB7A93C5B25CA1079B1B147ADEDA5934455E8FC94AE86AB5032CD87BAC0. Preintegración: 57/57 archivos locales coincidentes con el ZIP y 289/289 archivos históricos conservados antes de actualizar los tres documentos de estado autorizados.

## Observaciones y tratamiento aprobado

| ID | Observación | Tratamiento |
|---|---|---|
| F01 | 24 diferencias CRLF y whitespace de transcripciones | .gitattributes exclusivamente en audit-results/WF-INFRA-004.A con contenido expresamente autorizado. Preservar 57/57 originales en blobs y exigir cached check0, sin normalizar archivos ni cambiar configuración global |
| F02 | Identidad Hyper-V corroborada por evidencia administrativa PO | Asociación directa del adaptador y propiedades vigentes deben verificarse antes de B |
| F03 | Clasificación Ubuntu parcial | Revisar avisos aplicables, dependencias y advertencia SQLite antes de presentar el conjunto exacto al PO; no upgrade sin aprobación |
| F04 | Redes persistentes de motores detenidos y VPN desconectadas no verificadas | PO acepta riesgo residual temporal para B en laboratorio aislado, condicionado a inventario vigente sin conflictos; no iniciar motores ajenos |
| F05 | Versiones investigadas, compatibilidad efectiva NOT RUN | Revalidar APT autenticado, versiones/dependencias y runtime en B; no latest automático |
| F06 | Identidad de servicio/dashboard/proxy/filtrado pendientes | Reservados a C/D; no cuentas, claves, root remoto, Coolify o Traefik en B |
| F07 | Recuperación de B propuesta | Autoriza un checkpoint manual de producción, con ProductionOnly sin fallback y política restaurada; no equivale a backup; no restaurar/eliminar en B |
| F08 | Consulta independiente GitHub limitada por vinculación | Verificar publicación mediante Git/API local autenticada; no presentarla como comprobación independiente externa |

## Alcance de integración y cierre

Se autoriza publicar los 57 archivos de A preservados byte por byte, el .gitattributes específico, este registro, un perfil nuevo de decisiones B y actualizaciones mínimas de BACKLOG/ROADMAP/SETUP_STATUS. No modificar los runbooks auditados, ADR o evidencias originales. Commit autorizado: WF-INFRA-004.A: define hosting architecture and installation preflight. Push normal, sin reescritura.

A queda CERRADO E INTEGRADO únicamente tras verificar commit, publicación, igualdad HEAD local/remoto, privacidad y árbol/índice limpios. SHA y resultados reales se registran en el informe de integración de B después de completarse. El contenido histórico de A conserva sus estados de preparación previos; no se reescribe para simular instalación.

B solo comienza después de esa verificación. Autoriza mantenimiento aprobado, Docker convencional y pruebas descartables limitadas, bajo docker-engine-approved-profile.md y ticket. Actualización efectiva del conjunto simulado y eventual reinicio requieren las confirmaciones indicadas por el PO. Evidencias nuevas de B no se publican antes de auditoría. C permanece PENDIENTE y sin autorización. El padre WF-INFRA-004 sigue EN CURSO.
