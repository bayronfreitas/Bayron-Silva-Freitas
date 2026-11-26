# CLAUDE.md

Regras gerais do projeto para o Claude Code. Mantenha este arquivo curto: tudo aqui entra no contexto de toda sessão.

## Visão geral
- **Projeto:** <nome do projeto>: <uma frase sobre o que ele faz>
- **Stack:** <linguagem / framework / banco de dados>
- **Estrutura:**
  - `src/`: código da aplicação
  - `tests/`: testes automatizados
  - `docs/`: documentação
  - `.claude/`: skills, subagents e hooks do Claude Code

## Comandos
```bash
# instalar dependências
<ex: npm install | pip install -r requirements.txt>
# rodar testes
<ex: npm test | pytest>
# lint / formatação
<ex: npm run lint | ruff check . && ruff format .>
```

## Regras de código
- Siga o estilo do código ao redor: nomes, idioma, densidade de comentários.
- Funções pequenas e com uma responsabilidade; evite abstrações prematuras.
- Não deixe código morto, `console.log`/`print` de debug nem TODOs sem contexto.
- Toda mudança de comportamento vem acompanhada de teste.
- Nunca coloque segredos (chaves, tokens, senhas) no código; use variáveis de ambiente.
- Valide toda entrada externa (usuário, rede, arquivos).

## Fluxo de trabalho
1. Entenda a tarefa e leia o código relevante antes de editar.
2. Faça mudanças pequenas e focadas.
3. Rode testes e linter antes de considerar a tarefa concluída.
4. Para revisões de código use a skill `/revisar-codigo`.
5. Para auditoria de segurança delegue ao subagent `auditor-seguranca`.

## Git
- Commits pequenos, mensagens no imperativo (`Adiciona validação de e-mail`).
- Nunca faça commit direto na branch principal; use branches `feature/...`, `fix/...`.
- Não faça push nem abra PR sem pedido explícito.

## O que NÃO fazer
- Não edite arquivos gerados (`dist/`, `build/`, lockfiles) manualmente.
- Não desative testes ou regras de lint para "fazer passar".
- Não adicione dependências novas sem justificar.
