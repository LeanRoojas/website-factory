# Regresiones — PASS

Positiva PO y segunda sesión independiente agente con StrictHostKeyChecking=yes correctas; host y usuario confirmados. Negativas controladas sin clave/agent y como root devolvieron255, servidor ofrece exclusivamentepublickey; ver negative-no-key.txt y negative-root.txt. No contraseñas ni fuerza bruta.

Configuración contextual postboot ejecutada por PO: user=wfadmin,addr=172.19.112.1,host=172.19.112.1. Salida aportada: permitrootlogin no; pubkeyauthentication yes; passwordauthentication no; kbdinteractiveauthentication no; permitemptypasswords no; allowusers wfadmin; authenticationmethods publickey. sudo sshd-t código0 y sudo-k/-v interactivo conservados.

No desactivación de contraseña solo en cliente como prueba suficiente: oferta del servidor y configuración efectiva combinadas. Resultados privilegiados son transcripción del PO, no ejecución automática; ninguna contraseña recibida.
