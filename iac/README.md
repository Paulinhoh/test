# ⚙️ Infrastructure as Code (IaC) — Plataforma Web PsyTalk

Esta pasta (`/iac`) contém os artefatos de automação necessários para provisionar, configurar e executar o sistema web de agendamentos **PsyTalk** (Easy!Appointments + MariaDB) destinado ao **GEPPESI** e ao **Laboratório CT-12 (Sala 201 — DCOMP/UFS)**.

---

## 📁 Estrutura de Arquivos

| Arquivo | Descrição |
| :--- | :--- |
| `docker-compose.yml` | Orquestração dos containers `psytalk-app` e `psytalk-db`, mapeamento da porta `80/TCP`, rede isolada e volumes persistentes. |
| `.env.example` | Modelo de variáveis de ambiente (`BASE_URL`, porta HTTP e credenciais do banco MariaDB). |
| `deploy.sh` | Script Bash automatizado que instala o Docker, libera as portas `22`, `80` e `443` no UFW e sobe os serviços. |
| `README.md` | Guia rápido de execução na AWS EC2 ou servidor Linux local. |

---

## 🚀 Execução Rápida

```bash
cp .env.example .env
nano .env   # Ajuste BASE_URL com o IP público da EC2 ou IP local
chmod +x deploy.sh
./deploy.sh
```
