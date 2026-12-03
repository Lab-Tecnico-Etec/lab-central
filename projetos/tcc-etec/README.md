# Trabalho de Conclusão de Curso — proposta NSA 2.0 + Portal CPS

> **Proposta de tema da equipe — aprovação acadêmica pendente.**

## Documentos de planejamento

- [Arquitetura técnica completa e diagramas](arquitetura/README.md)

- [Requisitos iniciais e critérios de aceitação](requisitos-iniciais.md)
- [Blueprint técnico do Portal CPS](../portal-cps/README.md)
- [Visão completa do ecossistema](../ecossistema-cps/README.md)
- [Catálogo de projetos da equipe](../../catalogo/PROJETOS.md)

## 1. Título de trabalho

**Ecossistema Digital de Gestão, Inovação e Conexão Educacional: NSA 2.0 e Portal CPS.**

Título provisório, sujeito a ajuste com o orientador e às normas da ETEC.

## 2. Tema

Concepção, especificação e desenvolvimento de um ecossistema digital para apoiar a gestão e a experiência escolar, valorizar projetos educacionais e aproximar estudantes, unidades de ensino, comunidade e organizações.

- **NSA 2.0:** plataforma autenticada de gestão e acompanhamento acadêmico, pedagógico e administrativo.
- **Portal CPS:** portal público de descoberta de cursos e unidades, divulgação de projetos e portfólios, eventos, oportunidades e iniciativas de inovação.

## 3. Contextualização e problema

Informações e serviços escolares podem estar distribuídos em diferentes canais e interfaces, enquanto projetos desenvolvidos por estudantes nem sempre encontram meios consistentes de documentação, apresentação e conexão com outras pessoas ou organizações. Isso pode dificultar a experiência dos usuários, a visibilidade das produções e a continuidade de iniciativas interdisciplinares.

**Problema de pesquisa proposto:** como projetar uma solução digital integrada em conceito, mas separada em responsabilidades e permissões, que melhore a organização da experiência escolar e amplie a visibilidade e as oportunidades de conexão para projetos educacionais?

A existência, dimensão e causas desses problemas deverão ser verificadas por pesquisa documental, análise de sistemas disponíveis e levantamento autorizado com usuários. Não presumir falhas institucionais sem evidências.

## 4. Justificativa

O tema permite aplicar conhecimentos de Desenvolvimento de Sistemas em análise de requisitos, experiência do usuário, arquitetura web, banco de dados, APIs, segurança, acessibilidade, testes e gestão de projetos. Também explora o potencial de plataformas digitais para valorizar a produção estudantil e apoiar práticas de inovação e colaboração.

## 5. Objetivo geral

Projetar e desenvolver um protótipo funcional e documentado de um ecossistema digital composto por uma plataforma de acompanhamento escolar (NSA 2.0) e um portal público de descoberta e divulgação (Portal CPS), demonstrando como os dois produtos podem cooperar sem misturar dados privados e conteúdo público.

## 6. Objetivos específicos

1. Investigar o contexto, os usuários e os problemas que justificam a solução.
2. Levantar requisitos funcionais e não funcionais e definir critérios de aceitação.
3. Projetar a experiência dos usuários e a arquitetura modular do ecossistema.
4. Implementar um recorte funcional do NSA 2.0 adequado ao tempo e à avaliação do TCC.
5. Projetar ou implementar um recorte público do Portal CPS para apresentar unidades, projetos ou portfólios demonstrativos.
6. Definir contratos de integração explícitos entre os produtos, sem compartilhar dados pessoais indevidos.
7. Aplicar princípios de segurança, privacidade, acessibilidade e proteção de dados desde a concepção.
8. Testar os fluxos implementados e avaliar os resultados com critérios verificáveis.
9. Documentar limitações, decisões técnicas e possibilidades de evolução.

## 7. Escopo proposto

### Núcleo a priorizar para a entrega acadêmica

O recorte final deverá ser acordado com o orientador. Como ponto de partida:

- interface web responsiva do NSA 2.0;
- autenticação demonstrativa ou real em ambiente de teste, conforme capacidade e autorização;
- perfis e permissões demonstrativos claramente delimitados;
- painel inicial e um conjunto pequeno de fluxos escolares demonstráveis;
- Portal CPS com páginas públicas demonstrativas;
- Showcase demonstrativo para projetos e portfólios;
- integração por API ou contrato documentado, usando somente dados fictícios ou autorizados;
- documentação, testes e apresentação técnica.

### Visão ampliada — fora do compromisso de entrega até validação

- gestão completa de todas as Etecs e Fatecs;
- integração oficial com sistemas do Centro Paula Souza;
- importação de dados escolares reais;
- carteira digital institucional, NFC ou catracas;
- integração corporativa com Microsoft 365;
- CMS institucional em produção;
- ranking público de estudantes ou projetos;
- CPS Conecta com empresas e organizações;
- CPS Eventos e CPS Oportunidades em escala institucional;
- Memorial CPS;
- aplicações mobile nativas e infraestrutura de produção institucional.

Esses itens são ideias de evolução, não funcionalidades prometidas para a entrega do TCC.

## 8. Repositórios e organização do código

- **NSA 2.0 — protótipo existente:** [Lvc4br/NSA-teste](https://github.com/Lvc4br/NSA-teste). É uma base demonstrativa de interface; não é produção e ainda não representa o escopo completo descrito neste documento.
- **Portal CPS:** [blueprint técnico documentado](../portal-cps/README.md); repositório de implementação ainda não criado. Sua criação e estrutura deverão ocorrer quando o recorte funcional e as responsabilidades do grupo forem definidos.
- **Documentação central:** este repositório `Lab-Tecnico-Etec/lab-central` mantém o tema, decisões, catálogo, requisitos e registros do TCC.

O código de cada produto deverá permanecer separado quando isso facilitar o desenvolvimento, os testes e a manutenção. A documentação acadêmica e as decisões transversais permanecem centralizadas.

## 9. Arquitetura e tecnologias de referência

A arquitetura será validada durante o projeto e poderá ser simplificada para caber no prazo acadêmico.

| Camada | Tecnologia de referência | Observação |
|---|---|---|
| NSA Web | React + JavaScript + Vite | Interface responsiva |
| NSA Desktop (futuro) | Tauri 2 + React + JavaScript | Não obrigatório para o TCC |
| Portal CPS | Next.js + JavaScript | Portal público; avaliar necessidade real |
| Backend | Python + FastAPI | API modular |
| Banco de dados | PostgreSQL | Dados fictícios no protótipo |
| Estilos | CSS | Componentes reutilizáveis |
| Testes | Vitest, Playwright e Pytest | Conforme módulos implementados |
| Versionamento e CI | GitHub e GitHub Actions | Revisões e automação |

**Decisão de linguagem:** JavaScript no frontend e Python no backend. Não adotar TypeScript no escopo atual. Rust pode aparecer apenas na camada nativa do Tauri se essa etapa futura for implementada.

## 10. Método de desenvolvimento e pesquisa

1. Pesquisa bibliográfica e documental sobre sistemas escolares, UX, acessibilidade, privacidade e inovação educacional.
2. Levantamento de requisitos com fontes autorizadas e identificação dos perfis de usuário.
3. Priorização do escopo e elaboração de histórias de usuário e critérios de aceitação.
4. Modelagem de processos, dados, permissões e arquitetura.
5. Prototipação de interface e validação inicial.
6. Desenvolvimento incremental com versionamento e revisões.
7. Testes funcionais, de integração, responsividade, acessibilidade e segurança aplicáveis.
8. Avaliação dos resultados e registro das limitações.
9. Elaboração da documentação e apresentação final.

## 11. Critérios de avaliação propostos

- requisitos e fluxos prioritários demonstrados;
- navegação e responsividade nos cenários definidos;
- separação entre conteúdo público e dados privados;
- permissões aplicadas no servidor quando houver backend;
- ausência de dados reais não autorizados;
- testes reproduzíveis e resultados registrados;
- documentação de instalação, arquitetura e decisões;
- clareza sobre o que está implementado, simulado e planejado;
- avaliação de usabilidade com participantes autorizados, se aprovada pelo orientador.

## 12. Governança, ética e proteção de dados

O protótipo deverá utilizar dados fictícios ou anonimizados. Não publicar notas, frequência, documentos, contatos ou identificadores de estudantes. Qualquer pesquisa com alunos, especialmente menores de idade, deverá seguir as orientações da ETEC e do orientador, com autorizações e salvaguardas adequadas.

A proposta não presume autorização do Centro Paula Souza para integrar sistemas, usar marcas institucionalmente ou operar serviços oficiais. Parcerias mencionadas em documentos conceituais não são consideradas formalizadas.

## 13. Entregáveis acadêmicos previstos

- documento de proposta e requisitos;
- diagramas de arquitetura, casos de uso e dados;
- protótipos de interface;
- código-fonte do recorte implementado;
- testes e evidências de validação;
- manual de execução e documentação técnica;
- relatório final conforme as normas da ETEC;
- apresentação e demonstração.

## 14. Equipe e orientação

Equipe de trabalho prevista: Luca, Fred, Bianca, Arthur e Higor. A divisão de responsabilidades deverá ser acordada pelo grupo e registrada com base nas contribuições reais. Orientador, calendário e regras específicas dependem da definição oficial da ETEC.

## 15. Situação e decisões pendentes

- [x] Tema escolhido pela equipe como proposta de TCC.
- [ ] Validar o tema com o orientador e a ETEC.
- [ ] Confirmar integrantes e responsabilidades oficiais.
- [ ] Definir problema de pesquisa com evidências.
- [ ] Fechar o recorte implementável e os critérios de aceitação.
- [ ] Confirmar metodologia, cronograma e formato de entrega.
- [ ] Validar tecnologias e infraestrutura.
- [ ] Executar implementação, testes e avaliação.
- [ ] Finalizar relatório e apresentação.

**Status atual:** planejamento da proposta. A escolha do tema pela equipe não equivale à aprovação formal do TCC pela ETEC.
