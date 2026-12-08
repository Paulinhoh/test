# 📘 Manual Executivo: PsyTalk

> **Empresa Fornecedora:** Equipe de Engenharia de Redes — Lab CT-12 (DCOMP/UFS)  
> **Categoria do Serviço:** Produtividade e Gestão Web  
> **Modelo de Implantação:** Instalação Local (na infraestrutura do cliente) realizada pela nossa equipe

---

## 1. O que é e para que serve?

O **PsyTalk** é uma plataforma web instalada diretamente na rede da sua instituição para ajudar gestores, pesquisadores e coordenadores a **organizar o agendamento de atendimentos, orientações acadêmicas e reservas de salas** pelo navegador, eliminando conflitos de horários e planilhas manuais com total privacidade dos dados.

**Principais benefícios para a instituição:**
* **Autonomia e Privacidade (Conformidade LGPD):** Todos os cadastros de participantes, agendas de atendimentos psicológicos e registros de pesquisa ficam armazenados exclusivamente dentro do servidor local da instituição, sem depender de nuvens externas de terceiros.
* **Acesso 100% pelo Navegador (Zero Instalação):** Alunos, pesquisadores e membros da comunidade agendam horários pelo computador ou celular sem precisar baixar ou instalar nenhum programa adicional.
* **Gestão Centralizada de Especialistas e Recursos:** Permite definir horários disponíveis por pesquisador, professor ou bancada de laboratório, bloqueando períodos de recesso e evitando sobreposição de marcações.

---

## 2. Como funciona a contratação e implantação local

Diferente de plataformas que cobram mensalidades recorrentes por usuário em nuvem, o **PsyTalk** é implantado **dentro da sua infraestrutura física**, garantindo velocidade instantânea na rede interna e custo zero de licenciamento de software:

1. **Aquisição dos Equipamentos:** A instituição providencia o servidor local e os ativos de rede listados na tabela abaixo.
2. **Instalação Chave na Mão:** Nossa equipe técnica realiza toda a passagem de cabeamento estruturado, segmentação segura da rede, instalação do sistema **PsyTalk** e configuração inicial dos perfis de atendimento.
3. **Acesso Interno Simplificado:** Após a entrega, gestores e usuários acessam o portal diretamente pelo navegador de qualquer estação ou dispositivo Wi-Fi conectado à rede da unidade.

---

## 3. Lista de Compras: Equipamentos Necessários (Infraestrutura Local)

Para que nossa equipe instale a infraestrutura completa (Sala 201 — Prédio CT-12) e o sistema opere com alta disponibilidade e segurança, será necessária a seguinte estrutura física local:

| Equipamento | Especificação Mínima (Para Cotação) | Obrigatório? | Para que serve na solução? |
| :--- | :--- | :---: | :--- |
| **Servidor Local Dedicado** | Processador Quad-Core (ou superior), 8 GB RAM, 240 GB SSD, interface Gigabit | Sim | **Equipamento principal** onde o sistema PsyTalk e o banco de dados ficam hospedados localmente. |
| **Gateway / Roteador VPN (`ER7206`)** | Roteador corporativo Gigabit com suporte a VLANs e regras de firewall | Sim | Gerencia a entrada da rede, o roteamento interno e a proteção de acesso ao servidor. |
| **Switch Gerenciável PoE+ (`SG3452P`)** | Switch L2+ de 52 portas Gigabit (48 portas PoE+) | Sim | Conecta as 48 estações cabeadas do laboratório e alimenta o ponto de acesso Wi-Fi. |
| **Access Point Wi-Fi 6 (`EAP650`)** | Ponto de acesso Wi-Fi 6 AX3000 de teto | Sim | Garante cobertura sem fio estável em toda a sala para notebooks e celulares dos pesquisadores. |
| **Controladora de Rede (`OC200`)** | Controladora de hardware dedicada para gestão centralizada | Recomendado | Permite monitorar e administrar todos os ativos de rede em um único painel. |
| **Cabeamento Estruturado Cat6 e Nobreak** | Cabo UTP Cat6 (1.001 m) + Nobreak senoidal | Sim | Interliga as bancadas ao rack e protege o servidor contra quedas de energia. |

> **Resumo para o Setor de Compras:** Caso a instituição já possua os computadores clientes funcionais, o investimento concentra-se na aquisição dos ativos de conectividade (Gateway, Switch, Access Point, Controladora e cabeamento Cat6), do servidor dedicado e da contratação do pacote único de instalação e certificação.

---

## 4. Acesso à Versão de Demonstração na Nuvem (Test Drive)

Antes de finalizar a aquisição dos equipamentos ou agendar a implantação física local, a coordenação pode testar todas as funcionalidades do **PsyTalk** através do nosso ambiente de demonstração hospedado na nuvem:

* **Link de Acesso (Portal Público de Agendamento):** `http://<IP-PUBLICO-DA-EC2>`
* **Link do Painel Administrativo (Gestor):** `http://<IP-PUBLICO-DA-EC2>/index.php/backend`
* **Usuário Gestor:** `admin`
* **Senha:** `Admin@PsyTalk2026` *(definida na instalação inicial)*

### Roteiro de Avaliação Rápida (3 minutos):
1. **Agendamento como Usuário (Portal Público):** Acesse o link principal, escolha um serviço (ex.: *Acolhimento Psicológico* ou *Orientação de Pesquisa*), selecione um pesquisador, escolha uma data/horário livre no calendário e confirme a reserva.
2. **Visão Consolidada do Gestor:** Entre no **Painel Administrativo** e observe o novo agendamento exibido imediatamente na grade diária/semanal do profissional selecionado.
3. **Configuração de Serviços e Disponibilidade:** Navegue até os menus **Serviços** e **Usuários** para visualizar como é simples cadastrar novas modalidades de atendimento e ajustar os horários de trabalho da equipe.

---

## 5. Suporte, Governança e Implantação

* **Equipe Responsável:** Consultoria de Redes — DCOMP/UFS (Lab CT-12)
* **Prazo de Instalação Local:** 2 a 3 dias úteis após a entrega dos equipamentos na sala
* **Manutenção e Backup:** Inclui rotina automatizada de backup diário do banco de agendamentos, documentação completa de topologia/IPs e treinamento operacional da equipe administrativa.
