# Fuentes oficiales

Consulta: 2026-11-27 UTC. Solo documentación, APIs, repositorios y registros de los publicadores. Las páginas y CDN mutables pueden cambiar; versiones y hashes capturados se conservan en JSON. Un hash local no acredita autenticidad por sí mismo. No se ejecutó contenido descargado.

| Fuente | Uso |
|---|---|
| https://docs.docker.com/engine/install/ubuntu/ | Ubuntu Noble AMD64, APT oficial, keyring y conflictos; los números del ejemplo no sustituyen candidatos realmente publicados |
| https://docs.docker.com/engine/install/linux-postinstall/ | Privilegios del grupo docker, persistencia y logs |
| https://docs.docker.com/engine/security/ | Superficie del daemon y socket |
| https://docs.docker.com/engine/security/rootless/ | Namespaces y diferencia rootless |
| https://docs.docker.com/engine/network/packet-filtering-firewalls/ | Interacción UFW/NAT y backend |
| https://docs.docker.com/engine/network/firewall-iptables/ | DOCKER-USER, DNAT, conntrack |
| https://docs.docker.com/engine/storage/containerd/ | Image store por defecto de Docker29 en instalaciones nuevas |
| https://docs.docker.com/reference/compose-file/merge/ | Reemplazo de ports con !override; validar soporte en C |
| https://docs.docker.com/engine/release-notes/29/ | Cambios recientes/API y revisión previa a B |
| https://download.docker.com/linux/ubuntu/dists/noble/stable/binary-amd64/Packages | Versiones y checksums publicados, obtenidos desde Windows; APT/InRelease aún no validado en VM |
| https://coolify.io/docs/start-with-self-hosted | Requisitos y métodos de instalación; mínimos no son capacidad |
| https://coolify.io/docs/core/infrastructure/servers/openssh | Administración localhost por SSH |
| https://coolify.io/docs/core/infrastructure/servers/non-root-user | Cuenta dedicada experimental, NOPASSWD y root equivalente |
| https://coolify.io/docs/core/infrastructure/servers/firewall | 8000/6001/6002/22/80/443 y restricción de publicación |
| https://coolify.io/docs/core/networking/proxy/traefik/overview | Traefik administrado por Coolify |
| https://coolify.io/docs/core/security/authentication/2fa | TOTP y recuperación |
| https://coolify.io/docs/core/security/authentication/passkeys | RP, HTTPS/dominio y límites de IP |
| https://api.github.com/repos/coollabsio/coolify/releases/latest | v4.7.9, prerelease=false, fecha/commit registrados |
| https://github.com/coollabsio/coolify/releases/tag/v4.7.9 | Release estable asociado |
| https://api.github.com/repos/traefik/traefik/releases/latest | v3.8.0, prerelease=false, fecha registrada |
| https://cdn.coollabs.io/coolify/versions.json | Canal stable, helper y Traefik; copia en coolify-versions.json |
| https://raw.githubusercontent.com/coollabsio/coolify/fb4bf6a3671e423e02e93591cd339b80f008d4f3/scripts/install.sh | Copia estática inspeccionada, hash y ruta temporal registrados |
| https://raw.githubusercontent.com/coollabsio/coolify/fb4bf6a3671e423e02e93591cd339b80f008d4f3/scripts/upgrade.sh | Actualización dinámica y helper con socket |
| https://raw.githubusercontent.com/coollabsio/coolify/fb4bf6a3671e423e02e93591cd339b80f008d4f3/docker-compose.yml | Servicios base y redes |
| https://raw.githubusercontent.com/coollabsio/coolify/fb4bf6a3671e423e02e93591cd339b80f008d4f3/docker-compose.prod.yml | Volúmenes, puertos, healthchecks y dependencias |
| https://raw.githubusercontent.com/coollabsio/coolify/fb4bf6a3671e423e02e93591cd339b80f008d4f3/.env.production | Plantilla pública inspeccionada únicamente, valores vacíos; no copiar .env real a Git |
| https://registry-1.docker.io/v2/ | Manifiestos públicos sin capas; repos/tag/digest/plataforma en image-manifest-digests.json, tokens efímeros no registrados |
| https://changelogs.ubuntu.com/changelogs/pool/ | Cinco changelogs exactos, URLs y hashes en ubuntu-changelog-sources.json |

Limitaciones: una URL errónea antigua de 2fa devolvió error y se reemplazó por la ruta oficial vigente arriba. La API Traefik falló por herramienta web y se consultó por HTTPS desde Windows. Primera lectura del índice Packages tenía contenido binario no decodificado: se corrigió la lectura y se exigieron al menos cinco paquetes antes de usarla. Ningún resultado vacío/error se interpretó como versión inexistente.
