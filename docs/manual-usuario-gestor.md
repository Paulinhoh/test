# 5. Guia Operacional para Administradores e Usuários — PsyTalk

## 5.1 Visão Geral da Operação
O **PsyTalk** funciona integralmente via navegador Web, dividindo-se em duas interfaces:
1. **Portal Público de Agendamento (`http://<IP-SERVIDOR>/`):** Destinado a alunos, participantes de pesquisa e membros da comunidade acadêmica que desejam agendar atendimentos psicológicos, orientações ou uso de recursos do laboratório.
2. **Painel Administrativo (`http://<IP-SERVIDOR>/index.php/backend`):** Destinado à coordenação, professores e pesquisadores do GEPPESI para gerenciar calendários, serviços, horários de disponibilidade e relatórios.

## 5.2 Requisitos Mínimos
- **Servidor (AWS EC2 ou Host Local Linux):** 1 vCPU, 1 GB de RAM, 10 GB de armazenamento SSD, Ubuntu Server `22.04/24.04 LTS` com Docker.
- **Dispositivos Clientes (Estações do Lab CT-12, Notebooks e Smartphones):** Qualquer dispositivo com navegador atualizado (Chrome, Firefox, Edge, Safari) conectado à rede interna (`VLAN 30` / `VLAN 40`) ou à internet (para acesso à instância AWS EC2).

## 5.3 Fluxo de Cadastro Inicial (Administrador)
1. Acesse `http://<IP-SERVIDOR>/index.php/backend` e faça login com as credenciais criadas na instalação.
2. **Cadastrar Serviços:** Vá em **Serviços > Adicionar** e crie categorias como:
   - *Acolhimento e Triagem Psicológica (45 min)*
   - *Orientação de Pesquisa GEPPESI (30 min)*
   - *Reserva de Bancada — Lab CT-12 (60 min)*
3. **Cadastrar Especialistas / Pesquisadores:** Vá em **Usuários > Provedores > Adicionar**, vincule os serviços que cada pesquisador atende e defina seu **Plano de Trabalho** (dias da semana, horários de início/fim e intervalos).
4. **Compartilhar o Link:** Disponibilize o endereço `http://<IP-SERVIDOR>/` na página inicial dos navegadores do laboratório ou por QR Code na porta da Sala 201.
