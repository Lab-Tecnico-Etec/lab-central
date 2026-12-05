# Proteção da branch main — lab-central

## Estado verificado
Na consulta de 2026-12-05, a branch main estava sem proteção e não havia rulesets ativos.

## Configuração automatizada
O script [scripts/protect-main.ps1](../scripts/protect-main.ps1) configura proteção clássica da branch main usando GitHub CLI.

Execute no PowerShell, após clonar/atualizar este repositório:

```powershell
gh auth login
./scripts/protect-main.ps1
```

A conta precisa ser administradora do repositório.

## Regras configuradas
- PR obrigatório para integrar em main.
- Pelo menos uma aprovação.
- Aprovações antigas descartadas quando novos commits são enviados.
- Conversas de revisão resolvidas antes do merge.
- Force push bloqueado.
- Exclusão da branch bloqueada.
- Aplicação também a administradores.

O repositório central não possui atualmente workflow de CI com checks obrigatórios, portanto este script não exige checks inexistentes. Depois que um workflow de CI for adotado, atualizar a proteção para exigir os nomes exatos dos checks.

## Verificação
O script consulta a branch após a alteração e só informa sucesso quando a API retorna protected=true. O documento não substitui a execução do script.
