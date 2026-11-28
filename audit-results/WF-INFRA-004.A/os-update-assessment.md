# Evaluación de actualizaciones — WF-INFRA-003.D-F05

Fecha: 2026-11-27. Índices actualizados por el PO con sudo interactivo, exclusivamente desde las fuentes Ubuntu existentes. Resultado comunicado: APT_UPDATE_EXIT=0, 3.461 kB descargados. No instalación, upgrade, cambio de release o reinicio. El agente repitió las consultas y la simulación por SSH después; comandos y códigos en guest-after-apt-raw.txt. El resultado humano se distingue de la captura automática.

## Antes y después

Antes: 35 actualizables con índices históricos; update-success-stamp del 26/11; cero retenidos; simulación 35 actualizados, cero nuevos/eliminados/retenidos. Después de refrescar: mismos 35, mismo resultado de simulación y ningún hold. unattended-upgrades activo, timers APT existentes. El stamp periódico no necesariamente cambia tras un apt-get update manual: no usarlo como única prueba de actualización; se registró también mtime de InRelease.

No reboot-required antes ni después (test -e devuelve 1, ausencia esperada). Kernel instalado/candidato linux-generic y linux-image-generic 6.8.0-151.151; OpenSSH instalado/candidato sin cambio. No kernel/OpenSSH en el plan de actualización actual. No hay instalación pendiente identificada de esos paquetes según los índices presentes, no garantía futura.

## Clasificación e impacto

Todas las entradas actualizables muestran noble-updates; la procedencia sola no descarta cambios de seguridad incorporados o anteriores. Se consultaron cinco changelogs oficiales, con URLs/hashes en ubuntu-changelog-sources.json. No se completó una correlación exhaustiva de los 35 binarios con todos los USN/CVE; no se certifica ausencia de vulnerabilidades. No inventar prioridad de seguridad para el resto.

| Grupo | Delta observado | Clasificación sustentada / impacto |
|---|---|---|
| systemd, libnss/pam/systemd/shared/udev y unidades relacionadas | 255.4-1ubuntu8.18→8.19 | Changelog: correcciones resolved/networkd/rutas/journal. 8.18 instalada ya pertenece a noble-security. Mantenimiento de componentes críticos, no nueva corrección CVE identificada en ese delta; posible reinicio de servicios y pérdida temporal de red |
| apparmor, libapparmor1 | .24.04.7→.9 | Correcciones de perfiles/confinamiento en .8/.9, relevantes para contenedores. No CVE nuevo identificado en esas entradas; .7 ya contiene lógica que puede solicitar reboot en upgrade |
| gir/glib runtime/bin/data | 2.80.0-6ubuntu3.9→3.10 | Corrección de bloqueo por thread pool; cambios de seguridad de .9 ya instalados según changelog. No denominar todo el salto parche de seguridad nuevo |
| netplan runtime/generator/python/netplan.io | 1.1.2-8ubuntu1~24.04.2→.3 | Corrección del código de salida de error; cambio de red crítico operacionalmente aunque el delta no se clasifica como CVE |
| libsqlite3-0 | 3.45.1-1ubuntu2.8→2.11 | Reversión de regresión. Changelog advierte que no contiene cambios de 2.10: revisar esa nota y avisos vigentes antes de aprobar el paquete, sin inferir automáticamente una vulnerabilidad ni cobertura completa |
| libaudit-common/libaudit1 | 1:3.1.2-2.1build1.1→2.1ubuntu0.1 | Pendiente correlación USN/changelog individual; preservar coherencia de dependencias |
| open-iscsi/libopeniscsiusr | 2.1.9-3ubuntu5.4→5.5 | Pendiente clasificación de seguridad individual; no dependencia demostrada de Docker para este lab |
| cloud-init | 26.1→26.2-0ubuntu1~24.04.2 | Pendiente clasificación completa; afecta provisión/red potencialmente. No ejecutar cloud-init para validar |
| distro-info/python3-distro-info, dmidecode, open-vm-tools, tmux | Versiones exactas en captura | Pueden diferirse si no son dependencias y no surge aviso de seguridad aplicable; no desinstalar open-vm-tools automáticamente |
| snapd, ubuntu-pro-client y l10n | Versiones exactas en captura | Pendiente clasificación USN; no necesarios como simple incremento de versión para Docker APT. No modificar sus servicios |

## Recomendación para B, sujeta a aprobación

Necesario antes de Docker: volver a consultar seguridad/holds y resolver avisos aplicables confirmados; aprobar un conjunto coherente de paquetes, no actualizaciones aisladas de librerías con dependencias incompletas. No se identificó una nueva actualización de kernel/OpenSSH ni un parche CVE pendiente concreto en los cinco deltas revisados. Esta evaluación parcial no autoriza declarar al sistema libre de pendientes de seguridad.

Recomendado por estabilidad antes del primer contenedor: apparmor/libapparmor y familia systemd/udev/resolved, conservando dependencias y ventana de consola. Netplan y cloud-init requieren especial revisión de impacto de red. Alternativa operativa: aprobar las 35 actualizaciones de Noble como mantenimiento coherente, después de revisar el resto y la advertencia SQLite; la simulación actual no elimina ni instala paquetes nuevos. El comando usado para evaluar fue apt-get --simulate dist-upgrade, no una recomendación de ejecutarlo sin nueva revisión/autorización.

Diferibles: versiones nuevas de utilidades y componentes no necesarios para Docker, solo tras descartar avisos de seguridad aplicables y si APT no los necesita por dependencia. No posponer un parche de seguridad confirmado por conveniencia de pinning. Unattended-upgrades puede cambiar el estado autónomamente: repetir medición justo antes de B sin detener el servicio en A.

Reinicio: actualmente no requerido por marcador y sin kernel nuevo. Tras actualizar AppArmor/systemd/udev puede ser necesario o prudente un reinicio controlado para asegurar procesos/perfiles efectivos; no garantizar que ninguno será necesario. B debe registrar reboot-required(.pkgs), servicios que usan librerías antiguas con herramientas ya presentes, y solicitar/aplicar solo la autorización correspondiente. No instalar needrestart en A.

Validaciones posteriores previstas: Boot ID si se reinicia, identidad VM/VHDX/fingerprint, SSH positivo/negativas y sudo, IP/rutas/DNS, systemd sin fallos, kernel/paquetes efectivos, swap, memoria/disco, puertos y preservación de datos. Si se pierde SSH usar consola; no reiniciar repetidamente ni relajar autenticación.
