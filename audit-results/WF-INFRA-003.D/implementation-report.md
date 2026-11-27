# WF-INFRA-003.D — LISTO PARA AUDITORÍA

C cerrada e integrada en ef5f29891116b8cd22ed9977c3e45213fefe27bf. 48 archivos staging explícito, 43 originales exactos/42 hashes, cachedcheck0; push/HEAD/PRIVATE/clean verificados. F01 resuelto, F02 DHCP y F03 persistencia validados en D, F04 sudo interactivo preservado.

D ejecutó un único reboot limpio por PO con sudo, sin forzar/resetear host o invitado. Boot ID diferente, Ubuntu24.04.5 kernel6.8.0-151-generic operativo, mismohostname/wfadmin/zona/almacenamiento/swap. SSH arrancó por socket sin intervención manual. IP cambió: recuperación supervisada y nueva inscripción de identidad verificada; no modificación de SSH en servidor ni aceptación automática.

Dos conexiones independientes y regresiones clave/root/oferta publickey satisfactorias. PO repitió sudo/sshd-t0 y siete controles contextuales reales. Claves/configuración/hash/permisos intactos. Hyper-V mantiene identidades y hardware, SecureBoot, DefaultSwitch, UEFI Ubuntu primero, DVD vacío y Running. Servicios externos y listeners5432/55432/3200 conservan estados/PIDs exactos antes/después; no auditoría profunda de datos externos.

Dos muestras pasivas separadas157,321s, primera retrasada por verificación DHCP, no captura inmediata de inicio; cero unidades fallidas y sin carga artificial. No se presenta como capacidad máxima. Nuevos archivos solo D y runbook server-validation.md, sin staging/commit/push. Históricos/runbooks previos no modificados, ZIP C preservado.

Limitaciones: comandos privilegiados/reboot por PO, salidas textuales sin códigos automáticos salvo sshd-t0 observado; tiempo exacto de disponibilidadSSH no medido por cambioDHCP; KVP no informó IP y se usó consola. Recursos medidos son transitorios. Auditoría independiente de D pendiente; ticket padre no cerrado, WF-INFRA-004 no iniciado.
