# NSA 2.0 — visão funcional

## Propósito

O NSA 2.0 é concebido como uma plataforma de gestão e experiência escolar para apoiar a vida acadêmica e as operações de Etecs e Fatecs. Deve reduzir fricção em tarefas comuns, centralizar informações autorizadas e apoiar o trabalho de alunos, responsáveis, professores, coordenação, secretaria, direção, equipes técnicas e administração institucional.

O NSA é o ambiente interno e autenticado. Não substitui o Portal CPS público.

## Princípios de experiência

- Página inicial orientada ao contexto do usuário: **Hoje**, com próximas atividades, pendências, avisos e ações rápidas.
- Uma identidade por pessoa, com múltiplos vínculos e contextos quando necessário.
- Troca de unidade, papel ou vínculo sem exigir novo login a cada vez, respeitando autorização.
- Tarefas comuns em aproximadamente duas ou três ações quando viável.
- Interface mobile-first, responsiva e acessível.
- Evitar menus redundantes, telas duplicadas e notificações sem ação clara.
- Mostrar apenas informações pertinentes ao papel e ao vínculo ativo.

## Públicos e capacidades

### Aluno
Notas, frequência, horários, disciplinas, materiais, documentos, solicitações, mensagens institucionais, calendário, carteira digital, projetos, TCC, portfólio e oportunidades.

### Responsável
Acompanhamento de dependentes, avisos, autorizações, reuniões e solicitações permitidas.

### Professor
Visão do dia, turmas, planejamento, plano de curso/ensino, PTD, plano de aula, diário, chamada, notas, materiais e comunicação institucional.

### Coordenação
Cursos, turmas, planejamento, aprovações, projetos, indicadores e acompanhamento pedagógico.

### Secretaria
Matrículas, rematrículas, transferências, documentos, históricos, atestados e solicitações.

### Direção e administração
Gestão da unidade, setores, recursos, comunicação, relatórios, auditoria e políticas institucionais.

### Técnico e laboratório
Inventário, patrimônio, reservas, empréstimos, manutenção, softwares, equipamentos e consumíveis.

### Administração central
Visão da rede, unidades, políticas e indicadores agregados, com segregação e permissões adequadas.

## Módulos e capacidades propostas

1. Identidade, vínculos, perfis e permissões.
2. Painel Hoje e notificações.
3. Vida acadêmica: notas, frequência, disciplinas e horários.
4. Planejamento docente: plano de curso → plano de ensino → PTD → plano de aula → diário.
5. Documentos e solicitações com fluxo de análise.
6. Comunicação institucional e confirmações de leitura.
7. Calendário, eventos internos e atividades.
8. Projetos, TCCs, portfólios e competências.
9. Carteirinha digital e validação de acesso, se autorizada.
10. Oportunidades e programas.
11. Laboratórios, patrimônio e manutenção.
12. Relatórios e indicadores institucionais.
13. Integrações externas autorizadas, por exemplo Microsoft 365/Teams.

## Fluxos que merecem atenção

- Atestados: envio pelo estudante/responsável, análise restrita pela secretaria e exposição ao professor apenas do status de justificativa quando permitido; evitar divulgar diagnóstico ou documento médico.
- Planejamento docente: reutilização de informações e modelos oficiais, versões e aprovação; IA, se adotada, apenas como apoio e com revisão humana.
- Carteirinha: QR dinâmico como possibilidade inicial; Wallet, NFC e catracas dependem de viabilidade, integração, homologação e política institucional. Entrada na unidade não equivale automaticamente à presença em aula.
- Comunicação: canais institucionais rastreáveis, proteção de menores e regras de horário; evitar comunicação privada irrestrita entre adultos e estudantes menores.
- Alertas de risco acadêmico: apoio à identificação e intervenção humana; nunca decisão automática de reprovação, punição ou exclusão.

## Arquitetura funcional

Começar como monólito modular, com API central e fronteiras de domínio claras. Evitar microsserviços prematuros. O desktop deve compartilhar a interface web e acessar a mesma API; não manter banco acadêmico local independente. Mobile começa como PWA, salvo necessidade comprovada de aplicativo nativo.

## Situação do protótipo conhecido

O repositório de referência informado é https://github.com/Lvc4br/NSA-teste. A análise anterior identificou React/Vite com JavaScript/JSX, dados simulados, sessão demonstrativa em sessionStorage e ausência de backend, banco, autenticação e autorização reais. Portanto, trata-se de protótipo demonstrativo, não de sistema pronto para dados escolares reais.

Antes de evoluir, realizar auditoria de telas, acessibilidade, rotas, componentes, testes e dependências. Preservar o que for útil, corrigir inconsistências e documentar as decisões. Não inserir dados reais de estudantes durante a fase de prototipação.

## Critérios de sucesso

- Tarefas comuns concluídas com menos etapas e menos erros.
- Redução de retrabalho administrativo.
- Satisfação e acessibilidade validadas com usuários reais.
- Permissões testadas por papel, vínculo e unidade.
- Trilha de auditoria para operações sensíveis.
- Disponibilidade, backups e recuperação testados antes de produção.
- Integrações homologadas e com consentimento/permissões mínimas.
