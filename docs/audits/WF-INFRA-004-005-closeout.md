# WF-INFRA-004 / WF-INFRA-005 — Consolidación y cierre operativo

Fecha: 2026-11-28. Fuente del estado actual: declaración del Product Owner en «Consolidación de infraestructura WF-INFRA-004 y WF-INFRA-005» y sus correcciones aprobadas en «Integración y cierre». El PO completó manualmente instalación, configuración y validación y aprueba el cierre funcional de ambos tickets. La integración de los seis documentos está autorizada y se hace efectiva tras comprobar su publicación. No es una auditoría independiente ni una nueva ejecución de pruebas sobre el servidor.

## Procedencia y estado

WF-INFRA-004.A fue integrado y publicado por el agente en `c2bbca6a216f73a0a40697858c8dc2f216581b61`. El intento posterior de B alcanzó consultas de preflight, una simulación sin cambios y un bloqueo por compatibilidad no acreditada del checkpoint de producción. El PO autorizó archivar las cuatro evidencias sin rastrear de audit-results/WF-INFRA-004.B/ en C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-004.B-preflight-historical\, sin modificar su contenido ni generar ZIP. No forman parte del commit de seis documentos ni demuestran una instalación posterior.

El PO informa Docker, Coolify y Traefik operativos y red privada estable. WF-INFRA-004, incluidas las etapas manuales B/C/D/E, y WF-INFRA-005 quedan CERRADOS FUNCIONALMENTE, con pendientes no bloqueantes conservados. No se fabrican commits intermedios, salidas, códigos de retorno o aprobaciones de auditoría para esas etapas. El alcance actual es exclusivamente documental y de integración Git; no mantiene permisos operativos de tickets anteriores.

## Plataforma informada

| Componente | Versión o tag comunicado |
|---|---|
| Host / VM | Windows 10 Pro, Hyper-V, WF-SERVER-01, 4 vCPU, RAM fija de 8 GiB, VHDX dinámico de 80 GiB |
| Invitado / administrador | Ubuntu Server 24.04 LTS / wfadmin |
| Docker Engine / CLI | 29.10.1 / 29.10.1 |
| Containerd / Compose / Buildx | 2.4.2 / 5.8.1 / 0.39.1 |
| Coolify | Tag efectivo coolify:latest; versión informada 4.7.9 |
| Sentinel | 1.1.5 |
| Traefik / PostgreSQL / Redis | tags v3.8 / 15-alpine / 7-alpine |
| Aplicación descartable | wf-smoke-test, imagen nginx:alpine |

El tag latest y los tags de familia son mutables: no identifican contenido inmutable. La versión informada de Coolify no constituye una fijación reproducible. No se reutilizan los digests investigados durante A como prueba de las imágenes instaladas manualmente. No se recibió inventario de IDs, digests actuales o correspondencia completa de los siete contenedores.

## Red y seguridad aceptadas para laboratorio

eth0 conserva DHCP e Internet por Default Switch. eth1 usa WF-LAB-SWITCH, MAC 00:15:5d:01:68:03 e IP 10.50.0.10/24, sin gateway adicional; Windows usa 10.50.0.1/24. Persistencia informada en /etc/netplan/60-website-factory.yaml. No NAT adicional. Docker: pool 10.240.0.0/16 con asignaciones /24, red Coolify 10.241.0.0/24 y docker0 10.242.0.1/24.

SSH humano por clave y alias wf-server-01 a 10.50.0.10, StrictHostKeyChecking habilitado y sudo interactivo. Coolify posee clave ED25519 propia y privilegios completos de root mediante excepción SSH: origen 10.241.0.0/24, destino local 10.242.0.1 y AuthorizedKeysFile /root/.ssh/authorized_keys_coolify. El bloqueo de root desde Windows es la política informada por PO. No se recibió el snippet completo: se documenta el contrato, no una receta para recrearlo.

La red Coolify es compartida. La excepción por subred no aísla identidades por contenedor y una vulneración de Coolify puede comprometer el host, datos y secretos. El PO acepta este modelo para el laboratorio; revisión obligatoria antes de producción. No se presenta como privilegios reducidos.

Panel 8000 y auxiliares 6001/6002 publicados solo en loopback, con acceso por túnel SSH. Traefik publica 80/TCP, 443/TCP y 443/UDP en 0.0.0.0 y [::], todas las interfaces IPv4 e IPv6 de la VM. Puerto 8080 retirado y comprobado por PO. La publicación UDP no prueba por sí sola que HTTP/3 haya sido validado. PostgreSQL/Redis sin publicación directa. Sin exposición pública configurada en router según PO; escuchar en todas las interfaces no equivale a restringir el origen, ni la ausencia de port forwarding sustituye la revisión de firewall/TLS para producción.

Los nombres test.websitefactory.test, portfolio.websitefactory.test, carpinteria.websitefactory.test y karmica.websitefactory.test se resuelven mediante hosts de Windows. Solo la aplicación de prueba tiene despliegue y acceso HTTP 200 informados; reservar nombres no significa haber desplegado los pilotos.

## Validaciones informadas por el PO

| Comprobación | Resultado comunicado / límite |
|---|---|
| Docker hello-world | Exitoso; sin nueva ejecución del agente |
| Docker y containerd | Activos y habilitados; daemon.json validado |
| Coolify | Instalación Compose manual; Check Connection nuevamente validado por PO: PASS. Ya no es un pendiente |
| Traefik / prueba | Operativo, wf-smoke-test desplegada desde nginx:alpine, rolling update exitoso y HTTP 200 desde Windows |
| Reinicio Ubuntu | Recuperación automática de siete contenedores e IP fija persistente |
| Internet | GitHub HTTP 200 |
| SSH: sintaxis y configuración | Sintaxis válida y política de bloqueo root desde Windows informadas. sshd -T consulta configuración efectiva; no autentica |
| SSH: prueba negativa de autenticación | Una conexión root real rechazada es una comprobación diferente. No se aporta su transcripción ni se certifica una nueva ejecución en esta entrega |
| Puerto 8080 | Retirada y comprobación informadas por PO |

No se aportaron aquí transcripciones de esas ejecuciones ni códigos numéricos detallados; se atribuyen al PO. No se afirma que hubiera checkpoint creado, mantenimiento APT efectivo, versiones exactas de paquetes actualizados, firmas verificadas, restauración probada o aplicación descartable con healthcheck. El estado del checkpoint originalmente propuesto es desconocido y no se registra como existente.

## Recursos: muestras pasivas informadas

| Muestra | RAM usada |
|---|---:|
| Ubuntu + SSH | 457 MiB |
| Ubuntu + Docker | 546 MiB |
| Plataforma completa en reposo | ≈1,2 GiB |
| Plataforma después de reinicio | ≈1 GiB |

Después del reinicio: RAM disponible 6,8 GiB, swap 0; disco con plataforma completa, 9,6 GiB ocupado y 64 GiB disponible; siete contenedores activos. Sin fechas y condiciones de muestreo detalladas ni mediciones actuales del host/VHDX/checkpoint aportadas. Las diferencias entre muestras no se interpretan como prueba causal exacta del coste de cada componente. No benchmark, capacidad máxima o SLA; históricos anteriores intactos.

## Diferencias respecto del diseño original

| Diseño / plan anterior | Implementación manual informada |
|---|---|
| Docker candidato 29.9.3 y procedimiento B condicionado | Docker 29.10.1; no reconstruir un historial de mantenimiento que no se aportó |
| Default Switch/DHCP como único acceso inicial; direccionamiento estable pendiente | Dos adaptadores; eth0 salida DHCP, eth1 estático por WF-LAB-SWITCH. Se descartó NAT adicional |
| Coolify e identidad de servicio pendientes de autorización C | Compose manual y clave propia con excepción root contextual aceptada por PO para lab |
| HTTP/3 inicialmente sin publicación propuesta | Traefik publica 443/UDP en 0.0.0.0 y [::], además de 80/TCP y 443/TCP; sin afirmación de prueba funcional HTTP/3 |
| Tags/digests propuestos para fijación | Coolify usa coolify:latest, versión informada 4.7.9; los demás tags de familia y todos los digests siguen pendientes de fijación reproducible |
| Checkpoint de producción propuesto para B | Creación no acreditada; no se da por ejecutada |
| Instalación y baselines futuros | Plataforma instalada y muestras/validaciones manuales comunicadas por PO |

Estos cambios se registran hacia adelante; los ADR, runbooks de preparación, aprobaciones y evidencias anteriores no se alteran retrospectivamente.

## Pendientes y siguiente trabajo

Check Connection de Coolify: PASS revalidado por el PO, retirado de todos los pendientes vigentes. Se conservan estos pendientes no bloqueantes del cierre funcional:

1. Fijar versiones y digests efectivos, incluyendo coolify:latest y la imagen de prueba; sin consultas nuevas en esta tarea.
2. Definir y comprobar healthcheck de wf-smoke-test.
3. Revisar privilegios root, red compartida, exposición y controles de seguridad antes de producción.
4. Backups y restauración en WF-INFRA-006, antes de desplegar Karmica.
5. HTTPS y dominios públicos posteriores; el laboratorio actual es privado y HTTP no equivale a transporte productivo seguro.

Siguiente tarea priorizada: WF-P002-001, portfolio personal, todavía PENDIENTE de autorización. Preparar contenido y criterios en BACKLOG; no crear proyecto, repositorio, build o despliegue. Antes de WF-P002-002 resolver los pendientes de plataforma que afecten despliegue y aceptación del sitio.

## Alcance de esta consolidación

El PO aprobó la consolidación con las correcciones incorporadas aquí y autorizó staging explícito de seis documentos, el commit `docs: close hosting infrastructure and private network setup` y push normal a origin/main. El cierre queda integrado al verificar igualdad HEAD local/remoto y working tree limpio; no se modifica AGENTS/WORKFLOW globalmente. Solo se revisan archivos locales y Git, sin repetir pruebas o modificar infraestructura, sin ZIP, secretos o nuevos despliegues. La autorización adicional permite trasladar las cuatro evidencias previas fuera del repositorio preservando su contenido.

Validación documental local: seis archivos UTF-8 legibles, bloques Markdown balanceados, 15 enlaces locales existentes y git diff --check con código 0. Los cuatro archivos raíz solo incorporan secciones vigentes: cero líneas históricas eliminadas. No pruebas de infraestructura repetidas para esta entrega.
