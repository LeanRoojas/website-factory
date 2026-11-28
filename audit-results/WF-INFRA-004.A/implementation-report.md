# WF-INFRA-004.A — Implementación documental y preflight

Estado: LISTO PARA AUDITORÍA; 15/15 criterios de preparación conformes tras incorporar evidencia Hyper-V del PO. Base main/origin/main 1ad7b58cc7abdc4ea658f09312ad536f94e665ef, repositorio privado LeanRoojas/website-factory. No staging, commits o pushes. No inicio de B/C/D/E ni Apply.

## Cambios

Se crearon dos runbooks y un diseño de plataforma, más evidencias focalizadas de A. No se modificaron ARCHITECTURE, ADR, WORKFLOW, AGENTS, prospecto, BACKLOG/ROADMAP/SETUP_STATUS, código funcional o evidencias históricas. La prohibición de modificar documentos históricos se conserva; los estados de esta ejecución están solo en las evidencias nuevas.

Diseño: Docker APT oficial y versiones explícitas, administración humana sudo, logs rotados, almacenamiento Docker/containerd; comparación de instalador Coolify con método manual fijado; evaluación de SSH de servicio, loopback/túnel/MFA, redes/puertos, persistencia/recuperación y mediciones futuras. No se atribuyen privilegios reducidos a NOPASSWD ALL ni se aprueba una excepción root general.

Investigación desde fuentes oficiales vigentes y copias estáticas temporales en Windows. Docker/CLI29.9.3, containerd2.4.2, Compose5.8.1, Buildx0.39.1 candidatos Noble AMD64; Coolify4.7.9/Traefik3.8.0 estables, fuentes/tag/commit/digests adjuntos. Runtime e instalación: NOT RUN. La propuesta no es compatibilidad operativa certificada.

## Operaciones reales

Consultas Git/GitHub, recursos/rutas Windows, WSL list y Docker network ls, SSH estricto y consultas Linux de solo lectura. PO realizó el único cambio autorizado en Ubuntu: apt-get update con exit0, sin upgrade. Simulación repetida: 35 actualizables, cero nuevos/eliminados/retenidos. No reboot-required actual; posible reinicio tras mantenimiento por evaluar en B. Clasificación de seguridad parcial y explícita, no todos los pendientes son parches de seguridad nuevos.

No Docker/Containerd/Coolify instalados, imágenes descargadas al invitado, contenedores/volúmenes/redes creados, claves/usuarios/secretos generados, cambios SSH/sudo/firewall, reinicios o infraestructura aprovisionada. Copias de instaladores solo para inspección Windows; no ejecución.

## Resolución del bloqueo y pendientes

Hyper-V negó inicialmente Get-VM por autorización; el PO aportó después la salida nativa administrativa. Identidad VM/VHDX, Running, hardware, tipo/capacidad y rutas comparados: 13 comprobaciones PASS. Inventario incluye Default Switch Internal; límites de asociación directa y otras propiedades no consultadas expresos en hyperv-evidence-assessment.md. No se cambió ningún permiso. Motores Docker Desktop/WSL detenidos y reglas completas del firewall invitado siguen como limitaciones documentadas, sin alterar recursos para eludirlas.

FileSize8124366848bytes incorporado; reserva RAM host5,4708GiB y disco proyectado191,2069GiB PASS. Nueva muestra pasiva host/invitado, comparación dpkg/snippet2/2 iguales y recaptura Git/remoto: conformes. Se conservan las muestras previas y la investigación completada; no se repitió la investigación de versiones/fuentes ni APT update. Solo se actualizan documentos/evidencias afectados y auxiliares de empaquetado. El paquete parcial se conserva fuera del repositorio con su hash antes de regenerar el ZIP solicitado.

Decisiones futuras para aprobación independiente en pending-decisions.md. Ninguna decisión pendiente autoriza B. La auditoría propia no sustituye al arquitecto externo.

## Entrega focalizada

Los diffs se generan fuera del staging y cubren archivos nuevos. Los archivos auxiliares del propio paquete excluyen sus hashes/diffs autorreferentes, con regla documentada en validation-report.md. Manifiesto y comprobación de ZIP se validan antes de informar tamaño/hash. Preparación completa, no aprobación ni cierre del padre. Auditoría independiente y autorización expresa requeridas antes de B.
