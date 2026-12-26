# Análise de desempenho de operações de atendimento | SQL

**Welder Castro — Projeto de portfólio em Análise de Dados**

## Objetivo
Analisar o volume de atendimento, tempo médio (TMA), taxa de resolução e cumprimento de metas para identificar oportunidades de melhoria operacional.

O estudo foi motivado pela minha experiência em atendimento e serviços financeiros. A base é **inteiramente simulada** para fins educacionais, sem informações de clientes ou empresas reais. As consultas foram executadas e interpretadas no DBeaver durante prática orientada.

## Base e ferramentas
- 2.400 atendimentos, 12 atendentes, 3 equipes; julho a dezembro de 2026.
- SQLite e DBeaver Community.
- Quatro tabelas relacionais: `atendimentos` (ocorrências), `atendentes` (cadastro), `equipes` (grupos) e `metas` (volume planejado mensal por equipe).
- Relacionamentos: atendimentos → atendentes → equipes; metas → equipes.

## Indicadores gerais
| Indicador | Resultado |
|---|---:|
| Atendimentos | 2.400 |
| Resolvidos | 1.955 |
| Não resolvidos | 445 |
| Taxa de resolução | 81,46% |
| TMA | 7,00 min |

| Canal | Volume | TMA (min) |
|---|---:|---:|
| Telefone | 1.176 | 6,95 |
| Chat | 999 | 7,04 |
| E-mail | 225 | 7,07 |

Telefone respondeu por 49% do volume. E-mail teve o maior TMA, mas a diferença em relação ao telefone foi de apenas 0,12 minuto (7,2 segundos).

## Comparação por equipe
| Equipe | Atendimentos | TMA (min) | Resolução |
|---|---:|---:|---:|
| B | 935 | 5,96 | 88,77% |
| A | 795 | 7,02 | 78,99% |
| C | 670 | 8,43 | 74,18% |

A equipe B se destacou nos três indicadores: maior volume, menor TMA e maior taxa de resolução. É uma referência para investigar práticas de atendimento.

## Cumprimento de metas em dezembro
| Equipe | Meta | Realizado | Cumprimento |
|---|---:|---:|---:|
| A | 135 | 140 | 103,70% |
| B | 150 | 175 | 116,67% |
| C | 115 | 85 | 73,91% |

A equipe C ficou 30 atendimentos abaixo da meta. A análise mensal com LAG revelou uma queda de 120 para 85 atendimentos entre novembro e dezembro (35 a menos, ou 29,17%).

## Recomendação
Investigar a redução da equipe C: verificar horas trabalhadas, dimensionamento, distribuição de demanda, complexidade dos casos e eventuais indisponibilidades. Esses fatores não estão registrados nesta base; portanto, não é possível identificar a causa apenas com os dados disponíveis. Comparar os fluxos das equipes B e C pode revelar oportunidades de melhoria.

## Consultas e competências
Exploração e filtros (SELECT, WHERE, LIMIT); agregações (COUNT, SUM, AVG, ROUND); agrupamentos (GROUP BY); ordenação (ORDER BY); relacionamentos (JOIN e LEFT JOIN); CTE (WITH), extração do mês (SUBSTR) e função de janela LAG.

### Como reproduzir
1. Abra o banco `atendimento.sqlite` no DBeaver, usando uma conexão SQLite.
2. Abra `consultas.sql`. Execute as consultas individualmente com Ctrl+Enter.
3. Confira os arquivos CSV de resultados com prefixos numéricos. Os CSVs na raiz contêm os dados simulados de cada tabela. Alternativamente, execute `criar_base.sql` em um banco SQLite vazio.

**Nota:** TMA = média da duração em segundos dividida por 60. Resolução = atendimentos resolvidos / total × 100. Cumprimento = realizados / meta × 100. Volume não mede produtividade por hora sem dados de jornada.
