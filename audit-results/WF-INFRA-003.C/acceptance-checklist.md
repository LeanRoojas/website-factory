# WF-INFRA-003.C — 15 criterios PASS

| Criterio | Estado | Evidencia |
|---|---|---|
| AC-C01 B integrada y publicada | PASS | 511f6b4, integración y remoto privado comprobados |
| AC-C02 Identidades y hardware | PASS | hyperv-before.json y hyperv-after.json |
| AC-C03 Clave Ed25519 protegida | PASS | Generación PO, passphrase confirmada, ACL y fingerprint |
| AC-C04 Privada fuera del repo | PASS | Ruta de usuario Windows; solo pública a Ubuntu; paquete explícito |
| AC-C05 APT oficial | PASS | Preflight, update e instalación código 0; dpkg-query directo |
| AC-C06 Seguridad antes de escucha | PASS | Máscaras y ausencia de TCP22 durante instalación; snippet antes de unmask |
| AC-C07 Sintaxis y política efectiva | PASS | sshd -t código 0 y siete controles con contexto real; capturas 9/10/12 |
| AC-C08 Identidad de host | PASS | Fingerprint consola/cliente confirmado por PO; conocido luego verificado |
| AC-C09 SSH desde Windows | PASS | Primera sesión PO y sesiones del agente código 0 |
| AC-C10 Segunda sesión | PASS | Proceso independiente, código 0 |
| AC-C11 Sin password ni keyboard-interactive | PASS | Política efectiva y servidor ofrece solo publickey en negativa 255 |
| AC-C12 Root rechazado | PASS | PermitRootLogin no / AllowUsers y negativa 255 |
| AC-C13 Consola y sudo | PASS | Consola conservada, sudo -k/-v por PO con contraseña, sin NOPASSWD |
| AC-C14 Sin exposición pública introducida | PASS | Default Switch sin nuevas redes, forwarding o firewall; no auditoría externa |
| AC-C15 Runbook y evidencias | PASS | Archivos requeridos, capturas, manifiesto y ZIP verificados |

Persistencia tras reinicio: NO EJECUTADA, D fuera de alcance. Auditoría independiente pendiente. PASS corresponde al alcance comprobado, no a aprobación final.
