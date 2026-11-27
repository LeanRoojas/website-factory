# Criterios de aceptaci?n

| # | Criterio | Estado | Evidencia |
|---|---|---|---|
| 1 | Baseline Git | PASS | main, HEAD autorizado, origin/main, clean inicial, staging vac?o |
| 2 | Versi?n/procedencia oficial ISO | PASS | nombre exacto Ubuntu Server 24.04.5 AMD64 |
| 3 | SHA256 coincidente | PASS | iso-verification-report.md y official/SHA256SUMS |
| 4 | Autenticaci?n criptogr?fica | PASS | gpgv exit 0, VALIDSIG fingerprint oficial |
| 5 | VM conforme e identidad preservada | PASS | 21/21, Off, VM ID y DiskIdentifier exactos |
| 6 | Recursos suficientes | PASS | host-identity-capacity.json; reservas RAM/disco cumplidas |
| 7 | Runbook disponible | PASS | docs/runbooks/ubuntu-server-installation.md |
| 8 | Ninguna mutaci?n de infraestructura | PASS | Verify solamente, ExecutedOperations=[] |
| 9 | Evidencias completas | PASS | informes, JSON, fuentes, diff, manifiestos y ZIP verificados |
| 10 | Sin cambios fuera de alcance | PASS | tracked/staging sin cambios, solo runbook/evidencias/ZIP |

Instalaci?n/arranque/SSH/firmware: NOT RUN, reservados a B. Auditor?a independiente y aprobaci?n del ticket: pendientes; LISTO PARA AUDITOR?A no equivale a aprobado.
