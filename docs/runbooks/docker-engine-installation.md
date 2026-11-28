# Docker Engine — Procedimiento propuesto

WF-INFRA-004.A, 2026-11-27. Documento de preparación. Ninguna instrucción mutante de este runbook está autorizada para ejecución durante A. B requiere auditoría favorable y autorización expresa. Sin curl pipe shell, Docker Desktop en Ubuntu, grupo docker para wfadmin o API TCP.

## Precondiciones y procedencia

Confirmar baseline aprobado, identidad VM/VHDX, fingerprint SSH y consola Hyper-V operativa. Repetir recursos, rutas y listeners; resolver límites del inventario de A. Revisar índices oficiales Ubuntu, paquetes retenidos, simulación y cambios de seguridad. Aprobar actualizaciones y eventual reinicio por separado; A no los ejecuta.

Fuente: [instalación oficial Ubuntu](https://docs.docker.com/engine/install/ubuntu/). Utilizar únicamente Noble/stable/amd64. En B, descargar la clave desde `https://download.docker.com/linux/ubuntu/gpg`, inspeccionar su fingerprint por un canal oficial contrastado y registrar hash/fecha. Crear keyring legible en `/etc/apt/keyrings/docker.asc` y fuente DEB822 `/etc/apt/sources.list.d/docker.sources`, con Signed-By limitado a ese keyring, Architectures amd64 y Suites noble. No apt-key global, trusted=yes ni permitir repositorios inseguros. La consulta Windows del índice en A no sustituye la validación de InRelease y paquetes por APT en B.

Verificar previamente ca-certificates, curl y herramientas disponibles de firma; simular las dependencias faltantes antes de aprobarlas. Revisar conflictos con docker.io, docker-compose, docker-compose-v2, docker-doc, podman-docker, containerd y runc de distribución o snap Docker. Si existen, STOP y diseñar migración; no eliminar automáticamente.

## Paquetes candidatos y simulación

| Paquete | Versión propuesta exacta |
|---|---|
| docker-ce | 5:29.9.3-1~ubuntu.24.04~noble |
| docker-ce-cli | 5:29.9.3-1~ubuntu.24.04~noble |
| containerd.io | 2.4.2-4~ubuntu.24.04~noble |
| docker-compose-plugin | 5.8.1-1~ubuntu.24.04~noble |
| docker-buildx-plugin | 0.39.1-1~ubuntu.24.04~noble |

Candidatos publicados al investigar; no son una combinación probada. Revalidar existencia, dependencias y avisos antes de B. Con repositorio autorizado/configurado, consultar apt-cache policy/madison y simular la instalación con las cinco versiones explícitas y `--no-install-recommends`. Revisar también dependencias transitivas; no asumir que pinnear cinco paquetes congela todo Ubuntu. Si se retira una versión, volver a auditoría del delta, sin reemplazar por latest.

## Daemon y servicio — propuesta pendiente

Antes del primer arranque, resolver el efecto de los scripts de paquetes sobre el inicio automático y aprobar el método de instalación/configuración en B. Validar JSON mediante `dockerd --validate --config-file` después de disponer del binario. No sobrescribir un daemon.json preexistente.

Propuesta para revisión, todavía no escrita en Ubuntu:

```json
{
  "log-driver": "json-file",
  "log-opts": {"max-size": "10m", "max-file": "3"},
  "default-address-pools": [{"base": "10.240.0.0/16", "size": 24}],
  "bip": "10.242.0.1/24"
}
```

Subredes candidatas sujetas al inventario completo, no valores definitivos. Mantener firewall backend iptables predeterminado y sus reglas habilitadas; no activar backend nftables experimental ni embedded containerd experimental. Socket Unix local estándar, sin `hosts` TCP ni listener 2375/2376. Habilitar y verificar persistencia de docker/containerd conforme a su empaquetado, sin duplicar unidades. No ejecutar pruebas con contenedores hasta autorización del ticket correspondiente.

Comprobaciones futuras: versiones cliente/servidor/plugins, systemctl is-enabled/is-active, docker info (almacenamiento, logging, raíces), ausencia de sockets TCP, configuración efectiva y puertos antes/después. Registrar cambios reales y códigos. Servicio activo no prueba despliegues correctos.

## Operación y recuperación

Administrar con sudo interactivo. Revisión de parches de seguridad semanal propuesta, actualizaciones por ventana aprobada y versiones registradas; no congelar indefinidamente vulnerabilidades ni habilitar actualización automática de toda la plataforma. La membresía docker y el socket permiten controlar el host; no concederlos como comodidad ([postinstalación](https://docs.docker.com/engine/install/linux-postinstall/)).

Reservar presupuesto de imágenes/builds y medir `/var/lib/docker` y `/var/lib/containerd` con Docker 29; no mover raíces en este ticket. Rotación indicada aplica a contenedores nuevos; verificar overrides y journald en B/E. No limpieza programada, `system prune -a --volumes` ni borrado de datos. Inventariar objetos y referencias antes de aprobar una eliminación específica.

Ante fallo: conservar logs focalizados, unidades, config y versiones, detener avance y usar consola si se pierde SSH. No purgar ni borrar directorios automáticamente. Una desinstalación autorizada retira paquetes identificados y conserva datos; restaurar requiere versiones compatibles y respaldo consistente previo. Un downgrade no revierte migraciones de datos. Ver [recuperación](../../audit-results/WF-INFRA-004.A/persistence-and-recovery-plan.md).
