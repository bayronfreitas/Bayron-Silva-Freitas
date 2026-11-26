---
name: revisar-codigo
description: Revisa as mudanças atuais do repositório (diff, branch ou arquivos indicados) procurando bugs, problemas de segurança, falta de testes e desvios das regras do CLAUDE.md. Use quando o usuário pedir "revise o código", "code review", "revisar PR" ou antes de um commit importante.
---

# Revisar código

Siga os passos em ordem. Não edite arquivos durante a revisão, a menos que o usuário peça explicitamente para aplicar as correções.

## 1. Definir o escopo
- Se o usuário indicou arquivos, branch ou PR, use isso.
- Senão, revise as mudanças locais:
  ```bash
  git status --short
  git diff HEAD
  ```
- Se não houver mudanças, compare com a branch principal: `git diff main...HEAD`.
- Liste os arquivos no escopo antes de começar.

## 2. Entender o contexto
- Leia o `CLAUDE.md` para conhecer as regras do projeto.
- Para cada arquivo alterado, leia o arquivo inteiro (não só o diff) e as funções que chamam/são chamadas pelo código alterado.
- Identifique a intenção da mudança (mensagem de commit, descrição do PR, nomes).

## 3. Checklist de revisão
Para cada mudança, verifique:

**Corretude**
- [ ] A lógica faz o que a intenção indica? Casos de borda (vazio, nulo, zero, limites, unicode)?
- [ ] Tratamento de erros: exceções engolidas, erros sem contexto, recursos não liberados?
- [ ] Concorrência/assincronia: `await` esquecido, condições de corrida?

**Segurança**
- [ ] Entrada externa validada? Risco de injeção (SQL, comando, path traversal, XSS)?
- [ ] Segredos no código ou em logs?
- [ ] Autorização verificada onde necessário?
- Se houver risco relevante, delegue uma análise mais profunda ao subagent `auditor-seguranca`.

**Testes**
- [ ] O comportamento novo/alterado tem teste?
- [ ] Os testes cobrem o caminho de erro e os casos de borda?

**Qualidade**
- [ ] Código duplicado que poderia reutilizar algo existente?
- [ ] Nomes claros, funções com uma responsabilidade?
- [ ] Segue as regras do `CLAUDE.md`?

## 4. Validar
Rode os comandos de verificação definidos no `CLAUDE.md` (testes e linter) e anote o resultado. Se algo falhar, inclua a saída relevante no relatório.

## 5. Confirmar cada achado
Antes de reportar, confirme cada problema relendo o código: aponte o cenário concreto (entrada → resultado errado). Descarte suspeitas que não se sustentam.

## 6. Relatório
Responda neste formato:

```markdown
## Revisão de código

**Escopo:** <arquivos / branch>
**Testes:** ✅ passaram | ❌ falharam (resumo)
**Lint:** ✅ ok | ❌ N problemas

### 🔴 Crítico (bloqueia o merge)
- `arquivo.ext:linha`: descrição. **Cenário:** ... **Sugestão:** ...

### 🟡 Importante
- ...

### 🟢 Sugestões
- ...

**Veredito:** Aprovado | Aprovado com ressalvas | Mudanças necessárias
```

Se não houver achados em uma categoria, omita a seção. Ordene do mais grave para o menos grave.
