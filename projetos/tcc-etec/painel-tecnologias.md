# Painel tecnológico do TCC — NSA 2.0 + Site Etec Itaquera

> Painel de acompanhamento técnico. Distingue tecnologias já presentes nos repositórios da arquitetura planejada. Não confundir ferramenta proposta com tecnologia implementada.

## Projetos centrais

| Projeto | Papel no TCC | Repositório | Estado verificável |
|---|---|---|---|
| **NSA 2.0** | Plataforma interna de gestão e acompanhamento escolar | [Lvc4br/NSA-teste](https://github.com/Lvc4br/NSA-teste) | Protótipo frontend React/Vite com dados simulados; sem backend ou banco real |
| **Site Etec Itaquera** | Site público da Etec de Itaquera | [Lab-Tecnico-Etec/Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web) | Repositório existente; stack e maturidade devem ser auditadas no estado atual antes de serem declaradas |

Os produtos são complementares, mas independentes: NSA concentra informações internas e protegidas; Site Etec Itaquera apresenta conteúdo público autorizado. Não compartilhar diretamente banco, sessão ou permissões. Integrações futuras devem ocorrer por APIs explícitas e autorizadas.

## 1. NSA 2.0 — tecnologias do protótipo atual

**Implementado no protótipo**

| Camada | Linguagem / tecnologia | Uso verificado |
|---|---|---|
| Interface | JavaScript (ES Modules) | Lógica da aplicação |
| Interface | JSX | Componentes React |
| Framework UI | React 18 | Interface SPA |
| Build/dev server | Vite 6 | Desenvolvimento e build |
| Rotas | React Router DOM 7 | Navegação |
| Estilo | CSS | Estilos globais e responsividade |
| Ícones | Lucide React | Ícones da interface |
| Runtime / pacotes | Node.js + npm | Scripts, dependências e testes |
| Testes | Node.js Test Runner | Testes de dados simulados e limites de segurança |
| CI | GitHub Actions | Build e testes |

**O que existe:** telas de demonstração, navegação SPA, layout, alternância de perfis simulados e dados locais em src/services/mock/mockData.js.

**O que ainda não existe:** autenticação real, autorização no servidor, API acadêmica, banco de dados, persistência escolar, integração oficial ou trilha de auditoria real. sessionStorage é apenas estado demonstrativo.

## 2. Site Etec Itaquera — tecnologias do repositório

O histórico de implementação registra React/Vite e backend Python/FastAPI em diferentes etapas. Isso não comprova o estado atual; confirmar código, branches, PRs e CI antes de afirmar tecnologias ou maturidade.

**Implementação em andamento**

| Camada | Linguagem / tecnologia | Uso verificado |
|---|---|---|
| Frontend | JavaScript + JSX | Aplicação React |
| UI | React 19 | Componentes e páginas |
| Build/dev server | Vite 6 | Desenvolvimento e build |
| Estilo | CSS | Layout e responsividade |
| Qualidade frontend | ESLint 9 | Lint |
| Backend | Python 3.11+ | API |
| API | FastAPI | Endpoints públicos e editoriais |
| ORM | SQLAlchemy 2 | Modelos e acesso a dados |
| Migrações | Alembic | Evolução versionada do banco |
| Banco local | SQLite | Desenvolvimento e testes |
| Banco configurável | PostgreSQL + psycopg 3 | Ambiente PostgreSQL |
| Autenticação | PyJWT + pwdlib/Argon2id | JWT curto e hash de senha |
| Validação / testes | Pydantic, Pytest, HTTPX | Contratos e testes de API |
| CI | GitHub Actions | Lint/build, migrações e testes |

**Implementado na branch feat/mvp-completo:** API pública, autenticação inicial, papéis editoriais, painel web inicial em /admin, CRUD editorial de projetos/unidades/cursos/eventos/oportunidades, revisão/publicação, auditoria inicial, submissões com moderação e retirada por token. A CI da versão consultada passou na [execução registrada](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/actions/runs/47468953275).

**Ainda em desenvolvimento:** revisão de segurança do fluxo de autenticação, rotação/revogação de sessões, testes E2E, auditoria de acessibilidade, operações de produção, homologação PostgreSQL e validação institucional. O PR #12 permanece em revisão e não foi integrado.

## 3. Arquitetura-alvo proposta para o NSA 2.0

**Planejado — não implementado**

| Área | Proposta | Estado |
|---|---|---|
| Web | React + Vite + JavaScript | Evolução do protótipo |
| Desktop | Tauri 2 + React; Rust na camada nativa | Planejado |
| Mobile | PWA responsiva inicialmente | Planejado |
| API | Python + FastAPI | Planejado |
| Banco | PostgreSQL + SQL | Planejado |
| Estilo | CSS | Protótipo já utiliza CSS |
| Testes futuros | Vitest / Playwright / Pytest | A validar por módulo |
| CI/CD | GitHub Actions | Workflow atual cobre build/testes do protótipo |

A arquitetura deve começar como monólito modular. Desktop e web devem consumir a mesma API central. Mobile começa como PWA; aplicativo nativo só se houver necessidade comprovada.

## 4. Ferramentas transversais do TCC

| Ferramenta | Finalidade | Aplicação |
|---|---|---|
| Git + GitHub | Versionamento, PRs, issues e colaboração | Ambos |
| GitHub Actions | Integração contínua | Ambos, pipelines distintos |
| VS Code | Desenvolvimento | Ferramenta de trabalho |
| Markdown | Documentação técnica e acadêmica | Central e repositórios |
| OpenAPI / Swagger UI | Documentação e inspeção de contratos HTTP | API Portal; alvo para API NSA |
| SQLite | Banco local | Site Etec Itaquera |
| PostgreSQL | Banco relacional a validar para homologação/produção | Site Etec Itaquera configurável; alvo NSA |
| Node.js / npm | Ambiente frontend e testes JS | Ambos |
| Python / pip | Ambiente backend | Portal atual; NSA planejado |

Não marcar Canva, Figma, Oracle Cloud, Vercel, Docker ou serviços externos como infraestrutura de produção sem implantação confirmada.

## 5. Matriz de maturidade

| Capacidade | NSA 2.0 | Site Etec Itaquera |
|---|---|---|
| Interface web | Protótipo | MVP público e painel editorial inicial em desenvolvimento |
| API própria | Não implementada | Implementada, expansão em andamento |
| Banco real | Não implementado | SQLite local / PostgreSQL configurável |
| Autenticação real | Não implementada | Primeira versão no PR #12 |
| RBAC | Não implementado | Papéis iniciais no PR #12 |
| Fluxo editorial | Não aplicável ao protótipo | Projetos, unidades, cursos, eventos e oportunidades em primeira versão |
| Testes | Node test runner | Pytest + ESLint/build |
| CI | GitHub Actions | GitHub Actions |
| Produção / dados reais | Não preparado/autorizado | Não preparado/autorizado |

## 6. Regras para manter o painel confiável

1. Atualizar tecnologias somente quando aparecerem no código, dependências, workflows ou ambiente realmente usado.
2. Identificar cada item como implementado, em desenvolvimento ou planejado.
3. Não confundir protótipo, MVP, homologação e produção.
4. Registrar versões nos arquivos de dependências e evitar duplicação manual.
5. Não registrar segredos ou dados pessoais de estudantes.
6. Revisar o painel a cada entrega importante do TCC.

## Repositórios e documentação

- [NSA 2.0 — protótipo](https://github.com/Lvc4br/NSA-teste)
- [Site Etec Itaquera Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web)
- [Visão do ecossistema](../ecossistema-cps/README.md)
- [Arquitetura proposta](../ecossistema-cps/arquitetura-e-tecnologia.md)
- [Documentação técnica do TCC](README.md)


## Correção de escopo — 23/12/2026

O produto público é o site da Etec de Itaquera, não um portal geral do CPS ou da rede. O estado de implementação deve ser novamente auditado; este painel contém snapshots históricos e não serve como prova atual de PR, branch, CI, autenticação ou deploy.
