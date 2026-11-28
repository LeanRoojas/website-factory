# Arquitectura — estado vigente del laboratorio

Actualizado el 2026-11-28 con el estado y las validaciones informados por el Product Owner. WF-INFRA-004 y WF-INFRA-005 están CERRADOS FUNCIONALMENTE por aprobación del PO; la integración documental está autorizada y se hace efectiva al verificar su publicación. Esta entrega no repite pruebas de infraestructura. El [cierre consolidado](docs/audits/WF-INFRA-004-005-closeout.md) registra procedencia y pendientes; el [runbook operativo](docs/runbooks/hosting-platform-operations.md) es la referencia de uso actual.

## Plataforma existente informada

Windows 10 Pro con Hyper-V aloja WF-SERVER-01: 4 vCPU, 8 GiB de RAM fija y VHDX dinámico de 80 GiB. Invitado Ubuntu Server 24.04 LTS, administrador wfadmin. Docker Engine y CLI 29.10.1, Containerd 2.4.2, Compose 5.8.1 y Buildx 0.39.1. Coolify usa el tag efectivo `coolify:latest`; la versión informada es 4.7.9, instalado mediante Compose manual. Sentinel 1.1.5. Traefik usa el tag v3.8; PostgreSQL, 15-alpine; Redis, 7-alpine. La fijación reproducible de versiones y digests sigue pendiente; los candidatos históricos de A no acreditan el contenido instalado.

## Red privada estable

| Enlace | Configuración informada |
|---|---|
| eth0 → Default Switch | DHCP y salida a Internet; conserva el gateway |
| eth1 → WF-LAB-SWITCH | 10.50.0.10/24, MAC 00:15:5d:01:68:03, sin gateway adicional |
| Windows → WF-LAB-SWITCH | 10.50.0.1/24 |
| Docker | Pool 10.240.0.0/16 con subredes /24; Coolify 10.241.0.0/24; docker0 10.242.0.1/24 |

No NAT adicional. Persistencia Netplan informada en /etc/netplan/60-website-factory.yaml. Acceso humano por `ssh wf-server-01` hacia 10.50.0.10. Windows resuelve mediante hosts test.websitefactory.test, portfolio.websitefactory.test, carpinteria.websitefactory.test y karmica.websitefactory.test. Los tres últimos son nombres reservados para pilotos, no despliegues existentes.

## Administración, tráfico y seguridad

Coolify administra mediante SSH y gestiona Traefik. El dashboard http://localhost:8000 y los auxiliares 6001/6002 usan túnel SSH y publicaciones solo en loopback. Traefik publica 80/TCP, 443/TCP y 443/UDP en `0.0.0.0` y `[::]`, todas las interfaces IPv4 e IPv6 de la VM; el puerto 8080 fue retirado y comprobado por el PO. PostgreSQL y Redis no publican puertos directamente al host. No hay exposición pública configurada en router según PO; escuchar en todas las interfaces no equivale a restringir por origen. HTTPS y dominios públicos quedan para otra etapa.

El acceso humano utiliza clave, StrictHostKeyChecking y sudo interactivo. Coolify tiene clave ED25519 propia y privilegios completos de root: excepción SSH con origen 10.241.0.0/24 y destino local 10.242.0.1, usando /root/.ssh/authorized_keys_coolify. El bloqueo de root desde Windows es la política informada. `sshd -T` permite comprobar la configuración efectiva, pero no demuestra un intento real de autenticación rechazado; esta entrega no acredita una nueva prueba negativa de login root.

La red Coolify es compartida. Una vulneración del controlador puede comprometer todo el host y sus datos. Es un riesgo aceptado para el laboratorio, pendiente de revisión antes de producción; no mínimo privilegio ni aislamiento fuerte entre clientes.

## Cargas, persistencia y capacidad

wf-smoke-test está desplegada desde nginx:alpine, con HTTP 200 y rolling update informados por PO. El reinicio recuperó siete contenedores, IP fija e Internet. El PO volvió a validar Check Connection de Coolify: PASS; ya no es un pendiente. El healthcheck de la prueba sí sigue pendiente. No se repitieron estas pruebas durante la integración documental.

Portfolio y carpintería mantienen la estrategia estática propuesta Astro + Tailwind y repositorios independientes. Karmica conserva Next.js, React, TypeScript, PostgreSQL, Prisma y pnpm; no se migran sus bases ni se modifica su proyecto. El repositorio central guarda documentación y automatización, nunca secretos, datos o discos de clientes.

Muestras pasivas del PO: Ubuntu + SSH, 457 MiB; con Docker, 546 MiB; plataforma en reposo, aproximadamente 1,2 GiB; después de reinicio, aproximadamente 1 GiB. RAM disponible: 6,8 GiB; swap usada: 0; disco: 9,6 GiB usado y 64 GiB libre; siete contenedores. No son capacidad máxima, benchmark o SLA. Persistencia de volúmenes y restauración no se deducen de un reinicio exitoso. Backups y restore en WF-INFRA-006 antes de Karmica; la creación del checkpoint anterior no está acreditada.

## Próximo trabajo y decisiones abiertas

WF-P002-001 es la siguiente tarea priorizada, pendiente de autorización y sin iniciar. Pendientes no bloqueantes del cierre funcional: versiones y digests reproducibles, healthcheck de prueba, revisión de seguridad para producción, backups y restauración en WF-INFRA-006, HTTPS y dominios públicos. No se reinterpretan los ADR o planes anteriores como si hubieran definido la implementación manual actual.

## Registro histórico del bootstrap

El texto original que sigue se conserva sin cambios y describe WF-CORE-001. Sus afirmaciones de componentes futuros/no implementados son históricas; el estado vigente es el de las secciones anteriores. Las diferencias y la procedencia de la implementación están en el cierre consolidado.

# Arquitectura
## Estado y fuentes
El ticket WF-CORE-001 define la arquitectura objetivo; el prospecto es contexto estratégico. Ningún componente operativo se implementa en este ticket.

Existencia informada por el Product Owner, sin nueva auditoría de hardware: Windows 10 Pro, Ryzen 7 8700G (8 núcleos/16 hilos), RAM 32 GB, NVMe 1 TB y último espacio disponible 274,46 GB. Hyper-V operativo, sin VM tradicionales registradas; Ubuntu WSL2 y Docker Desktop existentes, con dos PostgreSQL activos de Karmica. La limpieza previa se informa completada. No se inspeccionan ni alteran esos servicios aquí.

## Laboratorio objetivo, todavía no implementado
WF-SERVER-01: Hyper-V generación 2; Ubuntu Server 24.04.5 LTS; 4 vCPU; RAM fija 8 GB; VHDX dinámico 80 GB. Default Switch con NAT privada; Secure Boot compatible con Linux; checkpoints automáticos deshabilitados e inicio automático deshabilitado.
Ubicación prevista: C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01.
ISO informada: C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso; existencia e integridad no verificadas por este ticket.

Administración futura mediante SSH, Docker Engine dentro de Ubuntu, Coolify propuesto y Traefik como reverse proxy objetivo. Sin exposición pública inicial. No se definen IP, dominio ni credenciales ficticias. Default Switch requiere descubrir la dirección y validar acceso; no se asume IP estable. No se modifica Docker Desktop para instalar el Docker de la VM.

## Estático y dinámico
Portfolio y carpintería: Astro y Tailwind propuestos, generación estática y entrega de archivos a un servidor estático administrado mediante Coolify, detrás de Traefik en red privada. Servidor concreto y configuración pendientes; no se ejecuta un monolito por demo.
Karmica: mantener Next.js, React, TypeScript, PostgreSQL, Prisma y pnpm, monolito modular. Contenerización futura después de auditar requisitos, migraciones y persistencia. Redes y secretos por proyecto; base de datos sin exposición pública.
La separación es de carga, artefactos y persistencia; no exige dos servidores físicos en el laboratorio. Un host compartido es un punto único de fallo y no ofrece alta disponibilidad.

## Límites y responsabilidades
El repositorio central contiene estándares, ADR, registro, componentes reutilizables y futura automatización. No contiene código, bases, secretos ni despliegues activos de clientes.
Los pilotos mantienen repositorios independientes y su propio ciclo de vida. Solo Karmica tiene repositorio informado. C:\Dev\WebsiteFactory\client-projects es el área externa prevista; no se crean proyectos allí en este ticket.
C:\Dev\WebsiteFactory\docs conserva los documentos originales; la copia comercial se preserva literalmente.
La fábrica propondrá configuraciones y artefactos reproducibles con revisión humana. Generador, CI/CD, monitoreo, backup externo y hosting productivo no están implementados ni aprobados por este bootstrap.
La estructura e identificadores específicos del ticket sustituyen las sugerencias de árbol y numeración del prospecto para esta etapa. No se adopta Nuxt para Karmica ni se contrata VPS. El primer hito técnico se adapta a laboratorio privado; publicación pública y HTTPS productivo requieren tickets y autorización posteriores.

## Operación futura
Backups y restore se validarán antes de depender del laboratorio. RPO 24 h y RTO 4 h son objetivos exploratorios del prospecto, no SLA. Capacidad, rendimiento, límites de recursos y compatibilidad de versiones se medirán en tickets posteriores. Las referencias del prospecto no se revalidaron en este bootstrap.

