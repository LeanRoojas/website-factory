# Comandos, ejecutores y códigos

- Integración B: 34 archivos en staging explícito, 28 blobs y 27 hashes exactos; cached check 0 tras corregir EOF con autorización. Commit, push y ls-remote código 0; baseline 511f6b4.
- Windows/Hyper-V: consultas nativas en preflight y cierre, código 0; sin Apply ni reinicio. ssh -V y ssh -G código 0; alias efectivo correcto; keygen de pública código 0 y ACL inspeccionada sin leer privada.
- Consola PO: preflight, máscaras, apt-get update código 0 e instalación sin recommends código 0; sin TCP22. Snippet y sshd -t inicialmente 255 por directorio runtime/permisos; corregido a 0. Siete controles efectivos observados. Retirada exclusiva de máscaras propias y socket enabled/active. Otros códigos no observados no se inventan.
- Windows PO: ssh-add con passphrase local; primer SSH aceptó identidad solo tras comparación, hostname/whoami correctos; exit no capturado.
- Agente: ssh-keyscan código 1 por KEX no soportado. Probe ssh.exe código 255 esperado por identidad desconocida con comprobación estricta, sin aceptar ni autenticar. Fingerprint confirmado por PO. Segunda sesión SSH código 0; negativas sin clave y root código 255 esperado; logs focalizados.
- Sudo PO en SSH: sudo -k/-v con contraseña no expuesta, sshd -t código 0 y sshd -T -C con siete controles correctos.
- Cierre agente: SSH código 0 y publickey/host esperados; keygen de known_hosts código 0, config anterior preservada y boot ID sin reinicio entre lecturas.
- Empaquetado: diff HEAD/cached sin cambios; revisión de alcance/UTF-8 y patrones de privadas; diff no-index por archivo código 1 esperado; manifiesto SHA256 y ZIP comprobados entrada por entrada. Resultados de empaquetado en package-validation.json y entrega. No suites/builds: infraestructura y documentación.
