# Requisitos iniciais — TCC NSA 2.0 + Site Etec Itaquera

> Documento de trabalho. Requisitos sujeitos a validação com orientador, equipe e usuários autorizados.

## 1. Objetivo deste documento

Transformar a visão do ecossistema em requisitos que possam ser priorizados, implementados e testados dentro do prazo do TCC. A visão completa do ecossistema não é o compromisso de entrega: o grupo deverá escolher um recorte funcional pequeno, demonstrável e coerente.

## 2. Limites do sistema

### NSA 2.0

Ambiente autenticado para experiências e fluxos escolares. O protótipo deverá usar dados fictícios. Nenhuma integração com sistemas institucionais será presumida.

### Site Etec Itaquera

Site público da Etec de Itaquera, com apresentação da unidade, cursos, notícias, eventos e projetos autorizados. Não é portal da rede e não deve expor notas, frequência, documentos ou outros dados escolares privados.

### Integração

Os produtos podem compartilhar identidade visual, padrões e contratos de API. A integração deve ser explícita, mínima e controlada. O Site não terá acesso direto ao banco privado do NSA.

## 3. Perfis considerados

- Estudante: consulta informações próprias e apresenta projetos/portfólio.
- Professor: acompanha fluxos de turma demonstrativos e orienta projetos.
- Coordenação/gestão: administra conteúdo e acompanha dados agregados demonstrativos.
- Visitante público: consulta páginas e projetos publicados no Site.
- Administrador técnico: configura ambiente e permissões de teste.

Os perfis são hipóteses para o protótipo, não uma definição oficial de papéis institucionais.

## 4. Requisitos funcionais candidatos

Prioridade: **M** = essencial ao recorte mínimo; **S** = importante se houver capacidade; **F** = futuro, fora do primeiro recorte.

| ID | Prioridade | Requisito | Produto | Critério verificável |
|---|---|---|---|---|
| RF-01 | M | Exibir página inicial do NSA com contexto e ações principais | NSA | Usuário de teste visualiza painel com dados fictícios do seu perfil |
| RF-02 | M | Permitir autenticação de teste | NSA | Credenciais válidas entram; inválidas são rejeitadas sem revelar informação sensível |
| RF-03 | M | Restringir páginas e operações por perfil | NSA | Perfil não autorizado recebe bloqueio no frontend e no backend quando houver API |
| RF-04 | M | Exibir um fluxo acadêmico demonstrativo | NSA | Usuário consulta apenas registros fictícios associados à sua conta |
| RF-05 | M | Exibir páginas públicas demonstrativas da Etec de Itaquera | Site | Visitante navega sem login por páginas públicas |
| RF-06 | M | Exibir projetos/portfólios demonstrativos | Site | Visitante abre projeto publicado com autoria e descrição |
| RF-07 | M | Separar conteúdo público e dados privados | Ambos | Nenhum endpoint público retorna notas, frequência ou dados pessoais privados |
| RF-08 | M | Navegação responsiva | Ambos | Fluxos principais utilizáveis em larguras mobile e desktop definidas nos testes |
| RF-09 | S | Permitir submissão de projeto para revisão | Site | Projeto submetido permanece privado até aprovação editorial |
| RF-10 | S | Permitir administração de conteúdo demonstrativo | Site | Perfil administrador cria/edita/publica conteúdo de teste |
| RF-11 | S | Integrar NSA e Site por API documentada | Ambos | Contrato documentado e teste de integração com dados fictícios |
| RF-12 | S | Registrar ações administrativas sensíveis | NSA/Site | Ações definidas geram registro de auditoria sem armazenar segredos |
| RF-13 | F | Gerir múltiplas unidades e instituições em escala | NSA | Fora do primeiro recorte |
| RF-14 | F | Integrar sistemas oficiais do CPS | Ambos | Depende de autorização, documentação e homologação |
| RF-15 | F | Implementar carteirinha NFC/catracas | NSA | Fora do TCC mínimo |
| RF-16 | F | Implementar ranking público e Memorial CPS | Site | Exige política, curadoria, critérios e governança separados |

## 5. Requisitos não funcionais candidatos

| ID | Prioridade | Requisito | Evidência de validação |
|---|---|---|---|
| RNF-01 | M | Interface responsiva e utilizável em celular e desktop | Testes de viewport e navegação |
| RNF-02 | M | Acessibilidade como meta de projeto, buscando WCAG 2.2 AA | Checklist, teclado, contraste e avaliação automatizada/manual |
| RNF-03 | M | Privacidade por padrão e dados fictícios | Inspeção de banco, fixtures, telas e respostas da API |
| RNF-04 | M | Separação entre áreas públicas e autenticadas | Testes de acesso anônimo e de autorização |
| RNF-05 | M | Mensagens de erro compreensíveis, sem exposição de detalhes internos | Testes de autenticação e falhas |
| RNF-06 | M | Código versionado, instruções de execução e dependências documentadas | Instalação reproduzível em ambiente limpo |
| RNF-07 | S | Testes automatizados para fluxos críticos | Relatório de testes no CI |
| RNF-08 | S | Auditoria de operações administrativas sensíveis | Testes de trilha de auditoria |
| RNF-09 | S | Desempenho adequado para o escopo demonstrativo | Medição documentada em ambiente de teste |
| RNF-10 | F | Alta disponibilidade, recuperação de desastre e escala institucional | Não é objetivo de protótipo acadêmico |

## 6. Histórias de usuário prioritárias

1. Como estudante, quero entrar no NSA de demonstração para consultar meu painel acadêmico fictício.
2. Como estudante, quero visualizar um fluxo acadêmico simples para entender minhas atividades.
3. Como professor de demonstração, quero visualizar somente as informações associadas ao meu perfil.
4. Como visitante, quero conhecer projetos publicados sem precisar criar uma conta.
5. Como autor de projeto, quero que meu portfólio apresente descrição e créditos corretos.
6. Como administrador editorial, quero revisar um projeto antes de torná-lo público.

## 7. Regras de negócio e segurança

- O acesso público não pode revelar informações acadêmicas privadas.
- Não usar nomes, matrículas, notas, frequência, documentos ou fotos reais sem autorização formal e base legal apropriada.
- O frontend não é uma fronteira de segurança: permissões devem ser verificadas no servidor quando existir backend.
- Um usuário só pode consultar dados vinculados ao próprio perfil de teste e aos vínculos explicitamente autorizados.
- Projetos submetidos não se tornam públicos automaticamente.
- Créditos, autoria, licenças e permissões de imagem devem acompanhar cada publicação.
- Ranking, Memorial e oportunidades não fazem parte do escopo mínimo sem validação específica.
- Nenhuma integração oficial, parceria ou autorização institucional deve ser simulada como se existisse.

## 8. Definição de pronto

Um requisito só será considerado concluído quando:

1. houver implementação no branch de trabalho;
2. o critério de aceitação puder ser reproduzido;
3. testes aplicáveis estiverem aprovados;
4. não houver regressão conhecida nos fluxos essenciais;
5. a documentação de uso e limitações estiver atualizada;
6. a equipe revisar a alteração;
7. o estado real (implementado, simulado ou planejado) estiver declarado.

## 9. Decisões ainda necessárias

- Quais fluxos do NSA serão efetivamente implementados?
- Qual será o conteúdo mínimo público do Site Etec Itaquera?
- O TCC exige protótipo navegável, sistema funcional ou ambos?
- Qual a duração e o calendário oficial do trabalho?
- Qual orientador e quais regras de documentação serão aplicados?
- Quantos integrantes participarão formalmente e como serão registradas as contribuições?
- Qual nível de backend e persistência é viável no prazo?
- Como será feita a avaliação com usuários, caso seja autorizada?

## 10. Próxima atividade

Realizar uma reunião de equipe e orientação para selecionar os requisitos M que cabem no calendário. Registrar decisões, responsáveis, dependências e critérios de aceite antes de iniciar a implementação do novo escopo.


## Correção de escopo — 23/12/2026

O antigo nome “Portal CPS” estava incorreto. O produto público relacionado é o site de uma única unidade: Etec de Itaquera. Não incluir diretório de todas as Etecs/Fatecs, catálogo da rede, processos seletivos gerais ou funcionalidades de portal central. O NSA 2.0 e o site são projetos separados; não presumir integração nem acesso institucional.
