# Treinamento da equipe — Terminal integrado do VS Code e Git

> Documento operacional da organização Lab-Tecnico-Etec. O terminal será o meio de executar Git e comandos de desenvolvimento; o GitHub permanece como fonte oficial do código e do histórico.

## 1. Objetivo e regras inegociáveis

Este guia padroniza o trabalho da equipe nos repositórios Portal-CPS-Web, NSA e demais projetos da organização.

1. Cada integrante trabalha em sua própria cópia local, clonada do GitHub. Isso é normal: a cópia local é uma área de trabalho, não a versão oficial.
2. O GitHub guarda o histórico compartilhado. Não distribuir versões oficiais por ZIP, WhatsApp, pendrive ou pastas pessoais.
3. Nunca desenvolver diretamente em `main`. No Portal-CPS-Web, a integração de trabalho ocorre em `desenvolvimento`. No repositório central `lab-central`, a base é `main`, salvo orientação posterior.
4. Cada tarefa deve ter uma branch própria, commit identificável e Pull Request (PR).
5. Não usar comandos destrutivos ou reescrita de histórico sem orientação do responsável técnico.
6. Não colocar senhas, tokens, chaves, arquivos `.env`, dados pessoais reais ou credenciais no Git.
7. Antes de começar e antes de enviar alterações, conferir `git status`.

## 2. Preparação única de cada computador

Instalar Git, Visual Studio Code e GitHub CLI (`gh`). Abrir o VS Code e usar **Terminal → Novo Terminal**. A instalação do GitHub CLI é pré-requisito para criar e acompanhar PRs sem sair do terminal.

Verificar instalação:

```bash
git --version
code --version
```

Configurar a identificação dos commits (usar o nome e o e-mail associados à própria conta GitHub):

```bash
git config --global user.name "Seu Nome"
git config --global user.email "SEU_EMAIL_DO_GITHUB"
git config --global init.defaultBranch main
```

Conferir:

```bash
git config --global --list
```

Autenticar uma vez pelo terminal:

```bash
gh auth login
gh auth status
```

Escolher GitHub.com e seguir o fluxo de autenticação apresentado pelo CLI. Nunca compartilhar senha, token ou código de autenticação com colegas.

## 3. Clonar o repositório

Escolher uma pasta de trabalho no computador e executar no terminal:

### Portal CPS

```bash
git clone https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web.git
cd Portal-CPS-Web
code .
```

### Repositório central da organização

```bash
git clone https://github.com/Lab-Tecnico-Etec/lab-central.git
cd lab-central
code .
```

Cada integrante clona somente os repositórios necessários à sua tarefa. A pasta local pode ser apagada e clonada novamente quando estiver limpa e tudo que importa já estiver enviado ao GitHub. Nunca apagar uma pasta que contenha alterações não enviadas.

## 4. Entender o estado antes de mexer

Executar:

```bash
git status
git branch
git remote -v
git log --oneline -5
```

- `git status`: mostra branch atual e arquivos alterados.
- `git branch`: lista branches locais; a atual aparece com asterisco.
- `git remote -v`: mostra de onde vêm os dados e para onde serão enviados.
- `git log --oneline -5`: mostra os cinco commits recentes.

Se aparecer alteração que você não reconhece, pare. Não apague, não sobrescreva e avise o líder da tarefa.

## 5. Atualizar a base e criar branch de tarefa

### Portal-CPS-Web

A base de integração de desenvolvimento é `desenvolvimento`:

```bash
git switch desenvolvimento
git pull --ff-only origin desenvolvimento
git switch -c feat/nome-curto-da-tarefa
```

Exemplo:

```bash
git switch -c feat/filtro-de-cursos
```

### lab-central

A base atual é `main`; a equipe só deve trabalhar nesse repositório quando a tarefa for de documentação ou governança central:

```bash
git switch main
git pull --ff-only origin main
git switch -c docs/nome-curto-da-tarefa
```

Para correção, usar prefixo `fix/`; para testes, `test/`; para documentação, `docs/`; para funcionalidade, `feat/`.

Se a branch de base não existir localmente ou o comando falhar, não invente outra base. Execute `git branch -a`, registre a mensagem e peça orientação.

## 6. Durante o desenvolvimento

Trabalhar somente nos arquivos relacionados à tarefa. Salvar frequentemente no VS Code. Conferir mudanças:

```bash
git status
git diff
```

Antes de preparar o commit, executar os testes e verificações definidos no README do projeto. No Portal-CPS-Web, seguir os comandos reais do `README.md` e os scripts existentes no `package.json`/backend; não inventar comandos nem ignorar falhas.

Não editar arquivos de outra pessoa sem combinar. Não copiar código de uma branch para outra por cima de alterações existentes.

## 7. Preparar e revisar um commit

Adicionar apenas os arquivos que pertencem à tarefa. Exemplo:

```bash
git add frontend/src/
git diff --cached
```

Se todos os arquivos exibidos forem esperados:

```bash
git commit -m "feat: adicionar filtro de cursos"
```

Outros exemplos de mensagens:
- `fix: corrigir validação do formulário`
- `docs: documentar instalação local`
- `test: adicionar testes de autenticação`
- `refactor: separar serviço de consulta`

Se adicionou um arquivo por engano, não faça commit. Revise a seleção e use `git restore --staged caminho/do/arquivo` para retirá-lo da área de preparação; isso não apaga o conteúdo do arquivo.

## 8. Enviar a branch ao GitHub

```bash
git push -u origin feat/filtro-de-cursos
```

Troque o nome pelo nome real da sua branch. O comando envia a branch, não integra o trabalho em `main` nem em `desenvolvimento`.

Criar o Pull Request pelo próprio terminal. Exemplo para o Portal:

```bash
gh pr create --base desenvolvimento --head feat/filtro-de-cursos --title "feat: adicionar filtro de cursos" --body "O que mudou: filtro de cursos. Como testar: executar os testes do projeto e validar a listagem."
```

Para o repositório central, trocar a base para `main` e usar a branch correta:

```bash
gh pr create --base main --head docs/minha-tarefa --title "docs: atualizar manual" --body "O que mudou: atualização da documentação. Como validar: revisar o arquivo alterado."
```

Acompanhar PRs e verificações sem sair do terminal:

```bash
gh pr status
gh pr view --json number,title,state,url,baseRefName,headRefName
gh pr checks
```

Descreva o que mudou, como testar, resultados dos testes e riscos conhecidos. Solicite revisão ao responsável da área. Não marque como concluído antes da revisão e integração. Não execute merge sem autorização explícita.

## 9. Atualizar a própria branch durante uma tarefa longa

Antes de atualizar, confira se não há alterações locais pendentes:

```bash
git status
```

Se estiver limpa, atualize a referência da base:

Portal:
```bash
git fetch origin
git merge origin/desenvolvimento
```

lab-central:
```bash
git fetch origin
git merge origin/main
```

Se houver conflito, não escolha automaticamente “accept incoming” ou “accept current”. Leia os trechos, compare com o responsável e teste o resultado. Após resolver, confira:

```bash
git status
git diff
```

Se não souber resolver, pare e peça ajuda mantendo a branch intacta.

## 10. Situações comuns e resposta segura

| Situação | O que fazer |
|---|---|
| `working tree clean` | Não há alterações locais pendentes. Pode continuar. |
| `nothing to commit` | Não há mudanças preparadas para commit. Confira `git status` e `git diff`. |
| `Your branch is behind` | Atualize a base com `git pull --ff-only` antes de criar a branch; se já estiver trabalhando, peça orientação antes de integrar. |
| `rejected / non-fast-forward` no push | Não use force. Faça `git fetch origin`, leia a situação e peça revisão para integrar a branch remota. |
| Conflito de merge | Não apague marcadores nem escolha uma versão às cegas. Resolva com o responsável e rode testes. |
| Arquivo `.env` aparece no status | Não faça `git add`. Avise o responsável e confira o `.gitignore`. |
| Commit feito na branch errada | Pare. Não tente mover commits com reset/rebase sem ajuda. |
| Alteração inesperada | Não use `restore`, `reset` ou exclusão. Registre `git status` e peça ajuda. |
| Push pede autenticação | Siga o login oficial do GitHub; nunca envie token em chat ou arquivo. |
| Não sabe em qual branch está | Execute `git branch --show-current` e `git status`. |

## 11. Pull Requests pelo terminal (GitHub CLI)

O GitHub CLI permite abrir e acompanhar PRs dentro do terminal integrado do VS Code. É necessário ter o programa `gh` instalado e autenticado. Comandos úteis:

```bash
gh auth status
gh pr status
gh pr list
gh pr view NUMERO
gh pr checks NUMERO
```

Criar PR com `gh pr create`, informando explicitamente `--base`, `--head`, `--title` e `--body`. Não usar `gh pr merge` sem autorização do responsável pela integração.

## 12. Comandos permitidos no treinamento inicial

Comandos de consulta:
```bash
git status
git branch
git branch -a
git branch --show-current
git remote -v
git log --oneline -5
git diff
git diff --cached
git fetch origin
```

Comandos de fluxo normal, depois de entender a tarefa:
```bash
git clone URL
git switch NOME_DA_BRANCH
git switch -c NOME_DA_NOVA_BRANCH
git pull --ff-only origin NOME_DA_BASE
git add CAMINHO
git restore --staged CAMINHO
git commit -m "tipo: descrição"
git push -u origin NOME_DA_BRANCH
```

## 13. Comandos proibidos para iniciantes

Não executar por conta própria:

- `git reset --hard`
- `git clean -fd`
- `git push --force` ou `git push -f`
- `git branch -D`
- `git checkout -- .`
- `git restore .`
- `git rebase`
- `git commit --amend`
- `git filter-branch`

Esses comandos podem descartar trabalho ou reescrever histórico. Só o responsável técnico pode orientar seu uso, após avaliar o estado do repositório.

## 14. O que nunca deve entrar no Git

- Senhas, tokens, chaves privadas e credenciais.
- Arquivos `.env` com valores reais.
- Banco de dados local com dados pessoais ou reais.
- Documentos de alunos, professores, responsáveis ou funcionários.
- Fotos, contatos, documentos e informações pessoais sem autorização.
- Dumps, backups e logs que contenham dados sensíveis.

Se um segredo for enviado por engano, avisar imediatamente o responsável. Apagar o arquivo em um commit posterior não invalida o segredo exposto; a credencial deve ser revogada/rotacionada.

## 15. Critério de entrega

Uma tarefa só está entregue quando:
- [ ] Código/documentação está na branch correta.
- [ ] Não há segredos ou dados pessoais indevidos.
- [ ] Testes e verificações aplicáveis foram executados.
- [ ] Commit tem mensagem clara.
- [ ] Branch foi enviada ao GitHub.
- [ ] PR aponta para a base correta e explica como validar.
- [ ] Revisão foi concluída e a integração foi autorizada.

**Regra final:** na dúvida, pare antes de executar um comando destrutivo. Compartilhe a saída de `git status` e a mensagem de erro (removendo dados sensíveis) com o responsável.
