# 06 — Implantação e ambientes

## Topologia de referência para protótipo

```mermaid
flowchart TB
  dev[Desenvolvedor] --> git[GitHub]
  git --> ci[GitHub Actions]
  ci -->|lint e testes| artifacts[Relatórios de CI]
  ci -->|deploy de preview| preview[Ambiente de demonstração]
  subgraph runtime["Ambiente de demonstração — quando configurado"]
    webNSA[NSA Web]
    api[FastAPI]
    pg[(PostgreSQL)]
    webPortal[Site Etec Itaquera]
  end
  webNSA --> api --> pg
  webPortal -->|conteúdo público| publicData[(CMS ou conteúdo público)]
  api <-->|API limitada, se aprovada| webPortal
```

## Ambientes

| Ambiente | Dados | Uso |
|---|---|---|
| Local | Fixtures sintéticas | Desenvolvimento |
| CI | Fixtures descartáveis | Testes automatizados |
| Preview | Dados sintéticos | Revisão de PR |
| Demonstração | Dados sintéticos | Apresentação do TCC |
| Produção institucional | Não previsto | Exige aprovação, segurança, operação e governança formais |

## Regras de deploy

- Build reproduzível e lockfiles versionados.
- Migrations executadas explicitamente em ambiente controlado; não usar create_all em produção.
- Secrets por ambiente, nunca em arquivos do repositório.
- Health/readiness endpoints sem revelar detalhes internos.
- Logs estruturados e redigidos.
- Backup e restore testados para qualquer ambiente com persistência relevante.
- Deploy protegido por revisão e CI verde.
- Rollback documentado.
- Não assumir Vercel Hobby/Oracle Always Free como infraestrutura institucional adequada; avaliar custos, limites, SLA e segurança.

## Diagrama de pipeline

```mermaid
flowchart LR
  pr[Pull Request] --> lint[Lint]
  lint --> unit[Testes unitários]
  unit --> integration[Testes integração]
  integration --> build[Build]
  build --> review[Revisão humana]
  review --> merge[Merge]
  merge --> deploy[Deploy preview/demo]
  deploy --> smoke[Smoke tests]
```
