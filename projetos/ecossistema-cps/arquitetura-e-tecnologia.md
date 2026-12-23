# Arquitetura e tecnologias propostas

> Decisões preliminares para discussão. Devem ser validadas por requisitos institucionais, segurança, custos, capacidade de manutenção e infraestrutura disponível.

## Linguagens e aplicações

| Componente | Proposta | Linguagem |
|---|---|---|
| NSA Web | React + Vite | JavaScript/JSX |
| NSA Desktop | Tauri 2 + React | JavaScript/JSX e Rust na camada nativa |
| NSA Mobile inicial | PWA responsiva | JavaScript/JSX |
| Site Etec Itaquera | A definir após auditoria e requisitos | JavaScript conforme preferência atual |
| API do NSA | FastAPI | Python |
| Dados | PostgreSQL | SQL |
| Estilos | CSS | CSS |

**Decisão de linguagem:** JavaScript para interfaces e aplicações web; não adotar TypeScript/TSX neste plano. Usar JSDoc quando contratos e funções precisarem de documentação adicional. Rust fica restrito à camada nativa necessária do Tauri.

A stack e a necessidade de backend/CMS do Site Etec Itaquera ainda devem ser confirmadas por auditoria do código e requisitos. Preferir solução simples e sustentável; não criar backend próprio antes de comprovar necessidade.

## Organização de código sugerida

NSA, em monorepo futuro se fizer sentido:

```text
NSA/
  apps/
    web/
    desktop/
    api/
  packages/
    ui/
    shared/
    config/
  infrastructure/
  docs/
  .github/workflows/
```

Site Etec Itaquera em repositório independente. A stack deve ser confirmada por auditoria da branch de implementação que será adotada; não assumir Next.js, CMS ou backend próprio sem evidência.

## Arquitetura de aplicação

- Começar com monólito modular FastAPI para o NSA.
- Definir domínios e contratos de API.
- Separar dados internos do NSA e conteúdo público do Portal.
- Integrar por APIs explícitas e autorizadas.
- Não compartilhar sessões ou permissões automaticamente.
- Desktop usa a mesma API central; sem banco escolar independente.
- PWA primeiro para mobile; app nativo apenas com necessidade comprovada.

## Dados e segurança

PostgreSQL é proposta inicial. Avaliar armazenamento privado de objetos para documentos e mídia, cache/filas quando houver necessidade, criptografia, backups, logs, observabilidade e recuperação. Dados sensíveis e de menores exigem controles reforçados, minimização e segregação.

## Hospedagem considerada

Proposta anterior: GitHub para código, documentação, CI/CD e releases; Vercel como opção para frontends; Oracle Cloud como opção inicial para API e infraestrutura. Isso não é implantação nem decisão definitiva. Comparar custos, disponibilidade, região, backups, suporte, limites, contratos, segurança e exigências institucionais antes de produção. GitHub Pages serve para documentação/demo estática, não para backend escolar.

## Qualidade e testes

- Vitest e Playwright para frontend.
- Pytest para backend.
- CI em GitHub Actions.
- Revisão de dependências e vulnerabilidades.
- Testes de autorização por papel/unidade.
- Testes de acessibilidade e responsividade.
- Plano de backup e recuperação testado.
- Ambientes separados para desenvolvimento, homologação e produção.

## Requisitos de operação

Definir responsáveis técnicos, suporte, monitoramento, gestão de incidentes, atualização, custos, continuidade, SLA e plano de saída do provedor. Não utilizar dados reais antes de autorização e controles aprovados.


## Correção de escopo — 23/12/2026

A aplicação pública é o site da Etec de Itaquera, não portal geral do CPS. Não dimensionar arquitetura para diretório de unidades, catálogo de cursos da rede ou descoberta nacional. NSA e site permanecem independentes; integração é hipótese condicionada à autorização.
