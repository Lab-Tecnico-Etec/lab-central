# Governança da equipe — Portal CPS

**Projeto:** Portal CPS Web  
**Organização:** Lab-Tecnico-Etec  
**Documento:** Governança inicial da equipe  
**Versão:** 1.1  
**Estado:** Proposta operacional inicial — sujeita à confirmação dos integrantes e às regras da organização.

## 1. Objetivo

Definir responsabilidades, limites de atuação, revisão e comunicação da equipe inicial do Portal CPS. A governança busca permitir colaboração sem sobreposição desnecessária, preservar a qualidade técnica e manter decisões rastreáveis.

Este documento organiza o trabalho acadêmico. Não concede, por si só, permissões técnicas no GitHub nem representa autorização institucional do Centro Paula Souza.

## 2. Composição inicial

| Integrante | Funções atribuídas | Responsabilidade central |
|---|---|---|
| Luca | Coordenação geral; banco de dados; revisão e validação | Direção do projeto, modelagem de dados quando necessária, integração e controle de qualidade |
| Arthur | UI/UX e identidade visual; frontend | Experiência, identidade visual e implementação da interface |
| Higor | Backend; API | Serviços, regras de negócio, contratos e integrações |
| Fred | Documentação e pesquisa; apoio em UI/UX | Requisitos, fontes, documentação e pesquisa de experiência/usabilidade |

As funções múltiplas foram atribuídas intencionalmente. Em UI/UX, Arthur é o responsável principal pela direção visual e pelo design system; Fred contribui com pesquisa de usuários, arquitetura da informação, conteúdo e validação de usabilidade. Luca acumula coordenação, banco de dados e revisão/validação, mas a revisão técnica deve incluir outro integrante da área sempre que possível. Mudanças de disponibilidade, interesse ou capacidade devem ser registradas e refletidas neste documento.

## 3. Responsabilidades e entregáveis

### 3.1 Luca — Coordenação geral, banco de dados, revisão e validação

**Responsabilidades**
- Manter visão, escopo, prioridades e roadmap do Portal CPS.
- Organizar tarefas, responsáveis, prazos e dependências.
- Facilitar decisões entre as áreas e resolver bloqueios.
- Coordenar arquitetura, integração frontend/backend e qualidade geral.
- Revisar se as entregas atendem aos requisitos e critérios de aceite.
- Coordenar releases e propor a promoção para publicação, respeitando as proteções do repositório.
- Modelar o banco de dados quando a solução exigir persistência própria; definir convenções de schema, integridade, migrations e estratégia de backup para os ambientes do projeto.
- Revisar entregas, critérios de aceite, documentação, testes e integração; registrar problemas e solicitar correções antes da promoção.
- Manter comunicação com orientador e equipe sobre riscos, decisões e andamento do TCC.

**Entregáveis**
- Plano de trabalho e backlog priorizado.
- Registro de decisões técnicas (ADRs).
- Relatórios de andamento e riscos.
- Plano de integração e critérios de release.
- Modelo lógico/físico de dados, migrations e documentação do banco, caso o MVP realmente necessite de banco próprio.
- Checklists de revisão, validação e aceite.

**Limites**
- A coordenação não substitui a autoria técnica da área responsável.
- Mudanças de escopo que afetem o TCC devem ser discutidas com a equipe e, quando necessário, com o orientador.
- A aprovação da equipe não substitui autorização institucional para uso de dados, marcas, sistemas ou canais oficiais.

### 3.2 Arthur — UI/UX, identidade visual e frontend

**Responsabilidades**
- Pesquisar necessidades dos públicos e referências de experiência.
- Definir fluxos, arquitetura de informação e protótipos.
- Propor identidade visual, tipografia, cores, espaçamentos e componentes.
- Documentar design tokens e padrões de interface.
- Verificar consistência visual, responsividade e estados de interação.
- Implementar a interface do Portal CPS em Next.js/JavaScript/CSS conforme a arquitetura aprovada.
- Integrar componentes e páginas com as fontes de conteúdo e APIs definidas.
- Trabalhar com Fred na pesquisa e validação de usabilidade.

**Entregáveis**
- Mapa de navegação e fluxos prioritários.
- Wireframes e protótipos das telas do MVP.
- Guia visual e design tokens.
- Especificação de componentes e estados.
- Critérios de aceite visual e responsivo.
- Componentes e páginas frontend implementados, com testes e instruções de execução.

**Limites**
- Não publicar identidade como marca oficial do CPS sem autorização.
- Não utilizar imagens, logotipos ou trabalhos de terceiros sem verificar direitos e permissões.
- Decisões visuais que alterem escopo ou arquitetura devem ser alinhadas com a coordenação e as áreas afetadas.

### 3.3 Higor — Backend e API

**Responsabilidades**
- Avaliar se o MVP necessita de backend próprio ou se conteúdo versionado/CMS atende aos requisitos.
- Projetar e implementar serviços de backend aprovados no escopo.
- Definir validação, tratamento de erros, logs e configuração segura.
- Projetar persistência e migrations quando houver banco de dados.
- Projetar, documentar e implementar endpoints/contratos de API necessários ao escopo aprovado.
- Definir autenticação/autorização somente se houver requisito legítimo para área administrativa ou conteúdo protegido.
- Criar testes de unidade e integração da camada de serviços.
- Participar de revisão de segurança, privacidade e desempenho.

**Entregáveis**
- Proposta de arquitetura backend e justificativa tecnológica.
- Serviços e endpoints aprovados no backlog.
- Modelo de dados e migrations, se necessários.
- Contratos de API, especificação OpenAPI quando aplicável e documentação técnica.
- Testes automatizados e instruções de execução.

**Limites**
- Não criar banco, autenticação ou API sem requisito validado.
- Não acessar nem integrar sistemas oficiais do CPS/NSA sem autorização expressa.
- Não armazenar dados pessoais reais de estudantes no protótipo.
- Segredos e credenciais nunca devem ser commitados.

### 3.4 Fred — Documentação, pesquisa e apoio em UI/UX

**Responsabilidades**
- Levantar requisitos e necessidades dos públicos.
- Pesquisar referências, padrões e soluções existentes, registrando fontes e datas.
- Manter documentação funcional e manuais compreensíveis.
- Registrar decisões, premissas, pendências e riscos.
- Manter rastreabilidade entre requisitos, tarefas, testes e entregas.
- Revisar clareza, consistência e atualização dos documentos.
- Apoiar UI/UX com pesquisa de públicos, análise de referências, arquitetura da informação, redação de conteúdo e testes de usabilidade.
- Consolidar feedback dos participantes e transformá-lo em achados e recomendações rastreáveis.

**Entregáveis**
- Documento de requisitos e histórias de usuário.
- Matriz de requisitos e critérios de aceite.
- Pesquisa de referências e análise comparativa.
- Manual de utilização e documentação de conteúdo.
- Atas/resumos de decisões e registro de pendências.
- Relatórios de pesquisa e achados de usabilidade para apoiar as decisões de Arthur.

**Limites**
- Pesquisas devem distinguir fatos confirmados, hipóteses e propostas.
- Não apresentar parcerias, integrações ou autorizações como confirmadas sem evidência.
- Informações institucionais devem ter fonte verificável e data de consulta.

## 4. Responsabilidades compartilhadas e lacunas atuais

A equipe inicial não possui uma pessoa exclusiva para cada especialidade. Portanto:

| Área | Responsável inicial | Apoio / validação |
|---|---|---|
| Área | Responsável principal | Apoio / validação |
|---|---|---|
| Coordenação e planejamento | Luca | Toda a equipe |
| UI/UX e identidade visual | Arthur | Fred em pesquisa/usabilidade; Luca em escopo |
| Frontend | Arthur | Luca em integração; Higor em contratos de API |
| Backend | Higor | Luca em revisão de integração |
| API | Higor | Luca como consumidor/revisor dos contratos |
| Banco de dados | Luca | Higor revisa impactos no backend e migrations |
| Documentação e pesquisa | Fred | Responsáveis técnicos validam precisão |
| Testes e qualidade | Compartilhado; Luca coordena | Autor não aprova sozinho a própria entrega |
| Segurança e privacidade | Higor na implementação; Luca na governança e validação | Toda a equipe |
| Conteúdo editorial | Fred pesquisa/documenta; Luca valida escopo | Arthur avalia apresentação e experiência |

A equipe deve confirmar disponibilidade e capacidade antes de iniciar cada entrega. Como Luca acumula coordenação, banco e revisão, a validação não deve depender exclusivamente dele: mudanças de backend/API devem receber revisão técnica de Higor ou outro colaborador habilitado; mudanças de frontend/design devem receber revisão de Arthur/Fred conforme o tipo de alteração.

## 5. Matriz de decisão

| Tipo de decisão | Propõe | Consulta | Responsável pela validação |
|---|---|---|---|
| Prioridades e escopo | Luca ou qualquer integrante | Toda a equipe | Luca; orientador quando aplicável |
| Identidade visual e UX | Arthur | Fred, Luca e frontend | Arthur pela direção visual; Fred pela pesquisa; Luca pelo escopo |
| Implementação frontend | Arthur | Higor para contratos; Luca para integração | Arthur pela implementação; revisão independente no PR |
| Arquitetura backend e API | Higor | Luca e áreas consumidoras | Higor pela implementação; revisão de integração por Luca |
| Banco de dados | Luca | Higor e áreas consumidoras | Luca pela modelagem; Higor revisa compatibilidade com backend |
| Requisitos, fontes e pesquisa de UX | Fred | Área relacionada | Luca valida aderência ao escopo; Arthur valida aplicação visual |
| Revisão e validação geral | Luca | Responsável técnico da área e autor | Critérios de aceite, CI e revisão independente |
| Release | Luca propõe | Responsáveis pelas áreas alteradas | Aprovação por PR, CI e regras de proteção |

Decisões que afetem segurança, privacidade, dados pessoais, orçamento, autorização institucional ou escopo formal do TCC devem ser escaladas ao orientador ou responsável competente.

## 6. Modelo de branches e permissões

Estrutura planejada:
- `main`: publicação estável.
- `desenvolvimento`: integração e validação.
- `frontend/01` e `frontend/02`: frentes de frontend.
- `backend/01` e `backend/02`: frentes de backend.
- `banco-de-dados/01` e `banco-de-dados/02`: frentes de dados.
- `api/01` e `api/02`: frentes de API.

As branches `01` e `02` são frentes/canais de trabalho, não versões semânticas do produto. Versões publicadas serão identificadas por tags e releases, por exemplo `v1.0.0`.

**Atribuição inicial sugerida (a configurar após criação do repositório)**
- Arthur: escrita nas frentes de frontend e participação nas frentes de UI/UX/design.
- Higor: escrita nas frentes de backend e API.
- Fred: escrita na documentação e participação em tarefas de pesquisa, conteúdo e usabilidade; alterações de código conforme Issue acordada.
- Luca: coordenação, escrita nas frentes de banco de dados e integração/revisão; acesso administrativo somente se concedido pela organização.

As permissões devem seguir o menor privilégio necessário. Revisão não significa permissão irrestrita de merge: as regras de proteção, revisores obrigatórios e permissões administrativas serão configurados separadamente.

As permissões efetivas serão configuradas por equipe/Rulesets conforme os recursos disponíveis no plano GitHub. Não se deve presumir que a descrição de uma função configure automaticamente uma restrição técnica.

## 7. Fluxo obrigatório de trabalho

1. Registrar a tarefa em Issue com objetivo, contexto, responsável e critérios de aceite.
2. Confirmar branch de trabalho e arquivos/áreas afetadas.
3. Criar branch curta para a tarefa a partir da frente correspondente.
4. Implementar em commits pequenos e descritivos.
5. Executar testes e verificações aplicáveis.
6. Abrir Pull Request para a branch de frente ou integração definida no fluxo.
7. Solicitar revisão de alguém que não seja o autor da alteração.
8. Resolver comentários e registrar evidências dos testes.
9. Integrar em `desenvolvimento` após aprovação.
10. Validar o conjunto integrado antes de propor promoção para `main`.
11. Publicar somente após aprovação, CI verde e checklist de release.

É proibido fazer push direto em `main`. Recomenda-se também proteger `desenvolvimento`. A regra de revisão deve ser configurada para que o autor não aprove o próprio PR.

## 8. Padrão de Issues e Pull Requests

Toda Issue deve conter:
- Contexto e problema.
- Resultado esperado.
- Critérios de aceite verificáveis.
- Área responsável.
- Dependências e riscos.
- Indicação de documentação/testes necessários.

Todo Pull Request deve conter:
- Resumo da mudança.
- Issue relacionada.
- Área e branch de destino.
- Como testar.
- Resultado dos testes.
- Capturas de tela quando houver alteração visual.
- Alterações de documentação.
- Riscos, migrações ou mudanças de contrato, quando aplicável.

## 9. Comunicação e acompanhamento

- Manter decisões técnicas e de escopo registradas no GitHub.
- Usar Issues/Projects para tarefas; evitar que mensagens de chat sejam a única fonte de requisitos.
- Realizar reunião breve de acompanhamento em periodicidade acordada pela equipe.
- Cada integrante informa: concluído, próximo passo e bloqueios.
- Alterações de prioridade ou prazo devem ser comunicadas e registradas.
- Evitar atribuir tarefas sem confirmar disponibilidade e entendimento.

## 10. Qualidade e segurança mínimas

- Não usar dados pessoais reais de estudantes no ambiente de desenvolvimento.
- Utilizar conteúdo fictício ou autorizado.
- Não incluir tokens, senhas, chaves ou arquivos de ambiente com segredos no Git.
- Revisar dependências e permissões antes de integrar.
- Testar navegação, responsividade, acessibilidade e rotas principais.
- Documentar migrations e alterações de API.
- Não publicar conteúdo sem revisão editorial e verificação de direitos.
- Tratar WCAG 2.2 AA como meta de acessibilidade do projeto.
- Manter CI para lint, testes e build conforme as ferramentas adotadas.

## 11. Confirmação pela equipe

Antes de considerar esta governança ratificada, cada integrante deve confirmar:
- entendimento da função;
- disponibilidade e limites de atuação;
- ferramentas e acessos necessários;
- entregáveis que consegue assumir;
- necessidades de treinamento ou apoio.

**Estado atual:** proposta revisada conforme a distribuição de funções informada. A governança será considerada confirmada após revisão e concordância da equipe e configuração efetiva das permissões no GitHub.
