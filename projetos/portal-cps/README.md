# Portal CPS — blueprint técnico

> Documento de arquitetura para o futuro repositório de implementação. O repositório próprio ainda não foi criado; este blueprint não é uma aplicação executável.

## Propósito

Portal público complementar ao NSA 2.0. Seu foco é descoberta, comunicação, portfólios, projetos, eventos e oportunidades. Não é sistema de gestão escolar e não deve expor dados privados do NSA.

## Escopo inicial sugerido

**MVP acadêmico**
1. Home pública responsiva.
2. Página institucional de apresentação do conceito.
3. Vitrine Showcase com projetos demonstrativos.
4. Página de detalhe do projeto, com autoria e créditos autorizados.
5. Fluxo editorial simples com rascunho, revisão e publicação (pode começar com conteúdo versionado em arquivos).

**Fora do MVP:** diretório institucional real, processos seletivos oficiais, autenticação CPS, integração com sistemas oficiais, oportunidades reais, ranking, Memorial, CMS multiusuário e parcerias empresariais.

## Arquitetura proposta

- Next.js + JavaScript.
- CSS / design tokens compartilhados em documentação; não acoplar o Portal ao código privado do NSA.
- Conteúdo inicial versionado (MD/JSON) ou CMS existente, a decidir após levantamento.
- Publicação estática/ISR conforme necessidades de conteúdo e hosting.
- API pública própria/BFF somente quando houver necessidade demonstrada.
- Sem acesso direto ao PostgreSQL do NSA.

```mermaid
flowchart TB
  visitor[Visitante] --> next[Next.js Portal CPS]
  next --> pages[Home / Descubra / Showcase]
  pages --> content[Camada de conteúdo]
  content --> cms[CMS ou arquivos versionados]
  content --> publicapi[API pública allowlisted]
  publicapi --> projection[Projeção pública aprovada]
  projection -. futuro, contrato formal .-> nsa[NSA API]
```

## Rotas candidatas

| Rota | Conteúdo | Prioridade |
|---|---|---|
| / | Apresentação e destaques | MVP |
| /showcase | Listagem de projetos | MVP |
| /showcase/[slug] | Detalhe e créditos do projeto | MVP |
| /descubra | Explorar cursos/unidades | Futuro |
| /eventos | Agenda e eventos | Futuro |
| /oportunidades | Programas e oportunidades | Futuro |
| /conecta | Desafios e organizações parceiras | Futuro |
| /memorial | Histórias e legado | Futuro |

## Modelo de conteúdo

```json
{
  "slug": "projeto-demonstrativo",
  "title": "Projeto demonstrativo",
  "summary": "Resumo público.",
  "description": "Descrição detalhada.",
  "status": "published",
  "authors": [
    { "displayName": "Nome autorizado", "contribution": "Design e prototipagem" }
  ],
  "media": [
    { "src": "/images/projeto.webp", "alt": "Descrição da imagem", "license": "CC BY 4.0" }
  ],
  "publishedAt": "2026-12-03T12:00:00Z"
}
```

Não inserir nomes, imagens, vídeos ou trabalhos reais sem autorização e verificação dos direitos aplicáveis. Não usar dados escolares privados como conteúdo editorial.

## Fluxo editorial

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Submitted
  Submitted --> InReview
  InReview --> ChangesRequested
  ChangesRequested --> Draft
  InReview --> Approved
  Approved --> Published
  Published --> Unpublished
  Published --> Archived
```

Toda publicação deve ter autor identificado, revisão, autorização/consentimento quando aplicável, licença dos materiais e histórico de alterações.

## Acessibilidade e qualidade

- Meta WCAG 2.2 AA.
- Navegação por teclado, foco visível, headings semânticos, alt text e contraste.
- SEO técnico e metadados por página.
- Testes unitários, componentes e Playwright para rotas principais.
- Não declarar selo institucional ou vínculo oficial sem autorização.

## Organização inicial sugerida

```text
portal-cps/
  app/
  components/
  features/
    showcase/
    discovery/
  content/
  lib/
  public/
  tests/
  README.md
```

## Critérios de aceite do MVP

- Páginas públicas abrem sem login.
- Showcase lista e detalha projetos fictícios autorizados.
- Conteúdo em rascunho nunca aparece na área pública.
- Autoria, créditos, alt text e licença aparecem corretamente.
- Layout funciona em mobile e desktop.
- Nenhuma informação privada do NSA é exposta.
- Build e testes são reproduzíveis.

## Governança da equipe

A composição inicial, responsabilidades, matriz de decisão e proposta de permissões estão documentadas em [Governança da equipe — Portal CPS](./governanca/equipe-e-permissoes.md). O processo de planejamento, execução, revisão, aceite e acompanhamento está em [Fluxo operacional e gestão de entregas](./governanca/fluxo-operacional.md). O guia prático para os integrantes está no [Manual de uso da equipe](./governanca/manual-da-equipe.md). As instruções práticas para os integrantes estão no [Manual de uso da equipe](./governanca/manual-de-uso.md).

## Pendências para criação do repositório

- Criar `Lab-Tecnico-Etec/Portal-CPS` (ou nome aprovado pela equipe).
- Definir owner, permissões, branch protection e CODEOWNERS.
- Escolher CMS ou conteúdo versionado.
- Definir CI, hosting e domínio somente após avaliar custo e autorização.
