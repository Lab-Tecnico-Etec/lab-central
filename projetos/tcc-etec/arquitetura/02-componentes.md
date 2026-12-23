# 02 — Componentes e responsabilidades

## NSA 2.0

| Componente | Responsabilidade | Limite |
|---|---|---|
| App Shell | Layout, navegação, estados globais | Não decide autorização |
| Auth UI | Login, logout, estado de sessão | Tokens nunca em logs |
| Dashboard | Resumo “Hoje” e ações rápidas | Dados recebidos da API |
| Academic | Disciplinas, notas/frequência demonstrativas | Acesso por vínculo e finalidade |
| Requests | Solicitações e status | Documentos restritos |
| Portfolio | Rascunhos e submissões | Publicação depende de revisão |
| API Routers | HTTP, validação de entrada e respostas | Sem regra de negócio complexa |
| Services | Casos de uso e regras de negócio | Orquestram transações |
| Policies | Permissões e escopo por usuário/unidade | Sempre no servidor |
| Repositories | Persistência e consultas | Não expõem ORM ao frontend |
| Audit | Registro de ações sensíveis | Sem segredos ou conteúdo médico |

## Site Etec Itaquera

| Componente | Responsabilidade | Estado |
|---|---|---|
| Public Shell | Navegação, cabeçalho, rodapé e acessibilidade | Planejado |
| Discovery | Unidades, cursos e páginas informativas | Planejado |
| Showcase | Projetos e portfólios publicados | Conceito documentado |
| Events | Agenda e páginas de eventos | Futuro |
| Opportunities | Oportunidades e programas | Futuro |
| Editorial/CMS | Rascunho, revisão, publicação e despublicação | Tecnologia a decidir |
| Public API/BFF | Entregar somente conteúdo público | Planejado |

## Estrutura sugerida do NSA backend

```text
backend/
  app/
    main.py
    core/           # config, segurança, logging
    api/v1/         # routers e schemas HTTP
    modules/
      auth/
      users/
      academic/
      requests/
      portfolio/
      audit/
    db/             # sessão, base, migrations
  tests/
    unit/
    integration/
```

## Estrutura sugerida do Site Etec Itaquera

```text
site-etec-itaquera/
  frontend/         # estrutura a confirmar após auditoria
  components/
  features/
    discovery/
    showcase/
    events/
    opportunities/
  lib/
  public/
  tests/
```

A estrutura acima é uma organização-alvo, não arquivos já existentes nos repositórios.
