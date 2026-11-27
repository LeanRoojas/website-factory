# Validación y persistencia del servidor

Estado operativo comprobado en WF-INFRA-003.D, pendiente auditoría independiente. Ubuntu24.04.5 LTS/kernel6.8.0-151-generic, wf-server-01/wfadmin; 4vCPU, RAM fija8GiB, VHDX dinámico80GiB, GPT/EFI/ext4, swapfile4GiB, zona America/Argentina/Tucuman. SecureBootOn, DVD vacío, UEFI Ubuntu primero. AliasSSH wf-server-01, IP observada después de reboot172.19.119.149, DHCP no permanente. Padre pendiente de auditoría final y cierre.

## Reinicio controlado

Solo bajo ticket autorizado: comprobar VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619 y DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D, firmware/hardware y consolaHyperV disponible; confirmar ausencia de administración concurrente, jobs críticos y locksAPT/dpkg. Host VMyaRunning: no restar nuevamente8GiB de RAM; medir reserva y disco considerando crecimiento máximo. Capturar guest/BootID/claves/hashsnippet/socket/recursos. PO ejecuta date y un único sudo reboot con contraseña local, sin almacenarla. No Reset-VM/TurnOff, segundo reinicio automático o Apply.

## Recuperación DHCP e identidad

Comprobar Running y reconectar SSH estricto con timeout. Si no recupera en plazo inicial5min, detener automatización y usar consola; nunca escanear red. En D la IPcambió y se pasó a consola tras primer timeout. Obtener ip-br/route y fingerprint Ed25519 por consola; confirmar VM/disco y conflictosknown_hosts. Solo actualizar HostName del alias, preservando otras configuraciones. Nueva inscripción requiere PO y comparación exacta SHA256:zd8k794T21MW3j68ScnLaUEajdhQMTssf2kuMe29Rdg; no StrictHostKeyChecking=no ni eliminar entradas ajenas. Cliente normal siempreStrictHostKeyChecking=yes.

## Comprobaciones posteriores

BootID distinto acredita arranque real. Registrar hostnamectl/os-release/kernel/uptime/timedatectl/red/rutas/lsblk/findmnt/df/free/swapon/socket/servicio/failedunits. Comparar identidades, claves, permisos y hashsnippet. Exigir recuperaciónSSHsinactivación manual; si requiere reparación, FAIL y STOP, no corregir automáticamente.

Repetir positiva y segunda sesión independientes, negativa sin clave con oferta servidor solo publickey y negativa root. PO sudo-k/-v, sshd-t0 y sshd-T-C con usuario/IPorigen/host reales; siete directivas de C intactas. Sin NOPASSWD o modificaciones de políticas.

## Baseline sin carga

Dos muestras pasivas UTC con uptime,RAM/swap,raíz,load,procesos/servicios/unidadesfallidas y métricasHyperV/host. En D intervalo157,321s; primera muestra tras recuperación supervisada, no inicio inmediato. Valores exactos resource-baseline.json y tablaMD. No instalar herramientas ni generar carga; no prueba de capacidad máxima.

## Recuperación y siguientes etapas

ConsolaHyperV y sudo original disponibles. Si identidadcambia, bootfalla o SSHrequiere reparación: conservar evidencia y solicitar diagnóstico específico, sin reinicios/reparaciones repetidas. DefaultSwitch puede cambiarIP y KVP no siempre informa; consola es canal de recuperación verificado.

Precondiciones para Docker/Coolify: auditoría independiente favorable y cierre autorizado del padre, ticketWF-INFRA-004 explícito, recursos vigentes, aislamiento/redes/persistencia/recuperación definidos. D no instalaDocker/Coolify/Traefik ni autoriza esa etapa. No modificarWSL/DockerDesktop/Karmica, firewall/router o swap/discos.

Evidencias en audit-results/WF-INFRA-003.D/, incluidas limitaciones de medición y comandosPO. Los runbooks históricos previos no fueron alterados.
