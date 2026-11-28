# Criterios de aceptación — WF-INFRA-004.A

Evaluación local; no auditoría independiente. Resultado: 15/15 PASS de investigación/preparación, después de incorporar la evidencia nativa del PO. PASS de diseño no significa aprobación de futura instalación.

| ID | Estado | Evidencia y límite |
|---|---|---|
| AC-A01 | PASS | git-preflight.txt, preflight-report.md; main, baseline/remoto coincidentes, privado, índice vacío, solo nuevos A |
| AC-A02 | PASS | SSH/fingerprint/SO/servicios verificados; evidencia administrativa PO y hyperv-baseline-comparison.json: 13 comprobaciones conformes de identidad/hardware/rutas y existencia del switch; límites de asociación documentados |
| AC-A03 | PASS | os-update-assessment.md, raw antes/después y reporte PO; 35 simulados, seguridad parcial declarada, no paquetes instalados |
| AC-A04 | PASS | version-compatibility-matrix.md, candidatos APT, releases y digests; compatibilidad efectiva NOT RUN |
| AC-A05 | PASS | Runbook Docker y estrategia; APT/keyring/versiones/servicios/logs/recuperación propuestos |
| AC-A06 | PASS | Runbook Coolify y comparación/inspección estática, método manual propuesto; C requiere aprobación |
| AC-A07 | PASS | privilege-model.md; rootless/servicio/root contextual evaluados, incompatibilidad actual y decisión pendiente explícitas |
| AC-A08 | PASS | network-inventory.json y overlap84pares; motores detenidos/VPN desconectadas no validados, pools provisionales |
| AC-A09 | PASS | network-and-port-plan.md; puertos internos/publicados, origen/escucha/pruebas y limitaciones UFW |
| AC-A10 | PASS | persistence-and-recovery-plan.md; datos/secretos/recuperación y punto previo propuestos, nada creado |
| AC-A11 | PASS | security-assessment.md y runbook Coolify; loopback/túnel/registro/MFA, pruebas futuras NOT RUN |
| AC-A12 | PASS | resource-baseline.json y resource-measurement-plan.md; muestras pasivas conservadas, nueva muestra host/invitado, VHDX físico8124366848bytes y reservas calculadas PASS |
| AC-A13 | PASS | Dos runbooks de preparación; etapas mutantes identificadas como futuras y no autorizadas |
| AC-A14 | PASS | Inventario nativo PO incorporado, comparación y reservas completas; informes/diffs/manifiesto regenerados y ZIP validado mediante recibo externo |
| AC-A15 | PASS | Operaciones registradas solo lectura más apt update PO; sin instalaciones, cambios funcionales/Git o infraestructura |

FAIL:0; BLOCKED:0 a nivel de criterios de A. Consultas de motores detenidos y ruleset completo siguen limitadas, declaradas y pendientes antes de implementar. Pruebas de instalación, contenedores, compatibilidad efectiva, identidades de servicio/MFA/restore: NOT RUN por alcance. No evaluar esas futuras implementaciones como aprobadas. WF-INFRA-004.B permanece PENDIENTE y sin ejecución.
