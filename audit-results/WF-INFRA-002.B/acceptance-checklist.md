# Criterios B — entrega de fallo, no cierre favorable

| ID | Estado | Evidencia |
|---|---|---|
| AC-B01 | PASS | A commit 1d11a01 publicado, verificado antes de comenzar B |
| AC-B02 | PASS | Preflight real administrativo y hash local ISO idéntico a A |
| AC-B03 | PASS | Planned y todos los checks PASS; inventario previo sin cambios |
| AC-B04 | PASS | NotApplied, operaciones/recursos vacíos y comparación exacta |
| AC-B05 | PASS | VM creada exclusivamente mediante el aprovisionador auditado |
| AC-B06 | FAIL | Ruta de configuración distinta; 20/21 propiedades nativas PASS |
| AC-B07 | NOT RUN | Verify separado no ejecutado tras fallo de Apply |
| AC-B08 | BLOCKED | No repetir Apply sin verificación completamente conforme |
| AC-B09 | PASS | Una única VM WF-SERVER-01; mismo ID en inventario posterior |
| AC-B10 | PASS | Estado nativo Off; nunca se inició |
| AC-B11 | PASS | Switches preservados, servicios/Docker/WSL iguales, sin cambios externos |
| AC-B12 | PASS | Evidencia del fallo, inventarios, Git, hashes y ZIP focalizado; no sustituye conformidad funcional |

Resultado: 9 PASS, 1 FAIL, 1 NOT RUN, 1 BLOCKED. B queda BLOQUEADO hasta decisión humana; el padre no se cierra. No se presenta como éxito el código 1 de Apply.
