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

