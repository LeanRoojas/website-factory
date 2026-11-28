# WF-INFRA-004.B — Perfil aprobado condicionalmente

Autoridad: ticket del PO «Integrate Architecture A & Docker Engine Installation B». Este documento registra decisiones nuevas sin modificar los tres documentos auditados de A ni sustituir ADR. No declara ejecutada ninguna instalación. B depende de A integrada/publicada y verificada. Servidor: WF-SERVER-01, VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619, DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D, Ubuntu24.04.5/noble/amd64, 4vCPU/8GiB fijos/VHDX dinámico80GiB, Running y Default Switch. Autenticación SSH por clave, fingerprint Ed25519 SHA256:zd8k794T21MW3j68ScnLaUEajdhQMTssf2kuMe29Rdg; IP descubierta, no asumida.

## Recuperación y reservas

Inventario administrativo actual: identidad/disco, hardware/memoria fija, asociación directa de adaptador, firmware/Secure Boot, checkpoints, integración Linux y consola. Reservas: host RAM disponible>=4GiB sin restar nuevamente la VM existente; host disco>=40GiB tras presupuestar crecimiento VHDX y margen checkpoint; invitado RAM>=2GiB, disco>=20GiB además de15GiB de presupuesto build. Presupuestar inicialmente hasta80GiB adicionales para crecimiento del checkpoint durante la ventana y revisar espacio/tamaño efectivo; es margen preventivo, no promesa de cota física exacta.

Un único checkpoint WF-INFRA-004.B-pre-maintenance, producción. Verificar servicio de integración backup/checkpoint, soporte Linux/fsfreeze y ausencia de checkpoints inesperados. Guardar política original, cambiar temporalmente a ProductionOnly si es necesario, confirmar que no puede haber fallback y crear una sola vez. Restaurar exclusivamente la política original y verificarla, con checkpoints automáticos deshabilitados. Si no puede garantizarse producción válida: STOP. Registrar tipo/ID/fecha/estado/rutas y disponibilidad de consola. No restaurar, borrar, recrear ni cambiar hardware. [Microsoft: checkpoints](https://learn.microsoft.com/en-us/windows-server/virtualization/hyper-v/checkpoints).

## Mantenimiento supervisado

Fuentes Ubuntu oficiales existentes, APT sin concurrencia; índices actualizados y simulación de upgrade sin eliminaciones. No dist-upgrade/full-upgrade/autoremove/release upgrade. Revisar seguridad vigente y SQLite (A documenta que2.11 no incorpora cambios de2.10), AppArmor/systemd/Netplan/cloud-init y dependencias. Presentar lista exacta al PO y esperar aprobación antes del upgrade efectivo. Ante aviso relevante sin resolver, STOP. Si hace falta reinicio, solicitar confirmación y ejecutar uno limpio, con consola y validación de identidad/BootID/red/SSH/sudo después. No instalar herramientas para diagnosticar como efecto lateral.

## Docker: procedencia y versiones

APT oficial https://download.docker.com/linux/ubuntu, Noble/stable/amd64; DEB822 /etc/apt/sources.list.d/docker.sources y Signed-By /etc/apt/keyrings/docker.asc. Verificar fingerprint con referencia oficial confiable, autenticación InRelease, hashes y dependencias. No apt-key global, trusted=yes ni scripts curl pipe shell. Conflictos o configuraciones previas: STOP, sin desinstalación automática.

| Paquete | Candidato autorizado para revalidar |
|---|---|
| docker-ce | 5:29.9.3-1~ubuntu.24.04~noble |
| docker-ce-cli | 5:29.9.3-1~ubuntu.24.04~noble |
| containerd.io | 2.4.2-4~ubuntu.24.04~noble |
| docker-compose-plugin | 5.8.1-1~ubuntu.24.04~noble |
| docker-buildx-plugin | 0.39.1-1~ubuntu.24.04~noble |

Simular cinco versiones explícitas con --no-install-recommends. Registrar dependencias transitivas. Versión retirada, aviso relevante o incompatibilidad: solicitar aprobación del delta, sin latest. [Docker Ubuntu](https://docs.docker.com/engine/install/ubuntu/).

## Primer arranque y configuración

Mecanismo temporal específico propuesto para B: comprobar primero que no existen máscaras/unidades override propias del administrador en /etc/systemd/system ni /run/systemd/system para docker.service, docker.socket y containerd.service. Si existen: STOP. Crear exclusivamente máscaras runtime de esas tres unidades antes de instalar; verificar enlaces exactos a /dev/null y ausencia de procesos/listeners Docker. No policy-rc.d global, cambios de ExecutionPolicy ni desactivación global de servicios. Revisar empaquetado/simulación antes de ejecutar y registrar lo realmente realizado.

Antes del primer arranque escribir solo si no existe /etc/docker/daemon.json, después de revalidar rutas activas sin solapamiento:

```json
{
  "log-driver": "json-file",
  "log-opts": {"max-size": "10m", "max-file": "3"},
  "default-address-pools": [{"base": "10.240.0.0/16", "size": 24}],
  "bip": "10.242.0.1/24"
}
```

Validar JSON y dockerd --validate tras instalar los binarios, mientras las máscaras siguen activas. Antes de quitarlas confirmar versiones, configuración y ausencia de arranque prematuro. Retirar solo máscaras runtime introducidas por B, verificando su identidad; activar/habilitar docker y containerd oficiales y comprobar is-enabled/is-active. Si falla cualquier paso, conservar evidencia y detenerse, sin reinstalar o reparar improvisadamente. No reiniciar para probar persistencia Docker.

Docker convencional, backend iptables predeterminado y gestión de reglas habilitada, socket Unix local sin2375/2376, logs10m×3. No grupo docker para wfadmin, permisos especiales de socket, rootless, API remota o nuevos usuarios/claves. No red Coolify. Pools condicionados al inventario vigente; incertidumbre de motores detenidos/VPN desconectadas aceptada por PO para este lab aislado, sin arrancarlos. Revisar otra vez antes de conectar motores/redes/VPN.

## Pruebas, baseline y límites

Verificar versión/info/Compose/Buildx, servicio habilitado/activo, daemon/rotación/raíces Docker+containerd, bridge10.242.0.1/24, reglas/listeners/rutas y SSH. Cambios de NAT/forwarding propios de Docker deben quedar identificados, sin modificar host/router/firewall Windows ni desactivar gestión Docker.

Una imagen oficial hello-world AMD64 fijada por digest de registro y un solo contenedor prefijo wf-infra-004b, sin puertos, montajes, privileged o socket. Una red descartable prefijo wf-infra-004b, dentro de10.240/16 sin conflictos. Conservar evidencia y borrar solo contenedor/red del ticket después de confirmar identidad. Sin prune; imagen puede permanecer.

Baseline1: dos muestras pasivas, inicial y estabilizada, RAM/swap/load/disco/host/AVHDX/unidades/almacenamiento e inventario Docker comparados con histórico0. No capacidad máxima. systemd habilitado acredita configuración, no persistencia efectiva tras reinicio; esa prueba queda para validación integral futura. Publicar únicamente integración A; evidencias B locales hasta auditoría. No Coolify/Traefik/C, ni cambios en WSL/Docker Desktop/Karmica.
