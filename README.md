# 🗓️ PsyTalk — Plataforma Web de Agendamento e Gestão de Atendimentos (Lab CT-12 / GEPPESI)

Projeto de Engenharia de Redes baseado nas metodologias **Top-Down Network Design (Oppenheimer)** e **Governança/Segurança (Stallings)** para implantação do sistema web **PsyTalk** (baseado em **Easy!Appointments**, Software Livre sob licença GPL-3.0), destinado ao agendamento de atendimentos psicológicos, orientações acadêmicas e reservas de salas/estações para o **Grupo de Estudos e Pesquisas em Psicologia, Educação, Saúde e Inclusão (GEPPESI)** e para a **Sala 201 do Prédio CT-12 (DCOMP/UFS)**, com provisionamento automatizado em **AWS EC2** e rede local.

---

## 🏗️ Arquitetura Macro da Solução

- **Categoria de Serviço de Rede:** Produtividade e Gestão Web
- **Gateway / Firewall de Borda:** TP-Link Omada `ER7206` (`10.12.X.1`)
- **Switch Core/Acesso L2+ PoE+:** TP-Link Omada `SG3452P` (52 portas Gigabit, 48 PoE+, segmentação em VLANs 10, 20, 30 e 40)
- **Controladora de Rede Centralizada:** TP-Link Omada `OC200`
- **Access Point Wi-Fi 6 (Teto):** TP-Link Omada `EAP650` (VLAN 40 — Pesquisa GEPPESI)
- **Aplicação Web PsyTalk:** Stack conteinerizada (`alextselegidis/easyappointments` + banco relacional `mariadb:10.11`) operando via **HTTP/HTTPS (`80/TCP`, `443/TCP`)**, acessível 100% pelo navegador sem instalação de software cliente nas estações.
  - **Endereçamento Local (VLAN 20):** `http://10.12.20.10`
  - **Ambiente de Demonstração / Nuvem:** Instância **AWS EC2** (`http://<IP-PUBLICO-EC2>`)

---

## 📁 Estrutura do Repositório

```text
lab-redes-psytalk-ct12/
├── README.md                          # Visão geral, arquitetura e guia completo de implantação
├── manual-modelo-wiki.md              # Manual Executivo comercial para gestores e setor de compras
├── docs/
│   ├── analise-requisitos.md          # Escopo, viabilidade técnica/econômica e requisitos de tráfego Web
│   ├── projeto-logico.md              # Plano de endereçamento IPv4, VLANs, matriz de ACLs (HTTP/HTTPS) e pilha
│   ├── projeto-fisico.md              # Layout do rack 24U, planta baixa e certificação Cat6 (TIA-568/606)
│   ├── bom-orcamento.md               # Bill of Materials (BOM) com valores do Omada Design + mão de obra
│   └── manual-usuario-gestor.md       # Guia técnico operacional e roteiro de treinamento
├── iac/
│   ├── docker-compose.yml             # Orquestração do PsyTalk (Easy!Appointments + MariaDB) com persistência
│   ├── .env.example                   # Variáveis de ambiente (banco de dados, URL base e fuso horário)
│   ├── deploy.sh                      # Script automatizado de instalação do Docker, firewall UFW e deploy
│   └── README.md                      # Guia específico de provisionamento da pasta /iac
└── landing-page/
    └── index.html                     # Portal web de acesso rápido e guia de agendamento para usuários
```

---

## 📋 Pré-requisitos de Implantação

### 1. Ambiente de Servidor (AWS EC2 ou Host Linux Local)
- **Sistema Operacional:** Ubuntu Server `22.04 LTS` ou `24.04 LTS` (instância `t2.micro` ou `t3.micro` na AWS ou servidor local na VLAN 20).
- **Ferramentas Base:** Acesso via `SSH`, `git` e privilégios `sudo` (o script `/iac/deploy.sh` automatiza a instalação do **Docker**, **Docker Compose** e configuração do firewall **UFW**).

### 2. Regras de Firewall / Security Group (AWS EC2 ou Gateway ER7206)
Libere as seguintes portas de entrada (*Inbound Rules*):

| Serviço / Finalidade | Protocolo | Porta | Origem Recomendada |
| :--- | :---: | :---: | :--- |
| **Administração Remota (SSH)** | `TCP` | `22` | IP do Administrador / `VLAN 10` (`10.12.10.0/24`) |
| **PsyTalk — Acesso Web (HTTP)** | `TCP` | `80` | `0.0.0.0/0` (EC2) ou `VLAN 30 / 40` (Local) |
| **PsyTalk — Acesso Web Seguro (HTTPS)** | `TCP` | `443` | `0.0.0.0/0` (EC2) ou `VLAN 30 / 40` (Local) |

---

## 🚀 Como Implantar e Rodar o Projeto (Passo a Passo Detalhado)

### Passo 1 — Conectar ao Servidor via SSH
Para instância **AWS EC2**:
```bash
chmod 400 sua-chave.pem
ssh -i "sua-chave.pem" ubuntu@<IP-PUBLICO-DA-EC2>
```
*(Em servidor local na VLAN 20, conecte via `ssh usuario@10.12.20.10`)*.

### Passo 2 — Clonar o Repositório e Acessar a Pasta `/iac`
```bash
git clone <URL-DO-REPOSITORIO-GITHUB>
cd <NOME-DO-REPOSITORIO>/iac
```

### Passo 3 — Configurar as Variáveis de Ambiente (`.env`)
Copie o modelo de variáveis e ajuste a URL base (coloque o IP público da sua EC2 ou `10.12.20.10` no ambiente local) e as senhas do banco de dados:
```bash
cp .env.example .env
nano .env
```

### Passo 4 — Executar o Provisionamento Automatizado (`deploy.sh`)
Conceda permissão de execução ao script e rode o provisionamento. Ele instalará o Docker Engine, configurará o firewall UFW (`22/tcp`, `80/tcp`, `443/tcp`), criará os volumes persistentes e subirá os containers da aplicação e do banco de dados:
```bash
chmod +x deploy.sh
./deploy.sh
```

### Passo 5 — Verificar Status e Logs dos Containers
Confirme se os containers `psytalk-app` e `psytalk-db` estão ativos (`Up`):
```bash
sudo docker compose ps
sudo docker compose logs --tail=30
```

### Passo 6 — Concluir a Instalação Web e Usar no Navegador
1. Abra o navegador (Chrome, Firefox ou Edge) e acesse **`http://<IP-PUBLICO-EC2>`** (ou **`http://10.12.20.10`** na rede local).
2. Na tela inicial do assistente de configuração, selecione o idioma **Português (Brasil)**, preencha os dados do administrador (nome, e-mail, usuário e senha) e os dados do **GEPPESI / Lab CT-12**, e clique em **Instalar**.
3. Após concluir, você já pode:
   - Acessar a **Página Pública de Agendamento** (`http://<IP-DO-SERVIDOR>`) para marcar horários como aluno, paciente ou pesquisador.
   - Acessar o **Painel Administrativo** (`http://<IP-DO-SERVIDOR>/index.php/backend`) para cadastrar especialistas, serviços (ex.: *Triagem Psicológica*, *Orientação de Pesquisa*, *Reserva de Bancada CT-12*) e gerenciar a agenda.
