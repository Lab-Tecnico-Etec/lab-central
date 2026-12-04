# Manual de uso da equipe — Portal CPS

**Público:** integrantes da equipe Portal CPS  
**Versão:** 1.0  
**Objetivo:** orientar como acessar o projeto, organizar tarefas, colaborar no design e desenvolvimento e entregar mudanças com segurança.

> Este é um projeto acadêmico/prototípico independente. Não representa produto oficial, parceria ou autorização do Centro Paula Souza. Até que haja autorização, use apenas conteúdo demonstrativo, dados fictícios e identidade visual própria/provisória. Não publique dados pessoais, materiais internos, logotipos ou trabalhos de terceiros sem permissão.

## 1. Onde encontrar cada informação

| Recurso | Para que serve |
|---|---|
| Repositório central `Lab-Tecnico-Etec/lab-central` | Documentos de planejamento, arquitetura e governança |
| Repositório de implementação `Portal-CPS-Web` | Código-fonte, componentes, páginas, testes e documentação técnica (a criar) |
| GitHub Issues | Registrar tarefas, bugs, dúvidas e decisões necessárias |
| GitHub Projects | Acompanhar o andamento do trabalho |
| Pull Requests (PRs) | Revisar e integrar alterações no código |
| Figma ou ferramenta acordada | Protótipos, fluxos, componentes e comentários de design |
| Chat da equipe | Comunicação rápida; decisões importantes devem ser registradas no GitHub |

Documentos de referência:
- [Blueprint técnico](../README.md)
- [Governança da equipe](./equipe-e-permissoes.md)
- [Fluxo operacional](./fluxo-operacional.md)

## 2. Quem faz o quê

- **Luca — coordenação geral:** define prioridades e escopo, integra as áreas, acompanha o projeto e lidera Banco de Dados se houver necessidade comprovada.
- **Arthur — chefe de Design:** coordena UI/UX, identidade visual, protótipos e decisões visuais; organiza as propostas e trabalha com Luca e a equipe.
- **Higor — chefe de Backend/API:** coordena arquitetura backend, serviços, contratos e dependências do backend com o banco.
- **Bianca — desenvolvimento multidisciplinar:** contribui em frontend, backend e tarefas de banco conforme atribuição e experiência demonstrada.
- **Fred — pesquisa e documentação:** organiza requisitos, fontes, documentação e pesquisa; apoia Arthur em UX e conteúdo.

A votação serve para ouvir a equipe e comparar ideias. Decisões estratégicas, de escopo ou que afetem várias áreas são ratificadas por Luca após ouvir os responsáveis. Arthur e Higor têm autonomia operacional em suas áreas dentro do escopo aprovado.

## 3. Como começar

1. Confirme com Luca que você está incluído na equipe e qual é sua frente de trabalho.
2. Acesse o repositório de implementação quando ele for criado.
3. Leia o README e este manual antes de alterar arquivos.
4. Configure Git e GitHub na máquina.
5. Clone o repositório e abra a pasta no editor.
6. Consulte as Issues disponíveis e confirme a tarefa com a liderança da área.
7. Não comece uma tarefa sem entender o resultado esperado e os critérios de aceite.

### Comandos básicos

Substitua o endereço abaixo pelo endereço real do repositório após sua criação:

```bash
git clone https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web.git
cd Portal-CPS-Web
git status
git pull
```

Se o repositório for criado como privado, o GitHub solicitará autenticação de uma conta autorizada.

## 4. Como escolher e iniciar uma tarefa

1. Abra a aba **Issues** do repositório.
2. Leia o título, descrição, critérios de aceite, responsável, prioridade e dependências.
3. Se algo estiver ambíguo, pergunte antes de implementar e registre a resposta na Issue.
4. Confirme com a liderança da área quem executará e quem revisará.
5. Mova o cartão no Project para **Em andamento**, se o quadro estiver configurado.
6. Crie uma branch curta para a tarefa.

Exemplos:
- `feat/home-hero`
- `feat/showcase-card`
- `fix/mobile-menu`
- `design/showcase-layout`
- `docs/contribution-guide`

Não trabalhe diretamente em `main`.

## 5. Como colaborar no design com Arthur

Arthur coordena a frente de Design. Para colaborar:

1. Consulte o briefing e os objetivos da página/componente na Issue.
2. Antes de desenhar, identifique público, necessidade, conteúdo, ação principal e dispositivos prioritários.
3. Crie alternativas quando houver decisões importantes; explique vantagens, limitações e referências.
4. Registre no arquivo/Figma o nome da página, estado, versão e responsável.
5. Use comentários para dúvidas e decisões; decisões finais relevantes devem ser resumidas na Issue.
6. Peça revisão de Arthur e alinhamento de Luca quando a proposta alterar escopo, navegação ou direção geral do produto.
7. Após aprovação, entregue especificações úteis ao frontend: dimensões flexíveis, espaçamentos, tipografia, cores/tokens, estados, responsividade, comportamento e assets autorizados.

### Checklist de um design pronto para implementação

- [ ] Objetivo e público da tela estão claros.
- [ ] Hierarquia visual e ação principal estão definidas.
- [ ] Estados normal, hover, foco, ativo, carregando, vazio e erro foram considerados quando aplicáveis.
- [ ] Versões mobile e desktop foram avaliadas.
- [ ] Contraste, teclado, foco visível e leitura foram considerados.
- [ ] Textos e imagens são demonstrativos ou autorizados.
- [ ] Ícones, fontes e imagens têm licença/uso permitido.
- [ ] Componentes reutilizáveis e tokens foram identificados.
- [ ] Arthur revisou a proposta; Luca foi consultado quando necessário.

**Importante:** não copiar a marca oficial do CPS nem sugerir que o protótipo é um site institucional. Até autorização formal, criar identidade visual provisória e claramente independente.

## 6. Como fazer uma alteração no código

Exemplo de fluxo:

```bash
git switch desenvolvimento
git pull
git switch -c feat/nome-da-tarefa

# faça as alterações e teste

git status
git add .
git commit -m "feat: descreve a alteração"
git push -u origin feat/nome-da-tarefa
```

Depois:
1. Abra um Pull Request no GitHub.
2. Vincule a Issue correspondente.
3. Explique o que mudou e por quê.
4. Informe como testar e quais verificações executou.
5. Anexe capturas de tela para mudanças visuais.
6. Solicite revisão da liderança da área e de outra pessoa quando aplicável.
7. Corrija os comentários antes do merge.

Os nomes das branches devem seguir a configuração real do repositório. Se a branch `desenvolvimento` ainda não existir, não a crie por conta própria sem alinhar com Luca.

## 7. Como revisar um Pull Request

Ao revisar:
- Verifique se a alteração corresponde à Issue.
- Confira se os critérios de aceite foram atendidos.
- Leia o código e procure regressões, duplicação, riscos e falta de testes.
- Rode os testes aplicáveis ou confira as evidências.
- Em interface, avalie responsividade, acessibilidade e consistência visual.
- Em backend/API, confira validação, erros, segurança e compatibilidade dos contratos.
- Em banco, confira integridade, migrations e impacto nos dados.
- Registre comentários objetivos e sugestões acionáveis.

Não aprove o próprio PR. Não faça merge de PR com CI quebrada ou pendências críticas sem uma exceção explicitamente justificada e registrada.

## 8. Como comunicar progresso

Em cada atualização, informe:
- **Concluído:** o que foi entregue.
- **Próximo passo:** o que pretende fazer.
- **Bloqueio:** o que impede continuar.
- **Ajuda necessária:** quem precisa responder ou revisar.

Se uma tarefa ficar maior do que o previsto, avise a liderança e proponha dividir em Issues menores. Não esconda bloqueios nem altere o escopo silenciosamente.

## 9. Segurança e cuidado com arquivos

Nunca:
- Commite senhas, tokens, chaves privadas ou arquivos `.env` com segredos.
- Coloque dados reais de alunos, professores ou funcionários sem autorização e base legítima.
- Publique fotos, portfólios ou trabalhos sem autorização e licença verificadas.
- Inclua documentos internos ou informações institucionais não públicas.
- Faça push direto em `main`.
- Altere configurações críticas ou dependências sem registrar o motivo.

Use `.env.example` apenas com nomes de variáveis e valores fictícios, nunca com credenciais reais.

## 10. Quando uma tarefa pode ser considerada concluída

A tarefa só está concluída quando:
- Critérios de aceite foram atendidos.
- Código/design foi revisado.
- Testes e verificações aplicáveis passaram.
- Documentação foi atualizada.
- PR foi integrado pelo fluxo acordado.
- Evidências e limitações foram registradas na Issue.

Uma tarefa integrada não significa que já está publicada para o público. Publicação depende de validação, autorização e decisão de release.

## 11. Dúvidas e decisões

- Dúvida de Design: procure Arthur.
- Dúvida de Backend/API: procure Higor.
- Dúvida de Banco de Dados: alinhe com Luca; Higor participa quando afetar backend.
- Dúvida de requisitos, fontes e documentação: procure Fred.
- Dúvida de prioridade, escopo, conflito entre áreas ou compromisso externo: procure Luca.
- Risco de privacidade, autorização institucional ou direitos autorais: pause a publicação/atividade afetada e escale a questão.

## 12. Checklist rápido antes de começar

- [ ] Li a Issue e entendi o resultado esperado.
- [ ] Sei quem é responsável e quem revisará.
- [ ] Confirmei dependências e branch de destino.
- [ ] Tenho acesso ao repositório e às ferramentas necessárias.
- [ ] Sei como validar a entrega.
- [ ] Não preciso usar dados ou materiais sem autorização.

**Regra de ouro:** se não está claro o que precisa ser entregue, pergunte antes; se uma decisão muda o projeto, registre; se uma entrega não foi revisada e testada, ainda não está pronta.
