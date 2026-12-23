# 10 — Casos de uso e atores

> Casos de uso propostos para o recorte acadêmico. Atores e permissões devem ser validados com orientador e usuários autorizados.

```mermaid
flowchart LR
  student[Estudante]
  teacher[Professor]
  reviewer[Revisor editorial]
  visitor[Visitante]
  subgraph NSA["NSA 2.0 — autenticado"]
    login((Autenticar))
    dashboard((Consultar painel))
    academic((Consultar dados acadêmicos próprios))
    request((Abrir e acompanhar solicitação))
    draft((Criar/editar projeto))
    submit((Enviar projeto para revisão))
  end
  subgraph Portal["Site Etec Itaquera — público"]
    browse((Explorar Showcase))
    detail((Consultar projeto publicado))
  end
  student --> login
  teacher --> login
  student --> dashboard
  teacher --> dashboard
  student --> academic
  student --> request
  student --> draft
  student --> submit
  teacher --> draft
  reviewer --> submit
  visitor --> browse
  visitor --> detail
```

## Atores e responsabilidades

| Ator | Objetivo | Limites |
|---|---|---|
| Estudante | Consultar dados próprios e gerenciar projeto próprio | Não acessa registros de terceiros |
| Professor | Consultar informações ligadas às turmas autorizadas e orientar projetos | Não acessa dados sem vínculo |
| Revisor editorial | Revisar e aprovar conteúdo público | Acesso apenas aos itens atribuídos |
| Visitante | Navegar conteúdo publicado | Sem acesso ao NSA privado |
| Administrador técnico | Manter ambiente e permissões técnicas | Não recebe automaticamente acesso a conteúdo acadêmico privado |

## Regras dos casos de uso

- Cada caso de uso deve ter pré-condições, fluxo principal, alternativas, pós-condições e critérios de aceite no backlog.
- O visitante não possui caso de uso para consultar notas, frequência ou documentos escolares.
- O revisor editorial não pode publicar automaticamente conteúdo sem verificar créditos e autorizações.
