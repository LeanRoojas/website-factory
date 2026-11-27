# WF-INFRA-003.B — Auditoría final favorable

El Product Owner aprobó la auditoría independiente: 12 criterios PASS, 1 N/A autorizado, cero hallazgos bloqueantes. 27/27 hashes verificados independientemente y ocho capturas revisadas. La revisión del agente no sustituye esa auditoría.

Baseline main/origin/main: 60ba9d7cf43ae113c57d8cce11e43a6145702ae8. Repositorio LeanRoojas/website-factory privado. ZIP original preservado en C:\Dev\WebsiteFactory\lab\exports\WF-INFRA-003.B-audit.zip, SHA256 E54DEEA1C581E5AB89EC83C754631FC11D89290CB871A56658DBBE51EDE9D250. Antes de integrar: 28/28 archivos locales comparados byte por byte con ZIP y 27 hashes comprobados; staging vacío y archivos versionados intactos.

Ubuntu 24.04.5 LTS operativo; wf-server-01/wfadmin, GPT/EFI/ext4 sin LVM/LUKS, zona Tucumán y DHCP privado. Swapfile 4 GiB aprobado. OpenSSH omitido y diferido a C por autorización explícita; no se habilitó contraseña SSH para desbloquear el instalador. Arranque desde disco observado. Entrada UEFI Ubuntu primero aprobada después de registrar STOP; VHDX siguiente y DVD vacío. Identidades VM b5e212ab-c1a1-4a1a-8e16-e47e627fd619 y VHDX C8D34136-C112-45BC-AA9F-A43A9F1B786D preservadas, Secure Boot habilitado y hardware conforme.

## Preservación de bytes y diferencias CRLF

.gitattributes se limita a audit-results/WF-INFRA-003.B/: -text deshabilita conversión de finales de línea para los 28 artefactos históricos, política whitespace explícita, focused.diff -diff. No normalizar ni corregir evidencias originales. Se incluyen exclusivamente los archivos del manifiesto aprobado y el nuevo .gitattributes autorizado. Comprobar blobs del índice contra sus bytes y 27 hashes antes del commit, con git diff --cached --check código 0. Sin configuración Git global.

El manifiesto de B seguirá refiriendo a sus 28 evidencias originales; .gitattributes y documentos nuevos quedan fuera del manifiesto histórico. El ZIP original permanece intacto. El runbook se actualiza fuera de las evidencias, registrando sus hashes anterior/posterior debajo.

## Limitaciones aceptadas

Comandos del invitado ejecutados por el PO y observados en capturas; no stdout ni exit codes recolectados automáticamente. No captura del diálogo de confirmación de formateo, sí plan y resultado instalado. Teclado y mirror exactos sin verificación adicional en B. No auditoría exhaustiva de paquetes/listeners externos. SSH y pruebas remotas N/A por traslado autorizado a C; no se declaran realizadas en B.

La integración/publicación es autorizada mediante push normal, sin reescritura. SHA final se entrega fuera del commit para evitar autorreferencia. C solo se inicia después de verificar publicación, privacidad, HEAD coincidente y working tree limpio. D no está autorizado.
## Hashes del runbook operativo

Anterior: AE9C3FF7194CCBD5C716DA711F01B028005866E658289F69637F20D61C1973BE.
Posterior: 512C0CAD09A149A32B098A3CCC80C8F59D96F85E8148508B5BF1E5A6D14432A1.

Las evidencias de A/B no se recalcularon. La corrección es documental, no reinstala ni modifica infraestructura.
