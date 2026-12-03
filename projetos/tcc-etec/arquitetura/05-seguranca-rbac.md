# 05 — Segurança, privacidade e RBAC

## Matriz inicial de acesso

Legenda: **L** ler, **C** criar, **A** alterar/administrar, **—** sem acesso. Escopo de cada ação depende de vínculo e unidade. Matriz conceitual; validar com orientador e requisitos.

| Recurso | Estudante | Professor | Secretaria | Coordenação | Admin técnico | Visitante |
|---|---:|---:|---:|---:|---:|---:|
| Próprio perfil | L/A limitado | L/A limitado | L | L | — | — |
| Próprios registros acadêmicos | L | — | L conforme função | L conforme função | — | — |
| Registros de turma | — | L conforme vínculo | L conforme função | L conforme função | — | — |
| Solicitação própria | L/C | L/C | A conforme fila | L conforme função | — | — |
| Projeto próprio | L/C/A | L/C/A conforme papel | — | revisão se designado | — | — |
| Conteúdo publicado | L | L | — | — | — | L |
| Administração editorial | — | — | — | A se designado | A técnica sem conteúdo privado | — |
| Logs de auditoria | — | — | L restrito | L restrito | L técnico minimizado | — |

## Controles obrigatórios

- Autenticação não equivale a autorização.
- RBAC combinado com atributos: usuário, unidade, vínculo, recurso, estado e finalidade.
- Negar por padrão; permissões explícitas e testadas.
- Checar autorização em cada endpoint e objeto para evitar IDOR/BOLA.
- Separar dados e credenciais por ambiente; nunca commitar secrets.
- Senhas com Argon2id ou algoritmo forte equivalente via biblioteca mantida.
- Tokens curtos; refresh rotativo e revogável; proteger contra replay.
- Rate limit em login e endpoints sensíveis.
- CORS restrito; HTTPS; headers de segurança; validação e limites de upload.
- Auditoria para alterações sensíveis, sem registrar payloads privados desnecessários.
- Backup, retenção e descarte definidos antes de qualquer dado real.
- Dependabot/alertas de dependência e revisão de permissões CI.

## Privacidade e proteção de menores

O protótipo usa dados sintéticos. Qualquer pesquisa ou publicação com alunos exige análise e autorização conforme regras da ETEC e orientação. Consentimento não deve ser tratado como solução universal para todas as bases legais. Minimizar dados, limitar finalidade, restringir acesso e permitir correção/remoção conforme política.

## Threat model resumido

| Ameaça | Mitigação inicial |
|---|---|
| Acesso indevido a dados de outro aluno | autorização por objeto e testes negativos |
| Vazamento de token | cookies seguros, rotação, nunca logar tokens |
| Exposição por endpoint público | DTO/allowlist pública, teste de contrato |
| Upload malicioso | allowlist MIME/extensão, tamanho, antivírus quando disponível, armazenamento isolado |
| Abuso de login | rate limit, mensagens genéricas, monitoramento |
| Publicação sem autorização | workflow editorial e registro de aprovação |
| Segredo em Git | secret scanning e rotação imediata |
