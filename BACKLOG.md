# Backlog — estado vigente y próxima tarea

Actualización del 2026-11-28 aprobada por el Product Owner para integración. Esta sección prevalece para el estado actual; los registros anteriores se conservan como historia. No se alteran criterios o dependencias históricos de otros trabajos.

| Ticket | Estado vigente |
|---|---|
| WF-INFRA-004.A | CERRADO E INTEGRADO en c2bbca6a216f73a0a40697858c8dc2f216581b61 |
| WF-INFRA-004, incluyendo la implementación manual de B/C/D/E | CERRADO FUNCIONALMENTE por aprobación del PO; integración del cierre efectiva tras publicar y verificar el commit autorizado |
| WF-INFRA-005 | CERRADO FUNCIONALMENTE por aprobación del PO; integración del cierre efectiva tras publicar y verificar el commit autorizado |
| WF-P002-001 | PENDIENTE de autorización; siguiente tarea priorizada, no iniciada |
| WF-P002-002 | PENDIENTE; después del desarrollo aprobado y la preparación del despliegue |
| WF-INFRA-006 | PENDIENTE; backups y restauración antes del despliegue de Karmica |

Registro y límites: [cierre WF-INFRA-004/005](docs/audits/WF-INFRA-004-005-closeout.md). Referencia de uso: [runbook operativo](docs/runbooks/hosting-platform-operations.md). Check Connection de Coolify revalidado por PO: PASS, eliminado de los pendientes. Permanecen como pendientes no bloqueantes: fijación reproducible de versiones y digests, healthcheck de wf-smoke-test, revisión de seguridad para producción, backups y restore en WF-INFRA-006, HTTPS y dominios públicos posteriores. No se dan por ejecutados checkpoints o mantenimiento APT no acreditados.

## Preparación de WF-P002 — Portfolio personal

WF-P002-001: landing profesional estática. Astro + Tailwind continúan como propuesta para confirmar en el ticket de implementación. Repositorio independiente, sin inventar URL remota. Este cierre no crea proyecto, archivos de aplicación, repositorio, build o despliegue.

Antes de autorizar: acordar perfil profesional, público, secciones, textos, proyectos mostrables, imágenes y licencias, contacto y diseño. Definir criterios de accesibilidad, respuesta móvil/escritorio, SEO y métricas de rendimiento razonables. Mantener secretos y datos personales no aprobados fuera del contenido.

Criterios propuestos: contenido aprobado, navegación por teclado, estructura semántica, diseño responsive, metadatos coherentes y build estático reproducible. Medir rendimiento sin presentar resultados no ejecutados o umbrales ficticios. Desarrollo y despliegue son tareas separadas; la URL privada del laboratorio no constituye publicación pública.

WF-P002-002 usará portfolio.websitefactory.test cuando se autorice. Preparar versiones y digests, healthcheck, imagen o artefacto, puerto interno, ruta de proxy, prueba HTTP y recuperación del artefacto anterior. Check Connection ya está validado por PO. HTTPS y dominios públicos pertenecen a otra etapa y no están autorizados por este cierre.

## Registro histórico anterior

El contenido siguiente se preserva literalmente. Estados PENDIENTE/EN CURSO y restricciones de tickets previos describen su fecha; el resumen vigente anterior registra la implementación posterior comunicada por PO, sin reescribir evidencias ni decisiones.

# Backlog

Cada ejecución requiere alcance autorizado y revisión; las dependencias no autorizan ejecución automática. Estados al 2026-11-25. Criterios futuros son condiciones de cierre, no pruebas ya ejecutadas.

Proceso y vocabulario de estados: [docs/WORKFLOW.md](docs/WORKFLOW.md), secciones 5 y 6. Este backlog registra el estado actual, no autoriza ejecución futura. Los tickets futuros son planificación: antes de LISTO PARA EJECUTAR se completará la plantilla de la sección 12 con exclusiones, recursos, validaciones, evidencias, reversión y condición de parada, y se obtendrá autorización del Product Owner.

WF-INFRA-001 y sus subtickets históricos WF-INFRA-001.1 (inventario) y WF-INFRA-001.2 (limpieza) se registran como CERRADO por la declaración de finalización previa del PO recogida en WORKFLOW, sección 16. Es cierre histórico informado, no certificación local ni integración Git verificada; evidencias pendientes de incorporar. No se reutilizan esos identificadores ni se ejecutan esos trabajos aquí.

## WF-CORE-001 — Project Bootstrap
- Objetivo: Crear base central auditable.
- Alcance: Documentos, registro, ADR y evidencias; sin infraestructura.
- Dependencias: Ninguna.
- Estado: CERRADO E INTEGRADO. Aprobación expresa del Product Owner e integración local verificada en main: f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1 (41 archivos autorizados, blobs verificados). Auditoría independiente: 14/14 criterios conformes y 18/18 regresiones PASS. Excepción histórica WF-CORE-001-WE-001 aplicada exclusivamente al primer commit, sin diagnósticos nuevos; registro en docs/audits/WF-CORE-001-final-audit.md. Este cierre se versiona mediante el segundo commit documental autorizado, cuyo delta debe superar el chequeo sin excepción.
- Criterios de aceptación: Árbol completo, prospecto idéntico, JSON válido, Git local y evidencia verificable.
- Criterios adicionales: metodología incorporada literalmente en docs/WORKFLOW.md; consistencia entre WORKFLOW y AGENTS; estados alineados con la metodología; flujo de implementación, auditoría independiente, aprobación humana e integración autorizada establecido.

Subticket histórico WF-CORE-001.1 — Audit Remediation: CERRADO E INTEGRADO junto con WF-CORE-001 en f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1, tras verificar árbol y blobs. Alcance limitado a F01: exclusión de todo contenido en infrastructure/backups/ salvo .gitkeep. Auditoría favorable, 18/18 pruebas independientes PASS y delta contra baseline verificado. Evidencias inmutables en audit-results/WF-CORE-001.1/. F01 resuelto. F02 y F03: observaciones no bloqueantes DIFERIDAS según auditoría comunicada por el PO; no se implementan en este cierre ni se inventa su detalle, no aportado.

## WF-CORE-002 — Remote Repository Setup
- Objetivo: Crear el repositorio remoto privado y publicar el baseline auditado de Website Factory.
- Contexto: WF-CORE-001 y WF-CORE-001.1 cerrados; baseline 9646ffb59e92786243458a74d3aba2dcba6f4a26, root f166b57305e30bcd5d103e886dc1e5a3bc4c2ce1, sin reescritura del historial.
- Alcance autorizado: Crear LeanRoojas/website-factory PRIVATE vacío, configurar origin por HTTPS, publicar main, actualizar README/BACKLOG/ROADMAP/SETUP_STATUS y publicar un commit exclusivamente documental. Autorización expresa del PO mediante WF-CORE-002 y Resume After Preflight Failure.
- Dependencias: WF-CORE-001 y WF-CORE-001.1 cerrados; GitHub CLI disponible y autenticado como LeanRoojas.
- Estado: CERRADO Y PUBLICADO; registro de cierre efectivo al publicar y verificar el commit documental autorizado. Baseline publicado y verificado por git ls-remote; origin/main configurado, visibilidad privada y rama predeterminada main comprobadas.
- Criterios de aceptación: Repositorio privado creado; origin correcto; baseline original publicado sin modificaciones; historial preservado; documentación actualizada; HEAD local y remoto coincidentes; working tree limpio; evidencias suficientes.
- Validaciones y evidencias: Preflight de raíz/rama/HEAD/root/staging/remotos, git fsck, revisión de todo el historial y objetos, autenticación LeanRoojas, ausencia confirmada del remoto antes de crearlo, chequeo de delta documental y git ls-remote antes/después del commit. Informe externo definitivo: C:\Dev\WebsiteFactory\lab\exports\WF-CORE-002-final-closeout.md. Informe bloqueado preservado como evidencia histórica.
- Límites y parada: Sin force push, cambios del historial aprobado, Actions, secrets, deploy keys, instalaciones, infraestructura ni pilotos. Ante fallo o resultado ambiguo, detenerse e informar el estado parcial. WF-INFRA-002 permanece PENDIENTE y sin autorización.
- Recuperación: No eliminar ni sobrescribir el remoto automáticamente; cualquier reversión operativa requiere decisión del PO. No se aplica la excepción histórica de whitespace a este nuevo delta.

## WF-INFRA-001 — Auditoría de hardware
- Objetivo: Determinar recursos disponibles.
- Alcance: Inventario y limpieza previa según PO; no repetir cambios.
- Dependencias: Ninguna.
- Estado: CERRADO (histórico informado por PO; evidencia externa no incorporada ni verificada localmente).
- Criterios de aceptación: Recursos y estado Hyper-V documentados con evidencia del PO.

## WF-INFRA-002 — Aprovisionamiento de VM mediante PowerShell
- Objetivo: Definir VM reproducible.
- Alcance: Script revisable para parámetros objetivo; ejecución solo autorizada.
- Dependencias: WF-CORE-001, WF-INFRA-001.
- Estado: CERRADO Y PUBLICADO, efectivo tras verificar la publicación del commit de cierre; PENDIENTE DE VERIFICACIÓN EXTERNA DEL CIERRE. A cerrada e integrada; B.1 cerrada e integrada en d6e1144ee41a9998045e3966cd65f1e76e29a5b0; B completado y verificado localmente, con idempotencia real Conformant y cero operaciones/recursos. El Apply original de B conserva VerificationFailed por VmPath después de diez operaciones; no se reclasifica. Evidencia consolidada: audit-results/WF-INFRA-002-closeout/. No se autoriza crear otra VM ni iniciar la existente.
- Criterios de aceptación: Script idempotente, validación previa de recursos, VM conforme a arquitectura y evidencia sin afectar WSL/Docker.

### WF-INFRA-002.A — Hyper-V Provisioning Script
- Objetivo: Implementar configuración declarativa, aprovisionador PowerShell 5.1 y harness nativo verificable sin crear infraestructura.
- Alcance: Plan predeterminado, Apply explícito protegido por ShouldProcess/WhatIf, Verify de propiedades efectivas, política preventiva, idempotencia y detección de conflictos; runbook y evidencias.
- Dependencias y baseline: WF-CORE-002 CERRADO Y PUBLICADO; f51053575b6aa8d795bf0b10c0a60cc41fa21dbc en main y origin/main.
- Estado: CERRADO E INTEGRADO, publicado y verificado en 1d11a01efe913b5903ad15f8d4704fa240147a0d por aprobación expresa del PO. Auditoría independiente: 14/14 criterios conformes, 39/39 hashes y 30/30 archivos reconstruidos, 86/86 simulaciones PASS, sin hallazgos bloqueantes. Apply real permanece NOT RUN históricamente en A; la creación pertenece a B. Observaciones F01/F02/F03 en docs/audits/WF-INFRA-002.A-final-audit.md.
- Criterios de aceptación: AC-01..AC-14 del ticket: código/configuración completos, sintaxis 5.1, arquitectura, Plan/Verify sin cambios, Apply protegido, idempotencia simulada, conflictos, preflight real o límites justificados, runbook, Hyper-V/WSL/Docker intactos, sin whitespace nuevo y evidencias auditables.
- Evidencias: audit-results/WF-INFRA-002.A/ y paquete focalizado externo WF-INFRA-002.A-audit.zip. No se aplica la excepción histórica de whitespace.
- Exclusiones y parada: Sin Apply real, VM/VHDX/switch nuevos, arranque, instalaciones, modificaciones a proyectos externos o Git/remoto. Ante divergencia de baseline o necesidad de ampliar alcance: STOP. No se ejecuta rollback destructivo.
- Estado de WF-INFRA-002.B: COMPLETADO Y VERIFICADO LOCALMENTE tras integrar B.1 y demostrar idempotencia real autorizada. Verify previo/final Conformant 21/21; Plan, WhatIf y Apply sobre el recurso existente Conformant, sin operaciones ni recursos nuevos; inventarios idénticos, VM Off y Docker/WSL preservados. Intento original VerificationFailed, diez operaciones completadas; evidencia histórica sin cambios en audit-results/WF-INFRA-002.B/. Cierre consolidado condicionado a publicación verificada y posterior revisión externa; WF-INFRA-003 pendiente y sin autorización.

### WF-INFRA-002.B.1 — Remediación del modelo de rutas
- Estado: CERRADO E INTEGRADO, publicado y verificado en d6e1144ee41a9998045e3966cd65f1e76e29a5b0 por aprobación expresa del PO. Auditoría independiente favorable: 11/11 criterios, 20/20 hashes, tres archivos reconstruidos contra blobs de GitHub, 86/86 regresiones y 12/12 adicionales, Verify real 21/21 PASS e inventarios idénticos. Hallazgo B-F01 resuelto sin alterar la VM ni el resultado histórico del Apply original.
- Registro: docs/audits/WF-INFRA-002.B.1-final-audit.md. Idempotencia real posterior demostrada y registrada en audit-results/WF-INFRA-002-closeout/. Autenticidad oficial de la ISO pendiente. No se modifican dependencias ni criterios de otros trabajos.

## WF-INFRA-003 — Ubuntu Server y SSH
- Objetivo: Administrar servidor privado.
- Alcance: Instalar Ubuntu, usuario de gestión y SSH por clave.
- Dependencias: WF-INFRA-002.
- Estado: EN CURSO por autorización expresa del PO. A aprobada para cierre e integración/publicación; B autorizada solo después de verificar ambos commits documentales de A. C (claves SSH y validación remota) permanece pendiente. La autenticidad de la ISO quedó acreditada en A; no se sustituye por un hash local sin firma.
- Criterios de aceptación: Versión e ISO verificadas, SSH desde host probado, credenciales fuera de Git y acceso privado documentado.

## WF-INFRA-004 — Docker Engine y Coolify
- Objetivo: Preparar plataforma de despliegue.
- Alcance: Docker dentro de VM, Coolify y proxy Traefik.
- Dependencias: WF-INFRA-003.
- Estado: PENDIENTE.
- Criterios de aceptación: Versiones registradas, servicios saludables, acceso privado y persistencia documentados sin alterar Docker Desktop.

## WF-INFRA-005 — Redes y dominios locales
- Objetivo: Resolver y enrutar pilotos privadamente.
- Alcance: Nombres locales, NAT, gestión y redes de contenedores.
- Dependencias: WF-INFRA-004.
- Estado: PENDIENTE.
- Criterios de aceptación: Tres nombres locales resuelven y enrutan, panel restringido, DB sin puertos públicos y sin exposición a Internet.

## WF-P002-001 — Desarrollo del portfolio
- Objetivo: Construir landing profesional.
- Alcance: Astro y Tailwind propuestos, contenido aprobado y SEO.
- Dependencias: WF-CORE-001.
- Estado: PENDIENTE.
- Criterios de aceptación: Repositorio independiente autorizado, build estático, responsive, SEO y rendimiento medidos con umbrales acordados.

## WF-P002-002 — Primer despliegue estático
- Objetivo: Validar primer hosting.
- Alcance: Artefacto versionado del portfolio y health check privado.
- Dependencias: WF-P002-001, WF-INFRA-005.
- Estado: PENDIENTE.
- Criterios de aceptación: Sitio accesible por nombre local, artefacto trazable, SEO/rendimiento registrados y procedimiento de reversión.

## WF-P003-001 — Desarrollo de sitio de carpintería
- Objetivo: Crear muestra comercial.
- Alcance: Astro y Tailwind propuestos; galería, catálogo y contacto.
- Dependencias: WF-CORE-001.
- Estado: PENDIENTE.
- Criterios de aceptación: Contenido e imágenes autorizados, responsive, build estático y optimización de imágenes verificados.

## WF-P003-002 — Segundo despliegue estático
- Objetivo: Validar reutilización y aislamiento.
- Alcance: Publicar carpintería en laboratorio.
- Dependencias: WF-P003-001, WF-P002-002.
- Estado: PENDIENTE.
- Criterios de aceptación: Segundo nombre local funcional, assets optimizados y evidencia de aislamiento y reutilización.

## WF-P001-001 — Auditoría de Karmica
- Objetivo: Determinar condiciones de despliegue.
- Alcance: Lectura autorizada de stack, configuración, datos y persistencia.
- Dependencias: WF-CORE-001.
- Estado: PENDIENTE.
- Criterios de aceptación: Informe de build, runtime, migraciones, secretos, riesgos y plan sin cambios al proyecto.

## WF-P001-002 — Contenerización y despliegue de Karmica
- Objetivo: Desplegar monolito conservando stack.
- Alcance: Contenedores, migraciones controladas y datos de prueba aislados.
- Dependencias: WF-P001-001, WF-INFRA-005, WF-INFRA-006.
- Estado: PENDIENTE.
- Criterios de aceptación: Build y health check, persistencia, restore y rollback probados sin afectar bases existentes.

## WF-INFRA-006 — Backups, restauración y rollback
- Objetivo: Probar recuperación.
- Alcance: Datos, configuración y artefactos; destino y retención por aprobar.
- Dependencias: WF-P003-002.
- Estado: PENDIENTE.
- Criterios de aceptación: Restore aislado y rollback ejecutados, integridad validada, RPO/RTO medidos; objetivos 24 h/4 h evaluados sin prometer SLA.

## WF-INFRA-007 — Benchmark de capacidad
- Objetivo: Medir límites reales.
- Alcance: Carga representativa de tres pilotos; CPU/RAM/disco/latencia.
- Dependencias: WF-P001-002, WF-INFRA-006.
- Estado: PENDIENTE.
- Criterios de aceptación: Procedimiento reproducible, métricas y errores registrados, capacidad recomendada respaldada por medición.

## WF-FACTORY-001 — Librería de componentes reutilizables
- Objetivo: Extraer patrones validados.
- Alcance: Tokens, componentes y variantes de pilotos estáticos.
- Dependencias: WF-P002-002, WF-P003-002.
- Estado: PENDIENTE.
- Criterios de aceptación: Componentes documentados y usados en ambos pilotos, accesibilidad y responsive comprobados sin modificar externos sin autorización.

## WF-FACTORY-002 — Motor de generación de sitios
- Objetivo: Generar artefactos repetibles.
- Alcance: Contrato de perfil versionado, plantillas y QA determinista.
- Dependencias: WF-FACTORY-001, WF-INFRA-007.
- Estado: PENDIENTE.
- Criterios de aceptación: Perfil válido genera build trazable, inválido falla claramente, reproducibilidad y QA probados con revisión humana.


## WF-INFRA-003.A — Preparación de instalación

- Estado: CERRADO E INTEGRADO, efectivo tras publicación y verificación del commit autorizado. Auditoría externa favorable y aprobación expresa del PO; registro en docs/audits/WF-INFRA-003.A-final-audit.md.
- Evidencia histórica inmutable: audit-results/WF-INFRA-003.A/ y ZIP original aprobado; 25 archivos y 24 hashes coincidentes. ISO autenticada, Verify 21/21 y VM Off.
- WF-INFRA-003.B: AUTORIZADO; no iniciar antes de verificar integración/publicación de A y el segundo commit de perfil aprobado. Instalación manual supervisada sobre el VHDX existente; sin claves nuevas, C o servicios posteriores.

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
