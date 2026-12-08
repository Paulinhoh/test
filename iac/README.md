# ⚙️ Infrastructure as Code (IaC) — Plataforma Web PsyTalk

Esta pasta (`/iac`) contém os artefatos de automação necessários para provisionar, configurar e executar o sistema web de agendamentos **PsyTalk** (Easy!Appointments + MariaDB) e sua **Landing Page** institucional, destinados ao **GEPPESI** e ao **Laboratório CT-12 (Sala 201 — DCOMP/UFS)**.

---

## 📁 Estrutura de Arquivos

| Arquivo | Descrição |
| :--- | :--- |
| `docker-compose.yml` | Orquestração dos containers `psytalk-app` (porta `80`), `psytalk-db` (MariaDB) e `psytalk-landing` (Nginx na porta `8080`), com rede isolada e volumes persistentes. |
| `.env.example` | Modelo de variáveis de ambiente (`BASE_URL`, porta HTTP e credenciais do banco MariaDB). |
| `deploy.sh` | Script Bash automatizado que instala o Docker, cria os diretórios de armazenamento com permissões `www-data` (`33:33`), libera as portas `22`, `80`, `443` e `8080` no UFW e sobe os serviços. |
| `README.md` | Guia de execução e checklist pós-deploy na AWS EC2 ou servidor Linux local. |

---

## 🚀 Execução Automatizada

```bash
cp .env.example .env
nano .env   # Ajuste BASE_URL com o IP público da EC2 (ex: [http://54.123.45.67](http://54.123.45.67)) ou IP local ([http://10.12.20.10](http://10.12.20.10))
chmod +x deploy.sh
./deploy.sh