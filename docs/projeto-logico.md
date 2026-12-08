# 2. Projeto Lógico (Logical Design Document) — PsyTalk

## 2.1 Arquitetura de Rede
Adota-se uma arquitetura hierárquica colapsada (Núcleo/Distribuição integrados no Switch L2+/L3 `SG3452P` e Borda/WAN no Gateway `ER7206`), conectando a camada de Acesso cabeada (48 pontos) e sem fio (`EAP650` instalado no teto a 3,0 m).

## 2.2 Plano de Endereçamento IP e Alocação de VLANs

| VLAN ID | Nome da VLAN | Sub-rede IPv4 (CIDR) | Gateway Padrão | Faixa DHCP / Estática | Finalidade |
| :---: | :--- | :---: | :---: | :---: | :--- |
| **VLAN 10** | `GERENCIA` | `10.12.10.0/24` | `10.12.10.1` | `.10` a `.50` (Estático) | Acesso administrativo a Switches, Gateway, OC200, EAP650 e SSH do Servidor |
| **VLAN 20** | `SERVIDORES_LOCAL` | `10.12.20.0/24` | `10.12.20.1` | `.10` (`10.12.20.10` Estático) | Hospedagem do servidor Web **PsyTalk** (`10.12.20.10`) e banco MariaDB |
| **VLAN 30** | `USUARIOS_LAB` | `10.12.30.0/24` | `10.12.30.1` | `.10` a `.200` (DHCP) | 47 estações dos alunos + 1 estação do professor (Sala 201 CT-12) |
| **VLAN 40** | `WIFI_GEPPESI` | `10.12.40.0/24` | `10.12.40.1` | `.10` a `.200` (DHCP) | Acesso sem fio via `EAP650` para notebooks de pesquisadores e dispositivos móveis |

## 2.3 Matriz de Fluxo de Tráfego e Regras de Firewall (ACLs)

| Regra | Origem (VLAN / IP) | Destino (VLAN / IP) | Protocolo / Porta | Ação | Justificativa Técnica |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **01** | `VLAN 10` (`10.12.10.0/24`) | Todas as VLANs | `TCP 22` (SSH), `TCP 443` (HTTPS), `ICMP` | **PERMITIR** | Administração de ativos, controladora Omada e servidor Linux |
| **02** | `VLAN 30` (`10.12.30.0/24`) | `VLAN 20` (`10.12.20.10`) | `TCP 80, 443` (HTTP/HTTPS) | **PERMITIR** | Acesso via navegador das estações do laboratório ao portal PsyTalk |
| **03** | `VLAN 40` (`10.12.40.0/24`) | `VLAN 20` (`10.12.20.10`) | `TCP 80, 443` (HTTP/HTTPS) | **PERMITIR** | Acesso via navegador dos pesquisadores (Wi-Fi) ao portal PsyTalk |
| **04** | `VLAN 30` e `VLAN 40` | `VLAN 20` (`10.12.20.10`) | `UDP/TCP 53` (DNS) | **PERMITIR** | Resolução de nomes internos (ex: `psytalk.ct12.ufs.local`) |
| **05** | `VLAN 30` e `VLAN 40` | `VLAN 10` (`10.12.10.0/24`) | Qualquer (`ANY`) | **BLOQUEAR** | Impedir acesso não autorizado de alunos/visitantes à rede de gerência |
| **06** | `VLAN 30` | `VLAN 40` (e vice-versa) | Qualquer (`ANY`) | **BLOQUEAR** | Isolamento horizontal entre rede acadêmica cabeada e rede de pesquisa Wi-Fi |
| **07** | `VLAN 20`, `30`, `40` | `WAN` (`0.0.0.0/0`) | `TCP 80, 443`, `UDP 53, 123` | **PERMITIR** | Navegação Web, atualizações de pacotes e sincronismo NTP |
| **08** | Qualquer (`ANY`) | Qualquer (`ANY`) | Qualquer (`ANY`) | **BLOQUEAR** | Política padrão *Default Deny* (Stallings) |

## 2.4 Arquitetura do Serviço Web (Software Livre)
- **Sistema Operacional Host:** Ubuntu Server `22.04 LTS` ou `24.04 LTS` (64-bit).
- **Virtualização / Runtime:** Docker Engine + Docker Compose v2 (provisionado via `/iac/deploy.sh`).
- **Camada de Aplicação:** Container `psytalk-app` (`alextselegidis/easyappointments:latest`), servindo a interface web pública de agendamento e o painel administrativo na porta `80/TCP`.
- **Camada de Dados:** Container `psytalk-db` (`mariadb:10.11`), isolado em rede interna Docker (`psytalk-net`) sem exposição direta de porta externa, com persistência garantida em volume local (`./db-data`).
