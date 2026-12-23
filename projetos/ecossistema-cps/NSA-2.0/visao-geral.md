# NSA 2.0 — visão funcional

## Propósito e escopo

O NSA 2.0 é uma proposta de evolução do **NSA existente no contexto das Etecs**. O objetivo é melhorar a experiência e apoiar os processos acadêmicos, pedagógicos e administrativos da comunidade escolar, reduzindo retrabalho, fragmentação e dificuldade de acompanhamento.

A descoberta deve começar pelo NSA atual: suas funcionalidades reais, fluxos, limitações, perfis, regras e responsabilidades. Não presumir que o NSA 2.0 será adotado por todas as unidades, Fatecs ou pelo Centro Paula Souza como um todo. Qualquer ampliação de escopo depende de validação própria.

O NSA 2.0 não é o site da Etec de Itaquera, não é o Portal CPS e não substitui a SED, os sistemas oficiais, professores, secretaria, coordenação ou gestão. Sistemas citados em comparações são referências de estudo, não alvos de substituição.

## Princípios

- Auxiliar pessoas e processos; não substituir decisões institucionais humanas.
- Não exigir que usuários repitam informações já disponíveis e autorizadas.
- Não perder dados ao mudar de tela, etapa ou responsável.
- Preservar autoria, histórico, versões e rastreabilidade.
- Reduzir passos e retrabalho sem fundir registros que possuem finalidades distintas.
- Adaptar permissões e fluxos à realidade validada de cada unidade.
- Privacidade, segurança, acessibilidade e continuidade desde a concepção.
- Não presumir integração, API, banco, credenciais ou autorização do CPS.

## Públicos e responsabilidades a investigar

- Estudantes.
- Responsáveis autorizados.
- Professores.
- Secretaria.
- Coordenação pedagógica e orientação educacional.
- Direção e gestão.
- Equipes técnicas, laboratório e manutenção.
- Administração técnica da plataforma.

Egressos, mentores e convidados poderão ser considerados em áreas externas e restritas, se houver necessidade demonstrada e governança adequada.

## Domínios funcionais candidatos

1. Identidade, autenticação, vínculos, perfis e permissões.
2. Painel pessoal e agenda acadêmica.
3. Cursos, turmas, componentes, horários e calendário.
4. Notas, menções, frequência e acompanhamento.
5. Planejamento docente, PTD, diário, conteúdos e materiais.
6. Documentos, atestados e solicitações com acesso restrito.
7. Comunicação institucional e notificações.
8. Processos de secretaria e atendimento.
9. Projetos, TCCs, equipes e orientações.
10. Portfólio e passaporte de competências, com publicação voluntária.
11. Laboratórios, equipamentos, patrimônio e manutenção.
12. Relatórios, auditoria e administração.

A lista é um mapa de investigação, não uma declaração de funcionalidades existentes ou aprovadas.

## Área docente

Investigar uma experiência organizada em quatro contextos:

- **Meu dia:** agenda, aulas, turmas e pendências.
- **Ensino:** diário, frequência, conteúdos, materiais e atividades.
- **Planejamento:** PTD, avaliações, recuperação e acompanhamento.
- **Gestão pedagógica:** comunicação, ocorrências, relatórios e encaminhamentos.

Atribuições devem respeitar responsabilidades reais: professor não deve receber tarefas administrativas ou técnicas que pertençam à secretaria, coordenação, direção ou manutenção.

## Fluxos críticos

- Atestados e documentos: acesso restrito; professores recebem apenas informação necessária e permitida, sem exposição de diagnóstico.
- Planejamento docente: estudar relação entre PTD, planos, aulas previstas e ministradas, materiais e avaliações; não presumir campos ou procedimentos oficiais sem validação.
- Solicitações: protocolo, responsável, status, histórico, prazos e encaminhamento.
- Identidade digital: estudar passkeys/WebAuthn, recuperação segura, múltiplos dispositivos e revogação.
- NFC/Wallet/catracas: hipótese exploratória dependente de hardware, fornecedor, autorização e homologação.
- Inteligência acadêmica: apoio preventivo e encaminhamento humano, sem decisões automáticas de nota, reprovação, punição ou exclusão.
- Offline: preservar rascunhos e sincronizar com segurança; nunca indicar como concluída uma operação oficial não confirmada.

## Relação com o Site Etec Itaquera

O site da Etec de Itaquera é um projeto separado, público e específico da unidade. O NSA é ambiente de apoio à vida acadêmica e aos processos internos. Não compartilhar diretamente bancos, sessões ou permissões. Qualquer integração futura exige autorização e contrato explícito.

## Situação do protótipo de referência

A cópia de referência encontra-se em pasta prototipo/NSA-teste neste repositório. A análise anterior identificou uma SPA React/Vite em JavaScript com dados simulados e sessão demonstrativa, sem backend, banco acadêmico, autenticação ou autorização reais. É referência para inspeção, não base pronta para produção.

## Critérios de sucesso a validar

- Menor tempo e menos etapas em tarefas reais.
- Menos repetição evitável e menor retrabalho.
- Registros íntegros, rastreáveis e recuperáveis.
- Permissões testadas por papel e vínculo.
- Acessibilidade e usabilidade verificadas com usuários.
- Operação, backup, restauração e atualização testados antes de qualquer produção.
