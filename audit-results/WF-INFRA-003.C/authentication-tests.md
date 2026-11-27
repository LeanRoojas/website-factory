# Pruebas de autenticación — PASS

| Prueba | Ejecutor | Resultado | Código/fuente |
|---|---|---|---|
| Fingerprint independiente | PO consola + agente cliente + confirmación PO | Ed25519 coincide exactamente | Captura10, probe y confirmación chat |
| Primera sesión | PO Windows, passphrase vía ssh-add local | wf-server-01 / wfadmin | Salida pegada por PO, exit no capturado |
| Segunda sesión independiente | Agente ssh.exe con BatchMode y StrictHostKeyChecking yes | Lecturas correctas | exit0, ssh-positive-second-session.txt |
| Sesión final independiente | Agente, alias sin overrides | Authenticated using publickey, host Ed25519 correcto | exit0, ssh-final-positive.txt |
| Sudo con contraseña | PO en SSH con tty | sudo -k/-v solicita contraseña y vuelve sin error | Captura12; contraseña nunca recibida |
| Sintaxis sshd | PO | PASS | sshd -t exit0 visible |
| Política contextual | PO | Siete controles correctos | captura12, usuario/addr/host reales |
| Sin clave ni agente | Agente, una conexión controlada, sin contraseñas | Rechazo; servidor ofrece solo publickey | exit255 esperado, ssh-negative-no-key.txt |
| Root remoto | Agente, una conexión con identidad dedicada | Permission denied (publickey) | exit255 esperado, ssh-negative-root.txt |

La negativa usa PubkeyAuthentication=no/IdentityAgent=none y solicita métodos password/keyboard-interactive sin aportar secretos; debug del servidor ofrece únicamente publickey. Se combina con sshd -T que deshabilita ambos métodos: no se concluye seguridad solo por limitar el cliente. Root se combina con PermitRootLogin no y AllowUsers wfadmin efectivos. No fuerza bruta, contraseñas reales o pruebas destructivas.

No reinicio ni prueba de persistencia tras boot: D, no ejecutada. Consola Hyper-V conservada, VM Running.
