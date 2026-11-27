# Acceso SSH seguro — Website Factory Lab

WF-INFRA-003.C. Implementado y comprobado sin reiniciar la VM. Pendiente auditoría independiente; no autoriza D.

## Arquitectura e identidades

Windows (cliente OpenSSH) → red privada Default Switch → Ubuntu Server 24.04.5 LTS, WF-SERVER-01. Usuario wfadmin; sin root remoto ni exposición pública añadida. VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619, DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D. No ejecutar Apply: Running/DVD vacío/UEFI Ubuntu son cambios aprobados del contrato inicial.

## Clave y custodia

Clave dedicada Ed25519: C:\Users\Leandro\.ssh\website-factory-lab-ed25519. La privada permanece exclusivamente en Windows, fuera del repositorio, paquetes y Ubuntu. El PO introdujo una passphrase no vacía localmente; no fue recibida por el agente. ACL comprobada: propietario Leandro, acceso limitado a Leandro/SYSTEM/Administradores. No leer ni imprimir la privada para verificarla. Fingerprint público: SHA256:d9gmvwUbct3z5qxp8xa0/qq4J9TA6VdKLmZSu0Yd/+4.

En reconstrucciones autorizadas comprobar primero que ambos destinos no existan. Crear con ssh-keygen -t ed25519 -f <ruta-dedicada> -C website-factory-lab, con passphrase interactiva del PO, sin sobrescribir. No generar otra clave para automatizar. ssh-agent ya estaba Running/Automatic; no se modificó servicio. El PO incorporó la clave con ssh-add.exe <ruta> e introdujo la passphrase localmente. Habilitar/configurar un agente inexistente requiere autorización separada.

En Ubuntu, /home/wfadmin/.ssh pertenece a wfadmin con 700; authorized_keys 600 y una única clave pública válida coincidente (hay una línea vacía adicional). No sobrescribir claves preexistentes. La transferencia inicial por «Escribir texto del portapapeles» de Hyper-V corrompió texto: no repetir ese método en esta consola. El PO autorizó corregir únicamente el contenido inválido del archivo inicialmente vacío, sin copias; reingresó la clave pública en nano y verificó fingerprint. Nunca transferir la privada.

## Instalación segura antes de escuchar

Procedimiento ejecutado supervisadamente por el PO; no repetir sobre el sistema ya configurado:

1. Inspeccionar paquetes, ssh.service/ssh.socket, listeners, firewall y repositorios. No asumir IP histórica. En C OpenSSH Server no estaba instalado, TCP22 no escuchaba, UFW inactivo, repositorios archive.ubuntu.com/security.ubuntu.com firmados por ubuntu-archive-keyring.
2. Verificar ausencia de /etc/systemd/system/ssh.service y ssh.socket, y sus equivalentes /run/systemd/system. Si hay archivos/máscaras/políticas existentes: STOP, no sobrescribir.
3. sudo systemctl mask ssh.service ssh.socket. Exigir ambas masked y enlaces a /dev/null. Estas máscaras específicas fueron creadas por C; no tocar otras.
4. sudo apt-get update (exit 0). Revisar simulación, luego sudo apt-get install --no-install-recommends openssh-server. En C: tres paquetes nuevos (openssh-server, openssh-sftp-server, libwrap0), cero actualizados/eliminados; no actualización general. Exigir instalación exit 0, máscaras preservadas y TCP22 sin escucha. No deshabilitar autenticación de repositorios.
5. Incorporar solo pública autorizada y verificar propietario/permisos/fingerprint. Inspeccionar Include, snippets y bloques Match antes de crear un snippet nuevo. No sobrescribir configuraciones existentes, PAM o sudo.

Snippet creado, root:root 644: /etc/ssh/sshd_config.d/00-website-factory-lab.conf. Include activo en sshd_config y directorio inicialmente vacío.

```text
PubkeyAuthentication yes
AuthenticationMethods publickey
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitEmptyPasswords no
PermitRootLogin no
AllowUsers wfadmin
```

Antes de activar, sudo sshd -t debe devolver 0 y sudo sshd -T debe confirmar las siete directivas. Al estar el servicio bloqueado faltaba /run/sshd: se creó temporalmente root:root 0755 mediante install -d; el PO escribió inicialmente 0075, se corrigió con chmod 0755 y se revalidó. No iniciar el servicio para resolver ese error. systemd gestiona su directorio runtime durante el servicio normal; no cambiar configuración global ni crear otra política de arranque.

Validación contextual ejecutada tras conexión: sudo sshd -T -C user=wfadmin,addr=172.19.112.1,host=172.19.112.1, con las siete directivas correctas. Repetir con contexto real si cambia la red o hay Match; una línea editada no prueba configuración efectiva.

## Activación por socket

Solo después de validar clave/configuración, retirar exclusivamente las dos máscaras propias: sudo systemctl unmask ssh.service ssh.socket. Luego sudo systemctl enable --now ssh.socket. En C: socket enabled/active; ssh.service disabled pero active/running tras conexión, activado por socket. No habilitar servicio adicional innecesario ni alterar firewall/redes del host. TCP22 en IPv4/IPv6 invitado, red privada; no port forwarding. No reiniciar para probar persistencia: corresponde a D.

## Identidad de host y cliente Windows

Fingerprint Ed25519 de servidor verificado mediante consola Hyper-V y contrastado desde Windows: SHA256:zd8k794T21MW3j68ScnLaUEajdhQMTssf2kuMe29Rdg. Obtener por consola con sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub; nunca leer ssh_host_ed25519_key privado.

ssh-keyscan de Windows 9.5 falló por unsupported KEX sntrup761x25519-sha512@openssh.com. Se diagnosticó con ssh.exe/Curve25519, sin autenticación ni escritura de confianza: StrictHostKeyChecking=yes rechazó la clave desconocida, pero mostró el mismo fingerprint. No se instaló herramienta ni redujo la verificación. Las conexiones finales normales funcionan sin override de KEX.

Tras confirmación explícita del PO, se añadió alias conservando el prefijo original de config byte por byte. IP observada en C: 172.19.114.219 (DHCP, no permanente).

```sshconfig
Host wf-server-01
    HostName 172.19.114.219
    User wfadmin
    Port 22
    IdentityFile ~/.ssh/website-factory-lab-ed25519
    IdentitiesOnly yes
    StrictHostKeyChecking yes
```

Primera inscripción supervisada: PO usó ssh -o StrictHostKeyChecking=ask -o HostKeyAlgorithms=ssh-ed25519 wf-server-01, aceptando yes solo tras comparar fingerprint por canal independiente. ask fue exclusivamente para esa inscripción; el alias quedó yes. No StrictHostKeyChecking=no, aceptación automática, eliminación masiva de known_hosts ni modificación de otros alias. known_hosts contiene Ed25519 esperado y también RSA/ECDSA observados después de conexiones autenticadas; solo Ed25519 fue contrastado por consola. Las pruebas finales identifican expresamente el Ed25519 esperado.

## Uso y pruebas

Comandos normales: ssh wf-server-01 hostname; ssh wf-server-01 whoami; ssh wf-server-01 uptime. El agente local puede usar BatchMode=yes con la clave ya cargada, verificación estricta y comandos acotados. Si falta agente/passphrase o identidad no coincide: STOP y pedir intervención local; no capturar secretos, cambiar sudo ni autorizar claves adicionales. No reenviar agente a destinos no autorizados.

C comprobó primera sesión PO y segunda sesión independiente del agente, hostname/usuario, lectura de RAM/disco/paquetes, fingerprint y permisos; sudo -k seguido de sudo -v interactivo por PO, sin NOPASSWD; sshd -t exit 0 y configuración contextual. Negativa controlada sin clave/agent y sin contraseñas: servidor ofrece solo publickey y rechaza (exit 255). Root con identidad dedicada también rechazado (exit 255). Combinar estas pruebas con PermitRootLogin no y AllowUsers wfadmin: deshabilitar contraseña solo en el cliente no basta.

## DHCP, recuperación y límites

Si cambia IP, obtenerla en consola/Hyper-V, verificar VM ID y fingerprint Ed25519 por canal independiente y revisar colisiones en known_hosts. Actualizar solo HostName del alias autorizado; ante host key diferente STOP. No borrar entradas para silenciar alertas. DNS/IP privada no prueba por sí sola identidad.

Conservar consola Hyper-V como recuperación y autenticación local/sudo existentes. Ante pérdida de acceso, entrar por consola y revisar socket/servicio, logs focalizados, permisos, key fingerprint, snippet, Include/Match y sshd -t/-T antes de recargar. No desactivar controles SSH ni poner contraseñas remotas/NOPASSWD como atajo. Pérdida de privada/passphrase requiere nueva clave bajo autorización y reemplazo controlado de su pública, sin copias de privadas al repositorio. No reiniciar, reconstruir VM, tocar swap/discos o hacer limpiezas automáticamente.

Persistencia tras reboot no probada: D. No Docker/Coolify/Traefik, exposición pública o cambios WSL/Karmica. Las pruebas de consola iniciales tienen evidencia visual, no todos sus exit codes son automáticos. Auditoría independiente de C y publicación aún pendientes.

## Referencias

- https://ubuntu.com/server/docs/how-to/security/openssh-server/
- https://manpages.ubuntu.com/manpages/noble/en/man5/sshd_config.5.html
- https://www.freedesktop.org/software/systemd/man/latest/systemctl.html

Evidencias focalizadas en audit-results/WF-INFRA-003.C/.
