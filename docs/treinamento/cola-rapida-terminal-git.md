# Cola rápida — Terminal do VS Code

Use este cartão durante o trabalho. Para explicações e exceções, consulte [Treinamento da equipe — Terminal integrado do VS Code e Git](./guia-terminal-vscode-git.md).

## 1. Abrir o projeto

```bash
git clone https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web.git
cd Portal-CPS-Web
code .
```

## 2. Começar tarefa no Portal CPS

```bash
git status
git switch desenvolvimento
git pull --ff-only origin desenvolvimento
git switch -c feat/minha-tarefa
```

## 3. Começar tarefa no lab-central

```bash
git status
git switch main
git pull --ff-only origin main
git switch -c docs/minha-tarefa
```

## 4. Conferir, preparar e commitar

```bash
git status
git diff
git add CAMINHO/DO/ARQUIVO
git diff --cached
git commit -m "tipo: descrição objetiva"
```

## 5. Enviar branch e criar PR só pelo terminal

```bash
git push -u origin NOME-DA-MINHA-BRANCH

# Portal CPS
gh pr create --base desenvolvimento --head NOME-DA-MINHA-BRANCH --title "tipo: resumo" --body "O que mudou e como testar."

# lab-central (use main como base)
gh pr create --base main --head NOME-DA-MINHA-BRANCH --title "docs: resumo" --body "O que mudou e como validar."

# Acompanhar PRs e CI
gh pr status
gh pr view NUMERO
gh pr checks NUMERO
```

Antes disso, autentique o GitHub CLI uma vez com `gh auth login` e confirme com `gh auth status`. Não execute merge sem autorização.

## 6. Diagnóstico rápido

```bash
git status
git branch --show-current
git branch -a
git remote -v
git log --oneline -5
```

## 7. Nunca executar sem autorização

```bash
git reset --hard
git clean -fd
git push --force
git branch -D
git rebase
```

Não adicionar `.env`, tokens, senhas, banco com dados reais, documentos pessoais ou arquivos não relacionados.

**Se algo der errado:** pare, não tente “consertar” com comandos aleatórios, execute `git status` e peça orientação.
