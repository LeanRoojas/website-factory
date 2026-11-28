# Estrategia de instalación — propuesta de A

Fecha: 2026-11-27. No se ejecutó instalación. Las alternativas son diseño pendiente de auditoría y aprobación para B/C.

## Docker

APT oficial Docker, keyring específico y paquetes versionados. No instalador genérico, snap, Docker Desktop en Ubuntu ni eliminación automática de conflictos. Las versiones se consultaron desde Windows en el índice Noble/stable/amd64. Validar firmas APT y simulación completa en B antes de escribir; no se añadió repositorio al invitado en A. Procedimiento en docs/runbooks/docker-engine-installation.md.

Daemon convencional, sudo interactivo humano, socket local y logs json-file 10m × 3 por contenedor. Propuesta de pools y bridge sujeta a inventario completo; sin API TCP ni modificación de firewall en A. Mantener separación del motor Docker Desktop del host.

## Coolify: comparación

| Aspecto | A: instalador oficial descargado e inspeccionado | B: componentes oficiales y Compose manual |
|---|---|---|
| Reproducibilidad | Hash del instalador fija solo ese archivo; descarga versiones, Compose y scripts mutables | Commit de archivos + versiones/digests + override revisado; controlar también migraciones/helper |
| Privilegios | Root; puede instalar paquetes/SSH/Docker, cambiar daemon y permisos | Sudo explícito por pasos aprobados; automatización posterior sigue requiriendo privilegios elevados |
| Usuarios y claves | Genera clave Ed25519 local y modifica authorized_keys del usuario efectivo | Identidad y custodia se diseñan/aprueban antes de crear claves |
| Redes y puertos | Pool inicial amplio, red coolify y publicaciones por defecto | Red/pool aprobados y publicaciones reemplazadas por loopback antes del primer arranque |
| Datos | Crea /data/coolify, secretos y volúmenes | Mismos contratos oficiales, permisos y recuperación documentados explícitamente |
| Actualizaciones | upgrade.sh descarga otros archivos y usa helper con socket; puede detener/recrear servicios | Ventanas aprobadas, revisión del delta, pin y recuperación; más trabajo operativo |
| Complejidad | Menor intervención inicial, mayor superficie de cambios implícitos | Mayor responsabilidad local de mantener compatibilidad, sin fork funcional de Coolify |

Recomendación: alternativa B, manual, condicionada a aprobar identidad de servicio y restricciones de puertos. Usar archivos oficiales fijados y override mínimo; no reescribir la aplicación o mantener un instalador derivado. El PO no aprobó aún esa implementación.

## Inspección estática

Fuente inspeccionada: Coolify v4.7.9, commit fb4bf6a3671e423e02e93591cd339b80f008d4f3. Copias solo en directorio temporal Windows registrado en installer-source-hashes.json. Descarga HTTPS 200; SHA256 local demuestra identidad de copia, no firma del publicador ni auditoría exhaustiva de la cadena. No ejecución de install.sh, upgrade.sh o componentes.

| Superficie | Hallazgo en los archivos inspeccionados |
|---|---|
| Paquetes | install.sh 585–627 instala dependencias; 724–752 puede ejecutar get.docker.com y alternativa APT sin pin |
| SSH | 637–711 instala/activa SSH si no lo detecta; advierte root deshabilitado. No se encontró escritura explícita de PermitRootLogin en este archivo; la documentación solicita cambiarlo |
| Identidad | 1060–1081 crea authorized_keys/clave, elimina claves locales de una instalación previa y añade la pública; requiere root, no crea una identidad dedicada de privilegios reducidos |
| Usuarios/permisos | chown/chmod para datos y UID 9999; no se encontró useradd/usermod/sudoers en install.sh inspeccionado; esto no certifica scripts descargados o acciones de la aplicación |
| Daemon | 872–903 puede escribir daemon.json y reiniciar Docker; json-file y pool 10.0.0.0/8 por defecto |
| Descargas | 912–936 descarga Compose, plantilla de entorno, upgrade.sh y upgrade-postgres.sh desde CDN mutable |
| Secretos | Genera APP_KEY, contraseñas de base/Redis y valores de realtime; entorno y logs requieren protección |
| Redes | upgrade.sh crea red coolify, intenta IPv6 y fallback; no respeta por sí solo el diseño de subred aprobado del laboratorio |
| Imágenes | Compose prod depende de variables con latest por defecto; PostgreSQL15-alpine/Redis7-alpine; helper versionado por versions.json |
| Actualización | upgrade.sh descarga Compose/plantilla/scripts nuevamente, usa helper con montaje del socket Docker, detiene y elimina contenedores; no ejecutarlo como operación de lectura |
| Planificación | No crontab host explícito en los dos scripts revisados; automatización interna/auto-update de la aplicación debe verificarse en C, no se infiere ausencia |
| Exposición | Prod publica 8000→8080, 6001→6001 y 6002→6002 sin IP limitada; no apto para primer registro sin override |
| Otros accesos | Consulta ifconfig.io para IP pública; innecesario para el laboratorio privado |

upgrade-postgres.sh se referencia pero no se ejecutó ni se aprueba implícitamente: si se utiliza en C o una actualización, descargar copia fijada, inspeccionar y auditar antes. Una inspección del instalador principal no aprueba las operaciones remotas de la aplicación.
