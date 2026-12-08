# 3. Projeto Físico (Physical Design Document)

## 3.1 Layout e Diagrama de Ocupação do Rack (Rack Padrão 19" — 24U)
Localizado no canto superior direito da Sala 201 (Prédio CT-12, 72,63 m²), próximo ao ponto de teto do Access Point `EAP650` (instalado a 3,0 m de altura, potência 20 dBm / 22 dBm).

```text
======================================================================
                 SISTEMA DE EXAUSTÃO (TETO DO RACK)
======================================================================
[U24] [======================= PAINEL DE VENTILAÇÃO =======================]
[U23] [=================== CALHA DE TOMADAS (PDU) 8T ======================]
[U22] [=================== GATEWAY / VPN ROUTER (ER7206) ==================]
[U21] [================= CONTROLADORA OMADA (OC200 - BANDEJA) =============]
[U20] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U19] [=============== SWITCH L2+ PoE+ 52 PORTAS (SG3452P) ================]
[U18] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U17] [=================== PATCH PANEL 01 - 24P (BANCADA ESQ) ============]
[U16] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U15] [=================== PATCH PANEL 02 - 24P (CENTRAL/DIR/AP) =========]
[U14] [------------------ GUIA DE CABO HORIZONTAL 1U ---------------------]
[U13] [=================== DIO (UPLINK ÓPTICO PRÉDIO CT-12) ==============]
[U12] [======================== ESPAÇO VAGO / RESERVA =====================]
[U11] [======================== ESPAÇO VAGO / RESERVA =====================]
[U10] [======================== ESPAÇO VAGO / RESERVA =====================]
[U09] [======================== ESPAÇO VAGO / RESERVA =====================]
[U08] [     SERVIDOR WEB PSYTALK (RACK 2U - LINUX/DOCKER/MARIADB)          ]
[U07] [____________________________________________________________________]
[U06] [======================== ESPAÇO VAGO / RESERVA =====================]
[U05] [======================== ESPAÇO VAGO / RESERVA =====================]
[U04] [======================== ESPAÇO VAGO / RESERVA =====================]
[U03] [======================== ESPAÇO VAGO / RESERVA =====================]
[U02] [     NO-BREAK (UPS) SENOIDAL RACK MOUNT 3KVA                        ]
[U01] [____________________________________________________________________]
======================================================================
                       BASE DO RACK / FIXAÇÃO PAREDE
======================================================================
```

## 3.2 Plano de Identificação e Certificação de Cabos (ANSI/TIA-568 / TIA-606)
- **Padrão de Etiquetagem:** `CT12-S201-PP[XX]-P[YY]`, onde `PP[XX]` é o Patch Panel (`01` ou `02`) e `P[YY]` é a porta (`01` a `24`).
  - `CT12-S201-PP01-P01` a `P16`: Estações da Bancada Esquerda (16 pontos).
  - `CT12-S201-PP01-P17` a `P24` + `PP02-P01` a `P08`: Estações da Ilha Central (16 pontos).
  - `CT12-S201-PP02-P09` a `P23`: Estações da Bancada Direita (15 pontos).
  - `CT12-S201-PP02-P24`: Ponto de Acesso Wi-Fi `EAP650` (alimentado via PoE+ na porta 48 do `SG3452P`).
- **Critérios de Certificação Cat6 (Canal Permanente até 100 m):**
  - **Mapa de Fiação (*Wiremap*):** Padrão T568A (ou T568B uniforme em ambas as extremidades), sem pares invertidos ou abertos.
  - **Perda de Inserção (Atenuação):** <= 19,8 dB a 250 MHz.
  - **NEXT (Paradiafonia):** >= 33,1 dB a 250 MHz.
  - **Perda de Retorno (*Return Loss*):** >= 17,3 dB a 250 MHz.
