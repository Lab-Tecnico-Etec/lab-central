# 01 — Visão C4

## Nível 1 — Contexto

```mermaid
flowchart LR
  estudante[Estudante]
  docente[Professor]
  gestor[Coordenação / Gestão]
  visitante[Visitante público]
  equipe[Equipe editorial]
  subgraph eco["Ecossistema proposto"]
    nsa["NSA 2.0<br/>área autenticada"]
    portal["Site Etec Itaquera<br/>área pública"]
  end
  estudante --> nsa
  docente --> nsa
  gestor --> nsa
  visitante --> portal
  equipe --> portal
  nsa <-->|API explícita e dados mínimos autorizados| portal
```

## Nível 2 — Contêineres

```mermaid
flowchart TB
  subgraph users["Clientes"]
    browserA["Navegador NSA"]
    browserB["Navegador Portal"]
  end
  subgraph nsa["NSA 2.0 — aplicação privada"]
    nsaUI["React + JavaScript + Vite"]
    api["FastAPI — monólito modular"]
    db[("PostgreSQL — schema privado")]
  end
  subgraph portal["Site Etec Itaquera — aplicação pública"]
    web["Frontend do Site Etec Itaquera — stack a confirmar"]
    cms["CMS / conteúdo editorial<br/>a definir"]
    pubstore[("Conteúdo publicado")]
  end
  browserA --> nsaUI --> api --> db
  browserB --> web --> cms
  cms --> pubstore
  api <-->|API allowlist| web
```

## Limites de confiança

- O navegador é não confiável; validação e autorização ocorrem no servidor.
- O NSA é a autoridade dos dados escolares privados do protótipo.
- O Portal publica apenas conteúdo revisado e explicitamente marcado como público.
- A integração é unidirecional por padrão: NSA fornece somente projeções públicas aprovadas; não há acesso direto ao banco.
- Identidade compartilhada/SSO fica fora do primeiro incremento.

## Nível 3 — Componentes do backend NSA

```mermaid
flowchart TB
  router[API Routers]
  auth[Auth & Sessions]
  users[Users & Profiles]
  academic[Academic Read Model]
  requests[Requests & Documents]
  projects[Projects & Portfolio]
  audit[Audit]
  policy[Authorization Policy]
  repos[Repositories]
  db[(PostgreSQL)]
  router --> auth
  router --> users
  router --> academic
  router --> requests
  router --> projects
  router --> audit
  auth --> policy
  users --> policy
  academic --> policy
  requests --> policy
  projects --> policy
  audit --> repos
  auth --> repos
  users --> repos
  academic --> repos
  requests --> repos
  projects --> repos
  repos --> db
```

## Fora do escopo de implantação acadêmica

Alta disponibilidade institucional, integração oficial CPS, replicação multi-região, SSO corporativo, NFC/catracas e microsserviços. Essas decisões dependem de requisitos, autorização e infraestrutura que ainda não foram fornecidos.
