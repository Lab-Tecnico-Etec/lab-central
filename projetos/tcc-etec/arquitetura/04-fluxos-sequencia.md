# 04 — Fluxos e diagramas de sequência

## Login no NSA

```mermaid
sequenceDiagram
  actor U as Usuário
  participant UI as NSA React
  participant API as FastAPI
  participant Auth as Auth Service
  participant DB as PostgreSQL
  U->>UI: Informa credenciais
  UI->>API: POST /api/v1/auth/login
  API->>Auth: Validar entrada e limites
  Auth->>DB: Buscar conta e hash
  DB-->>Auth: Conta e hash
  Auth->>Auth: Verificar senha e status
  Auth-->>API: Sessão/token ou erro genérico
  API-->>UI: Resposta sem dados sensíveis
  UI-->>U: Painel ou mensagem de falha
```

Regras: rate limit, hash forte, comparação segura, rotação/revogação de refresh token se adotado, cookies HttpOnly/Secure/SameSite quando a estratégia de sessão permitir, proteção CSRF quando aplicável e logs sem senha/token.

## Publicação de projeto no Showcase

```mermaid
sequenceDiagram
  actor A as Autor
  actor R as Revisor
  participant NSA as NSA
  participant API as Serviço de Projetos
  participant PUB as Site Etec Itaquera
  A->>NSA: Salva projeto como rascunho
  NSA->>API: POST /projects
  API-->>NSA: ID e status draft
  A->>NSA: Envia para revisão
  NSA->>API: POST /projects/{id}/submit
  API-->>R: Item entra na fila editorial
  R->>API: Aprova publicação
  API->>API: Validar consentimentos e campos públicos
  API->>PUB: Publicar projeção mínima (futuro)
  PUB-->>R: Confirmação de publicação
```

## Solicitação acadêmica

```mermaid
sequenceDiagram
  actor S as Estudante
  participant UI as NSA
  participant API as Requests API
  participant SEC as Secretaria
  S->>UI: Abre solicitação
  UI->>API: POST /requests
  API->>API: Validar identidade, tipo e política
  API-->>S: Protocolo e status recebido
  SEC->>API: Analisa e atualiza status
  API-->>UI: Status atualizado
  UI-->>S: Exibe andamento
```

O fluxo de documentos sensíveis exige módulo e autorização segregados, fora do primeiro recorte.
