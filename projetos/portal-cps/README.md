# Portal CPS — blueprint técnico

> Documento de arquitetura e escopo do repositório de implementação [Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web). O repositório foi criado e está público; sua implementação ainda está em preparação. Este blueprint não é uma aplicação executável.

## Propósito

Portal público complementar ao NSA 2.0. Seu foco é descoberta, comunicação, portfólios, projetos, eventos e oportunidades. Não é sistema de gestão escolar e não deve expor dados privados do NSA.

## Escopo inicial sugerido

**MVP acadêmico**
1. Home pública responsiva.
2. Página de apresentação do conceito.
3. Vitrine Showcase com projetos demonstrativos.
4. Página de detalhe do projeto, com autoria e créditos fictícios ou autorizados.
5. Fluxo editorial simples com rascunho, revisão e publicação (pode começar com conteúdo versionado em arquivos).

**Fora do MVP:** diretório institucional real, processos seletivos oficiais, autenticação CPS, integração com sistemas oficiais, oportunidades reais, ranking, Memorial, CMS multiusuário e parcerias empresariais.

## Arquitetura proposta

- Next.js + JavaScript.
- CSS / design tokens documentados; não acoplar o Portal ao código privado do NSA.
- Conteúdo inicial versionado (MD/JSON); avaliar CMS somente quando houver necessidade concreta.
- Publicação estática/ISR conforme necessidades de conteúdo e hospedagem.
- API pública própria/BFF somente quando houver necessidade demonstrada.
- Sem acesso direto ao PostgreSQL do NSA.

```mermaid
flowchart TB
  visitor[Visitante] --> next[Next.js Portal CPS]
  next --> pages[Home / Showcase]
  pages --> content[Camada de conteúdo]
  content --> files[Arquivos versionados]
  content --> cms[CMS futuro, se necessário]
  content --> publicapi[API pública allowlisted, se necessária]
  publicapi --> projection[Projeção pública aprovada]
  projection -. futuro, contrato formal .-> nsa[NSA API]
```

## Rotas do MVP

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
app/
components/
features/
  showcase/
content/
lib/
public/
tests/
README.md
```

## Critérios de aceite do MVP

- Páginas públicas abrem sem login.
- Showcase lista e detalha projetos fictícios ou autorizados.
- Conteúdo em rascunho nunca aparece na área pública.
- Autoria, créditos, alt text e licença aparecem corretamente.
- Layout funciona em mobile e desktop.
- Nenhuma informação privada do NSA é exposta.
- Build e testes são reproduzíveis.

## Repositório de implementação

- Código: [Lab-Tecnico-Etec/Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web) — público.
- Branch padrão observada: `main`.
- Branch de integração criada: `desenvolvimento`.
- README e brief de design inicial estão no repositório.
- A existência de branches não significa que regras de proteção, CI ou permissões de equipe já estejam configuradas.

## Governança da equipe

- [Governança da equipe e responsabilidades](./governanca/equipe-e-permissoes.md)
- [Fluxo operacional e gestão de entregas](./governanca/fluxo-operacional.md)
- [Manual de uso da equipe](./governanca/manual-da-equipe.md)

## Pendências de configuração

- Confirmar o username GitHub do Arthur e convidá-lo com permissão adequada.
- Confirmar o acesso de Higor, Bianca e Fred conforme a participação aprovada.
- Configurar proteção de `main` e regras de PR compatíveis com o plano da organização.
- Criar CI com lint, testes e build após a fundação técnica.
- Decidir CMS, hospedagem e domínio somente quando houver necessidade e autorização.
- Validar a proposta com equipe e orientador.
