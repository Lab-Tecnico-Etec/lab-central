# Manual de uso da equipe — Site Etec Itaquera

**Versão:** 1.2  
**Público:** integrantes da equipe do Site Etec Itaquera  
**Objetivo:** explicar de forma prática como a equipe organiza tarefas, trabalha no GitHub, colabora no design e entrega funcionalidades.

> Este é um projeto acadêmico/prototípico independente. O manual não representa aprovação, parceria ou autorização oficial do Centro Paula Souza ou de qualquer Etec/Fatec. Não publique marcas, informações institucionais, dados de estudantes ou trabalhos reais sem autorização.

## 1. O que é o Site Etec Itaquera

O Site Etec Itaquera é um site público de uma unidade específica, destinado a apresentar a escola, seus cursos, notícias, eventos, projetos, produções, história e comunidade. O monorepo está sendo implementado com React + Vite + JavaScript + CSS no frontend e Python + FastAPI no backend. A primeira fatia funcional já inclui Home, Showcase, detalhe de projeto, unidades, eventos, oportunidades e páginas de orientação Conecta/Memorial, além de API pública de leitura e banco próprio do Portal. O conteúdo atual é demonstrativo. Ainda faltam painel editorial, autenticação, permissões, moderação, fluxos de submissão, segurança de produção e validação institucional.

## 2. Onde encontrar cada coisa

| Local | Para que serve |
|---|---|
| Repositório `lab-central` | Governança, planejamento, decisões e documentação do projeto |
| Repositório [`Portal-CPS-Web`](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web) | Código-fonte, interface, componentes, protótipos implementados, testes e documentação técnica da aplicação |
| [Brief de Design para Arthur](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/blob/main/docs/design/brief-design-arthur.md) | Objetivo, entregáveis e critérios de aceite para a primeira proposta visual |
| GitHub Issues | Registrar tarefas, bugs, dúvidas e propostas |
| GitHub Pull Requests (PRs) | Apresentar alterações para revisão antes de integrar |
| GitHub Projects (se habilitado) | Visualizar o andamento do trabalho |
| [Issue #1 — direção visual inicial](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/issues/1) | Tarefa principal da frente de Design; acompanhar entregáveis e dúvidas |
| [PR #2 — brief inicial](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/pull/2) | Proposta inicial de design em revisão; não considerar integrada até o merge |
| Chat da equipe | Conversas rápidas; decisões importantes devem ser registradas no GitHub |

## 3. Quem faz o quê

- **Luca — coordenação geral:** organiza prioridades, escopo, integração entre áreas e decisões transversais. Lidera a frente de banco de dados caso ela seja necessária.
- **Arthur — chefe de Design:** coordena UI/UX, identidade visual, protótipos, padrões visuais e revisão de consistência da interface.
- **Higor — chefe de Backend/API:** coordena arquitetura de backend, regras de negócio, contratos de API e dependências do backend com o banco.
- **Bianca — desenvolvimento multidisciplinar:** colabora em frontend, backend e banco de dados conforme tarefas e orientação das lideranças da área.
- **Fred — pesquisa e documentação:** organiza requisitos, referências e documentação; apoia pesquisa de UX e conteúdo junto a Arthur.

Todos podem sugerir melhorias e questionar decisões com argumentos. A votação ajuda a comparar ideias, mas decisões estratégicas, mudanças de escopo e conflitos entre áreas são coordenados por Luca. Decisões técnicas da área devem ouvir sua chefia responsável.

## 4. Como começar

1. Acesse a organização e confirme que consegue visualizar o repositório [Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web).
2. Leia este manual e a [governança da equipe](https://github.com/Lab-Tecnico-Etec/lab-central/blob/main/projetos/site-etec-itaquera/governanca/equipe-e-permissoes.md).
3. Leia o [fluxo operacional](https://github.com/Lab-Tecnico-Etec/lab-central/blob/main/projetos/site-etec-itaquera/governanca/fluxo-operacional.md) para entender o ciclo de tarefas.
4. Confirme com Luca e a liderança da sua área quais tarefas estão prontas.
5. Instale Git, Node.js 20+ e Python 3.11+.
6. Para o frontend: `cd frontend`, `npm install`, `npm run dev` (porta 5173). Para validar: `npm run lint` e `npm run build`.
7. Para o backend: `cd backend`, crie e ative um ambiente virtual, `pip install -r requirements.txt`, `alembic upgrade head`, execute o seed demonstrativo conforme o README do backend e rode `uvicorn app.main:app --reload` (porta 8000).
8. Não faça alterações diretamente na branch `main`.

Se não conseguir acessar o repositório, abrir Issue ou executar o projeto, avise a coordenação com a mensagem de erro e o que já tentou. Não compartilhe senhas, tokens ou chaves.

## 5. Como escolher e pegar uma tarefa

Toda atividade de desenvolvimento deve ter uma Issue. Antes de começar:

- Leia o objetivo e os critérios de aceite.
- Confira a área, prioridade, responsável e dependências.
- Verifique se a tarefa está pronta para execução.
- Se algo estiver confuso, pergunte na Issue antes de implementar.
- Combine a atribuição com a liderança da área; não assuma tarefas que conflitem com outra entrega.

Prioridades:
- **P0:** bloqueio, segurança, privacidade ou integridade.
- **P1:** essencial para o MVP.
- **P2:** melhoria importante, sem bloquear o MVP.
- **P3:** ideia futura.

## 6. Como trabalhar com Git e GitHub

O repositório possui `main`, `desenvolvimento` e branches de trabalho iniciais `team/arthur-design`, `team/higor-backend` e `team/luca-integration`. Use branches curtas por tarefa, criadas a partir de `desenvolvimento`. O fluxo padrão é:

1. Atualize sua cópia local da branch `desenvolvimento`.
2. Crie uma branch curta para a tarefa.
3. Faça alterações pequenas e relacionadas à Issue.
4. Execute lint/build no frontend e migrations/testes no backend; o GitHub Actions já executa essas verificações no PR.
5. Envie a branch ao GitHub.
6. Abra um Pull Request direcionado a `desenvolvimento` e vincule a Issue.
7. Aguarde revisão, responda aos comentários e corrija o necessário.
8. Depois da aprovação e das verificações aplicáveis, a alteração poderá ser integrada.

Exemplos de nomes de branch:

- `feat/home-hero`
- `feat/showcase-card`
- `fix/mobile-menu`
- `docs/design-guidelines`

Exemplo de comandos:

```bash
git clone https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web.git
cd Portal-CPS-Web
git checkout desenvolvimento
git pull origin desenvolvimento
git checkout -b feat/nome-da-tarefa
# faça as alterações
git status
git add <arquivos>
git commit -m "feat: descreve a alteração"
git push -u origin feat/nome-da-tarefa
```

Não use `git add .` sem conferir `git status`; nunca envie arquivos `.env`, tokens, senhas, arquivos pessoais ou grandes arquivos desnecessários.

## 7. Como Arthur e a equipe devem trabalhar no Design

Arthur coordena a direção visual e organiza as propostas de design. O trabalho de design deve ser compartilhável e revisável. O [brief de Design](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/blob/main/docs/design/brief-design-arthur.md) contém o escopo e os critérios iniciais.

Para cada tela ou componente:
1. Identificar o público e o objetivo da tela.
2. Registrar fluxo, conteúdo e hierarquia da informação.
3. Criar wireframe ou protótipo antes de implementar telas complexas.
4. Definir estados: padrão, hover/foco, carregamento, vazio, erro e sucesso quando aplicável.
5. Considerar mobile e desktop desde o início.
6. Verificar contraste, legibilidade, teclado e acessibilidade.
7. Apresentar a proposta a Luca e às pessoas afetadas para discussão de escopo e integração.
8. Registrar a decisão aprovada e os componentes/padrões reutilizáveis.

Evitar criar telas isoladas sem considerar navegação, identidade visual e consistência do produto. Não utilizar logotipos ou identidade oficial do CPS sem autorização.

## 8. Como abrir uma Issue

Toda Issue deve conter:

- **Título:** curto e específico.
- **Contexto:** por que a tarefa existe.
- **Resultado esperado:** o que deverá funcionar ou mudar.
- **Critérios de aceite:** como verificar que terminou.
- **Área e prioridade:** design, frontend, backend, API, banco, documentação ou qualidade.
- **Responsável e dependências:** quem executa e do que depende.
- **Evidências:** protótipo, referência, captura ou mensagem de erro, se houver.

Exemplo:

**Título:** Criar cartão de projeto do Showcase

**Resultado esperado:** apresentar imagem, título, resumo e link para detalhes de cada projeto.

**Critérios de aceite:**
- O cartão funciona em mobile e desktop.
- A imagem possui texto alternativo adequado.
- O título e o resumo não quebram o layout.
- O link leva à página de detalhe correta.
- Estados sem imagem têm tratamento visual.
- Testes aplicáveis passam.

## 9. Como abrir um Pull Request

O PR deve explicar:

- O que foi alterado e por quê.
- Qual Issue está sendo resolvida.
- Como testar.
- Resultado de lint, testes e build.
- Capturas de tela para alterações visuais.
- Impactos em conteúdo, API, banco ou documentação.
- Riscos ou limitações conhecidas.

O autor deve revisar o próprio código antes de solicitar aprovação. O autor não aprova o próprio PR. A liderança da área verifica os aspectos técnicos e outro integrante faz revisão independente quando possível.

## 10. Regras de qualidade e segurança

- Não enviar segredos, tokens, senhas ou arquivos de ambiente.
- Usar apenas dados fictícios ou expressamente autorizados.
- Não publicar nomes, imagens, projetos ou informações reais de estudantes sem autorização e verificação de direitos.
- Não afirmar que o Portal é oficial ou integrado ao CPS.
- Não copiar imagens, fontes, ícones ou componentes sem verificar licença e atribuição.
- Escrever código legível e evitar duplicação desnecessária.
- Atualizar documentação quando o funcionamento mudar.
- Testar em tamanhos de tela diferentes.
- Informar limitações conhecidas em vez de esconder falhas.

## 11. Comunicação e bloqueios

Ao pedir ajuda, informe:
- O que estava tentando fazer.
- O que esperava que acontecesse.
- O que aconteceu de fato.
- Mensagem de erro completa (sem segredos).
- O que já tentou.

Se uma tarefa ficar bloqueada, marque a Issue como bloqueada e explique a dependência. Não fique vários dias parado sem comunicar a liderança. Mudanças de escopo devem ser discutidas antes de ampliar a tarefa.

## 12. Quando uma tarefa está concluída

Uma tarefa só está concluída quando:
- Critérios de aceite foram atendidos.
- Código/conteúdo está integrado por PR aprovado.
- Verificações aplicáveis passaram.
- Revisões foram resolvidas.
- Documentação e evidências estão atualizadas.
- Não há dados ou materiais sem autorização.
- Issue e PR estão vinculados e atualizados.

Uma tarefa integrada não significa necessariamente que foi publicada. Publicação depende de validação e autorização.

## 13. Checklist rápido para cada integrante

- [ ] Sei qual Issue estou executando.
- [ ] Entendi os critérios de aceite.
- [ ] Confirmei dependências e responsável pela revisão.
- [ ] Estou trabalhando em uma branch própria.
- [ ] Não incluí segredos ou dados não autorizados.
- [ ] Executei as verificações aplicáveis.
- [ ] Abri PR com descrição e evidências.
- [ ] Respondi à revisão e atualizei a Issue.

## 14. Dúvidas e sugestões

Dúvidas operacionais devem ser registradas na Issue correspondente ou levadas à liderança da área. Sugestões de mudança no processo podem ser apresentadas por qualquer integrante; mudanças que afetem governança, escopo ou responsabilidades devem ser discutidas e registradas.

**Mensagem central:** ninguém precisa saber tudo, mas todos precisam manter o trabalho visível, pedir ajuda cedo, respeitar as responsabilidades das áreas e entregar de forma que outra pessoa consiga revisar e continuar.


## Correção de identidade e validade do snapshot — 23/12/2026

Este projeto atende somente à Etec de Itaquera. Não é portal geral do CPS, diretório de Etecs/Fatecs ou catálogo de cursos da rede. Menções históricas a funcionalidades, branches, PRs, CI, API, banco e status de implementação precisam ser verificadas no GitHub antes de serem tratadas como atuais. Este manual não governa o NSA 2.0, que é um projeto separado.
