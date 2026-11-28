# Preflight — WF-INFRA-004.A

Fecha: 2026-11-27. Resultado: PASS de preflight de A, completado al incorporar la evidencia nativa administrativa del PO. La investigación previa se conserva sin repetición. No iniciar B.

## Repositorio

Raíz C:/Dev/WebsiteFactory/website-factory, main, HEAD 1ad7b58cc7abdc4ea658f09312ad536f94e665ef. Origin HTTPS LeanRoojas/website-factory, upstream origin/main. git ls-remote origin refs/heads/main devolvió el mismo SHA (exit0). gh repo view devolvió nameWithOwner LeanRoojas/website-factory, isPrivate=true y defaultBranchRef main (exit0). Árbol y staging inicialmente limpios en la comprobación de inicio; la recaptura git-preflight.txt contiene ya los archivos nuevos exclusivos de A y confirma cero cambios versionados/staging. No commits/push ni cambios a .git.

Lectura íntegra de AGENTS, WORKFLOW, ARCHITECTURE, BACKLOG, ROADMAP, SETUP_STATUS, ADR-002/003, ssh-access, server-validation y auditoría003.D. Textos históricos describen sus momentos previos; el ticket actual autoriza únicamente A. Se utilizaron lecturas UTF-8 explícitas tras observar que Get-Content por defecto mostraba mal acentos; ningún documento histórico fue reescrito.

## Identidad y acceso

SSH con alias actualizado, usuario wfadmin, host172.19.118.37. Opciones de consulta: BatchMode=yes, StrictHostKeyChecking=yes, UpdateHostKeys=no, HostKeyAlgorithms=ssh-ed25519, ForwardAgent=no, ClearAllForwardings=yes, ConnectTimeout15. El cliente se resolvió como ejecutable explícito. La identidad sandbox no tenía alias correcto: se usó ejecución autorizada fuera del sandbox con el perfil real, sin copiar claves/config ni deshabilitar controles.

Fingerprint público observado por SSH y contrastado contra el autorizado: SHA256:zd8k794T21MW3j68ScnLaUEajdhQMTssf2kuMe29Rdg. Hostname wf-server-01; Ubuntu24.04.5/noble/amd64/kernel6.8.0-151-generic; 4 CPU observadas; recursos y rutas actuales en capturas raw. StrictHostKeyChecking permaneció habilitado y no se actualizó known_hosts por estas consultas.

Get-VM -Name WF-SERVER-01 -ErrorAction Stop falló originalmente con permiso de autorización Hyper-V, incluso fuera del sandbox (invocación PowerShell1, no código nativo del cmdlet). Se detuvo la consulta y el PO aportó posteriormente el inventario desde PowerShell administrador, sin modificar permisos. VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619 y DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D coinciden con el histórico aprobado; 13 comprobaciones automáticas PASS en hyperv-baseline-comparison.json. Generación2, CPU4, MemoryStartup8589934592, VHDX Dynamic85899345920, rutas anidadas de configuración y VHDX conformes. Fuente y límites en hyperv-evidence-assessment.md. No se ejecutó Verify del aprovisionador postinstalación.

vmconnect.exe existe en Windows y la consola fue comprobada operativamente en D; no se volvió a abrir en A. El PO pudo consultar administrativamente VM/disco actuales. No se presenta esta combinación como prueba de reconexión actual de consola. VM Running y propiedades reportadas conformes; no se abrió ni modificó consola/VM.

## Invitado y mantenimiento

Systemd running, cero unidades fallidas, ssh.socket/ssh.service/unattended-upgrades activos. RAM/swap/ext4 y root actual en resource-baseline.json. DNS resuelve Docker/Coolify; consultas HTTPS HEAD IPv4 con validación TLS devuelven200 y exit0, sin descargar componentes al servidor. Interfaz eth0, DHCP/gateway/DNS vigentes capturados. Listeners solo SSH22, resolver53 loopback y DHCP68; no panel/proxy/API Docker.

dpkg-query de docker-ce/cli/docker.io/containerd/containerd.io/podman/plugins no encontró esos paquetes (exit1 esperado por ausencia, stderr conservado). Directorios objetivo de Docker/Containerd/Coolify ausentes. No se interpreta ausencia de esos nombres como auditoría exhaustiva de todo software posible. Estado de actualizaciones y simulación en os-update-assessment.md.

sudo -n ufw y sudo -n sshd -T devolvieron1 porque requieren contraseña. No se intentó eludir sudo. PO ejecutó localmente apt-get update (código explícito0), ufw status verbose (inactive) y sshd -T contextual (siete directivas esperadas). Las otras consultas humanas no aportaron códigos numéricos: ver po-interactive-results.md. El ruleset completo nftables/iptables sigue sin captura privilegiada; UFW inactive no certifica ausencia de otras reglas.

## Host y redes externas

RAM visible32.630.488KiB, libre7.909.860KiB y C: libre283.406.327.808bytes en la muestra. Rutas/default/IPv6 preservados en host-network-resources.json; comparación CIDR84pares sin superposición para candidatos. No cambios a adaptadores o configuración.

WSL Ubuntu/docker-desktop detenidos, wsl --list --verbose exit0. Docker network ls exit1 por pipe del motor no disponible. No iniciar servicios/distros ajenos para completar el inventario. Redes persistentes, rutas internas WSL y VPN desconectadas: limitación registrada y precondición de revalidación para B. No consultar datos de contenedores/bases Karmica.

## Comparación posterior y límites

guest-final-raw.txt captura fingerprint, estado de servicios, listeners, rutas y directorios ausentes. Hash de /var/lib/dpkg/status y snippet SSH idénticos entre captura posterior a APT y captura final; comparación estructurada en guest-state-comparison.json. No hay hash de toda la base dpkg previo al primer apt update: no afirmar una prueba byte por byte que no se capturó. Las operaciones registradas no instalaron paquetes y el PO solo autorizó/ejecutó refresco de índices.

El bloqueo nativo se resolvió mediante evidencia PO, sin inventario completo de todas las propiedades Hyper-V antes/después. FileSize actual8124366848bytes; crecimiento respecto a D234881024bytes, métrica variable, no divergencia de identidad. Nueva muestra pasiva host/invitado en host-resource-resume.json y guest-resume-raw.txt: RAM host5,4708GiB libre y disco proyectado191,2069GiB tras reservar crecimiento restante del VHDX; ambas reservas preventivas PASS. Datos dpkg/snippet SSH siguen idénticos (resume-guest-state-comparison.json), misma IP/ruta/MAC y directorios Docker/Coolify ausentes.

Default Switch Internal existe en salida PO; no incluye asociación directa de adaptador ni histórico de SwitchId. La interfaz/MAC invitada y rutas actuales corroboran la topología histórica, sin certificar una nueva inspección de todas las propiedades de red. Mantener los límites sobre motores detenidos, VPN y ruleset invitado; no se convierten en aprobación de instalación. AC-A02 y AC-A14 pasan a PASS para investigación/preparación de A. B requiere auditoría y autorización independientes.
