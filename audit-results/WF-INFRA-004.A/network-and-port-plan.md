# Redes y puertos — propuesta pendiente

Fecha: 2026-11-27. Inventarios: host-network-resources.json, network-inventory.json y guest-after-apt-raw.txt. Ninguna modificación de redes/firewall/DNS/hosts.

## Rutas observadas y límites

Default Switch 172.19.112.0/20, host 172.19.112.1; invitado 172.19.118.37/20 con gateway/DNS 172.19.112.1. WSL vEthernet 172.21.48.0/20; LAN host 192.168.100.0/24. Rutas IPv4 por defecto hacia 192.168.100.1. Inventario completo incluye IPv6 en host-network-resources.json. No se observó ruta privada 10/8 ni una ruta identificada de VPN activa, pero una VPN desconectada no queda validada por esa observación.

WSL Ubuntu y docker-desktop están Stopped. docker network ls falla con código 1 por pipe del motor inexistente. No iniciar Docker Desktop/WSL para conocer pools: redes persistentes de esos motores y rutas internas de distros no pudieron verificarse. Datos de Karmica no consultados. No deducir que sus redes no existen.

## Asignación candidata, no definitiva

Proponer default-address-pools base 10.240.0.0/16, asignación /24; red externa coolify 10.241.0.0/24; bridge docker0 10.242.0.1/24. Son bloques RFC1918 separados entre sí y del rango 172.16/12 utilizado por los adaptadores activos, además de la LAN observada. La elección se deriva de la ausencia actual de rutas 10/8 y de reservar espacios diferenciados para redes automáticas, control y bridge; no usar por defecto todo 10.0.0.0/8 como hace el instalador.

Comparación contra rutas conectadas actuales: sin intersección; la ruta default debe excluirse como conflicto universal, no los prefijos privados más amplios de VPN. No constituye confirmación contra motores detenidos o futuras VPN. Antes de B: obtener inventario autorizado de redes persistentes/WSL/VPN, comprobar intervalos CIDR (igualdad de prefijos no basta) y resolver cualquier superposición. Antes de C: aprobar coolify con IPAM explícito fuera del pool automático. DHCP de Default Switch puede cambiar: repetir inventario antes de cada etapa. Direcciones estables/dominos se resolverán en WF-INFRA-005, sin fijar IP de invitado aquí.

## Matriz propuesta

IP_VM significa la IP privada comprobada al ejecutar; nunca IP histórica hardcodeada. HOST_PRIVADO significa origen Windows comprobado (actual gateway 172.19.112.1 en el segmento), no toda Internet. No puerto nuevo está abierto en A.

| Componente | Puerto/protocolo | Escucha/publicación propuesta | Origen permitido | Riesgo y control | Prueba futura |
|---|---|---|---|---|---|
| SSH humano | 22/TCP | Ya escucha 0.0.0.0 y :: en VM | Host privado con clave | Política actual; no router forwarding; preservar consola | Positiva estricta, negativas root/sin clave |
| SSH servicio | 22/TCP | Sin listener nuevo | Origen Docker exacto por aprobar | Root equivalente; Match/clave exclusivos por auditar | sshd -T contextual y rechazo fuera de contexto |
| Dashboard | 8000/TCP→8080 contenedor | Solo 127.0.0.1 VM | Túnel SSH de PO hacia loopback | Secuestro del primer registro; override de puertos antes del arranque | Inspeccionar config/listener; permitido por túnel, rechazo por IP_VM |
| Realtime integrado | 6001/TCP | Solo 127.0.0.1 VM→6001 | Túnel PO; red interna autorizada | WebSocket/origen/autenticación; sin exposición a LAN | Handshake/UI por túnel y rechazo externo |
| Terminal integrada | 6002/TCP | Solo 127.0.0.1 VM→6002 | Túnel PO autenticado | Terminal de alto privilegio; deshabilitar función si no se necesita mediante opción soportada | Sesión autenticada y rechazo sin sesión |
| Traefik HTTP | 80/TCP | IP_VM en D, restringida | Hosts privados aprobados | HTTP sin cifrar; pruebas descartables/redirección posterior; no panel público | Requests permitidos/rechazados y router sin forwards |
| Traefik HTTPS | 443/TCP | IP_VM en D, restringida | Hosts privados aprobados | TLS privado de confianza por diseñar; no ACME público implícito | Certificado/origen y negativa fuera del laboratorio |
| HTTP/3 | 443/UDP | No publicar inicialmente | Ninguno | Evitar publicación heredada automática | ss/Compose sin UDP publicado |
| PostgreSQL Coolify/pilotos | 5432/TCP | Solo redes internas, sin ports | App/control que corresponda | Datos; credenciales y redes por proyecto | Inventario sin puerto host; prueba interna autorizada |
| Redis Coolify | 6379/TCP | Solo red interna, sin ports | Coolify | Sesiones/secretos; autenticación | Sin listener host y healthcheck interno |
| Docker API | 2375/2376 TCP | No listener ni publicación | Ninguno | Control root remoto | ss y configuración sin TCP |
| Traefik dashboard/API | Puertos propios del proxy | Sin publicación host | Ninguno inicialmente | Exposición del plano de control | Compose/ss sin puerto de administración |
| DNS/DHCP | 53 TCP/UDP loopback; 68 UDP eth0 | Existentes; no rediseñar | Resolver local/DHCP | Infraestructura de red existente | Comparar listeners sin modificaciones ajenas |

Puertos de versión 4.7.9 contrastados con Compose oficial: la publicación de referencia 8000 mapea al 8080 interno; 6001/6002 están en el contenedor coolify, no un soketi independiente. Las IP de escucha por defecto son demasiado amplias para el registro inicial; override debe reemplazar y no añadir entradas.

## Filtrado

UFW inactivo según consulta sudo del PO. A no lo activa. Incluso si se activa después, UFW INPUT no basta para puertos publicados: Docker desvía tráfico mediante NAT/forwarding antes de las reglas habituales. [Docker firewall](https://docs.docker.com/engine/network/packet-filtering-firewalls/).

Proponer backend iptables predeterminado de Docker, sin desactivar iptables/ip6tables. Restricción de tráfico reenviado en DOCKER-USER con política específica de interfaz/origen, preservando ESTABLISHED/RELATED y tráfico necesario entre contenedores. Tras DNAT, los puertos vistos son internos; si se necesita filtrar destino original, evaluar conntrack y coste. No escribir reglas genéricas DROP sin consola, orden correcto y prueba de recuperación. Con backend nativo nftables el modelo de cadenas cambia: no asumir DOCKER-USER; requiere diseño/auditoría diferente. [Docker con iptables](https://docs.docker.com/engine/network/firewall-iptables/).

Primer control del panel: bind loopback y túnel, sin depender de UFW o NAT como única protección. Traefik en D exige política de filtrado aprobada y prueba desde origen no autorizado. No modificar router, portproxy, switch, firewall Windows ni permitir acceso público. La restricción de origen de ejemplo en documentación de Coolify no concede autorización para abrir 0.0.0.0/0 aquí.
