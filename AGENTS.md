# Reglas obligatorias
Documento rector del proceso: [docs/WORKFLOW.md](docs/WORKFLOW.md), leído junto con el ticket autorizado. Estas instrucciones operativas lo complementan; roles, estados y ciclo se definen allí, sin un flujo alternativo.

- Trabajar mediante tickets: revisar alcance, ADR, dependencias y criterios antes de editar. Una tarea por ticket. Confirmar directorio, repositorio, rama, base y estado Git; preservar cambios previos y detenerse si no se puede aislar el trabajo.
- No crear ni cambiar ramas, hacer staging, commit, push, merge o reescribir historial sin la autorización correspondiente. No usar git add . indiscriminadamente; revisar también archivos nuevos.
- Respetar estrictamente el alcance autorizado. No avanzar al siguiente ticket sin aprobación expresa.
- No introducir tecnologías, dependencias ni cambios de contratos públicos sin justificación documentada y autorización cuando alteren el alcance.
- No realizar cambios destructivos sin aprobación.
- No modificar proyectos externos ni infraestructura fuera del ticket.
- No exponer secretos ni datos comerciales privados; credenciales fuera de Git.
- Documentar decisiones arquitectónicas en ADR, con estado y consecuencias.
- Proporcionar evidencias verificables: archivos, comandos, resultados y limitaciones.
- No declarar pruebas exitosas sin ejecutarlas.
- Detenerse ante contradicciones de requerimientos y solicitar resolución; las propuestas estratégicas del prospecto no sustituyen el alcance explícito del ticket.
- No realizar commits ni pushes sin aprobación expresa.
- Priorizar simplicidad, reproducibilidad y mantenibilidad.
- Revisar cambios, ejecutar validaciones pertinentes y documentar riesgos y recuperación. Publicación y contacto comercial requieren aprobación explícita.
- El arquitecto externo audita antes de la aprobación; listo para auditoría no equivale a aprobado.
- Entregar evidencias según WORKFLOW, sección 8: comandos, códigos de salida, manifiesto, rama/base/estado, diff que cubra archivos nuevos y checklist PASS/FAIL/BLOCKED/N/A justificado. La revisión propia no sustituye auditoría independiente.
- Aplicar implementación → validación → auditoría independiente → aprobación explícita del Product Owner → integración autorizada → verificación y cierre. Si se altera el contenido revisado, auditar el delta. Registrar commit solo si fue autorizado y ejecutado; cierre documental explícito cuando corresponda.
- Ante contradicción, permiso faltante, riesgo imprevisto o ampliación necesaria: STOP, registrar y solicitar decisión humana. No modificar WORKFLOW sin el ticket documental, changelog y aprobación que establece su sección 17.

