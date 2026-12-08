# 🗓️ PsyTalk — Plataforma Web de Agendamento e Gestão de Atendimentos (Lab CT-12 / GEPPESI)

Projeto de Engenharia de Redes baseado nas metodologias **Top-Down Network Design (Oppenheimer)** e **Governança/Segurança (Stallings)** para implantação do sistema web **PsyTalk** (baseado em **Easy!Appointments**, Software Livre sob licença GPL-3.0), destinado ao agendamento de atendimentos psicológicos, orientações acadêmicas e reservas de salas/estações para o **Grupo de Estudos e Pesquisas em Psicologia, Educação, Saúde e Inclusão (GEPPESI)** e para a **Sala 201 do Prédio CT-12 (DCOMP/UFS)**, com provisionamento automatizado em **AWS EC2** e rede local.

---

## 🏗️ Arquitetura Macro da Solução

- **Categoria de Serviço de Rede:** Produtividade e Gestão Web
- **Gateway / Firewall de Borda:** TP-Link Omada `ER7206` (`10.12.X.1`)
- **Switch Core/Acesso L2+ PoE+:** TP-Link Omada `SG3452P` (52 portas Gigabit, 48 PoE+, segmentação em VLANs 10, 20, 30 e 40)
- **Controladora de Rede Centralizada:** TP-Link Omada `OC200`
- **Access Point Wi-Fi 6 (Teto):** TP-Link Omada `EAP650` (VLAN 40 — Pesquisa GEPPESI)
- **Aplicação Web PsyTalk:** Stack conteinerizada (`alextselegidis/easyappointments` + banco relacional `mariadb:10.11`) operando via **HTTP/HTTPS (`80/TCP`, `443/TCP`)**, acessível pelo navegador sem necessidade de instalação de software cliente nas estações.
- **Landing Page Institucional:** Container `nginx:alpine` operando na porta **`8080/TCP`** com instruções de acesso rápido para os usuários.
  - **Endereçamento Local (VLAN 20):** `http://10.12.20.10` (Sistema) e `http://10.12.20.10:8080` (Landing Page)
  - **Ambiente de Demonstração / Nuvem:** Instância **AWS EC2** (`http://<IP-PUBLICO-EC2>` e `http://<IP-PUBLICO-EC2>:8080`)

---

## 📁 Estrutura do Repositório

```text
lab-redes-psytalk-ct12/
├── README.md                          # Visão geral, arquitetura e guia completo de implantação na EC2 e Local
├── manual-modelo-wiki.md              # Manual Executivo comercial para gestores e setor de compras
├── docs/
│   ├── analise-requisitos.md          # Escopo, viabilidade técnica/econômica e requisitos de tráfego Web
│   ├── projeto-logico.md              # Plano de endereçamento IPv4, VLANs, matriz de ACLs (HTTP/HTTPS) e pilha
│   ├── projeto-fisico.md              # Layout do rack 24U, planta baixa e certificação Cat6 (TIA-568/606)
│   ├── bom-orcamento.md               # Bill of Materials (BOM) com valores de atas PNCP/Gov.br + mão de obra
│   └── manual-usuario-gestor.md       # Guia técnico operacional e roteiro de treinamento
├── iac/
│   ├── docker-compose.yml             # Orquestração do PsyTalk (App + MariaDB) e da Landing Page (Nginx)
│   ├── .env.example                   # Variáveis de ambiente (banco de dados, URL base e portas)
│   ├── deploy.sh                      # Script automatizado de instalação do Docker, firewall UFW e deploy
│   └── README.md                      # Guia específico de provisionamento e pós-deploy da pasta /iac
└── landing-page/
    └── index.html                     # Portal web de acesso rápido e guia de agendamento para usuários
```

---

## 📋 Pré-requisitos e Configuração da AWS EC2

### 1. Especificação Recomendada da Instância EC2
- **Sistema Operacional (AMI):** Ubuntu Server `22.04 LTS` ou `24.04 LTS` (64-bit).
- **Tipo de Instância:** `t2.micro` ou `t3.micro` (1 vCPU, 1 GB RAM — suficiente para todos os containers).
- **Armazenamento:** 10 GB a 20 GB EBS (gp3).

### 2. Regras de Entrada no Security Group (AWS EC2) e Gateway Local
Antes de iniciar o acesso, abra o console da **AWS EC2 > Security Groups > Inbound rules** (ou o firewall do Gateway `ER7206`) e libere as seguintes portas:

| Serviço / Finalidade | Tipo / Protocolo | Porta | Origem Recomendada |
| :--- | :---: | :---: | :--- |
| **Administração Remota (SSH)** | `SSH` (`TCP`) | `22` | Meu IP / `VLAN 10` (`10.12.10.0/24`) |
| **PsyTalk — Sistema de Agendamentos (HTTP)** | `HTTP` (`TCP`) | `80` | `0.0.0.0/0` (EC2) ou `VLAN 30 / 40` (Local) |
| **PsyTalk — Acesso Web Seguro (HTTPS)** | `HTTPS` (`TCP`) | `443` | `0.0.0.0/0` (EC2) ou `VLAN 30 / 40` (Local) |
| **Landing Page Institucional** | `TCP Personalizado` | `8080` | `0.0.0.0/0` (EC2) ou `VLAN 30 / 40` (Local) |

---

## 🚀 Passo a Passo: Como Implantar e Rodar na AWS EC2 (ou Servidor Local)

### Passo 1 — Conectar à Instância EC2 via SSH
Ajuste a permissão da sua chave privada `.pem` e conecte-se usando o **Endereço IPv4 público** da instância:
```bash
chmod 400 sua-chave.pem
ssh -i "sua-chave.pem" ubuntu@<IP-PUBLICO-DA-EC2>
```
*(Em servidor local na VLAN 20, conecte via `ssh usuario@10.12.20.10`).*

### Passo 2 — Clonar o Repositório e Acessar a Pasta `/iac`
```bash
git clone <URL-DO-REPOSITORIO-GITHUB>
cd <NOME-DO-REPOSITORIO>/iac
```

### Passo 3 — Configurar a URL Pública e Credenciais (`.env`)
Crie o arquivo `.env` a partir do modelo e ajuste `BASE_URL` colocando o **IP público exato da sua instância EC2** (sem barra no final, para que os links, rotas e estilos carreguem corretamente no navegador):
```bash
cp .env.example .env
nano .env
```
Exemplo de preenchimento dentro do `.env`:
```env
BASE_URL=http://<IP-PUBLICO-DA-EC2>
APP_PORT=80
```
*(Salve com `Ctrl + O`, pressione `Enter` e saia com `Ctrl + X`).*

### Passo 4 — Executar o Provisionamento Automatizado (`deploy.sh`)
Conceda permissão de execução ao script e execute-o. Ele instalará o Docker Engine e o Docker Compose, criará os diretórios persistentes (`db-data` e `app-storage` com permissões `www-data` `33:33`), configurará o firewall UFW (`22/tcp`, `80/tcp`, `443/tcp`, `8080/tcp`) e subirá todos os containers:
```bash
chmod +x deploy.sh
./deploy.sh
```

*(Nota: Caso suba os containers manualmente sem o `deploy.sh`, garanta as permissões de escrita do Apache na pasta de armazenamento com `mkdir -p app-storage/{cache,logs,sessions,uploads} && sudo chown -R 33:33 app-storage`).*

### Passo 5 — Verificar Status dos Containers em Execução
Confirme se os três containers (`psytalk-app`, `psytalk-db` e `psytalk-landing`) estão ativos (`Up`):
```bash
sudo docker compose ps
```

### Passo 6 — Concluir a Instalação Web e Configurar os Atendimentos
1. **Concluir o assistente inicial:** Abra **`http://<IP-PUBLICO-EC2>`** no navegador, selecione o idioma **Português (Brasil)**, preencha os dados do administrador e da organização (**GEPPESI — Lab CT-12 / DCOMP-UFS**) e clique em **Instalar**.
2. **Cadastrar serviços e horários:** Acesse o painel administrativo em **`http://<IP-PUBLICO-EC2>/index.php/backend`** para cadastrar os serviços (ex.: *Triagem Psicológica*, *Orientação de Pesquisa*, *Reserva de Bancada CT-12*) e os pesquisadores/provedores.
3. **Acessar os portais:**
   - **Portal Público de Agendamento:** `http://<IP-PUBLICO-EC2>`
   - **Painel Administrativo (Gestor):** `http://<IP-PUBLICO-EC2>/index.php/backend`
   - **Landing Page Institucional:** `http://<IP-PUBLICO-EC2>:8080`