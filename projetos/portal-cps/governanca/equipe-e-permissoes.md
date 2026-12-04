# Governança da equipe — Portal CPS

**Projeto:** Portal CPS Web  
**Organização:** Lab-Tecnico-Etec  
**Versão:** 1.2  
**Estado:** Proposta operacional inicial — depende da confirmação dos integrantes e da configuração efetiva das permissões.

## 1. Objetivo e limites

Este documento define responsabilidades, decisões, revisão e permissões recomendadas para a equipe inicial do Portal CPS. Ele organiza o trabalho acadêmico e não concede permissões automaticamente no GitHub. Também não representa aprovação da ETEC, parceria ou autorização institucional do Centro Paula Souza.

## 2. Estrutura hierárquica e composição da equipe

A equipe adota uma estrutura hierárquica com três níveis de responsabilidade. Luca é o responsável geral e líder do projeto. Higor e Arthur respondem diretamente à coordenação e lideram suas respectivas áreas. Bianca e Fred atuam no nível de execução e apoio, recebendo orientação conforme a frente de trabalho.

```text
Luca — Coordenação geral / responsável pelo projeto
├── Higor — Liderança técnica: Backend e API
│   └── Bianca — Desenvolvimento backend (em conjunto com Higor)
├── Arthur — Liderança de produto/interface: UI/UX, identidade visual e Frontend
│   ├── Bianca — Desenvolvimento frontend (em conjunto com Arthur)
│   └── Fred — Apoio em pesquisa de usuários e usabilidade
└── Fred — Documentação e pesquisa (alinhamento direto com Luca)
```

Bianca e Fred podem colaborar com mais de uma liderança. A orientação funcional depende da tarefa: Bianca segue os padrões de Arthur no frontend e de Higor no backend; Fred alinha documentação e pesquisa com Luca e apoia Arthur em UI/UX. Essa colaboração cruzada não altera a hierarquia geral nem cria subordinação exclusiva a uma única pessoa.

| Integrante | Responsabilidades | Papel hierárquico |
|---|---|---|
| Luca | Coordenação geral; banco de dados; revisão e validação; documentação e pesquisa | Líder geral e responsável pelo projeto |
| Higor | Backend; API | Liderança técnica, subordinada à coordenação geral |
| Arthur | UI/UX; identidade visual; frontend | Liderança de produto/interface, subordinada à coordenação geral |
| Bianca | Frontend; backend | Desenvolvimento, sob orientação técnica de Arthur ou Higor conforme a tarefa |
| Fred | Documentação e pesquisa; apoio em UI/UX | Pesquisa/documentação, alinhamento com Luca e apoio a Arthur em UX |

### Como resolver as responsabilidades compartilhadas

- **UI/UX e identidade visual:** Arthur é o responsável principal por direção visual, sistema de design e decisões de interface. Fred contribui com pesquisa, arquitetura da informação, conteúdo, referências e avaliação de usabilidade.
- **Frontend:** Arthur lidera padrões e integração visual. Bianca implementa funcionalidades e componentes em conjunto com Arthur.
- **Backend:** Higor lidera arquitetura, regras de negócio e padrões de serviço. Bianca implementa funcionalidades backend em alinhamento com Higor.
- **API:** Higor é responsável pelos contratos e decisões de API. Bianca pode implementar endpoints e integrações conforme as tarefas acordadas; Arthur consome os contratos no frontend.
- **Documentação e pesquisa:** Fred lidera requisitos, pesquisa de referências e documentação funcional. Luca também contribui, especialmente com documentação técnica, decisões arquiteturais, acompanhamento, rastreabilidade e pesquisa necessária à coordenação. Responsáveis técnicos validam a precisão do que descreve suas áreas.
- **Banco de dados:** Luca lidera modelagem e governança de dados quando o MVP realmente exigir banco próprio. Higor valida compatibilidade com backend, migrations e persistência.
- **Revisão e validação:** Luca coordena o aceite geral, mas não deve ser o único revisor. Alterações devem receber revisão independente de alguém habilitado na área, preferencialmente diferente do autor.

## 3. Responsabilidades e entregáveis por integrante

### 3.1 Luca — Chefe do projeto e coordenação geral; banco de dados, revisão/validação, documentação e pesquisa

**Responsabilidades**
- Definir e acompanhar escopo, prioridades, roadmap, dependências e riscos.
- Distribuir tarefas, facilitar decisões e remover bloqueios.
- Coordenar arquitetura e integração entre frontend, backend, API e conteúdo.
- Liderar a modelagem do banco de dados somente se houver requisito comprovado de persistência própria; avaliar integridade, migrations, backups e ambientes.
- Coordenar critérios de aceite, revisão geral, testes integrados e preparação de releases.
- Produzir e revisar documentação técnica, decisões arquiteturais, atas, relatórios e rastreabilidade.
- Contribuir com pesquisa e levantamento de requisitos, em conjunto com Fred.
- Comunicar decisões, riscos e andamento à equipe e ao orientador.

**Entregáveis**
- Backlog priorizado, plano de trabalho e registro de decisões.
- Modelo de dados e migrations, se necessários.
- Critérios de aceite, checklists de validação e relatórios de integração.
- Documentação técnica e de governança.

**Limites**
- A coordenação não substitui a autoria técnica de Arthur, Higor, Bianca ou Fred.
- Não criar banco de dados apenas por conveniência: primeiro avaliar conteúdo versionado ou CMS.
- Não aprovar sozinho uma alteração de sua própria autoria.

### 3.2 Arthur — Liderança de UI/UX, identidade visual e frontend

**Responsabilidades**
- Definir fluxos, arquitetura da informação em conjunto com Fred, wireframes e protótipos.
- Liderar identidade visual, tipografia, cores, espaçamentos, design tokens e componentes.
- Definir padrões de responsividade, acessibilidade e estados de interação.
- Liderar a implementação frontend em Next.js, JavaScript e CSS conforme arquitetura aprovada.
- Implementar e revisar componentes/páginas com Bianca.
- Alinhar consumo de API e conteúdo com Higor e Luca.

**Entregáveis**
- Protótipos e fluxos prioritários.
- Guia visual, tokens e especificação de componentes.
- Páginas e componentes frontend.
- Critérios de aceite visual, responsivo e acessível.

**Limites**
- Não declarar identidade como marca oficial do CPS sem autorização.
- Verificar direitos de imagens, logotipos e materiais de terceiros.
- Alinhar mudanças de interface que alterem escopo ou contratos com os responsáveis.

### 3.3 Higor — Liderança técnica de backend e API

**Responsabilidades**
- Avaliar a necessidade real de backend próprio e propor a solução adequada ao MVP.
- Liderar arquitetura de serviços, regras de negócio, validação, erros, logs e configuração segura.
- Liderar desenho, documentação e implementação dos contratos/endpoints de API.
- Trabalhar com Bianca na implementação backend e com Arthur na integração frontend.
- Validar persistência, migrations e integridade em conjunto com Luca.
- Definir autenticação/autorização apenas quando houver requisito legítimo.
- Criar testes unitários e de integração e orientar padrões de segurança.

**Entregáveis**
- Decisão arquitetural de backend e justificativa.
- Serviços, endpoints e contratos aprovados.
- Especificação OpenAPI quando aplicável.
- Testes automatizados e instruções de execução.

**Limites**
- Não criar API, autenticação ou banco sem requisito validado.
- Não integrar sistemas oficiais sem autorização expressa.
- Não armazenar dados pessoais reais de estudantes no protótipo.
- Nunca commitar segredos ou credenciais.

### 3.4 Fred — Documentação e pesquisa; apoio em UI/UX

**Responsabilidades**
- Liderar levantamento de requisitos, pesquisa de referências e análise de soluções.
- Registrar fontes, datas, premissas e distinção entre fatos, hipóteses e propostas.
- Produzir documentação funcional, histórias de usuário, manuais e relatórios.
- Manter rastreabilidade entre requisitos, tarefas, testes e entregas.
- Apoiar UI/UX com pesquisa de públicos, arquitetura da informação, conteúdo e testes de usabilidade.
- Trabalhar com Arthur para transformar achados de pesquisa em melhorias de experiência.
- Trabalhar com Luca para manter documentos do projeto coerentes com decisões e escopo.

**Entregáveis**
- Requisitos e histórias de usuário.
- Matriz de requisitos e critérios de aceite.
- Pesquisa de referências e fontes verificáveis.
- Documentação funcional, manual e relatórios de usabilidade.
- Registro de pendências e decisões.

**Limites**
- Não apresentar parceria, integração ou autorização como confirmada sem evidência.
- Informações institucionais devem ter fonte verificável e data de consulta.
- Mudanças técnicas devem ser validadas pelo responsável da área correspondente.

### 3.5 Bianca — Desenvolvimento frontend e backend (full-stack), sob orientação das lideranças de área

**Responsabilidades**
- Implementar funcionalidades frontend em colaboração com Arthur e seguindo o sistema visual acordado.
- Implementar funcionalidades backend em colaboração com Higor e seguindo a arquitetura e os contratos acordados.
- Integrar telas, serviços e APIs conforme Issues atribuídas.
- Criar e manter testes relacionados às próprias entregas.
- Documentar decisões locais, limitações e instruções necessárias à manutenção.
- Participar de revisões de código e comunicar riscos/dependências entre camadas.

**Entregáveis**
- Componentes, páginas e fluxos frontend.
- Serviços, rotas ou integrações backend atribuídos.
- Testes e documentação das funcionalidades implementadas.
- Pull Requests pequenos, rastreáveis e com evidências de validação.

**Limites**
- Bianca atua nas duas frentes, mas decisões de padrão/arquitetura permanecem alinhadas com Arthur (frontend) e Higor (backend/API).
- Não alterar contratos, schema ou arquitetura transversal sem discutir com os responsáveis e Luca.
- Não aprovar sozinha PRs de sua própria autoria.

## 4. Matriz de responsabilidades

| Área | Liderança/responsável | Colaboração |
|---|---|---|
| Coordenação e planejamento | Luca | Toda a equipe |
| UI/UX e identidade visual | Arthur | Fred e Luca |
| Frontend | Arthur | Bianca; Luca na integração |
| Backend | Higor | Bianca; Luca na integração |
| API | Higor | Bianca na implementação; Arthur no consumo; Luca na revisão de integração |
| Banco de dados | Luca | Higor |
| Documentação e pesquisa | Fred | Luca; responsáveis técnicos validam suas áreas |
| Testes e qualidade | Compartilhado; Luca coordena | Autor testa; outro integrante revisa |
| Segurança e privacidade | Higor na implementação; Luca na governança | Toda a equipe |
| Conteúdo editorial | Fred na pesquisa/documentação | Luca valida escopo; Arthur apresentação |

## 5. Matriz de decisão

| Decisão | Propõe/lidera | Consulta obrigatória |
|---|---|---|
| Escopo, prioridades e roadmap | Luca | Toda a equipe; orientador quando aplicável |
| Design system e experiência | Arthur | Fred, Bianca e Luca |
| Padrões e arquitetura frontend | Arthur | Bianca e Luca |
| Backend e regras de negócio | Higor | Bianca e Luca |
| Contratos e endpoints de API | Higor | Bianca, Arthur e Luca |
| Schema e migrations | Luca | Higor e Bianca |
| Requisitos, pesquisa e documentação funcional | Fred | Luca e área relacionada |
| Documentação técnica | Responsável técnico da área; Luca coordena | Fred revisa clareza e consistência |
| Aceite geral e release | Luca coordena | Responsáveis pelas áreas alteradas; CI e revisão obrigatória |

Decisões que afetem privacidade, dados pessoais, segurança, orçamento, autorização institucional ou escopo formal do TCC devem ser escaladas ao orientador ou responsável competente.

## 6. Permissões recomendadas no GitHub

As permissões abaixo são uma proposta de configuração, não uma descrição de acessos já concedidos.

| Integrante | Acesso recomendado | Escopo de atuação |
|---|---|---|
| Luca | Maintain; Admin somente se necessário e autorizado pelo owner | Liderança geral, coordenação, banco de dados, documentação, integração e validação |
| Arthur | Write | Liderança de frontend, UI/UX e identidade visual |
| Higor | Write | Liderança de backend e API |
| Bianca | Write | Implementações frontend e backend atribuídas pelas lideranças |
| Fred | Write ou Triage, conforme necessidade de edição | Documentação, pesquisa, conteúdo e apoio UI/UX |

**Princípios de permissão**
- Usar menor privilégio necessário; não conceder Admin a todos.
- Acesso Write não significa permissão para ignorar revisão ou proteção de branch.
- Configurar regras de proteção/Rulesets para bloquear push direto em main, exigir Pull Request e CI.
- Exigir ao menos uma aprovação de pessoa diferente do autor; para mudanças sensíveis, exigir revisão do responsável técnico da área.
- CODEOWNERS pode sugerir revisores por pasta, mas só funciona como exigência quando combinado com regras de proteção compatíveis.
- Se o plano/organização não permitir restrições por branch para cada pessoa, usar equipes, CODEOWNERS e revisão obrigatória, sem prometer isolamento técnico que o GitHub não oferece.
- O owner da organização/repositório mantém a administração e configura os acessos reais.

## 7. Branches e fluxo de trabalho

Estrutura planejada:
- main: publicação estável.
- desenvolvimento: integração.
- frontend/01 e frontend/02.
- backend/01 e backend/02.
- banco-de-dados/01 e banco-de-dados/02.
- api/01 e api/02.

As branches 01 e 02 representam frentes/ciclos de trabalho, não versões do produto. Releases devem usar tags, por exemplo v1.0.0.

Recomenda-se criar branches curtas por tarefa a partir da frente correspondente, por exemplo feature/frontend-showcase-card ou fix/api-validation, e integrar por Pull Request. Não fazer push direto em main; proteger também desenvolvimento.

**Fluxo obrigatório**
1. Criar Issue com contexto, responsável, dependências e critérios de aceite.
2. Confirmar área e branch de destino.
3. Criar branch de tarefa.
4. Implementar em commits pequenos.
5. Executar lint, testes e build aplicáveis.
6. Abrir Pull Request vinculado à Issue.
7. Solicitar revisão independente, preferencialmente do responsável técnico da área.
8. Resolver comentários e registrar evidências.
9. Integrar em desenvolvimento após aprovação e CI verde.
10. Validar a integração e promover para main por PR/release aprovado.

## 8. Padrão de Issues e Pull Requests

Toda Issue deve registrar:
- problema/contexto e resultado esperado;
- responsável e área;
- critérios de aceite verificáveis;
- dependências, riscos e arquivos/partes afetadas;
- testes e documentação esperados.

Todo Pull Request deve registrar:
- resumo e Issue relacionada;
- branch de origem e destino;
- como testar e resultado dos testes;
- capturas de tela para alterações visuais;
- alterações de documentação, API ou banco;
- riscos, migrações e impactos de compatibilidade.

## 9. Comunicação e acompanhamento

- Issues e Projects são a fonte oficial do trabalho; chat não deve ser a única fonte de requisitos.
- Cada integrante informa entregas, próximo passo e bloqueios na periodicidade combinada.
- Registrar decisões técnicas e mudanças de escopo.
- Confirmar disponibilidade antes de atribuir tarefas e renegociar prazos quando necessário.
- Revisar a distribuição de carga entre as lideranças e os integrantes de execução, evitando concentração excessiva em Luca, Arthur ou Higor.

## 10. Qualidade, segurança e privacidade

- Usar dados fictícios ou expressamente autorizados; não usar dados escolares privados no protótipo.
- Não commitar senhas, tokens, chaves ou arquivos de ambiente com segredos.
- Verificar licenças e autorizações de textos, imagens, logotipos e projetos publicados.
- Testar rotas, responsividade, acessibilidade e estados de erro.
- Manter testes, lint e build automatizados na CI.
- Documentar mudanças de API e migrations.
- Meta de acessibilidade: WCAG 2.2 AA, dentro do escopo e capacidade do projeto.
- Não afirmar vínculo oficial, parceria ou integração institucional sem autorização verificável.

## 11. Ratificação e revisão

Antes de considerar esta governança ratificada, cada integrante deve confirmar sua função, disponibilidade, entregáveis e acessos necessários. A equipe deve revisar a distribuição após o primeiro ciclo de trabalho e ajustar responsabilidades se houver sobrecarga ou mudança de disponibilidade.

**Estado atual:** estrutura hierárquica consolidada conforme orientação do responsável pelo projeto: Luca na liderança geral; Higor e Arthur como lideranças de área; Bianca e Fred no nível de execução e apoio, com colaboração cruzada conforme as tarefas. As permissões efetivas ainda precisam ser configuradas no GitHub; a concordância dos integrantes ainda precisa ser registrada.
