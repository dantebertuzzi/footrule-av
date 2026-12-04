# Displacement, Spearman's footrule and Spearman's ρ in permutations avoiding a pattern of length 3

Code, data, proofs and manuscript for the displacement distribution
h_n(d) = #{(π, i) : π ∈ Av_n(σ), π(i) − i = d}, σ ∈ {132, 231, 123}, and its consequences for
Spearman's footrule D(π) = Σ|π(i) − i| and S(π) = Σ(π(i) − i)²: closed forms for ΣD and ΣS in all
three classes, mean asymptotics, and the Airy limit law of D/n^{3/2} in Av_n(231).

| Path | Contents |
|---|---|
| `paper/main.tex`, `paper/main.pdf` | manuscript |
| `docs/prova_231.md`, `docs/provas_132_123.md`, `docs/lei_limite.md` | proofs (Portuguese) |
| `src/ShiftDP.jl` | DP on the decomposition π = α n β with a catalytic displacement variable (132, 231): totals and full distribution of D |
| `src/MinerPak.jl` | totals from the Miner–Pak position–value matrix (123, 132) |
| `src/MomentDP.jl` | first four moments of D (132, 231) |
| `src/Guess.jl`, `src/ExactNull.jl`, `scripts/` | guessing of recurrences / algebraic equations, exact kernels over Q |
| `checks/` | brute force and cross-checks (`*.jl`); symbolic proofs of the generating-function identities (`symbolic*.py`, SymPy) |
| `out/` | totals up to n = 300, moments up to n = 200 |
| `lean/` | Lean 4 (no Mathlib): definitions and kernel-checked Theorems 1–3 and Table 1 for n ≤ 6; see `STATEMENTS.md` |

## Reproducing

```sh
julia compute.jl 300            # out/totals_{132,231}.tsv
julia compute123.jl 300         # out/totals_123.tsv
julia checks/check_dp.jl 10     # DP vs brute force
julia checks/check_minerpak.jl  # Miner–Pak vs brute force and DP
julia checks/check_h231.jl      # Theorem 3 vs brute force and DP
julia checks/check_h123.jl      # Theorem 2 vs Miner–Pak
julia scripts/limit_moments.jl 200
pip install sympy && python checks/symbolic231.py && python checks/symbolic132.py \
  && python checks/symbolic123.py && python checks/symbolic231_limit.py
cd lean && lake build && lake env lean FootruleAv/Axioms.lean
```

Lean 4 toolchain `v4.37.0-rc1` (see `lean/lean-toolchain`). Building `Small.lean` takes about 40 s.
