# Manual operacional da equipe — Lab Técnico ETEC

> Versão inicial de trabalho. Este documento define o processo recomendado para desenvolver os projetos da equipe. Configurações de serviços, permissões e infraestrutura só são consideradas ativas depois de verificadas nos respectivos painéis.

## 1. Objetivo e princípios

Este manual padroniza como a equipe planeja, desenvolve, revisa, testa e publica software usando VS Code, GitHub, Canva, Vercel e Oracle Cloud.

Princípios:
- O GitHub é a fonte oficial do código, das tarefas, das decisões técnicas e do histórico.
- Cada integrante desenvolve em sua própria cópia local e em branches de trabalho.
- Nenhuma alteração deve ser feita diretamente em `main`.
- Uma tarefa deve ter objetivo, responsável e critério de aceite.
- Código, design, documentação e infraestrutura devem ser revisados antes de uma publicação.
- Segredos, credenciais e dados pessoais não devem ser commitados.
- NSA 2.0 e Portal CPS são produtos separados: não compartilhar diretamente banco de dados, autenticação ou permissões.
- O Portal CPS é um protótipo acadêmico independente; não representa aprovação, parceria ou integração oficial com o CPS.

## 2. Papel de cada ferramenta

| Ferramenta | Uso oficial no fluxo |
|---|---|
| VS Code | Edição, execução local, depuração, testes, Git e revisão de alterações |
| GitHub | Repositórios, Issues, Projects, branches, Pull Requests, Actions e documentação |
| Canva | Identidade visual, protótipos, apresentações e materiais de comunicação |
| Vercel | Hospedagem do frontend e previews de alterações, quando configurada |
| Oracle Cloud | Infraestrutura de backend, banco e serviços auxiliares, após decisão de arquitetura e orçamento |

O Canva não é fonte de código nem substitui o histórico técnico do GitHub. Arquivos finais necessários ao produto devem ser exportados em formatos adequados e versionados no repositório, respeitando licenças e direitos de uso.

## 3. Organização dos repositórios

A organização GitHub centraliza os projetos, mas cada produto mantém seu próprio repositório e ciclo de entrega.

- `lab-central`: catálogo, governança, documentação transversal, decisões e painel tecnológico.
- `Portal-CPS-Web`: aplicação do Portal CPS, frontend, backend, testes e documentação específica.
- NSA 2.0: manter separado; o protótipo existente em outro repositório não deve ser confundido automaticamente com a futura versão definitiva.

Documentos transversais ficam em `lab-central`. Regras específicas de execução e desenvolvimento devem também existir no repositório do produto, para que quem clonar o projeto encontre as instruções necessárias.

## 4. Responsabilidades

| Papel | Responsabilidades principais |
|---|---|
| Liderança geral / produto | Prioridades, escopo, integração entre áreas, planejamento, releases e decisões estratégicas |
| Liderança de design | Identidade, UX/UI, protótipos, consistência visual e especificações para frontend |
| Liderança de backend | API, regras de negócio, arquitetura de serviços, contratos e integração com persistência |
| Implementação multidisciplinar | Desenvolvimento de tarefas acordadas, testes e documentação da própria alteração |
| Pesquisa e documentação | Pesquisa, documentação, validação, organização de conteúdo e apoio de UX/comunicação |

A distribuição nominal atual é: Luca na liderança geral e arquitetura do produto; Arthur na liderança de design; Higor na liderança de backend; Bianca na implementação multidisciplinar; Fred em pesquisa, documentação, UX e apoio técnico. As pessoas podem colaborar fora da área principal, alinhando mudanças com a liderança técnica da área afetada.

A equipe pode discutir e votar propostas. A liderança geral consolida prioridades e decide conflitos de escopo, integração e release. Aprovações institucionais, jurídicas, de orientação acadêmica ou de titulares de dados dependem das pessoas e instituições competentes.

## 5. Fluxo de uma tarefa

1. Registrar uma Issue no repositório correto.
2. Descrever problema, objetivo, escopo, critérios de aceite, dependências e responsável.
3. Se houver interface, validar fluxo e protótipo no Canva antes de implementar mudanças maiores.
4. Criar uma branch a partir da branch de integração atualizada.
5. Implementar no VS Code, mantendo a alteração pequena e focada.
6. Executar os testes e verificações locais aplicáveis.
7. Abrir Pull Request vinculado à Issue.
8. Solicitar revisão da liderança técnica da área e de outra pessoa quando o risco justificar.
9. Corrigir comentários e aguardar verificações automatizadas.
10. Integrar somente quando critérios de aceite, revisão e CI estiverem satisfeitos.
11. Validar em preview/homologação antes de promover para produção.
12. Atualizar documentação e fechar a Issue após a entrega.

## 6. Branches e Pull Requests

Padrão recomendado:

| Branch | Finalidade |
|---|---|
| `main` | Versão estável de produção |
| `desenvolvimento` | Integração das alterações aprovadas |
| `feat/descricao-curta` | Funcionalidade |
| `fix/descricao-curta` | Correção |
| `docs/descricao-curta` | Documentação |
| `test/descricao-curta` | Testes |

Exemplos: `feat/filtro-cursos`, `fix/login-editorial`, `docs/manual-operacional`.

Regras:
- Não desenvolver diretamente em `main` nem enviar commits diretos para ela.
- Atualizar a branch de trabalho com a branch de destino antes de concluir o PR.
- Usar PRs com descrição do problema, solução, testes executados, riscos e evidências visuais quando aplicável.
- Preferir PRs pequenos, com uma finalidade clara.
- Não aprovar o próprio PR como única revisão.
- Não mesclar PR com conflitos, CI falhando ou critérios de aceite pendentes.
- Proteger `main` nas configurações do GitHub; scripts e documentação de proteção não significam que a proteção já esteja ativa.

A sequência de branches e PRs já existentes deve ser conferida antes de qualquer merge. Não alterar a base de PRs em andamento sem avaliar dependências e histórico.

## 7. Padrão de Issue

Toda Issue de implementação deve conter:

- **Contexto:** o que motivou a tarefa.
- **Objetivo:** resultado esperado.
- **Escopo:** o que será e o que não será alterado.
- **Critérios de aceite:** condições verificáveis para concluir.
- **Responsável:** pessoa que conduzirá a tarefa.
- **Dependências e riscos:** bloqueios, integrações e possíveis impactos.
- **Evidências:** prints, logs, testes ou links quando aplicável.

## 8. Padrão de Pull Request

Modelo sugerido:

```md
## Objetivo
Qual problema esta alteração resolve?

## Alterações
- ...

## Como testar
1. ...
2. ...

## Verificações
- [ ] Lint
- [ ] Testes automatizados
- [ ] Build
- [ ] Migrações (quando aplicável)
- [ ] Teste manual / acessibilidade (quando aplicável)

## Riscos e observações
...

Closes #NUMERO
```

## 9. Qualidade e CI

A automação deve verificar, conforme a stack do repositório:
- Frontend: instalação, ESLint e build.
- Backend: dependências, migrações e testes automatizados.
- Segurança: análise de dependências e verificações adicionais conforme maturidade.
- Documentação: comandos e instruções atualizados.

CI verde demonstra que as verificações automatizadas configuradas passaram; não substitui testes manuais, revisão de segurança, acessibilidade ou homologação.

## 10. Ambiente local e configuração

Cada repositório deve explicar no README:
- versões suportadas de runtime e ferramentas;
- instalação de dependências;
- variáveis de ambiente necessárias;
- como iniciar frontend e backend;
- como preparar banco e executar migrações;
- como rodar lint, testes e build;
- como solucionar problemas comuns.

Manter arquivos de exemplo como `.env.example` sem valores secretos. Arquivos `.env`, chaves privadas, tokens, senhas e dumps com dados pessoais devem ficar fora do Git e protegidos no ambiente de execução.

## 11. Canva e design

Organizar o espaço de design por projeto e finalidade:
- 00 — Identidade e marca
- 01 — Design system e componentes
- 02 — Protótipos e fluxos
- 03 — Apresentações e documentação visual
- 04 — Comunicação e eventos
- 99 — Arquivo e versões antigas

Cada protótipo relevante deve ter nome, data/versão, responsável e link associado à Issue ou documentação. Mudanças de interface devem ser comparadas com o protótipo aprovado, sem bloquear melhorias justificadas por acessibilidade ou usabilidade.

Não usar logotipos, marcas, fotografias ou materiais institucionais sem verificar autorização e condições de uso.

## 12. Vercel, Oracle Cloud e ambientes

Arquitetura-alvo do Portal CPS:
- Vercel: frontend web e previews.
- Oracle Cloud: backend FastAPI e serviços de infraestrutura, conforme dimensionamento.
- PostgreSQL: persistência acessada somente pelo backend.
- Comunicação frontend/API por HTTPS.
- Segredos armazenados nas variáveis de ambiente dos serviços, nunca no repositório.

Ambientes:
- **Local:** desenvolvimento individual, com dados fictícios.
- **Preview:** revisão de PR e integração visual.
- **Homologação:** teste integrado em ambiente separado.
- **Produção:** versão aprovada e monitorada.

Antes de escolher serviços pagos, registrar custo estimado, limites gratuitos, região, disponibilidade, estratégia de backup, recuperação, monitoramento e responsável operacional. Não presumir que Vercel ou Oracle já estejam configurados ou que uma implantação esteja concluída.

## 13. Banco de dados, privacidade e segurança

- Separar bancos e credenciais entre desenvolvimento, homologação e produção.
- Nunca conectar o frontend diretamente ao banco.
- Usar migrações versionadas e revisadas.
- Fazer backups e testar restauração antes de depender deles.
- Coletar apenas dados necessários e com base legal/consentimento apropriado.
- Não publicar dados reais de estudantes, professores ou funcionários em protótipos.
- Garantir autorização para conteúdo, imagens, portfólios e memorial.
- Aplicar permissões mínimas, autenticação segura, logs sem segredos e revisão de vulnerabilidades.
- Definir procedimento para incidente, vazamento, indisponibilidade e recuperação.

O Portal CPS deve continuar identificado como protótipo acadêmico independente até que exista autorização formal para qualquer uso institucional. Dados demonstrativos devem ser fictícios.

## 14. Reuniões e comunicação

Ritmo recomendado:
- Planejamento semanal: escolher prioridades e responsáveis.
- Check-in curto: cada pessoa informa o que concluiu, o que fará e seus bloqueios.
- Revisão de demonstração: apresentar funcionalidades executáveis, não apenas intenção.
- Retrospectiva: registrar o que funcionou, problemas e melhorias do processo.

Decisões técnicas importantes devem ser registradas em Issue, Pull Request ou documento de decisão no GitHub. Mensagens de WhatsApp podem coordenar o trabalho, mas não devem ser o único registro de decisões.

## 15. Definição de concluído (Definition of Done)

Uma tarefa só é considerada concluída quando:
- critérios de aceite atendidos;
- código e documentação atualizados;
- lint, testes e build aplicáveis aprovados;
- revisão realizada;
- acessibilidade e segurança consideradas conforme o impacto;
- PR integrado à branch correta;
- preview/homologação validado quando houver mudança funcional;
- responsável e evidências registrados na Issue.

## 16. Checklist inicial de implantação do processo

- [ ] Confirmar membros, contas GitHub e permissões por repositório.
- [ ] Publicar este manual e referenciá-lo no README central.
- [ ] Criar ou revisar templates de Issue e Pull Request.
- [ ] Padronizar instruções de VS Code e arquivos de configuração por projeto.
- [ ] Conferir branches e PRs existentes antes de mesclar.
- [ ] Configurar regras de proteção de `main` e exigir CI quando os checks estiverem disponíveis.
- [ ] Conectar Vercel ao repositório e validar previews.
- [ ] Definir e documentar infraestrutura Oracle, custos, segredos e backups.
- [ ] Fazer um exercício completo: Issue → branch → PR → CI → revisão → preview → integração.

---

**Estado deste documento:** manual inicial proposto. Ele registra o processo-alvo; não certifica que permissões, proteção de branches, integrações Vercel, infraestrutura Oracle ou rotinas de backup já estejam configuradas.
