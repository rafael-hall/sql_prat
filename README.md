# sql_prat: prática de SQL com vagas de TI

Mini banco de dados de vagas de TI (dados fictícios) com 18 exercícios, do básico ao analítico, em SQLite.

A ideia veio do vídeo do @aroldo.araujo, “Explicando os requerimentos nas Vagas de T.I.”: o núcleo usado no dia a dia é `SELECT`, `FROM`, `WHERE`, `JOIN`, `GROUP BY` e `ORDER BY`.

> O `WHERE` merece cuidado especial: nunca faça `UPDATE` ou `DELETE` sem ele.

## Como rodar

Na pasta do projeto, com o `sqlite3` instalado:

```powershell
sqlite3 vagas.db ".read sql/01_schema.sql" ".read sql/02_seed.sql"
```

```powershell
sqlite3 -header -column vagas.db
```

Dentro do `sqlite3`, `.read sql/03_exercicios.sql` executa as suas respostas e `.quit` sai.

## Arquivos

| Arquivo | Conteúdo |
| --- | --- |
| `sql/01_schema.sql` | Tabelas `empresas`, `vagas`, `candidatos`, `candidaturas` |
| `sql/02_seed.sql` | Dados de exemplo |
| `sql/03_exercicios.sql` | 18 enunciados para resolver |
| `sql/04_respostas.sql` | Gabarito |
| `PROMPT_CLAUDE.md` | Prompt para estudar com um tutor de IA |

## Módulos

| Módulo | Tema | Exercícios |
| --- | --- | --- |
| 1 | `SELECT` + `FROM` | 1 a 3 |
| 2 | `WHERE` | 4 a 6 |
| 3 | `JOIN` | 7 a 9 |
| 4 | `GROUP BY` | 10 a 12 |
| 5 | `ORDER BY` | 13 a 15 |
| 6 | Projeto final | 16 a 18 |

O banco, os enunciados e o gabarito foram gerados com ajuda de IA.

## Progresso

- [ ] Módulo 1
- [ ] Módulo 2
- [ ] Módulo 3
- [ ] Módulo 4
- [ ] Módulo 5
- [ ] Módulo 6
