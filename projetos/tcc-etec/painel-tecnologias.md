# Painel tecnológico — NSA 2.0 e Site Etec Itaquera

> Este painel separa o que foi observado em protótipos, o que existe em branches de desenvolvimento e o que ainda é hipótese. Não é uma decisão de stack nem um atestado de prontidão para produção.

## Produtos

| Produto | Objetivo | Repositório | Estado documental |
|---|---|---|---|
| **NSA 2.0** | Evoluir a experiência do NSA existente no contexto das Etecs | [Lab-Tecnico-Etec/NSA](https://github.com/Lab-Tecnico-Etec/NSA) | Pesquisa, auditoria, requisitos e documentação; sem implementação de produção declarada |
| **Site Etec Itaquera** | Site público de uma unidade específica | [Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web) | Código e documentação em evolução; PR #23 está aberto em draft e a integração em main não deve ser presumida |

Os produtos são independentes. Não compartilhar diretamente banco, sessão, autenticação ou permissões. Integração futura é hipótese condicionada a autorização e contratos próprios.

## 1. NSA 2.0 — protótipo de referência

A cópia de referência está em [prototipo/NSA-teste](https://github.com/Lab-Tecnico-Etec/NSA/tree/main/prototipo/NSA-teste).

A análise estática anteriormente registrada identificou:

- React 18, JavaScript/JSX e Vite.
- React Router para navegação.
- CSS e Lucide React.
- Dados demonstrativos locais.
- Estado de sessão demonstrativo em sessionStorage.

Não foram identificados, naquela análise, backend acadêmico, banco persistente, autenticação real, autorização no servidor ou integração institucional. A análise não equivale a uma execução de testes ou auditoria atual do código.

## 2. Site Etec Itaquera — estado do repositório

O repositório possui branches de desenvolvimento e propostas de implementação. A PR #23 está aberta em draft e direcionada a uma branch de base de desenvolvimento, não deve ser confundida com merge em main.

Antes de declarar a stack consolidada ou a maturidade funcional, auditar a branch que será adotada, package manifests, workflows, API, banco, testes e PRs. Documentos antigos mencionam diferentes combinações de frontend/backend e não devem ser usados como prova de estado atual.

## 3. Tecnologias candidatas — não decisões

| Área | Candidatos para estudo | Situação |
|---|---|---|
| Frontend NSA | React + JavaScript | Preferência/hipótese; validar requisitos |
| Backend NSA | Python + FastAPI ou alternativas | Não selecionado |
| Banco NSA | PostgreSQL ou alternativas | Não selecionado |
| Site Etec Itaquera | Stack observada na branch de implementação a auditar | Não consolidada por este documento |
| Mobile | PWA ou aplicação multiplataforma | Estudo futuro |
| Desktop | Tauri ou outra solução, se houver necessidade | Estudo futuro |
| Testes | Testes unitários, integração, E2E e acessibilidade | Definir após arquitetura |
| CI/CD | GitHub Actions ou alternativa | Auditar workflows atuais |

## 4. Regras de confiabilidade

1. Atualizar tecnologias somente após verificar código, manifests, workflows e ambiente.
2. Marcar cada capacidade como implementada, em desenvolvimento, protótipo, planejada ou não iniciada.
3. Não confundir branch, PR aberta, merge, release, deploy e produção.
4. Não declarar integração oficial sem autorização e evidência.
5. Não usar dados reais de estudantes em protótipos sem autorização e controles aprovados.
6. Revisar este painel após cada auditoria técnica significativa.

## Referências

- [NSA 2.0 — documentação](https://github.com/Lab-Tecnico-Etec/NSA/tree/main/docs)
- [Site Etec Itaquera — código](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web)
- [PR #23 — em draft](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/pull/23)
- [Escopo do Site Etec Itaquera](../site-etec-itaquera/README.md)
