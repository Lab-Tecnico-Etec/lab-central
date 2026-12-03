# 09 — Plano de testes e qualidade

## Pirâmide de testes

| Camada | Ferramenta de referência | O que validar |
|---|---|---|
| Unitário frontend | Vitest | componentes, hooks e regras puras |
| Integração frontend | Vitest + Testing Library | estados, formulários e navegação |
| E2E | Playwright | login, painel, fluxos essenciais e responsividade |
| Backend unitário | Pytest | serviços, políticas e validações |
| Backend integração | Pytest + PostgreSQL de teste | endpoints, persistência e transações |
| Contrato | OpenAPI/schema tests | DTOs e compatibilidade |
| Segurança | testes negativos + scanners | autorização, dependências, secrets |
| Acessibilidade | axe + revisão manual | teclado, foco, rótulos, contraste |

## Cenários mínimos

1. Login válido e inválido.
2. Usuário anônimo não acessa rotas privadas.
3. Usuário A não consulta recurso de usuário B alterando UUID.
4. Perfil sem permissão recebe 403 ou resposta apropriada.
5. Dados acadêmicos não aparecem na API pública.
6. Projeto não submetido/reprovado não aparece no Portal.
7. Publicação exige decisão editorial e campos públicos autorizados.
8. Paginação e filtros respeitam escopo de autorização.
9. Interface opera em viewport mobile e desktop.
10. Navegação completa por teclado nos fluxos principais.

## Definition of Done

- Critérios de aceitação satisfeitos.
- Testes aplicáveis aprovados no CI.
- Revisão de código por outro integrante.
- Sem segredo ou dado pessoal no diff.
- Acessibilidade básica verificada.
- Documentação e changelog atualizados.
- Funcionalidade classificada como implementada, simulada ou planejada.

## Indicadores

Registrar taxa de sucesso dos testes, defeitos por fluxo, tempo de execução, problemas de acessibilidade e resultados de avaliação de usabilidade. Não inventar métricas; coletar somente durante validação real.
