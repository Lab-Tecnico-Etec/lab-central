# 07 — Contratos de API e convenções

## Convenções HTTP

Prefixo: `/api/v1`. JSON UTF-8. Erros padronizados, paginação consistente, timestamps ISO 8601 em UTC, UUID como identificador. Não retornar modelos internos do ORM diretamente.

## Endpoints candidatos

| Método | Caminho | Finalidade | Acesso |
|---|---|---|---|
| POST | /auth/login | iniciar sessão | público com rate limit |
| POST | /auth/refresh | renovar sessão | refresh válido |
| POST | /auth/logout | revogar sessão | autenticado |
| GET | /me | perfil e vínculos mínimos | autenticado |
| GET | /dashboard | resumo do usuário | autenticado |
| GET | /academic/records | registros próprios ou escopo autorizado | autenticado |
| GET/POST | /requests | listar/criar solicitações próprias | autenticado |
| GET | /requests/{id} | consultar solicitação autorizada | autenticado |
| GET/POST | /projects | listar/criar projetos do usuário | autenticado |
| POST | /projects/{id}/submit | submeter à revisão | autor |
| POST | /projects/{id}/review | decisão editorial | revisor |
| GET | /public/projects | projetos publicados e allowlisted | público |

Endpoints são proposta e não indicam implementação existente.

## Exemplo de envelope de erro

```json
{
  "error": {
    "code": "RESOURCE_NOT_FOUND",
    "message": "Não foi possível localizar o recurso.",
    "request_id": "uuid"
  }
}
```

Não revelar se credenciais, usuários ou registros privados existem. Não incluir stack trace em respostas.

## Exemplo de DTO público

```json
{
  "id": "uuid",
  "slug": "projeto-exemplo",
  "title": "Projeto demonstrativo",
  "summary": "Descrição pública autorizada.",
  "authors": [
    { "display_name": "Nome autorizado", "contribution": "Desenvolvimento" }
  ],
  "media": [
    { "url": "/media/example.webp", "alt": "Descrição da imagem", "license": "CC BY 4.0" }
  ],
  "published_at": "2026-12-03T12:00:00Z"
}
```

O DTO não contém matrícula, turma, nota, frequência, contato pessoal ou documento escolar.

## Regras de compatibilidade

- Versionar mudanças incompatíveis em novo prefixo ou contrato.
- Documentar schemas e exemplos com dados sintéticos.
- Aplicar validação de entrada e limite de tamanho.
- Paginar coleções.
- Idempotência em operações que possam ser repetidas.
- CORS limitado aos domínios conhecidos por ambiente.
- Public API deve usar allowlist explícita de campos.
