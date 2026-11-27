# Preflight de infraestructura ? PASS

Captura 2026-11-27T00:04:44.6529800Z. Verify real: **Conformant**, 21/21 propiedades, 21/21 PASS, cero operaciones ejecutadas. Evidencia ?ntegra: verify-output.json. El primer intento sin administrador fue Blocked y se preserv? como verify-initial-blocked.json; su inventario incompleto no significaba VM ausente. La reanudaci?n en proceso elevado resolvi? permisos sin cambiar el aprovisionador ni pol?ticas de ejecuci?n.

| Comprobaci?n | Observado | Resultado |
|---|---|---|
| VM ID | b5e212ab-c1a1-4a1a-8e16-e47e627fd619 | PASS |
| DiskIdentifier | C8D34136-C112-45BC-AA9F-A43A9F1B786D | PASS |
| Estado | Off | PASS |
| RAM libre host | 16.52 GiB | INFO |
| Restante tras reservar 8 GiB | 8.52 GiB, m?nimo 4 | PASS |
| Disco C: libre | 271.09 GiB | INFO |
| Restante conservador tras 80 GiB | 191.09 GiB, m?nimo 40 | PASS |
| VHDX m?ximo / f?sico actual | 80.00 GiB / 4194304 bytes | PASS |

Proyecci?n disco conservadora: libre menos capacidad m?xima completa, sin descontar el archivo ya ocupado. Incluso esta cota cumple; no se afirma que el VHDX haya crecido. RAM es disponibilidad f?sica actual, no memoria confirmada. Valores transitorios: repetir antes de B.

## 21 propiedades efectivas

| Propiedad | Estado | Observado |
|---|---|---|
| Name | PASS | "WF-SERVER-01" |
| Generation | PASS | 2 |
| State | PASS | "Off" |
| VmPath | PASS | "C:\\Dev\\WebsiteFactory\\lab\\virtual-machines\\WF-SERVER-01\\WF-SERVER-01" |
| ProcessorCount | PASS | 4 |
| DynamicMemoryEnabled | PASS | false |
| MemoryStartupBytes | PASS | 8589934592 |
| DiskCount | PASS | 1 |
| DiskPath | PASS | "C:\\Dev\\WebsiteFactory\\lab\\virtual-machines\\WF-SERVER-01\\WF-SERVER-01.vhdx" |
| DiskType | PASS | "Dynamic" |
| DiskFormat | PASS | "VHDX" |
| DiskSizeBytes | PASS | 85899345920 |
| NetworkAdapterCount | PASS | 1 |
| SwitchName | PASS | "Default Switch" |
| SecureBootEnabled | PASS | true |
| SecureBootTemplate | PASS | "MicrosoftUEFICertificateAuthority" |
| DvdCount | PASS | 1 |
| IsoPath | PASS | "C:\\Dev\\ISO\\ubuntu-24.04.5-live-server-amd64.iso" |
| BootOrder | PASS | ["C:\\Dev\\ISO\\ubuntu-24.04.5-live-server-amd64.iso","C:\\Dev\\WebsiteFactory\\lab\\virtual-machines\\WF-SERVER-01\\WF-SERVER-01.vhdx"] |
| AutomaticCheckpointsEnabled | PASS | false |
| AutomaticStartAction | PASS | "Nothing" |

ISO asociada exacta, Secure Boot habilitado y DVD primero acreditados por estas comparaciones. No Start-VM, Apply, Set-VM*, escrituras VHDX ni cambios de dispositivos. No se detuvieron aplicaciones o servicios. Identidades comparadas exactamente con el ticket; no certifica ausencia de cambios de terceros concurrentes.
