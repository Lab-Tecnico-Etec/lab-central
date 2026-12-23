# Site da Etec de Itaquera — blueprint e governança

> Documento de escopo e coordenação do repositório [Portal-CPS-Web](https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web), cujo propósito correto é o **site institucional da Etec de Itaquera**. O projeto é acadêmico e independente; não representa produto oficial, parceria, integração ou aprovação do Centro Paula Souza ou da unidade.

## Identidade do projeto

O nome de trabalho é **Site Etec Itaquera**. O repositório mantém, por enquanto, o nome técnico Portal-CPS-Web por continuidade do histórico. A sigla CPS é referência à identidade institucional, não indicação de que o produto seja um portal central do Centro Paula Souza.

O produto não é um portal geral da rede, não cataloga todas as Etecs/Fatecs e não substitui canais ou sistemas oficiais. Seu foco é apresentar a unidade de Itaquera à comunidade.

## Propósito

Construir uma presença digital pública, responsiva e acessível para apresentar a Etec de Itaquera, seus cursos, notícias, eventos, projetos, produções, espaços, história e realizações. A experiência deve preservar a identidade visual institucional de referência e melhorar a descoberta de informações, a acessibilidade e a valorização da comunidade escolar.

## Relação com o NSA 2.0

O site e o NSA 2.0 são produtos separados:

- Site Etec Itaquera: comunicação e apresentação pública da unidade.
- NSA 2.0: apoio à vida acadêmica e aos processos da comunidade escolar.

Cada produto mantém seus próprios dados, autenticação, permissões, contratos e responsabilidades. Não há acesso direto ao banco do NSA. Qualquer integração futura depende de autorização, finalidade definida, minimização de dados e contratos documentados.

## Escopo funcional em estudo

- Página inicial e apresentação da unidade.
- História, identidade e informações institucionais validadas.
- Cursos efetivamente oferecidos pela Etec de Itaquera.
- Notícias, comunicados e conteúdo editorial.
- Eventos, feiras, mostras e atividades da unidade.
- Showcase de projetos, TCCs, pesquisas e produções com créditos e autorizações.
- Memorial e reconhecimento plural, com governança editorial e direito de correção/retirada.
- Contato, localização e acesso rápido a canais institucionais validados.
- Experiência responsiva e acessível.

Esses itens representam escopo de planejamento; não afirmam implementação concluída nem disponibilidade de dados oficiais.

## Fora do escopo

- Portal geral do Centro Paula Souza.
- Diretório central de todas as Etecs e Fatecs.
- Gestão acadêmica, notas, frequência, matrícula ou prontuário.
- Substituição do NSA, SED ou outros sistemas oficiais.
- Integração ou coleta de dados institucionais sem autorização.
- Publicação de informações pessoais, imagens ou trabalhos sem autorização e validação.

## Estado técnico registrado no último levantamento

O repositório possui histórico de implementação com frontend React + Vite + JavaScript + CSS e backend Python + FastAPI, SQLAlchemy, Alembic e banco configurável. A situação de branches, PRs, CI, rotas e testes deve ser confirmada no GitHub antes de qualquer relatório de status; este blueprint não deve ser tratado como comprovação de que todos os itens continuam operacionais.

O frontend consome a API HTTP. O navegador não deve acessar o banco diretamente. Dados demonstrativos devem ser identificados e não podem ser confundidos com conteúdo institucional real.

## Diretrizes editoriais, privacidade e segurança

- Identificar a origem e a data de atualização do conteúdo.
- Exigir revisão antes de publicar informações institucionais.
- Usar dados fictícios enquanto autorizações não existirem.
- Obter autorizações aplicáveis para marcas, fotos, vídeos, trabalhos e depoimentos.
- Para o Memorial, adotar consentimento, créditos, critérios editoriais transparentes, direito de correção/resposta e retirada.
- Não criar ranking de estudantes ou professores como medida de valor pessoal.
- Expor publicamente apenas conteúdo aprovado para publicação.
- Não coletar dados além do necessário para a finalidade do site.

## Direção visual e acessibilidade

- Preservar a identidade visual institucional de referência já presente no protótipo.
- Melhorar hierarquia, legibilidade, navegação e consistência sem descaracterizar a unidade.
- Projetar para desktop e dispositivos móveis.
- Adotar WCAG 2.2 AA como referência.
- Prever navegação por teclado, foco visível, contraste, semântica e texto alternativo.

## Próximos marcos de trabalho

1. Corrigir a nomenclatura e alinhar escopo em todos os documentos do projeto.
2. Revisar o protótipo existente e separar o que é conteúdo real, fictício e pendente de autorização.
3. Validar com a comunidade escolar quais informações e jornadas o site precisa atender.
4. Consolidar arquitetura de informação e conteúdo da unidade.
5. Revisar identidade visual, desktop e mobile.
6. Confirmar o estado real das branches, PRs, CI, testes e execução local.
7. Completar testes funcionais, acessibilidade, responsividade e estados de erro.
8. Definir governança editorial e processo de atualização do conteúdo.
9. Preparar homologação, segurança, backup, monitoramento e política de privacidade.
10. Obter as autorizações institucionais necessárias antes de publicar como site oficial ou utilizar conteúdo institucional real.

## Governança da equipe

- **Luca:** coordenação geral, escopo, integração e decisões transversais.
- **Arthur:** Design, UI/UX, identidade visual e protótipos.
- **Higor:** Backend/API, caso a necessidade seja confirmada.
- **Bianca:** colaboração multidisciplinar conforme as tarefas.
- **Fred:** pesquisa, requisitos e documentação.

Consulte os documentos de governança desta pasta para fluxo operacional, permissões e manual da equipe.

## Qualidade

Meta de referência: WCAG 2.2 AA, testes automatizados nas rotas críticas, revisão visual em diferentes larguras, segurança de dependências, validação de conteúdo e monitoramento após implantação.

## Limite institucional

Este projeto é uma proposta acadêmica independente. Não se deve afirmar que é o site oficial da Etec de Itaquera ou um produto oficial CPS/ETEC sem autorização formal. A denominação “site institucional da Etec de Itaquera” descreve o objetivo do projeto, não uma aprovação ou vínculo institucional já concedido.
