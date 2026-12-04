# footrule-av: footrule e Spearman em permutações que evitam um padrão de tamanho 3

D(π) = Σ|π(i) − i| (footrule de Spearman), S(π) = Σ(π(i) − i)² (numerador do ρ de Spearman).
Pergunta: totais, distribuições e leis-limite de D e S em Av_n(σ), σ ∈ {132, 231, 123}
(213 ≅ 132 e 312 ≅ 231 por inversa/reverso-complemento; 321 é conhecido: D = 2·inv).
Origem: candidato 1 de `../projetos/paper2/02-problemas-abertos/reports/Candidatos a paper inédito.md`.

## Mapa
| Caminho | Conteúdo |
|---|---|
| `src/ShiftDP.jl` | DP com variável catalítica s (deslocamento) para 132 e 231: totais e distribuição de D |
| `src/Guess.jl`, `src/ExactNull.jl` | adivinhação de recorrências (mod p) e núcleo exato sobre Q |
| `checks/brute.jl`, `checks/check_dp.jl` | força bruta independente; `julia checks/check_dp.jl 10` |
| `checks/check_gf231.jl` | confere a forma fechada de ΣD(231) contra o DP |
| `scripts/` | guess_alg.jl, guess_alg_modp.jl, rec_exact.jl, closed_form.jl |
| `compute.jl` | `julia compute.jl 300` → `out/totals_{132,231}.tsv` |
| `src/MinerPak.jl`, `compute123.jl` | matriz de Miner–Pak (123, 132); `out/totals_123.tsv` |
| `src/MomentDP.jl`, `scripts/limit_moments.jl` | momentos de D até n = 200 → `out/moments_*.tsv` |
| `checks/symbolic*.py` | provas simbólicas (sympy; venv no scratchpad — recriar com `pip install sympy`) |
| `docs/` | provas (`prova_231.md`, `provas_132_123.md`, `lei_limite.md`) e PDFs/textos da literatura |
| `paper/main.tex`, `paper/main-pt.tex` | rascunho do paper (inglês e português) |
| `docs/lei_132.md`, `checks/check_tunnels132.jl`, `checks/check_rank132.jl`, `scripts/funcional132.jl` | lei-limite de 132 |
| `lit/` | busca sistemática de literatura (`RELATORIO.md`) |
| `NOTAS.md` | estado, resultados e próximos passos |

## Regras (as mesmas de xi-sym / doubly-sorted)
1. Toda afirmação tem classe: [PROVADO] (com prova escrita ou Lean), [VERIFICADO-COMP] (duas
   implementações independentes concordam), [CONJECTURA] (só dados). Nunca promova sem evidência.
2. Nenhum número sem script reproduzível; resultados em `out/`.
3. Nenhuma referência inventada; citação não lida leva `TODO verify`.
4. Resultado bom demais é alerta: conferir em n pequeno à mão.
5. Contato externo (OEIS, e-mail a autores) só com aprovação explícita do usuário.
