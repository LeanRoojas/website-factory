# Ubuntu Server: instalaci?n manual supervisada

WF-INFRA-003.A, preparado 2026-11-27T00:06:50.218Z. **Solo preparaci?n: no se inici? la VM ni el instalador.** Las instrucciones de instalaci?n, reinicio, SSH y firmware de este documento son PROPUESTAS para WF-INFRA-003.B y requieren su autorizaci?n espec?fica.

## 1. Barreras antes de iniciar B

Repetir Verify en sesi?n administradora y exigir Conformant, 21/21 PASS, cero operaciones y estado Off. No ejecutar Apply. Confirmar VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619 y DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D, generaci?n 2, 4 vCPU, RAM fija 8 GiB, VHDX din?mico 80 GiB, Default Switch, Secure Boot MicrosoftUEFICertificateAuthority y DVD primero.

ISO ?nica autorizada: C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso. SHA256 autenticado: 97f3d7ffb032c3eb3b23d2c8be9cc76e60c2c1f2c0146ba5ba9fe01cafae0fd8. No reemplazar ni descargar otra ISO. Si cambia el archivo, repetir comparaci?n y cadena de firma antes de usarlo.

Medici?n de A (2026-11-27T00:04:44.6529800Z): RAM libre 16.52 GiB, restante tras reservar 8 GiB 8.52 GiB (m?nimo 4). Disco libre 271.09 GiB; restante conservador tras reservar toda la capacidad m?xima del VHDX 191.09 GiB (m?nimo 40). Son capturas transitorias: volver a medir inmediatamente antes del arranque. No detener aplicaciones ni servicios autom?ticamente.

## 2. Decisiones pendientes de aprobaci?n ANTES de instalar

| Tema | Opciones y decisi?n necesaria |
|---|---|
| Particionado | Elegir guiado o manual; aprobar tama?os de ESP/boot/ra?z y filesystem. Usar GPT/UEFI compatible con generaci?n 2. Seleccionar SOLO el VHDX existente de 80 GiB. Cancelar ante otro disco o identidad ambigua. |
| LVM | Elegir ra?z simple o LVM. Si LVM, aprobar tama?o inicial del LV y reserva libre del VG; no asumir que el instalador usa todo el espacio. |
| Cifrado | Decidir si LUKS corresponde y c?mo se custodiar?/desbloquear?. No generar secretos en A. |
| Swap | Aprobar swapfile, LV o ausencia y tama?o seg?n carga. No aceptar silenciosamente el valor por defecto. |
| Paquetes | Ubuntu Server sin escritorio; OpenSSH Server. Elegir perfil normal/minimizado y pol?tica de actualizaciones del instalador/sistema. Sin paquetes o snaps opcionales ni Docker/Coolify/Traefik en este ticket. |
| SSH | Definir clave p?blica aprobada y su incorporaci?n. Sin generaci?n de claves en A ni importaci?n autom?tica desde cuentas externas. |
| Idioma/teclado | Confirmar con el operador; no confundir con zona horaria. |

## 3. Instalaci?n propuesta, NO ejecutada

1. Tras autorizar B y resolver las decisiones anteriores, abrir consola Hyper-V del recurso identificado e iniciar exclusivamente WF-SERVER-01. Mantener hardware y red existentes.
2. Elegir Ubuntu Server sin GUI. Registrar versi?n real del instalador Subiquity. Pantallas, orden y opciones var?an entre versiones: esta gu?a describe decisiones, no una secuencia r?gida de botones. Ante diferencias relevantes, pausar.
3. Usar DHCP mediante Default Switch. Registrar IP, gateway y DNS observados. No modificar red/firewall/router del host, no publicar puertos, no fijar subred ni prometer IP estable. Sin proxy o mirror alternativo no aprobado.
4. Revisar el resumen de almacenamiento antes de confirmar escrituras. Correlacionar el ?nico disco visible de 80 GiB con el VHDX previamente identificado; no deducir su identidad solo de su nombre Linux. Aplicar exclusivamente el dise?o de particiones/LVM/swap/cifrado aprobado. La confirmaci?n de formateo pertenece a B.
5. Hostname propuesto wf-server-01; administrador wfadmin. Crear credenciales solo durante B mediante consola supervisada; nunca en comandos, informes, capturas o Git. Sin acceso SSH directo de root.
6. Seleccionar OpenSSH Server. Incorporar ?nicamente clave p?blica aprobada. La autenticaci?n SSH final debe ser por clave, sin root directo ni exposici?n p?blica. Conservar consola como recuperaci?n. Comprobar una segunda sesi?n independiente por clave antes de deshabilitar autenticaci?n por contrase?a/keyboard-interactive; revisar snippets/Include y configuraci?n efectiva, no solo una l?nea.
7. Configurar America/Argentina/Tucuman en la pantalla correspondiente si existe, o despu?s de instalar, en B, con sudo timedatectl set-timezone America/Argentina/Tucuman. Verificar timedatectl. No asumir una pantalla de zona horaria.
8. No activar servicios futuros ni seleccionar paquetes adicionales fuera de la instalaci?n aprobada. Registrar resultados sin secretos.

## 4. Reinicio, retiro de ISO y arranque: EXCLUSIVAMENTE B

Al terminar, seguir las indicaciones reales del instalador para reiniciar/retirar medio; evitar volver a arrancar el instalador. Si se requiere apagar para cambiar firmware, realizar apagado limpio supervisado, no forzado. Confirmar de nuevo VM ID y VHDX ?nico.

Con B autorizado y VM apagada, identificar los objetos actuales antes de cualquier cambio:

```powershell
# PROPUESTO PARA B. No ejecutado en A. Sesi?n administradora.
$vm = Get-VM -Name 'WF-SERVER-01' -ErrorAction Stop
if ($vm.Id.ToString() -ne 'b5e212ab-c1a1-4a1a-8e16-e47e627fd619' -or $vm.State.ToString() -ne 'Off') { throw 'STOP identidad/estado' }
$disks = @(Get-VMHardDiskDrive -VM $vm -ErrorAction Stop)
$dvds = @(Get-VMDvdDrive -VM $vm -ErrorAction Stop)
if ($disks.Count -ne 1 -or $dvds.Count -ne 1) { throw 'STOP dispositivos' }
$vhd = Get-VHD -Path $disks[0].Path -ErrorAction Stop
if ($vhd.DiskIdentifier.ToString() -ne 'C8D34136-C112-45BC-AA9F-A43A9F1B786D') { throw 'STOP disco' }
if ($dvds[0].Path -ne 'C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso') { throw 'STOP ISO inesperada' }
# Solo despu?s de confirmar instalaci?n terminada y autorizaci?n B:
Set-VMDvdDrive -VMDvdDrive $dvds[0] -Path $null -ErrorAction Stop
Set-VMFirmware -VMName $vm.Name -FirstBootDevice $disks[0] -ErrorAction Stop
Get-VMFirmware -VM $vm -ErrorAction Stop
Get-VMDvdDrive -VM $vm -ErrorAction Stop
# El operador revisa disco primero, DVD vac?o y Secure Boot conservado antes de reiniciar.
```

Retirar solo la asociaci?n del DVD, no borrar ISO ni disco. No recrear VM ni cambiar CPU/RAM/switch/Secure Boot. Despu?s de revisar firmware, iniciar manualmente en B desde VHDX y verificar Ubuntu, hostname, DHCP, zona horaria y SSH por clave.

Comprobaciones propuestas dentro del invitado (B): hostnamectl, timedatectl, ip address, lsblk -f, findmnt /, swapon --show; para SSH sudo sshd -t y sudo sshd -T. Aprobar configuraci?n efectiva con PubkeyAuthentication yes, PermitRootLogin no, PasswordAuthentication no y KbdInteractiveAuthentication no; validar sintaxis y acceso por clave antes de recargar SSH. No generar claves o cambiar SSH ahora.

**Tras instalar, Running, DVD vac?o y arranque por disco pueden diferir leg?timamente del contrato inicial. No ejecutar Apply para restaurar el estado de instalaci?n inicial.** El Verify original puede informar Drift: definir verificaci?n postinstalaci?n en su etapa, sin modificar el aprovisionador en A.

## 5. STOP y recuperaci?n

Ante identidad inesperada, disco adicional, recursos insuficientes, fallo de firma/hash o pantalla no comprendida: pausar y solicitar decisi?n humana. Conservar evidencia; sin reinstalaciones, limpiezas, rollback destructivo ni cambios en otros proyectos. Mantener consola disponible mientras se verifica SSH.

## 6. Referencias y ejecuci?n real

- https://releases.ubuntu.com/24.04.5/
- https://releases.ubuntu.com/24.04.5/SHA256SUMS
- https://releases.ubuntu.com/24.04.5/SHA256SUMS.gpg
- https://ubuntu.com/tutorials/how-to-verify-ubuntu
- https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x843938DF228D22F7B3742BC0D94AA3F0EFE21092
- https://canonical-subiquity.readthedocs-hosted.com/en/latest/tutorial/screen-by-screen.html
- https://ubuntu.com/server/docs/how-to/security/openssh-server/

Ejecuci?n real de A: firma/hash verificados, Verify conforme e identidad/capacidad registradas en audit-results/WF-INFRA-003.A/. Nada de las secciones de instalaci?n o mutaci?n fue ejecutado.
