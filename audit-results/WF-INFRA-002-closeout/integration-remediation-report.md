# Integración de la remediación B.1

Baseline previo: 1d11a01efe913b5903ad15f8d4704fa240147a0d. Commit de remediación publicado: d6e1144ee41a9998045e3966cd65f1e76e29a5b0, mensaje WF-INFRA-002.B.1: fix Hyper-V configuration path model. Este SHA fue el baseline para la prueba real.

El preflight confirmó main, origin HTTPS LeanRoojas/website-factory y upstream origin/main; HEAD local/remoto idénticos, staging vacío y repositorio privado. Coincidieron ambos ZIP autorizados: B SHA256 61714DA96843144236CE91748E7FC6EC448D3210F1E28890A934B9E180D1EB5B y B.1 SHA256 24BA62129983CE1E98C24C87A5A17ED7A14EC89295C037A4E97874F482D308F4. Se compararon las 24 entradas de B y 21 de B.1, sin diferencias; 76 archivos del baseline fuera de los tres corregidos preservados.

Se registró la auditoría favorable comunicada por el PO en docs/audits/WF-INFRA-002.B.1-final-audit.md: 11/11 criterios, 20/20 hashes, reconstrucción independiente de tres archivos, 98/98 simulaciones y Verify 21/21. Staging explícito de 49 rutas aprobadas, sin archivos adicionales. Delta completo inspeccionado mediante identidad con paquetes, revisión de los estados y registro nuevo. git diff --cached --stat, --check y --no-ext-diff --no-textconv: salida 0. Sin excepción de whitespace. Los blobs del índice coincidieron con cada archivo fuente. Exclusiones: 18/18 comprobaciones esperadas.

git commit y push normal origin main: salida 0. Commit padre exacto al baseline previo; git ls-remote confirmó el SHA publicado, GitHub privado/main, working tree y staging limpios. Solo entonces comenzó la fase II. Autenticación y nueva autoría: LeanRoojas. No se reescribió historial ni se modificaron código o configuración funcional durante la fase II/III.

Incidencia de entorno: una primera lectura restringida de ls-remote falló con SEC_E_NO_CREDENTIALS en Windows TLS; no estableció divergencia de SHA. La misma consulta fuera del entorno restringido funcionó. No se cambiaron credenciales ni configuraciones globales. Las comparaciones y diffs completos de integración se adjuntan al paquete final como anexos externos, sin modificar evidencias históricas.
