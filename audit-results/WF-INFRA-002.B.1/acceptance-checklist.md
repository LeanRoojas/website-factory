# Criterios de aceptación — autoevaluación local

| ID | Resultado | Evidencia |
|---|---|---|
| CA-01 | PASS | old-defect-reproduction.json: Drift previo con fixture real |
| CA-02 | PASS | Tres rutas diferenciadas; VmPath derivado exclusivamente de configuración |
| CA-03 | PASS | Primeros 86 casos conservados y satisfactorios |
| CA-04 | PASS | 12 casos nuevos, total 98/98 |
| CA-05 | PASS | Rutas derivadas/reparse points comprobados; creación y guardas sin cambios |
| CA-06 | PASS | Verify real Conformant, 21/21; inspección nativa independiente |
| CA-07 | PASS | VM ID, DiskIdentifier, VHDX y hardware iguales antes/después |
| CA-08 | PASS | Inventarios idénticos, Off; sin Apply real ni cmdlets mutantes de Hyper-V |
| CA-09 | PASS | B idéntica al ZIP histórico; A y demás archivos versionados protegidos por blobs |
| CA-10 | PASS | Diff de los tres archivos y evidencias nuevas sin whitespace nuevo |
| CA-11 | PASS | Fuentes, diff, reproducción, pruebas, Verify, inventarios, estado y manifiesto en ZIP focalizado |

Los controles de empaquetado son efectivos al completarse packaging-validation.txt. Auditoría independiente pendiente. B permanece pendiente de integración de esta corrección y demostración autorizada de idempotencia real. No se declara cerrado B ni el padre.
