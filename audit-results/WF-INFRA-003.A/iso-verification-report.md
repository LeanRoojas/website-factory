# Autenticidad de ISO ? PASS

Captura 2026-11-27T00:06:50.218Z. ISO local C:\Dev\ISO\ubuntu-24.04.5-live-server-amd64.iso, 4080486400 bytes. Nombre exacto publicado en releases.ubuntu.com/24.04.5/: Ubuntu Server 24.04.5, arquitectura AMD64. No se usaron hashes de 24.04.3, 24.04.4 ni Desktop.

SHA256 local (Host.IsoSha256 de Verify, calculado por Get-FileHash):

`97f3d7ffb032c3eb3b23d2c8be9cc76e60c2c1f2c0146ba5ba9fe01cafae0fd8`

SHA256 oficial de la ?nica entrada exacta del SHA256SUMS descargado: 97f3d7ffb032c3eb3b23d2c8be9cc76e60c2c1f2c0146ba5ba9fe01cafae0fd8. Comparaci?n de los 64 d?gitos normalizando solo may?sculas: PASS. No se descarg? ni reemplaz? ISO. La URL usada originalmente para obtener la ISO local no est? reconstruida; su contenido queda autenticado por la cadena de checksum firmado.

## Firma y confianza

GPG 2.4.7 existente de Git, sin instalar herramientas. Clave p?blica obtenida por HTTPS del keyserver oficial; fingerprint completo inspeccionado ANTES de usarla y comparado con el publicado en el tutorial oficial: **843938DF228D22F7B3742BC0D94AA3F0EFE21092** (Ubuntu CD Image Automatic Signing Key 2012). Sin importaci?n o confianza global. Se convirti? la clave p?blica a keyring expl?cito mediante dearmor. gpgv exit 0, GOODSIG y VALIDSIG del fingerprint esperado sobre SHA256SUMS.gpg y los bytes originales de SHA256SUMS. Firma fechada 2026-09-15. Ver signature-status.txt, signature-verification.log, key-fingerprint.txt y official/.

Autenticaci?n criptogr?fica completa del manifiesto y comparaci?n de integridad realizadas; el anclaje del fingerprint es la publicaci?n oficial HTTPS, sin afirmar validaci?n offline adicional. HTTPS/TLS y checks criptogr?ficos no fueron deshabilitados.

Intentos previos conservados narrativamente: inspecci?n inicial sin homedir fall? porque ~/.gnupg no exist?a, sin crearlo; una llamada aislada fue interrumpida por stderr informativo tratado como error de PowerShell; primer gpgv con ruta C:\... fall? exit 2 por sintaxis MSYS. Se corrigi? solo la representaci?n a /c/... y se obtuvo exit 0, repetido al reanudar. No se cambi? clave, checksum, firma ni origen.

## Procedencia de referencias

- https://releases.ubuntu.com/24.04.5/
- https://releases.ubuntu.com/24.04.5/SHA256SUMS
- https://releases.ubuntu.com/24.04.5/SHA256SUMS.gpg
- https://ubuntu.com/tutorials/how-to-verify-ubuntu
- https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x843938DF228D22F7B3742BC0D94AA3F0EFE21092

Descargados solo los dos metadatos y clave p?blica oficiales. No claves privadas, credenciales, ISO alternativa o herramientas nuevas. Comandos en commands.md.
