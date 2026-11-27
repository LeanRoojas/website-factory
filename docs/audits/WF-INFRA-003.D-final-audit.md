# WF-INFRA-003.D — Auditoría final favorable y cierre aprobado

## Autoridad, baseline y resultado

El Product Owner aprueba la auditoría independiente de D y autoriza su integración/publicación y el cierre del padre WF-INFRA-003, condicionado a la verificación de publicación. Auditoría: 14/14 criterios conformes, 38/38 hashes verificados, 39 archivos íntegros, 37 reconstruidos mediante git apply, dos capturas inspeccionadas, reinicio limpio y persistencia SSH demostrados, regresiones satisfactorias y cero hallazgos bloqueantes. La revisión del agente no sustituye auditoría externa.

Baseline anterior: ef5f29891116b8cd22ed9977c3e45213fefe27bf, main/origin/main, remoto privado LeanRoojas/website-factory. Preflight local y remoto coincidentes, staging vacío, sin cambios versionados y solo D/runbook nuevos autorizados. ZIP original preservado: C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-003.D-audit.zip, 105881 bytes, 39 entradas, SHA256 B4769D26FF2F8FC5428AF7E8E0B428FA431328B18025E7B11BFCF9630469D30F. Preintegración: 39 archivos locales exactos respecto del ZIP y 38 hashes correctos. La misma comparación debe pasar en blobs preparados antes del commit; resultado definitivo y SHA final en el informe externo de cierre para evitar autorreferencia.

## Observaciones completas

### F01 — Preservación de evidencias

Severidad informativa. Se reconstruyeron 37 archivos desde el diff: 29 coincidieron exactamente y ocho presentaron solo diferencias CRLF. Las transcripciones contienen whitespace generado por Linux/OpenSSH. Resolución autorizada: .gitattributes específico dentro de audit-results/WF-INFRA-003.D/, con -text, política whitespace delimitada y los archivos indicados -diff; sin configuraciones globales o excepciones generales. Criterio: conservar 39/39 originales byte por byte en blobs y git diff --cached --check código 0. Estado: resuelto al comprobar satisfactoriamente la integración; resultados efectivos se entregan con publicación. No recalcular manifiestos ni alterar originales/ZIP.

### F02 — Direccionamiento dinámico

Severidad baja. DHCP cambió 172.19.114.219 por 172.19.119.149 después del reinicio. Recuperación mediante consola, verificación criptográfica independiente e inscripción supervisada de la identidad para la nueva IP; servidor SSH sin reparación. Resolución futura: evaluar direccionamiento estable y nombres locales en WF-INFRA-005. No modificar la red en este cierre. Estado: aceptado temporalmente; dependencia operativa de WF-INFRA-005.

### F03 — Tiempo de recuperación no cuantificado

Severidad informativa. Cambio de IP e intervención supervisada impidieron medir tiempo exacto de disponibilidad SSH después de reboot. Boot ID, inventarios y conexiones prueban persistencia, no SLA de recuperación. Estado: aceptado, sin remediación requerida en WF-INFRA-003.

### F04 — Baseline pasivo

Severidad informativa. Dos muestras de consumo sin carga artificial; primera después de recuperar SSH, no inmediatamente después del arranque. No pruebas de capacidad máxima, rendimiento bajo carga ni densidad de aplicaciones. Estado: aceptado como Baseline 0.

### F05 — Actualizaciones pendientes

Severidad informativa. Captura de consola posterior al reinicio informa 35 actualizaciones disponibles; no clasificación individual ni evaluación de necesidad de reboot. Resolución: revisar pendientes, actualizaciones de seguridad y necesidad de reinicio en preflight de WF-INFRA-004, con su autorización específica. No actualizar paquetes ni cambiar Ubuntu en este cierre. Estado: pendiente de evaluación en WF-INFRA-004; el número es histórico, no consulta actual.

### F06 — Verificación remota limitada

Severidad informativa. La conexión independiente ChatGPT/GitHub devuelve error de cuenta vinculada. Publicación de C y baseline D respaldados por evidencia local. Resultados Hyper-V y operaciones privilegiadas Ubuntu respaldados por registros locales, no ejecución directa del auditor externo. El agente verifica el remoto mediante Git/API autenticada sin presentar eso como verificación externa independiente. Estado: limitación documentada; cierre pendiente de verificación externa.

## Estado operativo validado (última observación de D)

- VM WF-SERVER-01, ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619; DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D.
- Ubuntu Server 24.04.5 LTS, kernel 6.8.0-151-generic, hostname wf-server-01, administrador wfadmin.
- 4 vCPU, RAM fija 8 GiB, VHDX dinámico 80 GiB; GPT, EFI y raíz ext4, swapfile 4 GiB; zona America/Argentina/Tucuman.
- Default Switch, última IP 172.19.119.149 dinámica/no permanente; alias wf-server-01 y autenticación exclusivamente por clave.
- Secure Boot habilitado, DVD vacío, entrada UEFI Ubuntu primero, último estado Running.

Este cierre es documental y Git: no se volvió a operar ni actualizar la infraestructura. No ejecutar Apply ni usar Verify del contrato inicial como conformidad del servidor instalado.

## Baseline 0

Ubuntu Server + OpenSSH, sin Docker/Coolify. Segunda muestra: RAM usada 456,9 MiB, disponible 7,31 GiB; raíz usada 6,79 GiB, disponible 66,40 GiB; swap usado 0 bytes; load 0/0/0; VHDX físico 7,35 GiB; cero unidades fallidas; RAM libre host 9,02 GiB y disco libre host 264,94 GiB. Valores históricos, no capacidad máxima. Referencias originales inmutables: audit-results/WF-INFRA-003.D/resource-baseline.json, resource-sample-1.json, resource-sample-2.json, host-resource-sample-1.json, host-resource-sample-2.json y resource-baseline.md.

## Consolidación del padre

| Etapa | Resultado consolidado | Evidencia |
|---|---|---|
| A | Autenticidad ISO y preparación aprobadas, cerrada e integrada | 94c5fbe653f7b20f5b281421f2d0c847302a34ba; perfil documental 60ba9d7cf43ae113c57d8cce11e43a6145702ae8 |
| B | Instalación y arranque disco aprobados, cerrada e integrada | 511f6b4f8f81cd03b339931db3d778674acf08e9; OpenSSH diferido a C sigue N/A histórico autorizado |
| C | SSH seguro aprobado, cerrado e integrado | ef5f29891116b8cd22ed9977c3e45213fefe27bf; 15/15 conformes |
| D | Persistencia y validación aprobadas, integración autorizada | 14/14 conformes; SHA final en informe externo tras publicar |

Criterios generales satisfechos: versión/ISO autenticadas; Ubuntu operativo; SSH desde Windows probado; credenciales fuera de Git; acceso privado documentado; persistencia tras reboot demostrada. No se reescriben resultados originales ni el N/A de B. Auditorías de etapas en docs/audits/ y sus paquetes históricos.

## Publicación y límites

Commit autorizado: WF-INFRA-003: verify server persistence and close Ubuntu setup. Push normal, sin reescritura. El cierre se hace efectivo únicamente tras verificar HEAD local/remoto coincidentes, repositorio privado, working tree limpio, staging vacío e historia descendiente del baseline. Informe final externo: C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-003-final-closeout.md.

Estado final condicionado: WF-INFRA-003.D CERRADO E INTEGRADO; WF-INFRA-003 CERRADO Y PUBLICADO — PENDIENTE DE VERIFICACIÓN EXTERNA DEL CIERRE. Runbook server-validation.md y evidencias preservados íntegros; sus menciones a auditoría pendiente describen el momento de creación. Sin nuevo ZIP ni duplicación de evidencias. WF-INFRA-004 pendiente, sin autorización; WF-INFRA-005 pendiente. F05 y F02 se evalúan en esos tickets, respectivamente. Sin reinicios, Apply, cambios SSH/sudo/redes/paquetes/hardware o proyectos externos.
