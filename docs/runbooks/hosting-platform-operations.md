# Operación del laboratorio de hosting

Estado vigente informado y corregido por el PO el 2026-11-28. Runbook operativo; no instalador. Sustituye como referencia cotidiana las IP históricas de los runbooks de preparación, que se preservan como registros de sus etapas. WF-INFRA-004/005 están cerrados funcionalmente por aprobación del PO; la integración documental no ejecuta estos comandos. Coolify usa el tag efectivo coolify:latest y su versión informada es 4.7.9; la fijación reproducible de versiones y digests continúa pendiente.

## Acceso humano

Servidor 10.50.0.10, usuario wfadmin y alias SSH existente:

```powershell
ssh wf-server-01
```

Mantener autenticación por clave y StrictHostKeyChecking habilitado. No aceptar un cambio de host key por el solo hecho de reconocer la IP. El fingerprint Ed25519 previamente aprobado fue SHA256:zd8k794T21MW3j68ScnLaUEajdhQMTssf2kuMe29Rdg; no se reconsultó en esta entrega. Si aparece alerta, detener conexión y contrastar identidad por consola con el PO; no borrar known_hosts ni desactivar controles. La privada humana permanece en Windows.

Para el dashboard, mantener abierta una consola con el túnel (bind explícito a loopback de Windows):

```powershell
ssh -N -o ExitOnForwardFailure=yes -L 127.0.0.1:8000:127.0.0.1:8000 -L 127.0.0.1:6001:127.0.0.1:6001 -L 127.0.0.1:6002:127.0.0.1:6002 wf-server-01
```

Es la variante con loopback explícito del comando informado por PO. Abrir http://localhost:8000. El túnel cifra el tramo Windows–VM; el navegador usa HTTP local y esto no implementa HTTPS público. Al cerrar el túnel termina ese acceso. Si un puerto local está ocupado, no matar procesos o cambiar publicaciones automáticamente: identificar la causa y decidir con PO. No reenviar el agente SSH al servidor.

Sudo humano es interactivo. Introducir la contraseña solo localmente, nunca en chat, comandos persistidos o logs. Docker administrativo debe tratarse como control root del host. No agregar usuarios al grupo docker por comodidad, compartir privadas o exponer el socket por TCP como atajo.

## Red estable y nombres

| Interfaz / red | Uso |
|---|---|
| eth0 / Default Switch | DHCP, gateway y salida a Internet; dirección variable |
| eth1 / WF-LAB-SWITCH | 10.50.0.10/24, MAC 00:15:5d:01:68:03; sin gateway adicional |
| Adaptador Windows WF-LAB-SWITCH | 10.50.0.1/24 |
| Docker automático | 10.240.0.0/16, asignaciones /24 |
| Red Coolify / docker0 | 10.241.0.0/24 / 10.242.0.1/24 |

Configuración persistente informada: /etc/netplan/60-website-factory.yaml. No crear NAT adicional ni cambiar gateways para recuperar acceso. Las reglas de hosts de Windows resuelven test.websitefactory.test y los nombres reservados portfolio.websitefactory.test, carpinteria.websitefactory.test, karmica.websitefactory.test hacia la VM. No hay servidor DNS nuevo acreditado; otros equipos no heredan esos nombres automáticamente.

Prueba funcional conocida: http://test.websitefactory.test. Los otros nombres están reservados; un error HTTP allí no acredita por sí solo un problema de red porque sus aplicaciones no están desplegadas.

## Exposición y control

| Servicio | Publicación informada |
|---|---|
| SSH | Acceso privado a la VM |
| Coolify 8000, realtime 6001, terminal 6002 | Solo loopback, acceso mediante túnel |
| Traefik | 80/TCP, 443/TCP y 443/UDP en 0.0.0.0 y [::]; puerto 8080 retirado y comprobado por PO |
| PostgreSQL / Redis | Sin publicación directa al host |

No hay port forwarding público configurado en router según PO. No abrir puertos para resolver fallos del panel. Traefik escucha en todas las interfaces IPv4 e IPv6 de la VM; esto no limita el origen de las conexiones. No se aportaron las reglas de firewall completas. Las publicaciones Docker deben evaluarse en su configuración efectiva; UFW por sí solo no garantiza filtrado del tráfico publicado.

Coolify administra con root mediante su propia clave ED25519: origen 10.241.0.0/24 y destino local 10.242.0.1, AuthorizedKeysFile /root/.ssh/authorized_keys_coolify. Root desde Windows 10.50.0.1 debe seguir bloqueado según la política informada. Consultar `sshd -T` comprueba la configuración efectiva, pero no prueba autenticación: demostrar rechazo real requiere un intento de conexión root separado y su resultado. Esta tarea no ejecuta ni certifica una nueva prueba negativa. No usar el acceso humano root ni ampliar la excepción a otras redes. Red compartida y privilegios root son riesgo aceptado solo para el laboratorio; no garantizan aislamiento de clientes.

El PO volvió a ejecutar Check Connection de Coolify: PASS. La conexión interna queda validada según ese resultado, sin nuevas pruebas del agente ni pendiente de confirmación final.

## Diagnóstico previsto, solo bajo alcance autorizado

Comprobaciones de lectura habituales desde SSH, para una futura intervención autorizada:

```sh
systemctl is-active docker containerd
systemctl is-enabled docker containerd
systemctl --failed --no-pager
free -h
df -h /
ip -br address
ip route
sudo docker ps --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}'
sudo ss -lntup
```

No ejecutadas por esta tarea. Evitar docker inspect completo, .env, privadas, cookies y cuerpos de logs sin revisión: pueden exponer secretos. Si SSH o servicio falla, conservar salida focalizada y acudir al PO/consola; no reiniciar, reinstalar, reconfigurar Netplan/SSH/firewall, ejecutar Apply o hacer prune automáticamente. No modificar WSL/Docker Desktop/Karmica para solucionar el lab.

Tras un reinicio autorizado, comprobar acceso por 10.50.0.10, Internet por eth0, servicios y siete contenedores esperados según inventario vigente, panel por túnel y HTTP de la prueba. No reiniciar solo para repetir lo informado: el PO ya reportó recuperación automática. Fijar el inventario concreto antes de usar el número siete como alerta operativa; no se aportaron nombres/IDs completos.

## Persistencia y recuperación

Ubicaciones a inventariar en una futura tarea autorizada: Compose/configuración y secretos de Coolify, datos PostgreSQL/Redis, proxy/certificados, claves de servicio, volúmenes, raíces Docker y Containerd y Netplan. El PO informa persistencia de contenedores e IP tras reinicio, pero no aportó sus rutas/volúmenes efectivos completos ni una restauración probada. Las rutas propuestas en A no constituyen inventario instalado.

No regenerar APP_KEY, claves o contraseñas como reparación. Custodia segura fuera de Git; nunca copiar archivos .env o privadas al repositorio. No se acredita checkpoint ni backup por el plan anterior. WF-INFRA-006 definirá y probará backups/restauración antes de Karmica; checkpoint no sustituye backup. Actualizaciones de paquetes/imágenes requieren alcance y registro de versiones; coolify:latest, v3.8, 15-alpine, 7-alpine y nginx:alpine siguen pendientes de fijación reproducible y digests.

Pendientes no bloqueantes del cierre: versiones y digests fijos, healthcheck de wf-smoke-test, backups y restauración en WF-INFRA-006, HTTPS y dominios públicos posteriores, revisión de seguridad antes de producción. Check Connection está validado por PO y no se incluye en pendientes. Ver [cierre consolidado](../audits/WF-INFRA-004-005-closeout.md) y [arquitectura vigente](../../ARCHITECTURE.md). WF-P002-001 sigue priorizado, sin iniciar.
