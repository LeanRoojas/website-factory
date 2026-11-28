# WF-INFRA-004.A — Diseño de plataforma de hosting

Fecha de investigación: 2026-11-27. Estado: propuesta para auditoría, sin aprobación de instalación. Base Git: `1ad7b58cc7abdc4ea658f09312ad536f94e665ef`. AGENTS y WORKFLOW gobiernan el proceso. Este documento complementa la arquitectura histórica y ADR-002/003; no los sustituye ni cambia sus estados.

## Existente, propuesto y pendiente

Existente: Ubuntu Server 24.04.5 LTS AMD64, kernel 6.8.0-151-generic, OpenSSH por clave, wfadmin con sudo interactivo, Default Switch y DHCP. SSH autenticado a 172.19.118.37, fingerprint Ed25519 contrastado con el autorizado. No se detectaron paquetes Docker/Containerd/Podman consultados ni /etc/docker, /var/lib/docker, /var/lib/containerd o /data/coolify. El PO aportó la consulta nativa administrativa: identidad VM/VHDX, hardware y rutas conformes, VM Running y Default Switch Internal presente; ver preflight y límites de la evidencia de red.

Propuesto: Docker convencional desde APT oficial, administración humana con sudo, Coolify autohospedado con Compose oficial fijado, Traefik administrado por Coolify. No servicios instalados, claves creadas o puertos habilitados en A. Las versiones candidatas y sus digests se documentan en la matriz de compatibilidad; disponibilidad publicada no acredita funcionamiento conjunto en esta VM.

```mermaid
flowchart TD
    W[Windows: administración humana] -->|SSH privado con identidad estricta| U[Ubuntu: wf-server-01]
    U --> D[Docker Engine y Compose propuestos]
    D --> C[Coolify: control y persistencia propios]
    C -->|SSH con identidad de servicio por aprobar| U
    C --> T[Traefik administrado por Coolify]
    T --> S[Sitios estáticos: portfolio y carpintería]
    T --> A[Aplicación dinámica: Karmica futura]
    A --> P[PostgreSQL interno y volúmenes por proyecto]
```

## Límites

Repositorio central: estándares, planes, referencias y futura IaC. Repositorios piloto: código y builds independientes. Los datos, claves, archivos .env efectivos, volúmenes y VHDX permanecen fuera de Git. No migrar los PostgreSQL de Karmica para probar la plataforma.

Estáticos: compilar en un proceso controlado y servir archivos con un contenedor liviano detrás del proxy. Dinámicos: runtime y base con persistencia y redes explícitas. El aislamiento lógico de redes/volúmenes no equivale al aislamiento de máquinas independientes; Docker y Coolify comparten un host con un único punto de fallo. No se promete HA, densidad de clientes ni SLA.

## Decisiones propuestas para revisión

1. Docker convencional y socket Unix local. No grupo docker para wfadmin, API TCP, rootless experimental ni cambios al Docker Desktop de Windows. Propuesta de instalación y logs en el runbook Docker.
2. Coolify manual con componentes oficiales del commit `fb4bf6a3671e423e02e93591cd339b80f008d4f3`, asociado a v4.7.9. Evitar que un instalador dinámico vuelva a decidir Docker, red y claves. Mayor responsabilidad de mantener la composición y las migraciones: revisión antes de cada actualización.
3. Aprobación separada de la identidad de servicio: la política SSH actual impide la automatización estándar. Una cuenta no root con NOPASSWD completo conserva privilegios root. No hay una solución de privilegios reducidos validada en A.
4. Panel inicial solo por túnel SSH y publicaciones loopback. Registro inicial atendido por el PO, secretos fuera de logs y MFA. Traefik privado en D; DNS/direcciones estables en WF-INFRA-005, sin ACME público ni puertos del router en esta fase.
5. Redes candidatas separadas de las rutas observadas; confirmación contra Docker Desktop/WSL detenidos y futuras VPN antes de instalar. No aprobación de subred definitiva.
6. Recuperación previa a B/C con autorización y custodia de secretos; estrategia completa y restore antes de Karmica en WF-INFRA-006.

Las decisiones 2–5 son propuestas pendientes de aprobación independiente, no permisos implícitos. Si se desea adoptar/revisar ADR-002, preparar un ADR separado que enlace este análisis y registre expresamente la aceptación; el original permanece intacto.

## Secuencia y condiciones de parada

| Etapa | Resultado previsto | Condición antes de ejecutar |
|---|---|---|
| A | Investigación, preflight, runbooks y evidencias | Sin instalación |
| B | Actualizaciones aprobadas y Docker operativo | Auditoría A, autorización PO, red y recuperación aprobadas, simulación APT revisada |
| C | Coolify configurado y acceso privado controlado | Docker validado, identidad SSH aprobada, versiones/digests y custodia resueltos |
| D | Traefik, aplicación descartable y persistencia | Controles de exposición efectivos, sin datos reales |
| E | Baselines comparables, documentación y cierre | Evidencias y auditorías previas; no confundir mínimos con capacidad |

Parar ante identidad distinta, configuración preexistente inesperada, conflicto de rutas, fallo de firma o digest, falta de reserva, necesidad de cambiar SSH/firewall sin autorización o exposición del registro inicial. No reparar automáticamente ni ejecutar Apply del aprovisionador.

## Evidencias relacionadas

[Preflight](../../audit-results/WF-INFRA-004.A/preflight-report.md), [versiones](../../audit-results/WF-INFRA-004.A/version-compatibility-matrix.md), [privilegios](../../audit-results/WF-INFRA-004.A/privilege-model.md), [red y puertos](../../audit-results/WF-INFRA-004.A/network-and-port-plan.md), [recuperación](../../audit-results/WF-INFRA-004.A/persistence-and-recovery-plan.md), [fuentes oficiales](../../audit-results/WF-INFRA-004.A/source-references.md).
