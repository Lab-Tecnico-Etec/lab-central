# Manual da equipe — Site Etec Itaquera

## 1. O que é o projeto

O projeto desenvolve um site público para apresentar especificamente a Etec de Itaquera: escola, cursos da unidade, notícias, eventos, projetos, produções, história, contato e comunidade.

Não é portal geral do Centro Paula Souza, diretório de Etecs/Fatecs ou sistema acadêmico. O NSA 2.0 é separado.

## 2. Onde trabalhar

- Código: [Lab-Tecnico-Etec/Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web)
- Escopo: [Site Etec Itaquera](../README.md)
- Governança: [Equipe e permissões](./equipe-e-permissoes.md)
- Fluxo operacional: [Fluxo de trabalho](./fluxo-operacional.md)
- Manual rápido: [Manual de uso](./manual-de-uso.md)

## 3. Responsabilidades

- Luca: coordenação geral, escopo, prioridades e integração.
- Arthur: design, UI/UX, identidade visual de referência e acessibilidade visual.
- Higor: backend/API se a necessidade for comprovada.
- Bianca: desenvolvimento multidisciplinar conforme tarefas.
- Fred: pesquisa, requisitos, conteúdo e documentação.

## 4. Como começar

1. Leia o escopo e a Issue atribuída.
2. Confirme critérios de aceite, responsável e dependências.
3. Confira a branch de integração indicada pela equipe.
4. Crie uma branch curta para sua tarefa.
5. Implemente e teste apenas o escopo combinado.
6. Abra PR e aguarde revisão.

Não faça alterações diretamente em main. Verifique as regras reais do GitHub, pois orientações documentais não ativam proteção técnica.

## 5. Ambiente técnico

A stack deve ser confirmada por auditoria da branch de implementação que a equipe decidir adotar. Não instale Next.js, React, Vite, Python, FastAPI, banco ou CMS por inferência de documentos antigos. Consulte manifests e instruções atuais do repositório e registre decisões técnicas antes de alterar a fundação.

## 6. Design e conteúdo

Preservar a identidade visual de referência do protótipo Canva, conforme o escopo acordado. Projetar desktop e mobile, estados de carregamento/vazio/erro, teclado, foco, contraste e leitores de tela.

Todo conteúdo real deve ter fonte e responsável. Fotos, vídeos, trabalhos, depoimentos, marcas e dados pessoais dependem de direitos e autorizações aplicáveis.

## 7. Segurança

- Não versionar tokens, senhas, chaves ou arquivos .env com segredos.
- Não usar dados pessoais reais em ambiente demonstrativo.
- Não expor rascunhos editoriais ou dados privados em endpoints públicos.
- Não presumir SSO, APIs, banco ou integração com NSA/CPS.
- Registrar limitações e riscos antes de homologação.

## 8. Estado de implementação

O estado de branches, PRs, CI, testes, API, banco e deploy deve ser conferido no GitHub. PR aberta não significa merge; merge não significa deploy; deploy não significa homologação institucional.
