# WF-INFRA-002.A — Auditoría favorable e integración autorizada

Fuente: resultado independiente comunicado y aprobado por el Product Owner mediante «WF-INFRA-002 — Approved Integration A & Real Provisioning B». No se atribuye al agente local la ejecución de la auditoría independiente.

- 14/14 criterios conformes para A.
- 39/39 hashes del manifiesto verificados independientemente.
- 30/30 archivos reconstruidos desde el diff, coincidentes byte por byte.
- 86/86 simulaciones PASS respaldadas por evidencia local.
- Sin hallazgos bloqueantes; Apply real todavía NOT RUN al aprobar A.

Paquete aprobado: WF-INFRA-002.A-audit.zip. SHA256: 32062B4C952057B56AB2E303D3EF4EB2C20A9CD8FDB938BCF2ABEDB122C45A1A. En el preflight de integración se verificaron 40/40 entradas actuales contra el ZIP y se preservaron los 38 archivos históricos ajenos a los tres documentos de estado. No se modifica el código, perfil, harness, runbook ni evidencia histórica de A.

## Observaciones no bloqueantes

- F01: autenticidad oficial de la ISO pendiente. Comparar su hash con A confirma identidad local, no origen oficial.
- F02: comportamiento efectivo del proveedor Hyper-V pendiente de la prueba B. Las simulaciones no certifican la creación nativa.
- F03: cualquier repetición del harness debe usar un OutputPath nuevo para preservar evidencia histórica. No se repite sobrescribiendo A.

## Autorización y límites

El PO autoriza commit «WF-INFRA-002.A: implement guarded Hyper-V provisioner» y push normal. El chequeo de whitespace del delta debe dar 0; no aplica la excepción histórica WF-CORE-001-WE-001. La integración se considera efectiva después de verificar commit, igualdad local/remoto, privacidad, working tree y staging limpios.

Solo después se autoriza B: crear exclusivamente WF-SERVER-01 con el aprovisionador y configuración auditados, mantenerla Off, verificar propiedades e idempotencia. No se autoriza modificar código/configuración, iniciar la VM, instalar Ubuntu/SSH/Docker/Coolify, modificar recursos preexistentes ni ejecutar rollback destructivo. Ante fallo de Apply se detiene sin reintento ni corrección manual. Las evidencias nuevas de B quedan fuera de staging/commit/push hasta su auditoría. El padre WF-INFRA-002 no se cierra y WF-INFRA-003 no se inicia.
