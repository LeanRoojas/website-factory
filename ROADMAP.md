# Roadmap — prioridad vigente

Actualización del 2026-11-28 aprobada por PO. [Cierre de WF-INFRA-004/005](docs/audits/WF-INFRA-004-005-closeout.md) y [backlog](BACKLOG.md) contienen el detalle.

1. WF-INFRA-004 y WF-INFRA-005: CERRADOS FUNCIONALMENTE. Integración documental autorizada mediante el commit de cierre y push normal; efectiva después de verificar publicación e igualdad HEAD local/remoto. A integrada previamente en c2bbca6.
2. Siguiente tarea priorizada: WF-P002-001, portfolio personal estático, PENDIENTE de autorización y sin iniciar. Preparar contenido, diseño y criterios antes de implementar.
3. WF-P002-002: despliegue privado después del desarrollo aprobado y preparación del despliegue. Nombre reservado: portfolio.websitefactory.test. Check Connection de Coolify: PASS revalidado por PO; no es una dependencia pendiente.
4. Continuidad: carpintería y segundo despliegue; backups y restore en WF-INFRA-006 antes de Karmica; auditoría y despliegue de Karmica conservando su stack; capacidad y fábrica después de medir usos reales. Sin cambios automáticos a las dependencias históricas.

Pendientes no bloqueantes del cierre: versiones y digests reproducibles, healthcheck de prueba, revisión de seguridad para producción, backups y restauración, HTTPS y dominios públicos posteriores. La disponibilidad del laboratorio no autoriza nuevos despliegues, contrataciones o publicación pública.

La revisión es documental y focalizada, sin repetir pruebas ni generar ZIP. La autorización actual permite staging explícito de los seis documentos, commit y push de cierre; no cambia globalmente WORKFLOW ni autoriza iniciar WF-P002.

## Roadmap histórico

El texto siguiente se preserva sin cambios. Sus estados y permisos pertenecen a momentos anteriores y no sustituyen la prioridad vigente de arriba.

# Roadmap
El detalle autoritativo de objetivo, alcance, dependencias, estado y criterios de cada ticket está en [BACKLOG.md](BACKLOG.md). No hay fechas comprometidas.

Metodología rectora: [docs/WORKFLOW.md](docs/WORKFLOW.md). Las fases no conceden permisos: cada ticket pasa por implementación y validación, auditoría independiente, aprobación del PO, integración autorizada y verificación de cierre. LISTO PARA AUDITORÍA no equivale a APROBADO ni CERRADO. Los estados actuales se mantienen en BACKLOG, sin redefinirlos aquí.

1. Base: WF-INFRA-001 y subtickets históricos .1/.2 CERRADO según PO, con evidencias pendientes de incorporar; WF-CORE-001 y su remediación histórica WF-CORE-001.1 CERRADOS E INTEGRADOS en main mediante f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1, verificado. Registro definitivo mediante segundo commit documental autorizado, con chequeo de delta sin excepción. Auditoría: 14/14 criterios y 18/18 regresiones PASS; F01 resuelto, F02/F03 no bloqueantes DIFERIDOS. Excepción histórica limitada al primer commit: WF-CORE-001-WE-001. Registro en docs/audits/WF-CORE-001-final-audit.md.
2. Laboratorio: WF-INFRA-002 → WF-INFRA-003 → WF-INFRA-004 → WF-INFRA-005. WF-INFRA-002 CERRADO Y PUBLICADO al verificar publicación del cierre, PENDIENTE DE VERIFICACIÓN EXTERNA DEL CIERRE. A y B.1 cerradas e integradas; B completado y verificado localmente con Verify 21/21 e idempotencia real sin operaciones/recursos nuevos, VM Off e inventarios idénticos. Se conserva el VerificationFailed inicial de B. WF-INFRA-003 permanece pendiente y sin autorización, con autenticidad oficial de ISO como precondición pendiente; los demás trabajos siguen pendientes.
3. Pilotos estáticos: WF-P002-001 → WF-P002-002; WF-P003-001 → WF-P003-002. Desarrollo después del bootstrap aprobado; despliegues después de redes. Todos pendientes.
4. Recuperación y dinámico: WF-P001-001 puede planificarse después del bootstrap; WF-INFRA-006 después del segundo despliegue; WF-P001-002 después de auditoría, redes y recuperación. Todos pendientes.
5. Medición: WF-INFRA-007 después de tres pilotos y recuperación. Pendiente.
6. Fábrica: WF-FACTORY-001 después de pilotos estáticos; WF-FACTORY-002 después de biblioteca y benchmark. Pendientes.

Hito de repositorio WF-CORE-002: CERRADO Y PUBLICADO con autorización expresa del PO, efectivo tras publicar y verificar el commit documental de registro. Repositorio privado LeanRoojas/website-factory, main y origin/main; baseline original publicado sin reescritura. El preflight, publicación y cierre se registran en BACKLOG.md y en el informe externo WF-CORE-002-final-closeout.md. Este hito no autoriza infraestructura, Actions ni despliegues.

Cada fase requiere evidencia y auditoría antes de aprobación. La dependencia de backups antes de desplegar Karmica protege su persistencia; no se migra una base existente para probar el laboratorio. No se continúa con WF-INFRA-002 sin aprobación expresa.


## WF-INFRA-003 — Estado vigente por aprobación del PO

Esta sección actualiza las referencias históricas anteriores a WF-INFRA-003 pendiente. WF-INFRA-002 fue cerrado, publicado y verificado independientemente según el contexto aprobado. WF-INFRA-003.A: auditoría favorable aprobada; CERRADO E INTEGRADO efectivo tras publicar y verificar el commit autorizado. Registro: docs/audits/WF-INFRA-003.A-final-audit.md. ISO exacta autenticada mediante firma y checksum oficiales, Verify Conformant 21/21, VM Off e identidades originales preservadas.

WF-INFRA-003.B autorizado exclusivamente para instalación manual supervisada, después de verificar integración de A y el segundo commit documental de perfil aprobado. No se declara Ubuntu instalado ni B completada. Repetir preflight y capacidad; credenciales solo por consola del PO. WF-INFRA-003.C (claves SSH y validación remota), Docker Engine, Coolify y Traefik permanecen sin autorización. No ejecutar Apply.

## WF-INFRA-003.B — Cierre aprobado y transición autorizada a C

Esta sección actualiza estados históricos anteriores. B: CERRADO E INTEGRADO efectivo tras publicar/verificar el commit autorizado. Auditoría independiente favorable aprobada por PO: 12 PASS, 1 N/A por OpenSSH diferido a C, cero bloqueantes, 27 hashes y ocho capturas revisados. Registro: docs/audits/WF-INFRA-003.B-final-audit.md. Ubuntu 24.04.5 LTS instalado/operativo; identidad VM/VHDX, 4 vCPU/8 GiB/80 GiB y Secure Boot preservados. GPT/EFI/ext4 sin LVM/LUKS, swapfile 4 GiB aprobado; entrada UEFI Ubuntu primero aprobada, DVD vacío y arranque desde disco confirmado.

WF-INFRA-003.C: AUTORIZADO solo después de verificar integración/publicación de B. OpenSSH seguro y clave Ed25519 dedicada con passphrase local del PO, sin habilitar autenticación remota insegura durante instalación. Las nuevas evidencias/runbook de C no se publicarán antes de auditoría. No se declara C implementado. D y Docker Engine/Coolify/Traefik permanecen sin autorización. Sin reiniciar VM, Apply ni cambios en proyectos externos.

## WF-INFRA-003.C — Integración aprobada y D autorizado

Estado de C: CERRADO E INTEGRADO efectivo al publicar y verificar el commit autorizado. Auditoría independiente favorable aprobada: 15/15 conformes, 42 hashes, 12 capturas y 41 archivos reconstruidos; sin bloqueantes. Registro: docs/audits/WF-INFRA-003.C-final-audit.md. F01 exige preservar los 43 archivos originales y cached check 0; F02 IP DHCP y F03 persistencia se validan en D; F04 sudo con intervención humana aceptado por diseño.

D: AUTORIZADO solo después de verificar integración/publicación de C. Un único reinicio limpio del invitado, preflight, Boot ID distinto, reconexión con identidad estricta, regresiones de seguridad y dos muestras de recursos sin carga. No modificar claves/políticas/servicios, hardware/swap/redes ni reparar SSH automáticamente. PO interviene en sudo; no NOPASSWD.

WF-INFRA-003 padre permanece EN CURSO, pendiente de auditoría independiente de D y cierre final. No declarar cerrado el padre ni iniciar WF-INFRA-004. Evidencias/runbook nuevos de D no se publicarán antes de auditoría.

## WF-INFRA-003 — Cierre definitivo autorizado

Esta sección actualiza el estado vigente; los registros previos describen sus etapas históricas. A, B y C: CERRADOS E INTEGRADOS. D: auditoría independiente favorable aprobada, 14/14 conformes, integración/publicación autorizadas. D queda CERRADO E INTEGRADO y el padre WF-INFRA-003 queda CERRADO Y PUBLICADO — PENDIENTE DE VERIFICACIÓN EXTERNA DEL CIERRE, efectivo únicamente tras verificar publicación del commit de cierre, igualdad HEAD local/remoto, privacidad, árbol limpio e índice vacío. Registro: docs/audits/WF-INFRA-003.D-final-audit.md; SHA definitivo e informe de publicación fuera del repo en lab/exports/WF-INFRA-003-final-closeout.md.

Criterios consolidados satisfechos: ISO/versión verificadas, Ubuntu operativo, SSH desde Windows, credenciales fuera de Git, acceso privado y persistencia tras reboot. OpenSSH diferido de B a C permanece N/A autorizado históricamente, no reescrito. 39 archivos de D y runbook server-validation.md preservados byte por byte; sus estados pendientes son históricos.

Último estado validado: WF-SERVER-01 Running, VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619, DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D. Ubuntu 24.04.5 LTS/kernel 6.8.0-151-generic, wf-server-01/wfadmin, 4 vCPU/8 GiB fijos/VHDX dinámico80 GiB, GPT/EFI/ext4/swap4 GiB, zona Tucumán, Default Switch, Secure Boot, DVD vacío, UEFI Ubuntu primero. IP última172.19.119.149 dinámica; alias wf-server-01 con autenticación exclusivamente por clave. No nueva ejecución de infraestructura durante cierre.

Baseline 0 pasivo (Ubuntu + OpenSSH, sin Docker/Coolify), segunda muestra histórica: RAM456,9 MiB usada/7,31 GiB disponible; raíz6,79 GiB usada/66,40 GiB disponible; swap0; load0/0/0; VHDX físico7,35 GiB; cero unidades fallidas; host RAM9,02 GiB libre/disco264,94 GiB libre. Referencias: audit-results/WF-INFRA-003.D/resource-baseline.json y resource-baseline.md. No capacidad máxima ni SLA.

Observaciones: F01 resuelto al verificar39/39 blobs y cachedcheck0; F02 DHCP aceptado temporalmente, evaluar direccionamiento/nombres en WF-INFRA-005 (PENDIENTE); F03 recuperación sin tiempo exacto aceptada; F04 baseline pasivo aceptado; F05 revisar35 actualizaciones históricas, seguridad y necesidad de reinicio en preflight WF-INFRA-004; F06 verificación externa GitHub limitada, cierre pendiente de revisión externa. WF-INFRA-004 permanece PENDIENTE Y SIN AUTORIZACIÓN; no se ejecutan actualizaciones ni servicios adicionales. WF-INFRA-005 pendiente. No cambios arquitectónicos, SSH/sudo, red, hardware, WSL/Docker/Karmica ni paquetes en este cierre.

## WF-INFRA-004 — Integración aprobada de A y transición condicionada a B

Esta sección actualiza las referencias históricas anteriores a WF-INFRA-004 pendiente. El PO aprobó la auditoría independiente de A: 15/15 criterios, 57/57 archivos íntegros, 56/56 hashes, 52/52 reconstruidos; 24 diferencias exclusivamente CRLF, sin diferencias de contenido. A queda CERRADO E INTEGRADO efectivo solo después de verificar commit/publicación, igualdad HEAD local/remoto, privacidad y árbol/índice limpios. Registro: docs/audits/WF-INFRA-004.A-final-audit.md. Evidencias y runbooks auditados preservados byte por byte mediante .gitattributes específico autorizado; cached check0 y blobs deben comprobarse antes de commit.

B está LISTO PARA EJECUTAR por autorización expresa, pero no puede comenzar antes de verificar integración de A. Alcance: checkpoint único de producción sin fallback, mantenimiento Ubuntu con aprobación del conjunto exacto simulado, eventual reinicio únicamente con confirmación PO, Docker APT oficial y pruebas descartables limitadas. Perfil: docs/architecture/docker-engine-approved-profile.md. B no se declara instalado, operativo ni cerrado en este registro. Evidencias nuevas de B no se publican antes de auditoría.

WF-INFRA-004 padre permanece EN CURSO; C/D/E PENDIENTES y sin autorización. No Coolify/Traefik, cuentas de servicio, cambios SSH/sudo, WSL/Docker Desktop/Karmica o exposición pública. F02 asociación de adaptador, F03 actualizaciones/SQLite, F04 redes no activas (riesgo temporal aceptado y sujeto a rutas vigentes), F05 runtime/dependencias y F07 recuperación se verifican en B; F06 identidad/dashboard/proxy/filtrado en C/D; F08 publicación mediante Git/API local por limitación independiente. No se modifican dependencias o criterios de otros tickets.
