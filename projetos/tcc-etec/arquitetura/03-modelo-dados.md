# 03 — Modelo de dados inicial

> Modelo conceitual/lógico inicial. Não é migration executada nem esquema definitivo.

## ERD NSA

```mermaid
erDiagram
  USER ||--o{ USER_ROLE : has
  ROLE ||--o{ USER_ROLE : assigned
  USER ||--o{ ENROLLMENT : holds
  UNIT ||--o{ COURSE : offers
  COURSE ||--o{ CLASS_GROUP : contains
  CLASS_GROUP ||--o{ ENROLLMENT : includes
  CLASS_GROUP ||--o{ SUBJECT_OFFERING : schedules
  SUBJECT ||--o{ SUBJECT_OFFERING : offered_as
  USER ||--o{ SUBJECT_OFFERING : teaches
  SUBJECT_OFFERING ||--o{ ACADEMIC_RECORD : produces
  ENROLLMENT ||--o{ ACADEMIC_RECORD : owns
  USER ||--o{ REQUEST : opens
  REQUEST ||--o{ REQUEST_EVENT : history
  USER ||--o{ PROJECT : authors
  PROJECT ||--o{ PROJECT_REVIEW : reviewed
  USER {
    uuid id PK
    string display_name
    string email
    string status
    datetime created_at
  }
  ROLE {
    uuid id PK
    string code
    string description
  }
  USER_ROLE {
    uuid user_id FK
    uuid role_id FK
    uuid unit_id FK
  }
  UNIT {
    uuid id PK
    string name
    string code
  }
  COURSE {
    uuid id PK
    uuid unit_id FK
    string name
  }
  CLASS_GROUP {
    uuid id PK
    uuid course_id FK
    string name
    string term
  }
  ENROLLMENT {
    uuid id PK
    uuid user_id FK
    uuid class_group_id FK
    string status
  }
  SUBJECT {
    uuid id PK
    string name
  }
  SUBJECT_OFFERING {
    uuid id PK
    uuid subject_id FK
    uuid class_group_id FK
    uuid teacher_user_id FK
  }
  ACADEMIC_RECORD {
    uuid id PK
    uuid enrollment_id FK
    uuid subject_offering_id FK
    decimal grade
    decimal attendance_rate
  }
  REQUEST {
    uuid id PK
    uuid requester_user_id FK
    string type
    string status
  }
  REQUEST_EVENT {
    uuid id PK
    uuid request_id FK
    uuid actor_user_id FK
    string event_type
    datetime created_at
  }
  PROJECT {
    uuid id PK
    uuid author_user_id FK
    string title
    string visibility
    string status
  }
  PROJECT_REVIEW {
    uuid id PK
    uuid project_id FK
    uuid reviewer_user_id FK
    string decision
  }
```

## Modelo público do Portal

O Portal deve possuir projeção editorial própria, não espelhar tabelas privadas do NSA.

```mermaid
erDiagram
  PUBLIC_PROJECT ||--o{ PUBLIC_PROJECT_AUTHOR : credits
  PUBLIC_PROJECT ||--o{ PUBLIC_MEDIA : contains
  PUBLIC_PROJECT {
    uuid id PK
    string slug UK
    string title
    string summary
    string body
    string status
    datetime published_at
  }
  PUBLIC_PROJECT_AUTHOR {
    uuid project_id FK
    string display_name
    string contribution
    string consent_reference
  }
  PUBLIC_MEDIA {
    uuid id PK
    uuid project_id FK
    string asset_uri
    string license
    string alt_text
  }
```

## Regras de integridade

- Usar UUIDs; datas armazenadas em UTC e apresentadas no fuso local.
- Unicidade de identificadores e e-mail conforme política de identidade definida.
- Relações com escopo de unidade devem validar o vínculo no servidor.
- Índices em FKs, status, datas e campos de busca.
- Constraints para estados válidos e chaves compostas onde o isolamento exigir.
- Soft delete apenas quando houver finalidade e política de retenção; não usar como substituto de descarte.
- Não armazenar documento médico no módulo geral; se houver fluxo de justificativa, armazenar metadados mínimos e acesso segregado.
- O modelo público recebe somente campos aprovados e consentidos; nunca consulta tabela privada diretamente.
