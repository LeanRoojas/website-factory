# Persistencia y recuperación — diseño de A

No se crearon backups, checkpoints, snapshots ni exportaciones. Directorios propuestos fuera de Git. Backups integrales y pruebas de restauración corresponden a WF-INFRA-006 antes de Karmica; las instalaciones B/C requieren desde el principio un punto de recuperación y custodia aprobados.

| Elemento | Ubicación prevista / contrato | Recuperación requerida |
|---|---|---|
| Docker | /etc/docker/daemon.json, fuente APT y keyring, unidades efectivas | Configuración/versiones y reconstrucción controlada |
| Datos Docker | /var/lib/docker (volúmenes, metadatos y otros datos) | Inventario de volúmenes y copias consistentes; no solo imágenes |
| Containerd | /var/lib/containerd según configuración efectiva | Docker29 usa image store containerd por defecto en instalación nueva; confirmar raíz real y snapshotter en B |
| Coolify source | /data/coolify/source, Compose base/prod/custom y versiones | Copia exacta de configuración; proteger .env efectiva |
| Secretos Coolify | .env: APP_KEY, credenciales DB/Redis/realtime y demás valores | Copia cifrada fuera de VM, acceso PO; APP_KEY original necesaria para descifrar datos |
| SSH servicio | /data/coolify/ssh y autorización/configuración del host | Clave exclusiva custodiada; nunca privada humana Windows; recuperar permisos/UID correctos |
| DB interna | Volumen coolify-db PostgreSQL15 | Dump consistente y versión compatible; no copiar PGDATA en vivo como backup lógico |
| Redis | Volumen coolify-redis | Determinar estado persistente y necesidad de restaurar; no asumir que todo es descartable |
| Recursos | /data/coolify/applications, databases, services, images y volúmenes específicos | Inventario por aplicación; datos separados de artefactos reconstruibles |
| Proxy | /data/coolify/proxy y dynamic, Compose, certificados y claves | Configuración y secretos consistentes; evitar duplicar emisión de certificados |
| Logs | json-file 10m ×3 propuesto, journald y logs plataforma | Revisar rotación efectiva; logs no son backup, pueden contener información sensible |

Docker data-root por sí solo no reubica necesariamente todos los datos de containerd. Medir ambas raíces en B y no moverlas en este ticket. No habilitar snapshotter alternativo o embedded containerd experimental. Fuente: [almacenamiento containerd](https://docs.docker.com/engine/storage/containerd/).

## Alternativas antes de B y C

| Alternativa | Valor | Límite / coste |
|---|---|---|
| Checkpoint de laboratorio aprobado | Recuperación rápida a estado conocido | Dependencia del disco base, crecimiento AVHDX y espacio host; checkpoint no es backup. Puede perder cambios posteriores |
| Exportación VM detenida autorizada | Copia más completa fuera del árbol original | Tiempo/espacio, parada autorizada y prueba de importación; no crear otra VM en A |
| Copia cifrada de configuración + backups lógicos | Recuperación portable, secretos y datos explícitos | Requiere consistencia, inventario, claves de cifrado y ensayo; no sustituye datos omitidos |
| Reconstrucción Ubuntu + restauración | Verifica reproducibilidad | Más tiempo, depende de paquetes/imágenes disponibles y de secretos correctos |

Propuesta: antes de B, copia autorizada de configuración/inventario y punto de recuperación de laboratorio elegido por PO según espacio; antes de C, capturar Docker validado y proteger offline los futuros secretos antes de depender de Coolify. Para reversión rápida puede elegirse checkpoint manual con caducidad y plan de eliminación aprobado; no activar checkpoints automáticos ni crear ninguno ahora. Export fuera del mismo disco aporta más independencia, pero un destino externo y su coste deben aprobarse. No prometer protección frente a fallo del NVMe si todas las copias viven allí.

## Procedimiento básico futuro

1. Registrar versiones, imágenes/digests, redes, volúmenes, Compose y permisos antes de cambiar. Aprobar ventana de mantenimiento y objetivos de recuperación; no prometer RPO/RTO aún.
2. PO custodia secretos cifrados y códigos MFA fuera de VM/Git. Una copia dentro de /data/coolify/backups puede perderse con el servidor; definir destino externo y acceso antes de usarla como protección.
3. Ante fallo, detener avance, conservar evidencia y acceder por consola/SSH humana. No prune, purge, rm de volúmenes, rollback destructivo ni downgrade improvisado.
4. Restaurar en entorno aislado autorizado con versiones compatibles: configuración/APP_KEY y clave de servicio, DB consistente, volúmenes, redes y proxy; revisar rutas y UID. No conectar dos controladores restaurados al mismo servidor simultáneamente.
5. Validar descifrado, login/MFA, servidor conectado, healthchecks, red privada, permisos, datos y ausencia de publicación pública. Documentar RPO/RTO medidos y faltantes. Prueba completa en WF-INFRA-006 antes de Karmica.

Política propuesta de limpieza: manual, inventario y aprobación por objetos concretos; imágenes activas y volúmenes persistentes preservados. Ninguna tarea global programada de borrado, ni Docker Desktop/Karmica como destino de pruebas.
