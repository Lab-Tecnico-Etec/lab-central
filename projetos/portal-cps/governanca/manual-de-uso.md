# Manual rápido de uso — Portal CPS

Este documento é um guia resumido. Para o procedimento completo, consulte o [Manual da equipe](./manual-da-equipe.md).

> O Portal CPS é um projeto acadêmico independente. Não representa produto oficial, parceria ou autorização do Centro Paula Souza. Use dados fictícios até obter as autorizações necessárias.

## Repositório e arquitetura

- Código: https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web
- Monorepo: frontend React + Vite + JavaScript + CSS; backend Python + FastAPI; SQLAlchemy + Alembic.
- Branch principal estável: main.
- Branch de integração: desenvolvimento.
- Branches iniciais: team/arthur-design, team/higor-backend e team/luca-integration.
- PR #5: https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/pull/5
- Roadmap de funcionalidades completas: https://github.com/Lab-Tecnico-Etec/Portal-CPS-Web/issues/6

## Responsabilidades

- Luca: coordenação geral, arquitetura transversal, integração e banco.
- Arthur: UI/UX, design e revisão visual.
- Higor: backend, APIs e regras de negócio.
- Bianca: implementação multidisciplinar conforme atribuição.
- Fred: pesquisa, requisitos e documentação.

## Instalação

Requisitos: Git, Node.js 20+, Python 3.11+.

Frontend:

```bash
cd frontend
npm install
npm run dev
npm run lint
npm run build
```

Backend (Windows PowerShell):

```powershell
cd backend
py -3 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
alembic upgrade head
python -c "from app.database import SessionLocal; from app.seed import seed_demo_data; db=SessionLocal(); seed_demo_data(db); db.close()"
uvicorn app.main:app --reload
```

Backend (Linux/macOS): use python3 -m venv .venv e source .venv/bin/activate, depois repita pip install, alembic upgrade head, seed e uvicorn.

## Fluxo de trabalho

1. Leia a Issue e os critérios de aceite.
2. Crie uma branch curta por tarefa a partir de desenvolvimento.
3. Implemente e execute os testes aplicáveis.
4. Abra PR para desenvolvimento, vinculando a Issue.
5. Aguarde revisão e CI.
6. Integre somente após aprovação.

Não faça push direto em main. Até a proteção do GitHub ser ativada, isso é uma regra de processo, não um bloqueio técnico.

## Estado da implementação

A primeira fatia pública inclui Home, Showcase, detalhes, unidades, eventos, oportunidades, páginas informativas Conecta/Memorial, API de leitura, banco próprio e CI. Ainda faltam autenticação, RBAC, painel editorial, submissões, moderação, testes de interface, implantação e validação institucional. A Issue #6 acompanha o roadmap.

## Segurança e autorização

- Não comite segredos, tokens ou arquivos .env com credenciais.
- Não use nomes, imagens, projetos ou dados reais sem autorização.
- Não use marcas institucionais nem alegue integração oficial sem aprovação.
- Não exponha rascunhos ou dados pessoais em endpoints públicos.
- Memorial requer consentimento, curadoria, correção e retirada; não deve ranquear pessoas.

## Ajuda

Dúvidas de design: Arthur. Backend/API: Higor. Banco e integração: Luca. Pesquisa/documentação: Fred. Escopo, prioridade ou conflito transversal: Luca.
