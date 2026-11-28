# Estado de preparación — consolidación vigente

Fecha: 2026-11-28. WF-INFRA-004 y WF-INFRA-005 CERRADOS FUNCIONALMENTE por aprobación del Product Owner. Integración autorizada y efectiva después de verificar el commit publicado. Esta entrega no consulta ni modifica infraestructura ni repite pruebas. [Arquitectura](ARCHITECTURE.md), [operación](docs/runbooks/hosting-platform-operations.md) y [cierre consolidado](docs/audits/WF-INFRA-004-005-closeout.md).

- Git al inicio: main, HEAD c2bbca6a216f73a0a40697858c8dc2f216581b61, staging vacío. El PO autorizó archivar las cuatro evidencias históricas sin rastrear de B fuera del repositorio en C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-004.B-preflight-historical\, conservando su contenido. No forman parte de los seis documentos integrados ni acreditan la instalación manual posterior.
- Host/VM: Windows 10 Pro con Hyper-V, WF-SERVER-01, 4 vCPU, 8 GiB de RAM fija y VHDX dinámico de 80 GiB. Ubuntu Server 24.04 LTS, usuario wfadmin.
- Plataforma informada: Docker Engine/CLI 29.10.1, Containerd 2.4.2, Compose 5.8.1 y Buildx 0.39.1; Coolify con tag efectivo coolify:latest y versión informada 4.7.9; Sentinel 1.1.5. Traefik tag v3.8, PostgreSQL 15-alpine y Redis 7-alpine. Fijación reproducible de versiones y digests pendiente.
- Red: eth0 por Default Switch con DHCP e Internet; eth1 en WF-LAB-SWITCH, 10.50.0.10/24, sin gateway adicional, MAC 00:15:5d:01:68:03. Windows: 10.50.0.1/24. Netplan persistente en /etc/netplan/60-website-factory.yaml según PO, sin NAT adicional. Docker: pool 10.240.0.0/16, Coolify 10.241.0.0/24 y bridge 10.242.0.1/24.
- Acceso: ssh wf-server-01 por IP fija, clave humana, StrictHostKeyChecking y sudo interactivo. Panel http://localhost:8000 y auxiliares 6001/6002 en loopback mediante túnel. Hosts de Windows resuelve la prueba y los nombres reservados de portfolio, carpintería y Karmica.
- Seguridad: clave ED25519 propia de Coolify con root completo, origen 10.241.0.0/24 y destino local 10.242.0.1; AuthorizedKeysFile /root/.ssh/authorized_keys_coolify. Red compartida aceptada para laboratorio. Traefik publica 80/TCP, 443/TCP y 443/UDP en 0.0.0.0 y [::]; puerto 8080 retirado y comprobado por PO. PostgreSQL/Redis sin publicación directa y router sin exposición pública configurada según PO.
- SSH: sintaxis y política de bloqueo root desde Windows informadas por PO. sshd -T comprueba configuración efectiva, no un intento de autenticación; no se certifica una nueva prueba real de login root rechazado en esta entrega.
- Validaciones PO: hello-world, Docker/containerd activos y habilitados, daemon.json válido, Compose manual, Traefik y wf-smoke-test con rolling update y HTTP 200; reboot con siete contenedores e IP fija; GitHub HTTP 200; retirada de 8080. Check Connection de Coolify revalidado: PASS. Sin repetición del agente.
- Recursos PO: Ubuntu + SSH, 457 MiB; con Docker, 546 MiB; plataforma en reposo, aproximadamente 1,2 GiB; después de reinicio, aproximadamente 1 GiB. RAM disponible: 6,8 GiB; swap: 0; disco: 9,6 GiB ocupado y 64 GiB libre. Muestras pasivas, no capacidad máxima certificada.
- Pendientes no bloqueantes: versiones y digests fijos, healthcheck de prueba, revisión de seguridad productiva, backups y restore en WF-INFRA-006 antes de Karmica, HTTPS y dominios públicos posteriores. Checkpoint y mantenimiento APT efectivos no acreditados; no se afirman ejecutados.
- WF-P002-001 sigue como próxima tarea priorizada, PENDIENTE de autorización y sin iniciar. Este commit cierra documentación e integración funcional de WF-INFRA-004/005 cuando su publicación quede verificada.

## Historial de preparación

El contenido siguiente se conserva sin modificaciones. Las afirmaciones anteriores de servicios no instalados, IP DHCP y permisos pendientes son históricas; el estado actual está resumido arriba y en el cierre consolidado.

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

## WF-INFRA-002.A — Código de aprovisionamiento

Estado: CERRADO E INTEGRADO, publicado y verificado en 1d11a01efe913b5903ad15f8d4704fa240147a0d. Auditoría independiente: 14/14 criterios conformes, 39/39 hashes, 30/30 archivos reconstruidos y 86/86 simulaciones PASS, sin hallazgos bloqueantes. Baseline de origen f51053575b6aa8d795bf0b10c0a60cc41fa21dbc; main y origin/main. La situación actual del padre y B se registra en la sección de cierre consolidado siguiente; las comprobaciones de A se preservan como historia.

- Configuración .psd1, interfaz PowerShell y módulo de núcleo separados, harness nativo y runbook implementados. Plan es predeterminado; Apply exige modo explícito y ShouldProcess; Verify solo consulta. Las escrituras se prueban con proveedores simulados, sin ocultar cmdlets.
- El ejecutor inicialmente carecía de permisos administrativos. Después de abrir el PO una sesión administradora se confirmó Administrator=True. Inventario real inicial: cero VM; destino y VHDX inexistentes. El Plan real, WhatIf y Verify se ejecutaron exclusivamente en lectura; sus resultados y los inventarios comparados se conservan en audit-results/WF-INFRA-002.A/.
- La ISO existente no se copió. Se calculó SHA256 local; no se validó contra un checksum oficial confiable y no se afirma autenticidad de origen. Los recursos actuales se miden de nuevo en cada ejecución; no se garantizan valores históricos.
- Los resultados definitivos de pruebas, parser 5.1, metadatos de compatibilidad y chequeos de ausencia de mutaciones se registran en validation-report.md y acceptance-checklist.md. Apply real y firmware/dispositivos de una VM creada siguen NOT RUN.
- A no realizó instalaciones ni cambios a Hyper-V, WSL2, Docker Desktop, bases o pilotos. B fue autorizada expresamente por el PO, limitada a creación apagada y solo después de verificar la integración/publicación de A; sus evidencias no se publican antes de auditoría. Registro favorable y observaciones F01/F02/F03: docs/audits/WF-INFRA-002.A-final-audit.md. Las referencias anteriores al padre PENDIENTE describen el estado histórico; no se inicia WF-INFRA-003.

## WF-INFRA-002.B.1 — Integración de la remediación

Estado: CERRADO E INTEGRADO, publicado y verificado en d6e1144ee41a9998045e3966cd65f1e76e29a5b0. A cerrada e integrada en 1d11a01efe913b5903ad15f8d4704fa240147a0d. La auditoría independiente de B.1 obtuvo 11/11 criterios conformes, 98/98 simulaciones, Verify 21/21 e inventarios idénticos; B-F01 resuelto preservando VM ID y DiskIdentifier originales. Registro: docs/audits/WF-INFRA-002.B.1-final-audit.md.

El Apply original de B sigue registrado como VerificationFailed después de sus diez operaciones; no se sustituye ese resultado. La VM existente está Off; no se autoriza crear otra ni mover/recrear/iniciar la actual. Después de verificar la integración y publicación de B.1 se demostró idempotencia real sin operaciones ni recursos nuevos; evidencia en audit-results/WF-INFRA-002-closeout/. Autenticidad oficial de la ISO pendiente. WF-INFRA-003 permanece pendiente y sin autorización de ejecución.

## WF-INFRA-002 — Cierre consolidado

Estado: CERRADO Y PUBLICADO, efectivo solo tras verificar el commit y push de este cierre; PENDIENTE DE VERIFICACIÓN EXTERNA DEL CIERRE. WF-INFRA-002.B está completado y verificado localmente: Verify antes/después Conformant 21/21, Plan y WhatIf existentes Conformant, Apply idempotente Conformant con cero operaciones planificadas/ejecutadas y cero recursos creados. FailedOperation y Error nulos. La invocación usó confirmación obligatoria en un proceso no interactivo para rechazar cualquier intención de creación; no se solicitó confirmación.

VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619, DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D, Off. Generación 2, 4 vCPU, 8 GiB fijos, VHDX dinámico 80 GiB y Default Switch. Path/ConfigurationLocation: C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01\WF-SERVER-01. VHDX: C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01\WF-SERVER-01.vhdx. Identidad, hardware, dispositivos, firmware, rutas y switches idénticos antes/después, igual que Docker/WSL/servicios. Solo cambiaron las horas de observación registradas.

Las evidencias de A, del Apply inicial fallido de B y de B.1 permanecen intactas. No se modificó código ni perfil, ni se arrancó el invitado. Las nuevas evidencias y los doce criterios consolidados se conservan en audit-results/WF-INFRA-002-closeout/; el SHA del commit final y la confirmación de publicación se entregan fuera del repositorio para evitar autorreferencia, en WF-INFRA-002-final-closeout.zip.

WF-INFRA-003 PENDIENTE y sin autorización de ejecución. La autenticidad oficial de la ISO debe comprobarse contra una fuente confiable antes de instalar Ubuntu; la coincidencia del SHA256 local solo acredita identidad respecto a las pruebas previas. No se instalaron Ubuntu, SSH, Docker Engine ni Coolify; no se modificaron proyectos externos ni configuraciones globales.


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
