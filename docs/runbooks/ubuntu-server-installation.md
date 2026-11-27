# Ubuntu Server: instalación manual supervisada

## Estado final aprobado de B y transición a C

B está instalada, verificada y aprobada por auditoría independiente: 12 PASS y 1 N/A autorizado, sin hallazgos bloqueantes. El cierre integrado/publicado se hace efectivo al verificar el commit de integración. Los pasos de instalación siguientes conservan contexto del plan inicial; no deben repetirse sobre esta VM instalada.

Perfil final: Ubuntu Server 24.04.5 LTS estándar, wf-server-01, wfadmin, America/Argentina/Tucuman; GPT/UEFI con EFI y raíz ext4, sin LVM/LUKS; swapfile /swap.img de 4 GiB autorizado en lugar del objetivo inicial de 2 GiB. OpenSSH no se instaló en B porque no podía deshabilitarse la autenticación por contraseña desde esa pantalla; el PO autorizó diferir instalación y configuración segura a C. No habilitar acceso remoto inseguro para seguir el plan original.

VM Running, DVD vacío, ISO preservada y Secure Boot On. Orden efectivo aprobado: entrada UEFI Ubuntu (\EFI\ubuntu\shimx64.efi), VHDX existente y DVD vacío. El PO aprobó conservar la entrada Ubuntu delante del dispositivo; no forzar otra corrección de firmware. Arranque instalado y tabla GPT observados tras apagado limpio y reinicio. No ejecutar Apply.

WF-INFRA-003.C ahora está autorizado exclusivamente después de verificar esta integración de B. Incluye OpenSSH seguro, clave dedicada con passphrase introducida por el PO y comprobaciones remotas; no reiniciar, modificar hardware/swap/redes ni iniciar D. Las evidencias históricas de A/B y sus manifiestos permanecen inmutables; el runbook actualizado es documentación operativa posterior.

WF-INFRA-003.A integrada y publicada en `94c5fbe653f7b20f5b281421f2d0c847302a34ba`. El Product Owner aprobó la auditoría y este perfil de WF-INFRA-003.B. Este segundo cambio documental corrige caracteres dañados y registra las decisiones aprobadas; no altera retrospectivamente los informes ni el manifiesto histórico de A. Las operaciones B aquí descritas son PROPUESTAS hasta que sus resultados se observen y registren en `audit-results/WF-INFRA-003.B/`.

## 1. Perfil aprobado de instalación B

| Parámetro | Decisión aprobada |
|---|---|
| Sistema | Ubuntu Server 24.04.5 LTS AMD64, perfil estándar, no minimizado, sin escritorio |
| Idioma | English |
| Teclado | Confirmar con el PO; preferencia Spanish Latin American |
| Identidad | Hostname `wf-server-01`, administrador `wfadmin` |
| Zona horaria | `America/Argentina/Tucuman` |
| Red | DHCP mediante Default Switch; sin exposición pública, proxies o redes nuevas |
| Disco | Exclusivamente el VHDX dinámico existente de 80 GiB |
| Particionado | Guiado GPT/UEFI, EFI administrada por el instalador, raíz ext4 con el espacio restante |
| LVM / cifrado | Sin LVM y sin LUKS |
| Swap | Swapfile final de 4 GiB, aprobado por el PO; no modificar |
| Paquetes | OpenSSH omitido en B por aprobación del PO; reservado a C. Sin paquetes ni snaps opcionales |
| SSH inicial | B terminó sin OpenSSH. Administración por consola hasta la configuración segura de C |
| SSH final | Instalación segura, clave dedicada y pruebas remotas en C, autorizado tras verificar integración de B |

Las pantallas y su orden varían según el instalador. No asumir valores predeterminados ni equivalencia exacta de etiquetas. Si propone almacenamiento diferente o no permite garantizar una configuración SSH inicial segura, informar y detenerse antes de confirmar/habilitar acceso remoto.

## 2. Preflight obligatorio antes de iniciar

A y ambos commits documentales deben estar publicados, HEAD local/remoto coincidentes, repositorio privado, main/origin/main y working tree limpio antes de crear evidencia B. No ejecutar Apply.

Identidades obligatorias:

- VM `WF-SERVER-01`, ID `b5e212ab-c1a1-4a1a-8e16-e47e627fd619`, generación 2 y estado `Off`.
- 4 vCPU, 8 GiB de RAM fija, VHDX dinámico con capacidad máxima 80 GiB, Default Switch.
- DiskIdentifier `C8D34136-C112-45BC-AA9F-A43A9F1B786D`.
- VHDX `C:\Dev\WebsiteFactory\lab\virtual-machines\WF-SERVER-01\WF-SERVER-01.vhdx`.
- ISO `C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso`, asociada al DVD y primera en orden de arranque.
- Secure Boot habilitado con plantilla `MicrosoftUEFICertificateAuthority`.

Ejecutar Verify y exigir Conformant, 21/21 PASS y cero operaciones. Calcular SHA256 local de ISO y comparar exactamente con `97f3d7ffb032c3eb3b23d2c8be9cc76e60c2c1f2c0146ba5ba9fe01cafae0fd8`, autenticado mediante checksum firmado en A. No sustituir ISO ni obtener otra versión.

Repetir mediciones: RAM disponible menos 8 GiB debe ser al menos 4 GiB; disco libre proyectado considerando crecimiento máximo del VHDX debe conservar al menos 40 GiB. Restar los 80 GiB completos es una cota conservadora admisible. No detener servicios/aplicaciones automáticamente ni cambiar recursos para aprobar el preflight. Inventario inaccesible nunca significa VM ausente.

## 3. Instalación manual supervisada

1. Después del preflight, iniciar exclusivamente la VM identificada y abrir su consola Hyper-V. El PO realiza las interacciones gráficas y escribe directamente las credenciales; el agente acompaña según pantallas observadas. No solicitar contraseñas por chat, capturarlas ni guardarlas en evidencias.
2. Seleccionar English, confirmar con PO el teclado y seleccionar Ubuntu Server estándar. No actualizar a otra versión de Ubuntu ni instalar un entorno gráfico. Ante oferta de actualizar el instalador, informar antes de aceptar si cambia el flujo aprobado.
3. Usar DHCP mediante Default Switch, sin proxy adicional y con mirror oficial Ubuntu. Registrar IP/gateway/DNS observados; la IP DHCP no se considera permanente. No modificar firewall, router, red del host, WSL o Docker Desktop.
4. Seleccionar particionado guiado en el único disco autorizado de 80 GiB, sin LVM y sin cifrado LUKS. Antes de confirmar el formateo, correlacionar la única unidad del instalador con el único VHDX conectado y su identidad comprobada desde Hyper-V. Revisar pantalla completa del resumen: GPT/UEFI, EFI del instalador y raíz ext4 con el espacio restante. No deducir identidad solo de un nombre como sda. Si hay discos adicionales o distribución diferente, STOP antes de confirmar. Solo el formateo de este VHDX vacío está autorizado.
5. Establecer hostname `wf-server-01` y usuario `wfadmin`. El PO introduce contraseña directamente en consola. No registrar capturas de formularios con credenciales ni crear acceso remoto de root.
6. Instalar OpenSSH Server. No importar claves externas ni generar claves nuevas de usuario. Desmarcar autenticación por contraseña si el instalador lo permite, dejando la consola como administración hasta C. Si esa opción no existe o su efecto no puede garantizarse, pausar y consultar antes de habilitar un acceso remoto inseguro. No modificar el firewall del host como alternativa.
7. No seleccionar paquetes ni snaps opcionales. Completar instalación y observar el resultado antes de declararla terminada.
8. Configurar zona horaria durante la instalación si hay opción; si no, dentro del invitado instalado: `sudo timedatectl set-timezone America/Argentina/Tucuman`. Verificar con `timedatectl`; no asumir una pantalla específica.

## 4. Reinicio, retiro de ISO y arranque definitivo

Seguir instrucciones reales del instalador, evitando arrancarlo de nuevo. Retirar exclusivamente la asociación de la ISO del DVD, sin borrar el archivo ISO. Si hace falta apagar para cambiar firmware, usar apagado limpio del invitado. No `Stop-VM -TurnOff`, recreación de VM o modificaciones del VHDX desde el host.

Procedimiento PROPUESTO para B, después de confirmar instalación terminada y apagado limpio:

```powershell
$vm = Get-VM -Name 'WF-SERVER-01' -ErrorAction Stop
if ($vm.Id.ToString() -ne 'b5e212ab-c1a1-4a1a-8e16-e47e627fd619' -or $vm.State.ToString() -ne 'Off') { throw 'STOP identidad/estado' }
$disks = @(Get-VMHardDiskDrive -VM $vm -ErrorAction Stop)
$dvds = @(Get-VMDvdDrive -VM $vm -ErrorAction Stop)
if ($disks.Count -ne 1 -or $dvds.Count -ne 1) { throw 'STOP dispositivos' }
$vhd = Get-VHD -Path $disks[0].Path -ErrorAction Stop
if ($vhd.DiskIdentifier.ToString() -ne 'C8D34136-C112-45BC-AA9F-A43A9F1B786D') { throw 'STOP disco' }
if ($dvds[0].Path -ne 'C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso') { throw 'STOP ISO inesperada' }
Set-VMDvdDrive -VMDvdDrive $dvds[0] -Path $null -ErrorAction Stop
Set-VMFirmware -VMName $vm.Name -FirstBootDevice $disks[0] -ErrorAction Stop
Get-VMFirmware -VM $vm -ErrorAction Stop
Get-VMDvdDrive -VM $vm -ErrorAction Stop
```

Comprobar DVD vacío, VHDX primero y Secure Boot conservado antes de iniciar desde disco. Si el instalador necesita retirar ISO antes de poder apagar limpiamente, coordinar esa retirada con su pantalla real y verificar identidades antes del cambio; no forzar apagados para seguir una secuencia rígida. Validar que arranca Ubuntu instalado y no el instalador.

Después de instalar, Running, DVD vacío y nuevo orden de arranque difieren legítimamente del contrato de aprovisionamiento inicial. **No ejecutar Apply para restaurar el contrato anterior.** No modificar el aprovisionador para ocultar esas diferencias; comparar hardware e identidades mediante consultas específicas.

## 5. Comprobaciones del invitado y posteriores en Hyper-V

Mediante consola local del PO, observar y registrar sin credenciales:

```bash
cat /etc/os-release
uname -r
hostnamectl
timedatectl
id
lsblk -f
findmnt /
df -h
free -h
swapon --show
ip -br address
ip route
systemctl status ssh --no-pager
sudo sshd -t
sudo sshd -T
```

Exigir versión aprobada, hostname/usuario/zona horaria correctos, raíz ext4 sin LVM/LUKS, EFI, DHCP privado, swapfile 2 GiB y OpenSSH sin autenticación remota insegura. Registrar distribución real de espacio y versión de kernel. Si swap no coincide, documentar y consultar antes de cambiarlo. No asumir que ejecutar sshd -t prueba autenticación: revisar configuración efectiva con sshd -T, incluyendo directivas Include/Match y algoritmos de autenticación; cualquier resultado ambiguo o acceso por contraseña/root requiere STOP antes de dar por seguro el servicio. La prueba remota por clave es de C, no se declara ejecutada en B.

Desde el host comprobar nuevamente VM ID, DiskIdentifier, Secure Boot, CPU, RAM, capacidad del disco y red. No instalar Docker Engine, Coolify, Traefik o servicios futuros. Preservar recursos externos sin inspeccionar secretos de otros proyectos.

## 6. Evidencias, parada y recuperación

Crear solo evidencia B bajo `audit-results/WF-INFRA-003.B/`, sin staging/commit/publicación antes de auditoría. Incluir informes de implementación/decisiones/preflight, hash ISO, Hyper-V antes/después, resultados de sistema/almacenamiento/red del invitado, checklist, estado Git y manifiesto SHA256. Paquete focalizado externo `C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-003.B-audit.zip`; registrar tamaño, cantidad y hash. Capturas solo sin contraseñas, claves privadas o datos sensibles.

Ante identidad inesperada, recursos insuficientes, cambios no previstos, diferencias de almacenamiento o inseguridad SSH: detenerse y solicitar decisión humana. Conservar evidencia sin rollback destructivo, limpieza o reinstalación automática. No iniciar C.

## 7. Referencias y preservación histórica

- https://releases.ubuntu.com/24.04.5/
- https://releases.ubuntu.com/24.04.5/SHA256SUMS
- https://releases.ubuntu.com/24.04.5/SHA256SUMS.gpg
- https://ubuntu.com/tutorials/how-to-verify-ubuntu
- https://canonical-subiquity.readthedocs-hosted.com/en/latest/tutorial/screen-by-screen.html
- https://ubuntu.com/server/docs/how-to/security/openssh-server/

El manifiesto de A sigue describiendo el runbook originalmente auditado, SHA256 `EDCCA2C2A1B12580DD6E82E72F2FA47D8227BAE0DDB476D2050136CEF2F467B6`, recuperable del ZIP inmutable o primer commit de A. El nuevo hash documental figura en `docs/audits/WF-INFRA-003.A-final-audit.md`. No recalcular los informes históricos para hacerlos coincidir con esta revisión.
