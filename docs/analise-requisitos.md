# 1. Análise de Requisitos — PsyTalk (Lab CT-12 / GEPPESI)

## 1.1 Definição Inicial do Escopo e Principais Objetivos
- **Escopo:** Implantação da plataforma web **PsyTalk** (baseada em Software Livre — Easy!Appointments, GPL-3.0) para gestão centralizada de agendamentos de atendimentos psicológicos, orientações acadêmicas, reuniões de pesquisa e reserva de estações no **Laboratório CT-12 (Sala 201, Prédio CT-12 — DCOMP/UFS)**, atendendo ao **Grupo de Estudos e Pesquisas em Psicologia, Educação, Saúde e Inclusão (GEPPESI)** e às **47 estações de alunos + 1 estação de professor**, com provisionamento reproduzível em **AWS EC2**.
- **Objetivos Principais:**
  - Disponibilizar um portal web responsivo acessível diretamente pelo navegador (sem necessidade de instalar software nas estações clientes).
  - Garantir sigilo, integridade e conformidade com a LGPD ao hospedar os dados de atendimentos e pesquisas na infraestrutura própria da instituição.
  - Segmentar e isolar o tráfego de gerência, servidor web/banco de dados, estações cabeadas do laboratório e rede sem fio de pesquisa por meio de VLANs e regras de controle de acesso (ACLs).

## 1.2 Estudo de Viabilidade
- **Viabilidade Técnica:** Alta. A aplicação **PsyTalk** opera sobre pilha padrão Web (Apache/PHP + MariaDB) em contêineres Docker, exigindo menos de 250 MB de RAM para dezenas de acessos simultâneos e rodando com folga tanto em instâncias AWS EC2 (`t2.micro`/`t3.micro`) quanto em servidor local. A Sala 201 (72,63 m², forro mineral e eletrocalhas) suporta a instalação do cabeamento Cat6 sem obras civis estruturais.
- **Viabilidade Operacional:** Alta. Usuários finais utilizam apenas o navegador web, enquanto a equipe de TI gerencia a infraestrutura física via controladora Omada (`OC200`) e a aplicação via Docker Compose.
- **Viabilidade Econômica:** Viável, com custo concentrado apenas na aquisição de hardware de rede e instalação física (CAPEX), sem despesas recorrentes de licenciamento de software (OPEX zero em licenças).

## 1.3 Necessidades de Comunicação de Dados
- **Tráfego de Aplicação (Web Transacional):** Requisições **HTTP/HTTPS (`TCP 80` e `TCP 443`)** entre os navegadores dos clientes (`VLAN 30` e `VLAN 40`) e o servidor web (`VLAN 20` — `10.12.20.10`), além de comunicação interna isolada entre o container da aplicação e o banco de dados MariaDB (`TCP 3306` apenas na rede interna Docker).
- **Disponibilidade e Integridade:** Necessidade de persistência em volume local para o banco de dados de agendamentos e proteção contra quedas de energia via Nobreak no rack da sala.
- **Isolamento de Segurança:** Bloqueio de acesso direto dos usuários ao banco de dados, à interface SSH do servidor e à rede de gerência dos equipamentos (`VLAN 10`).
