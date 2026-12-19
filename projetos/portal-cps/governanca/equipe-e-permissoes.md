# Governança da equipe — Portal CPS

**Projeto:** Portal CPS Web  
**Organização:** Lab-Tecnico-Etec  
**Versão:** 1.7  
**Estado:** Proposta operacional inicial — depende da confirmação dos integrantes e da configuração efetiva das permissões.

## 1. Objetivo e limites

Este documento define responsabilidades, decisões, revisão e permissões recomendadas para a equipe inicial do Portal CPS. Ele organiza o trabalho acadêmico e não concede permissões automaticamente no GitHub. Também não representa aprovação da ETEC, parceria ou autorização institucional do Centro Paula Souza.

## 2. Estrutura hierárquica e composição da equipe

A equipe adota uma estrutura hierárquica com três níveis de responsabilidade. Luca é o responsável geral e líder do projeto. Higor e Arthur respondem diretamente à coordenação e lideram suas respectivas áreas. Bianca e Fred atuam no nível de execução e apoio, recebendo orientação conforme a frente de trabalho.

```text
Luca — Coordenação geral / responsável pelo projeto
├── Arthur — Chefe de Design: coordenação de design e decisões visuais
│   ├── Bianca — Desenvolvimento frontend (em conjunto com Arthur)
│   └── Fred — Apoio em pesquisa de usuários e usabilidade
└── Higor — Chefe de Backend e API: arquitetura, serviços e dependências técnicas do banco
    ├── Bianca — Desenvolvimento backend (em conjunto com Higor)
    └── Luca — Banco de dados e apoio técnico ao backend
```

Arthur é o chefe de Design: coordena a produção visual, organiza propostas e conduz as discussões de design com Luca e a equipe. As decisões de design devem considerar a discussão coletiva e o alinhamento com a direção geral do projeto; Luca mantém a responsabilidade final pelo escopo e coerência do produto. Higor é o chefe de Backend e API: coordena arquitetura, serviços e dependências técnicas que o backend possui em relação ao banco de dados. Luca lidera o banco de dados e trabalha com Higor para definir schema, persistência, migrations e integração. Bianca e Fred colaboram transversalmente: Bianca segue a orientação de Arthur no frontend e de Higor no backend; Fred alinha documentação e pesquisa com Luca e apoia Arthur em pesquisa de UX.

| Integrante | Responsabilidades | Papel hierárquico |
|---|---|---|
| Luca | Coordenação geral; banco de dados; revisão e validação; documentação e pesquisa | Líder geral e responsável pelo projeto |
| Higor | Backend; API; coordenação das dependências técnicas do banco para o backend | Chefe de Backend, subordinado à coordenação geral |
| Arthur | Design, UI/UX, identidade visual e coordenação da frente de design; colaboração no frontend | Chefe de Design, subordinado à coordenação geral |
| Bianca | Frontend; backend; conhecimentos em Banco de Dados | Desenvolvimento full-stack e colaboração em tarefas de DB, sob alinhamento com Arthur, Higor e Luca conforme a área |
| Fred | Documentação e pesquisa; apoio em UI/UX | Pesquisa/documentação, alinhamento com Luca e apoio a Arthur em UX |

### Como resolver as responsabilidades compartilhadas

- **Design, UI/UX e identidade visual:** Arthur é o chefe de Design. Coordena a produção visual, organiza alternativas e conduz as discussões com Luca e a equipe. Fred contribui com pesquisa, arquitetura da informação, conteúdo, referências e avaliação de usabilidade. A equipe pode discutir e propor; Luca responde pela coerência com a direção geral e pelo escopo do projeto.
- **Frontend:** Arthur lidera padrões e integração visual. Bianca implementa funcionalidades e componentes em conjunto com Arthur.
- **Backend:** Higor lidera arquitetura, regras de negócio e padrões de serviço. Bianca implementa funcionalidades backend em alinhamento com Higor.
- **API:** Higor é responsável pelos contratos e decisões de API. Bianca pode implementar endpoints e integrações conforme as tarefas acordadas; Arthur consome os contratos no frontend.
- **Documentação e pesquisa:** Fred lidera requisitos, pesquisa de referências e documentação funcional. Luca também contribui, especialmente com documentação técnica, decisões arquiteturais, acompanhamento, rastreabilidade e pesquisa necessária à coordenação. Responsáveis técnicos validam a precisão do que descreve suas áreas.
- **Banco de dados e dependências:** Luca lidera a modelagem e governança do banco, caso o MVP realmente exija banco próprio. Higor, como chefe de Backend, coordena e especifica as dependências do backend em relação ao banco (consultas, persistência, transações, migrations e contratos necessários). Bianca possui conhecimentos em Banco de Dados e pode colaborar na modelagem, consultas, implementação, testes e migrations conforme as tarefas atribuídas e sua experiência demonstrada. Schema e migrations devem ser alinhados entre Luca e Higor, com participação de Bianca nas entregas relacionadas.
- **Revisão e validação:** Luca coordena o aceite geral, mas não deve ser o único revisor. Alterações devem receber revisão independente de alguém habilitado na área, preferencialmente diferente do autor.


## 2.1 Modelo de liderança e tomada de decisão

A equipe adota **liderança estratégica central, liderança técnica distribuída e deliberação colaborativa**.

- **Luca — líder geral e principal responsável estratégico:** mantém a visão do produto, idealiza e propõe soluções, conecta as disciplinas, acompanha todas as frentes, ajuda tecnicamente os integrantes e decide prioridades, escopo, arquitetura transversal e direção geral. Sua abrangência técnica permite contribuir em diferentes áreas, sem retirar a autonomia operacional dos responsáveis.
- **Arthur — chefe de Design:** organiza e coordena a frente de design. Reúne propostas, conduz discussões de UI/UX e identidade visual com Luca e a equipe e transforma decisões acordadas em diretrizes e entregas de design.
- **Higor — chefe de Backend:** coordena a frente de backend e API, orienta decisões técnicas dessa área e identifica/coordena as dependências do backend em relação ao banco de dados, em alinhamento com Luca.
- **Bianca e Fred — integrantes de execução multidisciplinar:** contribuem nas áreas em que possuem conhecimento, recebem tarefas e orientação conforme a frente e podem apresentar propostas diretamente à equipe.

### Como funcionam as votações

A votação é um mecanismo de consulta, participação e comparação de propostas; não significa que todas as decisões tenham autoridade idêntica nem substitui a responsabilidade de cada função.

1. Qualquer integrante pode propor ideias e apresentar argumentos.
2. A equipe discute alternativas, impactos, custos, riscos e benefícios.
3. A votação registra preferência e ajuda a identificar consenso.
4. O chefe da área recomenda a solução técnica ou visual de sua especialidade.
5. Luca toma ou ratifica a decisão final quando houver impacto estratégico, conflito entre áreas, alteração de escopo, prioridade, prazo, arquitetura transversal ou compromisso externo.
6. Decisões operacionais dentro de uma área podem ser tomadas pela liderança responsável, desde que respeitem o escopo, os padrões e as decisões gerais já aprovadas.
7. Questões de segurança, privacidade, orçamento, autorização institucional ou exigências acadêmicas devem respeitar os responsáveis legais/institucionais e o orientador; a hierarquia interna não substitui essas autorizações.

A autoridade de Luca não deve ser entendida como poder para ignorar evidências técnicas. Decisões devem registrar justificativa, alternativas consideradas e responsáveis pela execução. Quando a decisão afetar diretamente uma especialidade, a liderança daquela área deve ser ouvida e seus riscos documentados.

## 2.2 Mapa inicial de competências informado pela coordenação

O quadro abaixo registra conhecimentos declarados pelo coordenador para apoiar distribuição de tarefas, mentoria e revisão. É um inventário inicial de autodeclaração, não uma certificação nem uma avaliação independente de proficiência. A equipe deve validar níveis, experiência prática e interesse de cada integrante antes de atribuir tarefas críticas.

| Integrante | Conhecimentos informados |
|---|---|
| Luca | React, JavaScript, Java, C#, C++, Python, SQL, hospedagem, aplicações, web, executáveis, CSS, HTML, Three.js, bibliotecas, documentação, GitHub/Git, 3D, animação, desenho, apresentação técnica, Docker, banco de dados em geral, backend, frontend, API e IA em nível avançado geral |
| Higor | Python, Lua, backend JavaScript, frontend, C++, hardware, SQL, programação orientada a objetos, apresentação técnica, API e IA em nível médio |
| Arthur | Design UI/UX, frontend, backend, CSS, hardware, SQL, animação 3D, API e IA em nível médio geral |
| Bianca | Banco de dados, backend em nível introdutório/superficial, frontend, SQL, C++ básico, apresentação, schema de banco de dados e IA em nível médio |
| Fred | Administração, marketing, backend, Python, frontend, design de projetos, C++ em nível básico-alto, SQL, API básica e IA aplicada a design em nível médio |

### Aplicação do mapa de competências

- Usar o mapa para distribuir tarefas e formar duplas, não para limitar a atuação de ninguém.
- Tarefas críticas devem considerar experiência demonstrada, testes, revisão e disponibilidade, não apenas a lista de tecnologias.
- Luca pode atuar como mentor e integrador entre áreas; deve delegar entregas para evitar concentração de conhecimento e gargalos.
- Bianca pode colaborar em banco de dados; Luca lidera essa frente e Higor coordena as dependências do backend.
- Atualizar o mapa quando os integrantes demonstrarem novas competências ou desejarem aprofundar uma área.

### 2.3 Critérios para avaliar proficiência por competência

Os conhecimentos listados na seção 2.2 são autodeclarados. Para evitar transformar uma lista de tecnologias em uma classificação imprecisa, a proficiência deve ser avaliada **separadamente para cada competência**, com base em evidências práticas. Os níveis abaixo são uma régua comum para futuras avaliações; nenhum nível individual é atribuído automaticamente por este documento.

| Nível | Descrição operacional | Evidências recomendadas |
|---|---|---|
| **1 — Fundamental** | Reconhece conceitos e consegue explicar o propósito da tecnologia, mas ainda precisa de orientação frequente para executar tarefas. | Exercício guiado, explicação de conceitos e pequenas alterações acompanhadas. |
| **2 — Básico aplicado** | Realiza tarefas simples e delimitadas com documentação e revisão. | Pequena funcionalidade, consulta, componente ou script funcional, com revisão. |
| **3 — Intermediário** | Resolve tarefas comuns com autonomia, testa o resultado e identifica problemas recorrentes. | Entrega integrada, testes, tratamento de erros e justificativa das decisões. |
| **4 — Avançado** | Projeta soluções, avalia alternativas e riscos, orienta outras pessoas e mantém a qualidade em cenários mais complexos. | Entrega complexa em produção ou ambiente equivalente, decisões técnicas documentadas, revisão/mentoria e manutenção demonstrável. |

**Como aplicar**
- Avaliar cada tecnologia ou competência individualmente; não atribuir um único nível geral à pessoa.
- Registrar nível como **a validar** até existir evidência suficiente.
- Considerar projetos, exercícios, Pull Requests, testes, documentação, demonstrações e capacidade de explicar decisões.
- Diferenciar conhecimento teórico, prática recente e experiência de manutenção.
- Permitir que o integrante conteste ou complemente a avaliação com novas evidências.
- Reavaliar quando houver novas entregas ou mudança relevante de experiência.
- Não usar os níveis isoladamente para distribuir autoridade, excluir alguém de uma área ou fazer comparações pessoais; eles servem para planejar tarefas, apoio e desenvolvimento.

### 2.4 Desenvolvimento da equipe e compartilhamento de conhecimento

A governança deve ampliar a capacidade coletiva, e não criar dependência permanente de uma única pessoa. A liderança geral e as chefias de área devem criar condições para que os demais integrantes aprendam, assumam responsabilidades progressivas e consigam manter as entregas.

- Sempre que viável, tarefas importantes devem ter documentação suficiente e pelo menos uma segunda pessoa capaz de compreender sua manutenção.
- Revisões de código e sessões curtas de compartilhamento devem explicar o motivo das decisões, não apenas apontar correções.
- Integrantes podem solicitar acompanhamento ou propor atuação em outra área, desde que respeitados os critérios de segurança, revisão e qualidade.
- A pessoa responsável pela área continua respondendo pelos padrões e pela integração, mas deve delegar tarefas compatíveis com a experiência demonstrada.
- O coordenador deve acompanhar a distribuição de carga e evitar que a abrangência de sua atuação se transforme em gargalo.
- O progresso deve ser reconhecido por entregas, evolução demonstrável, colaboração, documentação e capacidade de ajudar a equipe — não por competição individual ou quantidade bruta de commits.

## 3. Responsabilidades e entregáveis por integrante

### 3.1 Luca — Chefe do projeto e coordenação geral; banco de dados, apoio ao backend, revisão/validação, documentação e pesquisa

**Responsabilidades**
- Definir e acompanhar escopo, prioridades, roadmap, dependências e riscos.
- Distribuir tarefas, facilitar decisões e remover bloqueios.
- Coordenar arquitetura e integração entre frontend, backend, API e conteúdo.
- Liderar a modelagem e governança do banco de dados somente se houver requisito comprovado de persistência própria; avaliar integridade, schema, migrations, backups e ambientes.
- Trabalhar diretamente com Higor na definição e implementação das dependências entre backend e banco de dados.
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

### 3.2 Arthur — Chefe de Design; UI/UX, identidade visual e coordenação da frente visual

**Responsabilidades**
- Definir fluxos, arquitetura da informação em conjunto com Fred, wireframes e protótipos.
- Liderar identidade visual, tipografia, cores, espaçamentos, design tokens e componentes.
- Definir padrões de responsividade, acessibilidade e estados de interação.
- Coordenar a frente de design e a produção de propostas visuais.
- Conduzir discussões de design com Luca e a equipe, apresentando alternativas, justificativas e impactos.
- Colaborar na implementação frontend em Next.js, JavaScript e CSS conforme arquitetura aprovada.
- Orientar e revisar componentes/páginas de Bianca no frontend.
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

### 3.3 Higor — Chefe de Backend e API

**Responsabilidades**
- Avaliar a necessidade real de backend próprio e propor a solução adequada ao MVP.
- Liderar arquitetura de serviços, regras de negócio, validação, erros, logs e configuração segura.
- Liderar desenho, documentação e implementação dos contratos/endpoints de API.
- Trabalhar com Bianca na implementação backend e com Arthur na integração frontend.
- Coordenar as dependências técnicas do backend em relação ao banco de dados, incluindo necessidades de persistência, consultas, transações, migrations e contratos.
- Definir com Luca os requisitos de integração entre backend e banco; Luca lidera a modelagem e governança dos dados.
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

### 3.5 Bianca — Desenvolvimento frontend, backend e colaboração em Banco de Dados

**Responsabilidades**
- Implementar funcionalidades frontend em colaboração com Arthur e seguindo o sistema visual acordado.
- Implementar funcionalidades backend em colaboração com Higor e seguindo a arquitetura e os contratos acordados.
- Colaborar em tarefas de Banco de Dados, aproveitando seus conhecimentos na área: modelagem, consultas, persistência, testes e migrations quando atribuídos.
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
- A participação em Banco de Dados não altera a liderança de Luca sobre essa frente nem a responsabilidade de Higor por coordenar as dependências do backend.
- Não aprovar sozinha PRs de sua própria autoria.

## 5. Matriz de responsabilidades

| Área | Liderança/responsável | Colaboração |
|---|---|---|
| Coordenação e planejamento | Luca | Toda a equipe |
| Design, UI/UX e identidade visual | Arthur (chefe de Design) | Luca e equipe discutem; Fred pesquisa UX; Bianca contribui conforme necessário |
| Frontend | Arthur coordena a frente visual e frontend | Bianca implementa; Luca acompanha integração |
| Backend | Higor (chefe de Backend) | Bianca implementa; Luca apoia tecnicamente |
| API | Higor | Bianca na implementação; Arthur no consumo; Luca na integração |
| Banco de dados | Luca | Bianca colabora tecnicamente; Higor coordena requisitos e dependências do backend; schema e persistência são alinhados entre Luca e Higor |
| Documentação e pesquisa | Fred | Luca; responsáveis técnicos validam suas áreas |
| Testes e qualidade | Compartilhado; Luca coordena | Autor testa; outro integrante revisa |
| Segurança e privacidade | Higor na implementação; Luca na governança | Toda a equipe |
| Conteúdo editorial | Fred na pesquisa/documentação | Luca valida escopo; Arthur apresentação |

## 6. Matriz de decisão

| Decisão | Propõe/lidera | Consulta obrigatória |
|---|---|---|
| Escopo, prioridades e roadmap | Luca | Toda a equipe; orientador quando aplicável |
| Direção e propostas de Design | Arthur coordena e apresenta | Luca e equipe discutem; Luca valida alinhamento geral e escopo |
| Padrões e arquitetura frontend | Arthur coordena | Bianca e Luca |
| Backend e regras de negócio | Higor | Bianca e Luca |
| Contratos e endpoints de API | Higor | Bianca, Arthur e Luca |
| Schema, persistência e migrations | Luca lidera o banco; Higor coordena as dependências do backend | Bianca colabora na implementação e validação; decisões transversais são alinhadas entre Luca e Higor |
| Requisitos, pesquisa e documentação funcional | Fred | Luca e área relacionada |
| Documentação técnica | Responsável técnico da área; Luca coordena | Fred revisa clareza e consistência |
| Aceite geral e release | Luca coordena | Responsáveis pelas áreas alteradas; CI e revisão obrigatória |

Decisões que afetem privacidade, dados pessoais, segurança, orçamento, autorização institucional ou escopo formal do TCC devem ser escaladas ao orientador ou responsável competente.

## 7. Permissões recomendadas no GitHub

As permissões abaixo são uma proposta de configuração, não uma descrição de acessos já concedidos.

| Integrante | Acesso recomendado | Escopo de atuação |
|---|---|---|
| Luca | Maintain; Admin somente se necessário e autorizado pelo owner | Liderança geral, coordenação, banco de dados, documentação, integração e validação |
| Arthur | Write | Liderança de frontend, UI/UX e identidade visual |
| Higor | Write | Liderança de backend e API |
| Bianca | Write | Implementações frontend, backend e tarefas de Banco de Dados atribuídas pelas lideranças |
| Fred | Write ou Triage, conforme necessidade de edição | Documentação, pesquisa, conteúdo e apoio UI/UX |

**Princípios de permissão**
- Usar menor privilégio necessário; não conceder Admin a todos.
- Acesso Write não significa permissão para ignorar revisão ou proteção de branch.
- Configurar regras de proteção/Rulesets para bloquear push direto em main, exigir Pull Request e CI.
- Exigir ao menos uma aprovação de pessoa diferente do autor; para mudanças sensíveis, exigir revisão do responsável técnico da área.
- CODEOWNERS pode sugerir revisores por pasta, mas só funciona como exigência quando combinado com regras de proteção compatíveis.
- Se o plano/organização não permitir restrições por branch para cada pessoa, usar equipes, CODEOWNERS e revisão obrigatória, sem prometer isolamento técnico que o GitHub não oferece.
- O owner da organização/repositório mantém a administração e configura os acessos reais.

## 8. Branches e fluxo de trabalho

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

## 9. Padrão de Issues e Pull Requests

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

## 10. Comunicação e acompanhamento

- Issues e Projects são a fonte oficial do trabalho; chat não deve ser a única fonte de requisitos.
- Cada integrante informa entregas, próximo passo e bloqueios na periodicidade combinada.
- Registrar decisões técnicas e mudanças de escopo.
- Confirmar disponibilidade antes de atribuir tarefas e renegociar prazos quando necessário.
- Revisar a distribuição de carga entre as lideranças e os integrantes de execução, evitando concentração excessiva em Luca, Arthur ou Higor.

## 11. Qualidade, segurança e privacidade

- Usar dados fictícios ou expressamente autorizados; não usar dados escolares privados no protótipo.
- Não commitar senhas, tokens, chaves ou arquivos de ambiente com segredos.
- Verificar licenças e autorizações de textos, imagens, logotipos e projetos publicados.
- Testar rotas, responsividade, acessibilidade e estados de erro.
- Manter testes, lint e build automatizados na CI.
- Documentar mudanças de API e migrations.
- Meta de acessibilidade: WCAG 2.2 AA, dentro do escopo e capacidade do projeto.
- Não afirmar vínculo oficial, parceria ou integração institucional sem autorização verificável.

## 12. Ratificação e revisão

Antes de considerar esta governança ratificada, cada integrante deve confirmar sua função, disponibilidade, entregáveis e acessos necessários. A equipe deve revisar a distribuição após o primeiro ciclo de trabalho e ajustar responsabilidades se houver sobrecarga ou mudança de disponibilidade.

**Estado atual:** modelo de liderança estratégica central, liderança técnica distribuída e deliberação colaborativa registrado conforme orientação do responsável pelo projeto. Estrutura hierárquica consolidada: Luca na liderança geral; Arthur como chefe de Design e Higor como chefe de Backend/API; Bianca e Fred no nível de execução e apoio, com colaboração cruzada conforme as tarefas. Luca lidera o banco de dados, Bianca colabora tecnicamente nessa frente e Higor coordena as dependências do backend em relação ao banco. As permissões efetivas ainda precisam ser configuradas no GitHub; a concordância dos integrantes ainda precisa ser registrada.


---

## 13. Atualização da composição da equipe — referência vigente

A matriz central vigente está em [equipe/matriz-de-responsabilidades.md](../../../equipe/matriz-de-responsabilidades.md). Em caso de divergência, a matriz central prevalece até que esta governança seja revisada integralmente.

- **Luca:** direção geral e liderança estratégica; arquitetura transversal, integração, mentoria e decisões estratégicas; atuação multidisciplinar em web, desktop, mobile, frontend, backend, banco de dados, APIs, infraestrutura, documentação, Git, 3D, animação, apresentações técnicas e IA avançada.
- **Higor:** chefe de Backend; Python, Lua, JavaScript backend, C++, hardware, SQL, POO, APIs e IA; coordena as dependências do backend em relação ao banco.
- **Arthur:** chefe de Design; UI/UX, identidade visual, frontend, CSS, backend, hardware, SQL, 3D e animação.
- **Bianca:** desenvolvimento multidisciplinar; banco de dados, schema, SQL, frontend, backend básico e C++ básico; colabora em apresentações e validação técnica.
- **Fred:** pesquisa e apoio multidisciplinar; administração, marketing, Python, backend, frontend, design de projetos, C++, SQL, API básica, documentação, apresentações e design com IA.

A atuação é transversal: os responsáveis de área coordenam padrões e revisão, mas não detêm exclusividade de execução. Luca responde pela coordenação e integração geral; Higor lidera backend e APIs; Arthur lidera design; Bianca contribui especialmente com desenvolvimento e dados; Fred concentra pesquisa e documentação. As competências são informações fornecidas pela coordenação e devem ser tratadas como mapa inicial, não como certificação ou avaliação independente de proficiência.

Esta atualização não altera automaticamente permissões técnicas no GitHub, não autoriza acesso a dados pessoais ou sistemas institucionais e não substitui a confirmação dos integrantes, orientação docente ou aprovações institucionais aplicáveis.
