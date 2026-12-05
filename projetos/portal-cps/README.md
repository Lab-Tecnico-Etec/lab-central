# Portal CPS — blueprint técnico

> Documento de arquitetura e escopo do repositório [Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web). Projeto acadêmico independente; não representa produto oficial, parceria, integração ou aprovação do Centro Paula Souza.

## Propósito

Plataforma pública para descoberta e apresentação de projetos, portfólios, unidades, eventos, oportunidades e iniciativas de inovação. O Portal é um produto separado do NSA 2.0: banco, autenticação, permissões, contratos e responsabilidades independentes. Não acessa o banco do NSA diretamente.

## Estado atual

- Monorepo público existente.
- Branches main, desenvolvimento e branches de trabalho individuais.
- React + Vite + JavaScript + CSS no frontend.
- Python + FastAPI no backend.
- SQLAlchemy + Alembic com SQLite local e PostgreSQL configurável por DATABASE_URL.
- Primeiras rotas públicas para Showcase, unidades, eventos e oportunidades.
- CI com lint/build do frontend, migrações e testes do backend.
- PR #5 em revisão: https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/pull/5
- CI do PR #5 passou na última execução consultada; integração ainda depende de revisão e merge.

## Arquitetura atual

- frontend/: React + Vite + JavaScript + CSS.
- backend/: FastAPI, SQLAlchemy, Alembic e endpoints HTTP.
- docs/: arquitetura, decisões, governança e documentos comerciais.
- SQLite no desenvolvimento local; PostgreSQL configurável para hospedagem.
- O frontend consome a API HTTP; nunca acessa o banco diretamente.
- Dados atuais são fictícios/demonstrativos. A API pública é somente leitura.
- Ainda não existe painel editorial, autenticação, gestão de permissões ou integração institucional.

```mermaid
flowchart TB
  visitor[Visitante] --> frontend[React + Vite]
  frontend --> api[FastAPI]
  api --> db[(Portal DB: SQLite local / PostgreSQL)]
  editorial[Fluxo editorial futuro] -. após autenticação .-> api
  api -. sem acesso direto .-> nsa[NSA 2.0 - sistema separado]
```

## Rotas previstas

| Rota | Estado |
|---|---|
| / | Home inicial |
| /showcase | Listagem e filtro de projetos |
| /showcase/:slug | Detalhe de projeto |
| /descubra | Listagem demonstrativa de unidades |
| /eventos | Agenda demonstrativa |
| /oportunidades | Listagem demonstrativa |
| /conecta | Página de participação; submissões futuras |
| /memorial | Regras editoriais; sem perfis pessoais publicados |

## Modelo de conteúdo e segurança

Entidades iniciais: Project, Unit, Event e Opportunity. A evolução pode incluir categorias, cursos, perfis institucionais, submissões e Memorial, após requisitos e autorizações.

Não inserir nomes, imagens, vídeos, projetos ou dados reais sem autorização e verificação de direitos. Memorial deve ser curado, com consentimento, créditos, direito de correção/resposta e retirada; não deve ser um ranking de pessoas. A API pública deve expor apenas conteúdo publicado e aprovado.

## Próximos marcos

1. Revisar e integrar PR #5 em desenvolvimento.
2. Instalação e validação nos computadores da equipe.
3. Revisão visual com Arthur e validação de API/banco com Higor e Luca.
4. Completar testes de interface, acessibilidade, paginação, filtros e estados de erro.
5. Implementar autenticação editorial, RBAC, auditoria e painel de publicação antes de permitir escrita.
6. Completar cursos/unidades, Conecta, Memorial e fluxos de submissão.
7. Implantar ambiente de homologação, backup, monitoramento, segurança e política de privacidade.
8. Validar com orientador e obter autorizações institucionais antes de qualquer uso de dados/marcas reais.

## Qualidade

Meta WCAG 2.2 AA, navegação por teclado, foco visível, headings semânticos, texto alternativo, contraste, testes unitários/integrados e Playwright nas rotas principais. CI atual executa ESLint/build e migrações/testes do backend.

## Documentação

- [Governança da equipe](./governanca/equipe-e-permissoes.md)
- [Fluxo operacional](./governanca/fluxo-operacional.md)
- [Manual da equipe](./governanca/manual-da-equipe.md)
- [Manual de uso](./governanca/manual-de-uso.md)

## Limites institucionais

Este projeto é uma proposta acadêmica independente. Não é um produto oficial CPS/ETEC/FATEC. Marcas, sistemas, dados e conteúdo institucional só podem ser usados com autorização apropriada. Não presumir contratação, parceria ou aprovação.
