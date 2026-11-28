# Validaciones de A

Estado global: PASS de preparación, LISTO PARA AUDITORÍA. El bloqueo inicial de identidad Hyper-V se resolvió con evidencia nativa del PO. Ver acceptance-checklist.md (15 PASS, cero FAIL/BLOCKED de criterios de A). No instalación ni ejecución efectiva de plataforma autorizada.

## Ejecutado

- Preflight Git/GitHub: raíz/main/base/upstream/origin correctos, remoto privado y mismo SHA, cuenta API LeanRoojas. Comandos/códigos en git-preflight.txt y repository-remote-validation.json. Sin cambios versionados o staging.
- SSH estricto: fingerprint exacto, identidad Linux, recursos, rutas, servicios, listeners, DNS y HTTPS HEAD200. Comandos y EXIT preservados en capturas raw. No se usó Verify/Apply histórico.
- APT: índices refrescados por PO exit0; simulaciones antes/después exit0, 35 actualizaciones y cero nuevas/eliminaciones/holds. Marcador reboot ausente (test1 esperado). UFW y sshd contextual comprobados por PO; no código numérico inventado.
- Versiones: cinco paquetes candidatos Noble AMD64 seleccionados por igualdad de versión; cinco imágenes con manifiesto AMD64/digests; releases estables y fuente Coolify fijada. Ninguna imagen/capa descargada a VM.
- Red: 84 comparaciones de intervalos IPv4, cero superposiciones frente a rutas observadas no-default. No validación de redes persistentes de motores detenidos/VPN desconectadas.
- Protección: dos hashes guest idénticos después de APT/final y nuevamente al reanudar (dpkg y snippet SSH), rutas/ausencia de directorios corroboradas. 289 hashes de archivos versionados registrados durante A y revalidados sin cambios posteriores; git diff contra baseline vacío. Evidencia nativa PO: 13 comprobaciones conformes en hyperv-baseline-comparison.json, sin presentar propiedades no consultadas como recertificadas.
- Reanudación: manifiesto parcial original46/46 y ZIP original SHA4489D0EF2D2EBEA03236ED53379BCB9C8C0DFE2932D649523D4CE67025B8C886 verificados antes de actualizar. Nueva muestra pasiva, reservas RAM/disco PASS y baseline/remoto privado confirmados; investigación anterior preservada sin repetición.
- Documentos: decodificación UTF-8 estricta, JSON válido, fences Markdown balanceados, enlaces locales existentes, sin caracteres de reemplazo/mojibake o whitespace final en prosa nueva. Resultados y cantidades al ejecutar en document-validation.json. No se normalizaron transcripciones externas.
- Revisión de alcance/secretos/artefactos: archivos nuevos exclusivamente en directorio A y tres documentos autorizados; patrones de privadas/tokens/credenciales comunes y extensiones prohibidas no detectados. Es inspección heurística, no garantía exhaustiva. Ningún .env real o instalador ejecutable se incorporó al paquete.

## BLOCKED / NOT RUN

Get-VM: permiso directo denegado históricamente, evidencia requerida luego aportada por PO en consola administradora. Resuelto para AC-A02/14 sin eludir permisos. No se ejecutaron cmdlets mutantes, elevaciones para crearlos, cambios de permisos o reparaciones. Captura de reglas privilegiadas completa de firewall invitado no disponible; UFW inactive por sí solo no la sustituye. Asociación directa VM-adaptador y SwitchId histórico no incluidos en salida recibida: límites expresos, topología corroborada por MAC/rutas.

Docker Desktop y Ubuntu WSL2 detenidos; network ls falla1, no se arrancaron para inspeccionarlos. Instalación, pruebas con contenedores, compatibilidad efectiva, SSH de servicio, registro/MFA, filtrado y restore: NOT RUN por alcance. No excepciones de whitespace o seguridad nuevas.

## Diff y reglas de manifiesto

tracked.diff contiene el delta versionado contra el baseline (vacío esperado). untracked.diff concatena git diff --no-index --binary -- /dev/null <ruta relativa> para los archivos nuevos de contenido; exit1 esperado por diferencias. No staging. Los auxiliares untracked.diff/tracked.diff, files-manifest.txt, SHA256SUMS.txt y git-status.txt se entregan como archivos completos y se excluyen del diff autorreferente. Los demás archivos nuevos están cubiertos; lista exacta de contenido en files-manifest.txt.

SHA256SUMS.txt incluye todos los archivos entregados salvo sí mismo; cubre también diffs y auxiliares. ZIP incluye el manifiesto, cuya propia integridad queda cubierta por SHA256 del ZIP y comparación contra archivo local. No incluir ZIP dentro de sí mismo ni crear manifiestos recursivos.

Raw SSH preservado byte por byte desde stdout; algunas líneas contienen espacios de alineación del comando Linux y se conservan. git diff --check del delta versionado vacío no representa un chequeo global de whitespace de todos los archivos nuevos; la prosa nueva se verifica separadamente. No se aplica la excepción histórica del bootstrap ni se alteran atributos Git.

## Empaquetado

Se regenera el paquete focalizado con documentos/evidencias A, sin historia completa, código histórico, ISO, VHDX, claves o datos externos. Se preserva el ZIP parcial anterior y su recibo fuera del repositorio antes de reemplazar el destino autorizado. La compresión y lectura completa de cada entrada se comprueban contra hashes locales y manifiesto, además de ausencia de duplicados y rutas inseguras. Tamaño/hash/cantidad y resultado definitivo se entregan fuera del ZIP para evitar autorreferencia (recibo externo de validación).

Inventario PO incorporado y comparado, medición de recursos completada, manifiesto/diff/paquete regenerados bajo autorización documental. Las limitaciones y decisiones futuras siguen expresas; no se autoriza B ni se presenta la instalación como probada. Ante una divergencia no autorizada: STOP y solicitar decisión.
