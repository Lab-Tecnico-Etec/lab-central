# 08 — Registros de decisões arquiteturais (ADR)

## ADR-001 — Separação NSA e Site Etec Itaquera

**Status:** Proposto / adotado como princípio do projeto.  
**Decisão:** aplicações e responsabilidades separadas, com contratos explícitos.  
**Motivo:** proteger dados privados e manter o Site público desacoplado.  
**Consequência:** autenticação, deploy e persistência podem ser independentes; integração exige API controlada.

## ADR-002 — JavaScript no frontend

**Status:** Direção definida pela equipe.  
**Decisão:** JavaScript é a preferência atual para interfaces. Frameworks e arquitetura de cada produto permanecem pendentes de auditoria e comparação; não há decisão de Next.js para o Site Etec Itaquera.  
**Consequência:** usar JSDoc para contratos complexos e validação runtime para entradas externas.

## ADR-003 — Backend monólito modular

**Status:** Proposto.  
**Decisão:** FastAPI em monólito modular para o primeiro incremento.  
**Motivo:** reduzir complexidade operacional e facilitar entrega acadêmica.  
**Consequência:** módulos e limites claros; microsserviços somente com justificativa futura.

## ADR-004 — PostgreSQL

**Status:** Proposto.  
**Decisão:** PostgreSQL como banco relacional do NSA.  
**Consequência:** migrations versionadas; constraints e isolamento por vínculo/unidade.

## ADR-005 — Conteúdo público editorializado

**Status:** Proposto.  
**Decisão:** Portal recebe somente projeções públicas aprovadas; CMS ainda a escolher.  
**Consequência:** submissão não publica automaticamente; revisar autoria, consentimento e licenças.

## ADR-006 — Protótipo sem dados reais

**Status:** Obrigatório para o escopo atual.  
**Decisão:** fixtures e contas sintéticas.  
**Consequência:** demonstração acadêmica não se conecta a registros escolares reais.

## ADR-007 — Escopo de TCC incremental

**Status:** Pendente de aprovação do orientador.  
**Decisão proposta:** priorizar autenticação de teste, painel, fluxo acadêmico demonstrativo e Showcase público simples.  
**Consequência:** ranking, Memorial, integrações institucionais, NFC e multiunidade em escala permanecem fora do MVP.
