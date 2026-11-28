# Modelo de privilegios

Política humana preservada: wfadmin por clave Windows dedicada y sudo interactivo. PermitRootLogin no, PasswordAuthentication no, KbdInteractiveAuthentication no y AllowUsers wfadmin. Configuración efectiva comunicada por el PO el 2026-11-27; snippet observado también por SSH. No se creó identidad ni se modificó SSH/sudo.

## Docker humano y rootless

Proponer Docker convencional administrado mediante sudo interactivo. No agregar wfadmin a docker ni cambiar permisos del socket. Poder crear contenedores privilegiados o montar el filesystem del host mediante el socket permite obtener control equivalente a root; no es una frontera de seguridad el nombre de usuario del cliente. No listeners TCP 2375/2376 ni transferencia del socket a clientes externos. [Docker postinstall](https://docs.docker.com/engine/install/linux-postinstall/) y [seguridad](https://docs.docker.com/engine/security/).

[Rootless](https://docs.docker.com/engine/security/rootless/) coloca daemon y contenedores en un namespace de usuario; reduce la necesidad de root del daemon, pero altera socket, red, puertos privilegiados y administración de servicios. La documentación Coolify revisada exige SSH administrativo y sudo sin contraseña para la opción no root; no acredita compatibilidad integral con rootless. No afirmar que rootless es imposible, ni elegirlo sin validación oficial y prueba específica. No implementarlo en este ticket.

## Automatización Coolify localhost

Coolify usa SSH incluso para localhost. host.docker.internal desde el contenedor se resuelve mediante host-gateway: no es necesariamente 127.0.0.1 ni la IP de Windows. La fuente real de la conexión será la red Docker; debe comprobarse al diseñar el Match. La política vigente impide el método estándar y la clave privada humana no puede reutilizarse.

| Alternativa | Privilegio efectivo | Evaluación |
|---|---|---|
| Cuenta de servicio dedicada no root, método documentado | NOPASSWD ALL: equivalente a root | Oficialmente documentada pero experimental. Separa identidad y trazabilidad, no reduce privilegios. Requiere aprobar riesgo, AllowUsers contextual, origen y clave exclusivos |
| Root por clave de servicio con contexto local restringido | Root | Método root estándar soportado; restricciones Match/origen del laboratorio no validadas todavía. No aprobar root general ni sustituir globalmente PermitRootLogin no |
| wfadmin con sudo interactivo | Humano con elevación atendida | Preservar; no sirve para comandos desatendidos de Coolify. No convertirlo a NOPASSWD |
| Allowlist sudo/forced-command/proxy del socket | Potencialmente acotado | No se encontró contrato oficial completo que soporte todas las operaciones. Docker administrativo puede eludir el supuesto acotamiento; no prometer mínimo privilegio |
| Servidor remoto administrado / control separado | Mismo privilegio sobre el host administrado | No elimina necesidad SSH/root y amplía infraestructura; fuera de alcance |

Fuente: [OpenSSH Coolify](https://coolify.io/docs/core/infrastructure/servers/openssh) y [non-root](https://coolify.io/docs/core/infrastructure/servers/non-root-user). No presentar NOPASSWD completo como privilegios reducidos.

## Propuesta explícita para aprobación en C

Mantener intacta la cuenta humana. Preferencia para evaluación: clave exclusiva del servicio y acceso root restringido a origen local Docker comprobado, sin root general. Esto es una propuesta contextual del laboratorio, no una configuración soportada ya demostrada por Coolify. Antes de aceptar: revisar precedencia de Include/Match y AllowUsers (el primer valor aplicable puede impedir la excepción), comprobar sshd -t y sshd -T -C para humano, servicio y origen externo, y probar rechazo externo. No proporcionar un snippet listo para aplicar sin conocer la fuente real del contenedor.

Restringir la pública por origen en authorized_keys y configuración contextual; deshabilitar forwarding/agente/X11/PTY solo si las funciones requeridas siguen funcionando. No usar forced-command restrictivo que rompa comandos dinámicos sin prueba. Una clave de servicio sin passphrase exige permisos exclusivos y custodia cifrada; nunca copiar la privada de Windows. El permiso desde una subred Docker sigue permitiendo a otros contenedores de esa red intentar acceso: clave y aislamiento son necesarios, y una aplicación comprometida no debe alcanzar el plano de control.

ssh.socket permanece responsable de escucha: no es una identidad de servicio ni requiere ser desactivado. Cambios de ListenAddress/puerto afectarían socket/unidad y están fuera del diseño de excepción; no reiniciar ni sustituir unidades para solucionar autenticación. Toda recarga futura exige consola y sesión humana abierta.

Riesgo residual: una vulneración de Coolify o su clave puede comprometer root, todos los volúmenes y secretos del host; limitar el dashboard y separar aplicaciones no elimina ese riesgo. Si no se demuestra una excepción contextual compatible, C queda BLOQUEADO hasta decisión arquitectónica del PO/auditor. Alternativa dedicada no root requiere aceptar explícitamente su carácter experimental y root equivalente. No se autoriza ninguna de las dos durante A.
