# WF-INFRA-003.A — Auditoría final e integración aprobada

## Resultado y autoridad

Resultado favorable comunicado por el auditor externo y aprobado expresamente por el Product Owner en el ticket «Integrate Preparation A & Supervised Installation B». La revisión del agente no se presenta como auditoría independiente. Se autorizaron integración/publicación de A y, solo después de verificarlas, instalación manual supervisada B. C permanece sin autorización.

Baseline aprobado: `3d9d255d61c257dcfe2324b568cd4b1f7f230642`, main y origin/main, repositorio privado `LeanRoojas/website-factory`.

## Verificaciones y preservación

- ZIP original preservado: `C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-003.A-audit.zip`.
- SHA256: `F6F88EB27B630561BB134191FCC299055F3CDED59BD82FA86923F11272F84CB1`.
- Auditor externo: firma GPG reproducida, código 0 y VALIDSIG del fingerprint oficial `843938DF228D22F7B3742BC0D94AA3F0EFE21092`; 24/24 hashes del manifiesto comprobados.
- Integración: 25/25 archivos locales comparados con las entradas originales del ZIP; 24/24 hashes comprobados de nuevo. El manifiesto se excluye a sí mismo y queda autenticado por el ZIP aprobado.
- `.gitattributes` autorizado exclusivamente dentro de la evidencia histórica: `-text` conserva los bytes originales; configuración de whitespace local a ese directorio; clave pública ASCII y diff histórico marcados `-diff`. Sin configuración Git global.
- Staging explícito según manifiesto; solo los logs individuales presentes en el paquete pueden incluirse con `-f`. Antes de commit se exige verificar SHA256 de cada blob preparado y `git diff --cached --check` con código 0. Los resultados de publicación y SHA finales se entregan fuera del contenido del commit para evitar autorreferencia.

## Observaciones de empaquetado y límites

El paquete tiene 25 archivos, incluidos keybox/trustdb de verificación y claves exclusivamente públicas. No contiene ISO, VHDX, credenciales o claves privadas. `focused.diff` y el manifiesto hash no se incluyen a sí mismos en el diff para evitar recursión; el manifiesto cubre 24 archivos y el ZIP los 25.

Los caracteres dañados del runbook original se conservan en el primer commit como parte del artefacto auditado. Su corrección UTF-8 y decisiones B pertenecen al segundo commit documental autorizado; no se reescriben los informes históricos ni se recalcula su manifiesto retrospectivamente.

SHA256 original del runbook auditado: `EDCCA2C2A1B12580DD6E82E72F2FA47D8227BAE0DDB476D2050136CEF2F467B6`. El nuevo hash se registrará en el segundo commit documental, fuera del propio runbook para evitar autorreferencia.

A verificó ISO autenticada, Verify Conformant 21/21, cero operaciones, VM Off e identidades preservadas. Las reservas de RAM/disco son capturas: repetir antes de B. Instalar, arrancar, reiniciar y retirar ISO no se ejecutaron en A. B requiere consola supervisada y credenciales introducidas directamente por el PO; SSH por clave y validación remota pertenecen a C. No ejecutar Apply para revertir cambios legítimos postinstalación.

## Segundo commit documental: perfil B aprobado

A integrada y publicada en 94c5fbe653f7b20f5b281421f2d0c847302a34ba; HEAD remoto coincidente, privacidad PRIVATE y working tree limpio comprobados antes de esta revisión. Se corrigieron caracteres dañados del runbook mediante UTF-8 sin BOM y se registró el perfil B aprobado (estándar, English, teclado por confirmar, GPT/EFI/ext4 sin LVM/LUKS, swapfile objetivo 2 GiB, DHCP, zona Tucumán, OpenSSH sin contraseña, claves reservadas a C).

Hash original del runbook: EDCCA2C2A1B12580DD6E82E72F2FA47D8227BAE0DDB476D2050136CEF2F467B6.
Hash nuevo del runbook UTF-8: AE9C3FF7194CCBD5C716DA711F01B028005866E658289F69637F20D61C1973BE.

El manifiesto histórico no cambia: su referencia al runbook se interpreta en el primer commit/ZIP auditado. Ninguna evidencia histórica fue reescrita. Esta revisión documental no declara instalación ejecutada. El teclado se confirmará con el PO ante su pantalla; swap distinto exige decisión antes de modificar.
