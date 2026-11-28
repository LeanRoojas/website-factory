# Versiones y compatibilidad propuestas

Consulta 2026-11-27 UTC. Candidatos estables publicados, sin beta/nightly/preview. Ninguna instalación o prueba de integración. Las versiones se proponen para revisión, no se autoriza latest. Ubuntu Noble AMD64 está soportado por Docker; el instalador Coolify inspeccionado exige Docker >=24. Esto no constituye una matriz exhaustiva certificada de todas las combinaciones de plugins/API/proxy.

| Componente APT | Versión exacta | Arquitectura | SHA256 publicado |
|---|---|---|---|
| containerd.io | 2.4.2-4~ubuntu.24.04~noble | amd64 | 15cc3d6c64422ed278f60cb3c9a5df760a3de38055affc335c6ee40c12411b75 |
| docker-buildx-plugin | 0.39.1-1~ubuntu.24.04~noble | amd64 | a9ecd4ab59dbd52f395d07712a840bc7d145c5f8bec4880d5531e0443aeceba5 |
| docker-ce | 5:29.9.3-1~ubuntu.24.04~noble | amd64 | c546181f0bc5f1d19085d764a3219aa86069468dbee4743fae420ee8a31809a4 |
| docker-ce-cli | 5:29.9.3-1~ubuntu.24.04~noble | amd64 | 24f78a893cece8d345c4e90b5163907c047b996b747265f873743e8b0b0546d4 |
| docker-compose-plugin | 5.8.1-1~ubuntu.24.04~noble | amd64 | 9929835b00e60dadf2e8e7b843c2cd3fc3920cc3ea7148db4d1f15c9287eae10 |

Fuente: https://download.docker.com/linux/ubuntu/dists/noble/stable/binary-amd64/Packages. Checksum publicado, no verificación de .deb descargado ni de InRelease en el invitado. El ejemplo de la documentación Docker menciona 29.10.1, pero el índice consultado ofrece los candidatos aquí registrados: no seleccionar una versión solo por un ejemplo de documentación. B debe confirmar disponibilidad, resolver dependencias y verificar firmas/simulación antes de instalar.

| Imagen | Tag explícito consultado | Digest índice | Digest linux/amd64 |
|---|---|---|---|
| coollabsio/coolify | 4.7.9 | sha256:95c53df95dad3052e7ce5cdd72256f042497939706399084f4da772a378b1646 | sha256:007c32c9a5cad886c2b4f99a1cf2661864e2450357e4fcae0797ed25f4dfef1a |
| library/traefik | v3.8.0 | sha256:00c9734983e74ae35a1fc18eaee9e9da13f3dde95c4e45b3b8c3b60e0dbd2d17 | sha256:2e288bd466b23d4c62a76c89ddddb2965798b7a3f925aaa4400982b5028e7f92 |
| library/postgres | 15-alpine | sha256:e18480a22d6e48f4d816a6696769b1ec09ac73a824c5649e49c7d8b684913f3d | sha256:36dd0a523ce9ab5d4be69d79c116bbfe3af83ed1f708233d491d2884ca7d8a02 |
| library/redis | 7-alpine | sha256:7f7d30b7fdd09467bac58198a1f166dd69789d348d4fe859cccb20e0cf287fbe | sha256:e4ee3e03ce8f75471f40937a7c6b2b0e500390b6812fcdf5cb32c01295ded446 |
| coollabsio/coolify-helper | 1.0.19 | sha256:b0cf60e6d6ecc73696811fe105d7b187b0fa387bd8ec62c647177420daf42bad | sha256:11a52f8341ba02cafbd1e590e1e6064c9825dcced3c2338ebb70459514086aff |

Coolify v4.7.9 publicado 2026-11-26, commit fb4bf6a3671e423e02e93591cd339b80f008d4f3; Traefik v3.8.0 publicado 2026-11-23. Ambos prerelease=false. versions.json stable coincide y fija helper1.0.19. La release Coolify cambia el proxy nuevo a la rama v3.8; proponer el patch exacto3.8.0 y digest para D, no el alias mutable v3.8. Manifiestos consultados desde Windows sin capas, pull ni contenedores.

PostgreSQL15-alpine y Redis7-alpine son las familias del Compose oficial; los tags de familia siguen siendo mutables, por eso se adjunta digest de la consulta. Si C exige un tag de patch/Alpine explícito además del digest, resolverlo desde metadatos oficiales y auditar el delta antes de instalar; no inventar patch. El digest índice o su manifiesto AMD64 ofrece contenido reproducible mientras el registro lo conserve; revalidar existencia/procedencia en C. Un digest no equivale a firma del publicador.

Compatibilidad efectiva Docker29.9.3/containerd2.4.2/Compose5.8.1/Buildx0.39.1/Coolify4.7.9/Traefik3.8.0: NOT RUN. Requisitos documentados e imágenes AMD64 disponibles: PASS de investigación, no certificación operativa. En B comprobar API/plugins/daemon y almacenamiento; en C Compose renderizado, migraciones, SSH y healthchecks; en D proxy, rutas, persistencia y exposición. C/D no deben cambiar versiones automáticamente para resolver errores.
