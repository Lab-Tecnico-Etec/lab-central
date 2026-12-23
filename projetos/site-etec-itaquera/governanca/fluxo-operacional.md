# Fluxo operacional e gestão de entregas — Site Etec Itaquera

**Projeto:** Site Etec Itaquera Web  
**Documento:** Governança operacional  
**Versão:** 1.2  
**Estado:** Proposta inicial para validação da equipe e do orientador; repositório de implementação criado.

## 1. Objetivo e alcance

Este documento transforma a governança da equipe em um processo repetível para planejar, executar, revisar e concluir entregas do Site Etec Itaquera. Aplica-se ao trabalho acadêmico no repositório [Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web) e à documentação central em `lab-central`.

O repositório de implementação existe e possui as branches `main`, `desenvolvimento` e branches de trabalho individuais para Arthur, Higor e Luca. O monorepo React + Vite + JavaScript + CSS / Python + FastAPI foi iniciado. A branch `feat/mvp-portal-publico-db` contém Home, Showcase, detalhe, unidades, eventos, oportunidades, áreas Conecta/Memorial, API de leitura, SQLAlchemy, Alembic, SQLite local/PostgreSQL configurável e CI. O PR #5 está aberto em rascunho e a última execução do CI passou. A equipe ainda precisa revisar, instalar e validar localmente. Regras de proteção de `main` e permissões individuais ainda não estão configuradas. Este documento não concede permissões no GitHub, não representa aprovação institucional e não autoriza uso de marcas, dados, sistemas ou trabalhos reais do Centro Paula Souza. Até que existam autorizações, demonstrações devem usar dados fictícios ou materiais expressamente autorizados.

O processo deve ser proporcional ao MVP: documentação suficiente para coordenar o trabalho, sem criar burocracia que atrase a implementação.

## 2. Princípios operacionais

1. **Uma fonte oficial:** decisões, requisitos, tarefas e evidências ficam registradas no repositório/Issues/Projects; mensagens de chat não substituem esses registros.
2. **Responsável explícito:** cada entrega tem uma pessoa responsável, mesmo quando várias colaboram.
3. **Autonomia com alinhamento:** chefias decidem a operação de suas áreas dentro do escopo aprovado; mudanças transversais são alinhadas com Luca.
4. **Pequenas entregas:** preferir PRs curtos, revisáveis e demonstráveis.
5. **Qualidade verificável:** concluir significa atender critérios de aceite e apresentar evidências, não apenas terminar de programar.
6. **Segurança e autorização antes da publicação:** nenhuma funcionalidade ou conteúdo justifica expor dados privados ou afirmar vínculo institucional não autorizado.
7. **Aprendizado compartilhado:** revisão e documentação devem permitir que outra pessoa compreenda e mantenha a entrega.

## 3. Papéis no fluxo

| Pessoa/papel | Responsabilidade operacional |
|---|---|
| Luca — coordenação geral | Prioriza o backlog, confirma escopo e marcos, resolve dependências entre áreas, ratifica mudanças transversais, coordena aceite integrado e releases. Lidera a frente de banco de dados se houver necessidade comprovada. |
| Arthur — chefe de Design | Organiza tarefas de UI/UX e identidade visual, mantém coerência visual, revisa entregas de interface e coordena a integração visual do frontend. |
| Higor — chefe de Backend/API | Organiza tarefas de backend e API, valida contratos e regras de negócio, revisa entregas backend e coordena dependências técnicas do backend com o banco. |
| Bianca — desenvolvimento multidisciplinar | Implementa tarefas frontend/backend e colabora em banco de dados conforme sua experiência demonstrada e alinhamento com as lideranças responsáveis. |
| Fred — pesquisa e documentação | Mantém requisitos, referências e documentação funcional; apoia pesquisa de UX, conteúdo e testes de usabilidade em conjunto com Arthur. |
| Revisor designado | Faz revisão independente do PR, verifica critérios de aceite e registra pendências. Não deve ser o autor da própria entrega. |

A pessoa que implementa uma tarefa é responsável por testá-la e preparar as evidências. A liderança da área é responsável por revisar a adequação técnica, sem dispensar revisão independente quando aplicável.

## 4. Ciclo de vida de uma entrega

```mermaid
flowchart TD
  A[Ideia ou necessidade] --> B[Issue registrada]
  B --> C[Triagem e priorização]
  C --> D{Pronta para execução?}
  D -- Não --> E[Esclarecer escopo e critérios]
  E --> C
  D -- Sim --> F[Implementação em branch]
  F --> G[Autoteste e evidências]
  G --> H[Pull Request]
  H --> I[CI: lint, testes e build]
  I --> J{CI e revisão aprovadas?}
  J -- Não --> K[Corrigir pendências]
  K --> H
  J -- Sim --> L[Merge na branch de integração]
  L --> M[Validação integrada]
  M --> N{Aceite da entrega?}
  N -- Não --> K
  N -- Sim --> O[Concluída e documentada]
  O --> P[Release/publicação quando autorizada]
```

### Etapas obrigatórias

1. Registrar a necessidade como Issue, com contexto e resultado esperado.
2. Fazer triagem: área, prioridade, responsável, dependências, risco e tamanho.
3. Confirmar que a Issue está pronta para execução.
4. Criar branch curta a partir de `desenvolvimento` (ou da branch indicada na Issue).
5. Implementar em commits pequenos e manter a Issue atualizada.
6. Executar verificações locais e anexar evidências.
7. Abrir PR vinculado à Issue e preencher o modelo de PR.
8. Passar CI e revisão independente; resolver comentários.
9. Integrar em `desenvolvimento` após aprovação.
10. Validar integração e critérios de aceite.
11. Promover alterações de `desenvolvimento` para `main` por PR de release, após validação.
12. Fechar a Issue somente quando a entrega estiver concluída ou explicitamente cancelada.
13. Promover para publicação por processo separado, após validação e autorização aplicável.

## 5. Definição de Pronto — entrada no desenvolvimento

Uma Issue só deve ser marcada como **Pronta** quando tiver:

- [ ] Problema ou oportunidade descrito em linguagem objetiva.
- [ ] Resultado esperado e fora de escopo identificados.
- [ ] Critérios de aceite observáveis e testáveis.
- [ ] Área e liderança responsável identificadas.
- [ ] Responsável pela execução definido ou processo de atribuição combinado.
- [ ] Dependências e riscos conhecidos registrados.
- [ ] Referências, protótipos ou exemplos anexados quando necessários.
- [ ] Requisitos de privacidade, autorização e direitos autorais considerados.
- [ ] Tamanho compatível com uma entrega revisável; se muito ampla, dividida em tarefas menores.

Se faltar informação essencial, a Issue permanece em triagem ou bloqueada; não se deve iniciar trabalho com critérios ambíguos.

## 6. Definição de Concluído — saída da entrega

Uma Issue pode ser concluída quando:

- [ ] Todos os critérios de aceite foram atendidos.
- [ ] Implementação está integrada pelo fluxo de PR aprovado.
- [ ] Lint, testes e build aplicáveis passaram; exceções estão justificadas.
- [ ] Revisão independente foi concluída e comentários relevantes resolvidos.
- [ ] Testes manuais necessários foram registrados com ambiente e resultado.
- [ ] Documentação, conteúdo, contratos ou migrations afetados foram atualizados.
- [ ] Acessibilidade, responsividade e estados de erro foram verificados quando houver interface.
- [ ] Não há segredos, dados pessoais não autorizados ou materiais sem licença/consentimento.
- [ ] A Issue e o PR apontam para as evidências e decisões relevantes.

**Concluída não significa publicada.** Uma entrega pode estar integrada e aceita no ambiente de desenvolvimento, mas aguardar uma release ou autorização de publicação.

## 7. Prioridades e planejamento

Usar quatro níveis simples:

| Prioridade | Significado | Regra |
|---|---|---|
| P0 — Bloqueadora | Impede o MVP, compromete segurança, privacidade ou integridade | Tratar imediatamente; interromper publicação se necessário |
| P1 — Essencial | Necessária para cumprir um critério do MVP | Planejar no ciclo atual |
| P2 — Importante | Melhora qualidade ou experiência, mas não bloqueia o MVP | Planejar após P0/P1 |
| P3 — Futuro | Ideia, expansão ou melhoria fora do MVP atual | Manter no backlog sem assumir compromisso de prazo |

A prioridade é proposta pela pessoa responsável pela Issue e ratificada por Luca quando afetar escopo, roadmap ou dependências entre áreas. A liderança da área estima esforço e riscos técnicos.

### Escopo de MVP que orienta a priorização

P0/P1 do MVP em implementação:
- Home pública responsiva.
- Showcase com busca/listagem e página de detalhe.
- Diretório demonstrativo de unidades.
- Listagens demonstrativas de eventos e oportunidades.
- Áreas Conecta e Memorial com regras de participação/curadoria; sem publicar dados pessoais reais.
- API pública de leitura, banco relacional próprio do Portal e migrations.
- Testes, acessibilidade, responsividade e build reproduzível.

Ainda fora da entrega funcional atual: painel editorial, autenticação, RBAC, submissão de conteúdo, moderação, ranking, integração com sistemas oficiais, diretório institucional real e dados reais. Esses itens exigem requisitos, segurança, autorização e Issues específicas.

## 8. Fluxo por área e revisão

| Tipo de entrega | Responsável principal | Revisão técnica/funcional |
|---|---|---|
| Identidade visual, protótipo e UI/UX | Arthur | Luca para alinhamento de escopo; Fred para pesquisa/usabilidade |
| Componentes e páginas frontend | Bianca ou Arthur, conforme atribuição | Arthur; Luca quando houver impacto transversal |
| Backend e regras de negócio | Bianca ou Higor, conforme atribuição | Higor |
| API e contratos | Higor | Bianca e Arthur para integração; Luca para impacto arquitetural transversal |
| Banco/schema/migrations, se necessários | Luca | Higor pelas dependências do backend; Bianca pode colaborar na implementação/testes |
| Requisitos e documentação funcional | Fred | Luca e liderança da área descrita |
| Documentação técnica | Responsável técnico da área | Fred revisa clareza; Luca acompanha coerência geral |
| Release e aceite integrado | Luca coordena | Lideranças das áreas alteradas e CI |

O autor do PR não aprova o próprio trabalho. Em equipe pequena, se não houver revisor plenamente especializado, registrar quem revisou, o que foi verificado e quais limitações permanecem; itens sensíveis não devem ser liberados sem revisão adequada.

## 9. Padrão de branches e Pull Requests

O repositório de implementação já possui as branches `main` e `desenvolvimento`. A convenção da equipe é:

- `main`: referência estável/publicável; alterações chegam por PR de release a partir de `desenvolvimento`.
- `desenvolvimento`: integração das entregas aceitas; recebe PRs de branches de tarefa.
- Branch curta por Issue, por exemplo `feat/showcase-list`, `fix/mobile-navigation`, `docs/editorial-flow`.
- Não usar branches permanentes por pessoa; organizar por área via labels, responsáveis e Projects.
- Não fazer push direto em `main`; até que a proteção seja ativada, isso é regra de processo, não bloqueio técnico do GitHub.
- PR deve ter destino explícito, Issue vinculada, resumo, testes, evidências visuais quando aplicável e impactos em conteúdo/API/banco.

As regras de proteção, revisores obrigatórios e permissões individuais ainda precisam ser verificadas na configuração do GitHub; este documento não afirma que estejam ativas.

## 10. Labels recomendadas

**Área:** `area:design`, `area:frontend`, `area:backend`, `area:api`, `area:database`, `area:docs`, `area:quality`.

**Tipo:** `type:feature`, `type:bug`, `type:docs`, `type:research`, `type:maintenance`.

**Prioridade:** `priority:P0`, `priority:P1`, `priority:P2`, `priority:P3`.

**Estado complementar:** `blocked`, `needs-review`, `needs-decision`, `good-first-task`.

Evitar labels redundantes. O status principal deve ser controlado por Projects ou pelo estado aberto/fechado da Issue, não por múltiplas labels contraditórias.

## 11. Acompanhamento e comunicação

Ritual mínimo recomendado, ajustável à disponibilidade real dos integrantes:

- **Planejamento do ciclo:** revisar prioridades, disponibilidade, responsáveis, dependências e capacidade.
- **Atualização assíncrona:** cada integrante informa o que concluiu, o próximo passo e bloqueios no canal combinado ou na Issue.
- **Revisão de entregas:** acompanhar PRs abertos, tempo parado, falhas de CI e decisões pendentes.
- **Fechamento do ciclo:** demonstrar o que foi integrado, registrar o que não terminou e ajustar o próximo ciclo.

Não impor reuniões diárias se a disponibilidade acadêmica/profissional não permitir. O importante é manter o estado do trabalho visível e atualizado.

## 12. Bloqueios, mudanças e conflitos

- Bloqueio técnico dentro de uma área: liderança da área coordena a solução.
- Dependência entre áreas: lideranças envolvidas negociam uma proposta; Luca resolve o conflito de prioridade ou impacto transversal.
- Mudança de escopo, roadmap, arquitetura transversal ou compromisso externo: decisão de Luca após ouvir as pessoas afetadas.
- Risco de segurança, privacidade, direitos autorais ou autorização institucional: suspender a atividade/publicação afetada e escalar ao responsável competente/orientador.
- Divergência técnica: registrar alternativas, evidências, impactos e decisão; votação pode medir preferência, mas não substitui análise técnica e responsabilidades.
- Mudança que amplia significativamente uma Issue: abrir nova Issue ou atualizar escopo e critérios antes de continuar.

## 13. Indicadores úteis

Acompanhar poucos indicadores para melhorar o processo, não para criar competição individual:

- Issues concluídas versus planejadas por ciclo.
- PRs aguardando revisão e tempo de bloqueio.
- Percentual de PRs que passam CI sem correções adicionais (tendência, não meta punitiva).
- Defeitos encontrados após integração.
- Critérios de aceite reabertos.
- Distribuição de carga e concentração de conhecimento.
- Documentação e testes atualizados junto das funcionalidades.

Não usar quantidade de commits, linhas de código ou velocidade individual como ranking de produtividade.

## 14. Marcos de execução sugeridos

| Marco | Resultado verificável | Condição para avançar |
|---|---|---|
| M0 — Preparação | Escopo do MVP, papéis, backlog inicial e critérios de aceite revisados | Coordenação e equipe validam o plano; orientador valida o enquadramento acadêmico |
| M1 — Fundação | Monorepo React/Vite + FastAPI, SQLAlchemy/Alembic, lint, testes e CI | Migração, testes, lint e build aprovados; instalação local validada pela equipe |
| M2 — Experiência base | Layout global, navegação, Home, Showcase, detalhe e responsividade | Revisão de Design e testes básicos |
| M3 — Descoberta pública | Showcase, detalhe, unidades, eventos, oportunidades, Conecta e Memorial | Conteúdo demonstrativo, créditos, filtros e avisos de autorização verificados |
| M4 — Qualidade | Acessibilidade, SEO, testes de rotas, segurança e documentação | Checklist de aceite do MVP atendido |
| M5 — Demonstração acadêmica | Demonstração, relatório, limitações e próximos passos | Aprovação do orientador e autorizações necessárias para qualquer divulgação |

Os marcos são uma sequência sugerida, não prazos prometidos. Estimar datas somente após confirmar disponibilidade e dependências.

## 15. Revisão deste processo

Revisar o fluxo após o primeiro ciclo real de desenvolvimento. A equipe pode simplificar etapas que não agreguem valor e reforçar controles onde surgirem falhas. Alterações de governança devem ser registradas com versão, justificativa, responsável e data.

**Próxima ação:** revisar o PR #5 com Arthur e Higor; validar a instalação local com toda a equipe; configurar permissões e proteção de main; dividir a Issue #6 (Roadmap) em tarefas menores e priorizar painel editorial, autenticação, RBAC, submissões e qualidade de produção.


## Correção de identidade e validade do snapshot — 23/12/2026

O produto é o site da Etec de Itaquera, não um portal geral do Centro Paula Souza. Menções históricas a branches, PRs, CI, funcionalidades, endpoints, banco ou status de implementação são snapshots e não comprovam o estado atual. Antes de executar tarefas, consulte diretamente o repositório. O NSA 2.0 é um projeto separado e não está coberto por este fluxo operacional.
