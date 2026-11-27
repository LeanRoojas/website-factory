# Reinicio único limpio — PASS

PO ejecutó date: 2026-11-27T01:32:52-03:00 y sudo reboot. Broadcast del invitado: 2026-11-27T01:32:56-03:00. SSH se desconectó con Connection reset, esperado; no se usó esa desconexión sola como éxito. No reset forzado ni reinicio Windows.

Boot ID antes f6cf7a04-3001-4d21-a153-ca14bb7e24e1; después7028d798-07b9-4058-961a-f999cb90e7ba, distinto. Hyper-V Running y uptime nuevo; consola mostró Ubuntu instalado sin ISO.

Primer intento acotado SSH a IP histórica172.19.114.219 terminó timeout255. Consulta nativa no obtuvo IP por KVP, sin contacto; no se escaneó red ni modificó integración. Se pasó a consola supervisada antes de insistir automáticamente. PO mostró IP nueva172.19.119.149, gateway172.19.112.1 y fingerprint esperado por canal independiente. Actualización únicamente HostName del alias, previo control VM/disco y ausencia de colisión known_hosts. Probe ssh.exe estricto confirmó fingerprint y rechazó identidad desconocida sin autenticar. PO inscribió manualmente la misma clave para nueva IP y conectó. Entrada antigua preservada.

No reparación/activación/reinicio manual de SSH ni segundo reboot. La espera dependió de intervención PO/DHCP; no se mide latencia exacta de disponibilidad del servicio ni se afirma recuperación en segundos. No bucles automáticos indefinidos; diagnóstico por consola, ningún segundo reinicio.
