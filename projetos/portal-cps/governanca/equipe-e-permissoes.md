# Governança da equipe — Portal CPS

**Projeto:** Portal CPS Web  
**Organização:** Lab-Tecnico-Etec  
**Documento:** Governança inicial da equipe  
**Versão:** 1.0  
**Estado:** Proposta operacional inicial — sujeita à confirmação dos integrantes e às regras da organização.

## 1. Objetivo

Definir responsabilidades, limites de atuação, revisão e comunicação da equipe inicial do Portal CPS. A governança busca permitir colaboração sem sobreposição desnecessária, preservar a qualidade técnica e manter decisões rastreáveis.

Este documento organiza o trabalho acadêmico. Não concede, por si só, permissões técnicas no GitHub nem representa autorização institucional do Centro Paula Souza.

## 2. Composição inicial

| Integrante | Função principal | Responsabilidade central |
|---|---|---|
| Luca | Coordenação / responsável geral | Planejamento, priorização, integração, acompanhamento e qualidade global |
| Arthur | UI/UX e identidade visual | Pesquisa de experiência, protótipos, interface visual e design system |
| Higor | Backend | Arquitetura e implementação dos serviços de backend, persistência e integrações técnicas |
| Fred | Documentação e pesquisa | Levantamento de requisitos, pesquisa, documentação, referências e rastreabilidade |

A atribuição de funções é inicial. Mudanças de disponibilidade, interesse ou capacidade devem ser registradas em reunião e refletidas neste documento.

## 3. Responsabilidades e entregáveis

### 3.1 Luca — Coordenação / responsável geral

**Responsabilidades**
- Manter visão, escopo, prioridades e roadmap do Portal CPS.
- Organizar tarefas, responsáveis, prazos e dependências.
- Facilitar decisões entre as áreas e resolver bloqueios.
- Coordenar arquitetura, integração frontend/backend e qualidade geral.
- Revisar se as entregas atendem aos requisitos e critérios de aceite.
- Coordenar releases e autorizar a proposta de promoção para publicação, respeitando as proteções do repositório.
- Manter comunicação com orientador e equipe sobre riscos, decisões e andamento do TCC.

**Entregáveis**
- Plano de trabalho e backlog priorizado.
- Registro de decisões técnicas (ADRs).
- Relatórios de andamento e riscos.
- Plano de integração e critérios de release.

**Limites**
- A coordenação não substitui a autoria técnica da área responsável.
- Mudanças de escopo que afetem o TCC devem ser discutidas com a equipe e, quando necessário, com o orientador.
- A aprovação da equipe não substitui autorização institucional para uso de dados, marcas, sistemas ou canais oficiais.

### 3.2 Arthur — UI/UX e identidade visual

**Responsabilidades**
- Pesquisar necessidades dos públicos e referências de experiência.
- Definir fluxos, arquitetura de informação e protótipos.
- Propor identidade visual, tipografia, cores, espaçamentos e componentes.
- Documentar design tokens e padrões de interface.
- Verificar consistência visual, responsividade e estados de interação.
- Trabalhar com frontend para garantir implementação fiel e acessível.

**Entregáveis**
- Mapa de navegação e fluxos prioritários.
- Wireframes e protótipos das telas do MVP.
- Guia visual e design tokens.
- Especificação de componentes e estados.
- Critérios de aceite visual e responsivo.

**Limites**
- Não publicar identidade como marca oficial do CPS sem autorização.
- Não utilizar imagens, logotipos ou trabalhos de terceiros sem verificar direitos e permissões.
- Decisões visuais que alterem escopo ou arquitetura devem ser alinhadas com a coordenação e as áreas afetadas.

### 3.3 Higor — Backend

**Responsabilidades**
- Avaliar se o MVP necessita de backend próprio ou se conteúdo versionado/CMS atende aos requisitos.
- Projetar e implementar serviços de backend aprovados no escopo.
- Definir validação, tratamento de erros, logs e configuração segura.
- Projetar persistência e migrations quando houver banco de dados.
- Documentar contratos de API e integrações.
- Criar testes de unidade e integração da camada de serviços.
- Participar de revisão de segurança, privacidade e desempenho.

**Entregáveis**
- Proposta de arquitetura backend e justificativa tecnológica.
- Serviços e endpoints aprovados no backlog.
- Modelo de dados e migrations, se necessários.
- Contratos de API e documentação técnica.
- Testes automatizados e instruções de execução.

**Limites**
- Não criar banco, autenticação ou API sem requisito validado.
- Não acessar nem integrar sistemas oficiais do CPS/NSA sem autorização expressa.
- Não armazenar dados pessoais reais de estudantes no protótipo.
- Segredos e credenciais nunca devem ser commitados.

### 3.4 Fred — Documentação e pesquisa

**Responsabilidades**
- Levantar requisitos e necessidades dos públicos.
- Pesquisar referências, padrões e soluções existentes, registrando fontes e datas.
- Manter documentação funcional e manuais compreensíveis.
- Registrar decisões, premissas, pendências e riscos.
- Manter rastreabilidade entre requisitos, tarefas, testes e entregas.
- Revisar clareza, consistência e atualização dos documentos.

**Entregáveis**
- Documento de requisitos e histórias de usuário.
- Matriz de requisitos e critérios de aceite.
- Pesquisa de referências e análise comparativa.
- Manual de utilização e documentação de conteúdo.
- Atas/resumos de decisões e registro de pendências.

**Limites**
- Pesquisas devem distinguir fatos confirmados, hipóteses e propostas.
- Não apresentar parcerias, integrações ou autorizações como confirmadas sem evidência.
- Informações institucionais devem ter fonte verificável e data de consulta.

## 4. Responsabilidades compartilhadas e lacunas atuais

A equipe inicial não possui uma pessoa exclusiva para cada especialidade. Portanto:

| Área | Responsável inicial | Apoio / validação |
|---|---|---|
| Coordenação e planejamento | Luca | Toda a equipe |
| UI/UX e identidade visual | Arthur | Luca |
| Backend | Higor | Luca |
| Pesquisa e documentação | Fred | Toda a equipe |
| Frontend | A definir conforme tarefas e competências | Arthur (especificação visual), Luca (integração) |
| Banco de dados | Higor, somente se necessário | Luca revisa impactos |
| API | Higor, somente se necessária | Luca revisa contratos |
| Testes e qualidade | Responsabilidade compartilhada | Luca coordena critérios |
| Segurança e privacidade | Higor na implementação; Luca na governança | Toda a equipe |
| Conteúdo editorial | Fred pesquisa/documenta; coordenação valida | Arthur avalia apresentação |

A atribuição inicial não presume que alguém tenha experiência ou disponibilidade ilimitada. A equipe deve confirmar a divisão antes de iniciar cada entrega. Se o frontend exigir capacidade dedicada, será necessário redistribuir tarefas ou incorporar outro integrante.

## 5. Matriz de decisão

| Tipo de decisão | Propõe | Consulta | Responsável pela validação |
|---|---|---|---|
| Prioridades e escopo | Luca ou qualquer integrante | Toda a equipe | Luca; orientador quando aplicável |
| Identidade visual e UX | Arthur | Luca e frontend | Arthur pela consistência; Luca pelo escopo |
| Arquitetura backend | Higor | Luca e áreas afetadas | Higor pela implementação; Luca pela integração |
| Requisitos e fontes | Fred | Área relacionada | Luca valida aderência ao escopo |
| Contratos de API | Higor | Luca e consumidores | Higor + revisão de integração |
| Release | Luca | Responsáveis pelas áreas alteradas | Aprovação por PR e verificações obrigatórias |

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

**Atribuição inicial sugerida**
- Arthur: acesso de escrita às frentes de frontend/design quando criadas.
- Higor: acesso de escrita às frentes de backend, banco de dados e API quando criadas.
- Fred: acesso de escrita à documentação; alterações de código apenas por tarefa acordada.
- Luca: coordenação, integração e revisão; acesso administrativo somente se concedido pela organização.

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

**Estado atual:** proposta inicial. A governança será considerada confirmada após revisão e concordância da equipe e configuração efetiva das permissões no GitHub.
