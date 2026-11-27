# WF-INFRA-003.C — Auditoría final favorable e integración aprobada

El Product Owner aprobó expresamente la auditoría independiente: 15/15 criterios conformes, 42/42 hashes verificados, 12 capturas inspeccionadas y 41 archivos reconstruidos desde el diff. Sin hallazgos bloqueantes. La revisión del agente no se presenta como auditoría independiente.

Baseline autorizado: 511f6b4f8f81cd03b339931db3d778674acf08e9, main/origin/main. Repositorio privado LeanRoojas/website-factory, HEAD local/remoto coincidente comprobado; staging vacío y solo C sin rastrear al inicio.

ZIP original preservado: C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-003.C-audit.zip. SHA256 940BE40EE2A8FB814FC3B8D636ED6BDC6020B5C90014C291B0B2DAF0AF0AFBF0. Preintegración: 43/43 archivos locales comparados byte por byte con el ZIP y 42 hashes comprobados. Se exige la misma comparación sobre blobs preparados y git diff --cached --check código 0 antes de commit. El resultado del commit y publicación se entrega fuera del propio commit para evitar autorreferencia.

## Resultados positivos, negativos e identidades

Acceso SSH por clave operante, segunda sesión independiente y sesión final con autenticación publickey confirmada. Conexión sin clave autorizada rechazada y servidor ofrece exclusivamente publickey; password y keyboard-interactive deshabilitados en configuración efectiva. Root rechazado y PermitRootLogin no/AllowUsers wfadmin comprobados. Sudo con contraseña y consola conservados. ssh.socket enabled/active; servicio activo por socket.

Fingerprint de usuario Ed25519: SHA256:d9gmvwUbct3z5qxp8xa0/qq4J9TA6VdKLmZSu0Yd/+4.
Fingerprint de host Ed25519: SHA256:zd8k794T21MW3j68ScnLaUEajdhQMTssf2kuMe29Rdg.
VM ID b5e212ab-c1a1-4a1a-8e16-e47e627fd619 y DiskIdentifier C8D34136-C112-45BC-AA9F-A43A9F1B786D preservados. No privadas, passphrases o contraseñas en evidencias. Persistencia tras reinicio todavía pendiente en C: no se afirma realizada.

## F01 — Preservación de evidencias y finales de línea

Severidad informativa. Auditoría reconstruyó 41 archivos desde diff: 33 idénticos y ocho con diferencias exclusivamente CRLF; whitespace propio de transcripciones OpenSSH. Riesgo de alterar hashes históricos o producir diagnósticos de whitespace durante staging.

Resolución autorizada: .gitattributes específico dentro de audit-results/WF-INFRA-003.C/, sin configuración global. -text para preservar bytes y política whitespace explícita; focused.diff y seis transcripciones indicadas se tratan -diff. No normalizar ni reescribir originales. Criterio de resolución: 43/43 archivos originales preservados en blobs y cached check código 0; obligatorio antes del commit. .gitattributes no se añade retrospectivamente al manifiesto original. F01 se resuelve al cumplir esas verificaciones, con resultados entregados al publicar.

## F02 — Dirección IP dinámica

Severidad baja. Default Switch entrega DHCP; última IP de C 172.19.114.219, puede cambiar y desactualizar el alias. Aceptado y pendiente de validación en D. Si cambia, obtener nueva IP por consola/información confiable, comprobar identidad criptográfica y revisar known_hosts antes de actualizar solo HostName del alias. No deshabilitar StrictHostKeyChecking ni introducir IP estática.

## F03 — Persistencia de OpenSSH después de reiniciar

Informativa. C acreditó ssh.socket enabled/active y servicio por socket, no recuperación tras reinicio. Pendiente en D, no incumple C. D debe probar un único reinicio limpio, SSH automático sin reparación/activación manual, claves/configuración/controles preservados y nuevo Boot ID. No se reclasifica como ejecutado dentro de C.

## F04 — Intervención humana en operaciones privilegiadas

Informativa; aceptado por diseño, sin remediación. wfadmin conserva sudo con autenticación. Operaciones administrativas requieren PO cuando corresponda. No NOPASSWD, contraseñas almacenadas ni mecanismos de escalación automática.

## Limitaciones independientes y locales

Pruebas respaldadas por evidencias locales Windows/Ubuntu/Hyper-V. Passphrase y ACL de privada fundamentadas en confirmación PO/comprobaciones locales, no lectura o extracción de la clave. Auditor no pudo completar consulta independiente a GitHub por vinculación de cuenta; el agente comprueba publicación/privacidad por Git y API autenticada, sin afirmar que sustituye la consulta externa pendiente. No auditoría externa de exposición de red.

Las operaciones privilegiadas y varias salidas de consola fueron ejecutadas por PO y observadas en capturas, no logs automáticos completos. D repetirá comprobaciones contextuales con intervención del PO. No repetir instalaciones, cambios de SSH o reparaciones para simular persistencia.

## Disposición

Auditoría favorable aprobada; integrar C por commit/push normal sin reescritura. Solo tras confirmar HEAD local/remoto, privacidad y working tree limpio se habilita D, limitado al reinicio/control de persistencia y baseline sin carga. WF-INFRA-003 padre permanece pendiente de auditoría final y cierre; no iniciar WF-INFRA-004.
