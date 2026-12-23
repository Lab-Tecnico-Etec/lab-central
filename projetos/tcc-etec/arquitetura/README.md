# Arquitetura técnica do TCC

> Baseline arquitetural proposto para o TCC. Não representa infraestrutura implantada nem integração oficial com o CPS. Diagramas em Mermaid podem ser visualizados pelo GitHub.

## Documentos

- [Visão C4 — contexto e contêineres](01-visao-c4.md)
- [Componentes e responsabilidades](02-componentes.md)
- [Modelo de dados e ERD inicial](03-modelo-dados.md)
- [Fluxos e sequências](04-fluxos-sequencia.md)
- [Segurança, privacidade e permissões](05-seguranca-rbac.md)
- [Implantação e ambientes](06-implantacao.md)
- [Contratos de API e convenções](07-api-contratos.md)
- [Decisões arquiteturais (ADRs)](08-decisoes-arquiteturais.md)
- [Plano de testes e qualidade](09-testes-qualidade.md)
- [Casos de uso](10-casos-de-uso.md)
- [Contrato OpenAPI inicial](openapi-draft.yaml)

## Estado da arquitetura

A arquitetura está em nível de rascunho acadêmico, não baseline aprovado. Os modelos são iniciais e podem estar desatualizados; revisar após descoberta, requisitos, auditoria dos dois repositórios e decisões aprovadas. Não adotar monólito, backend, API, banco ou stack por herança deste documento.

## Regras invariáveis

1. NSA 2.0 e Site Etec Itaquera são aplicações distintas.
2. O Portal não consulta diretamente o banco privado do NSA.
3. Dados reais escolares não entram no protótipo sem autorização institucional, base legal e salvaguardas.
4. Autorização é aplicada no backend; esconder botões no frontend não é segurança.
5. Toda funcionalidade deve indicar se está implementada, simulada ou planejada.
6. JavaScript no frontend; Python no backend. Não adotar TypeScript no escopo definido.


## Correção de escopo — 23/12/2026

O Site Etec Itaquera é uma aplicação pública de uma única unidade. Não modelar diretório de Etecs/Fatecs, catálogo da rede ou serviços centrais do CPS como requisitos do site. A arquitetura de ambos os produtos permanece proposta e deve seguir descoberta, requisitos e validação próprios.
