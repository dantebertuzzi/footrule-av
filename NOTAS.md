# NOTAS — footrule-av

## Estado em 2026-12-03

### Verificado computacionalmente
O DP com deslocamento (`src/ShiftDP.jl`) bate com a força bruta independente (`checks/brute.jl`)
em ΣD, ΣS e na distribuição completa de D, n ≤ 10, para 132 e 231; e com a enumeração da pesquisa
(`av14.txt`, outro código) em ΣD e ΣS de 231 até n = 14. Termos até n = 300 em `out/`.

| Total | Resultado | Faixa conferida |
|---|---|---|
| ΣD em Av_n(132) | (2n−1)!/((n−1)!)² − 4^(n−1)  (A172060 deslocada) | n = 1..300 |
| ΣS em Av_n(132) | (n/12)((n+1)(n+2)Cat(n+1) − 3·4^n)  (A000184, offset 2) | n = 2..300 |
| ΣS em Av_n(231) | n·4^(n−1) − (2n−1)·C(2n−2, n−1)  (A153338) | n = 1..300 |
| ΣS em Av_n(123) | **4^n + C(2n,n)·(n² − 4n − 3)/3** (NOVO; ausente do OEIS) | n = 1..300 |
| ΣD em Av_n(231) | **F(x) = (1 − √(1 − 4x²C(x)²))/(1 − 4x) = 2x²C²·C(x²C²)/(1−4x)** (NOVO; ausente do OEIS) | n = 1..300 |

C(x) = função geradora de Catalan. ΣD(231) também satisfaz recorrência P-recursiva de ordem 4,
grau 2 (`scripts/rec_exact.jl out/totals_231.tsv 3 4 2`), polinômio característico (λ−4)³(3λ+4);
a raiz −4/3 vem da singularidade x = −3/4 de √(1 − 4x²C²). Equação algébrica:
G⁴ − 4G³ + 8(1−x)G² − 8(1−2x)G + 16x² = 0 com G = (1−4x)F (biquadrada em H = G − 1).

### Av(123) e terceira implementação (Miner–Pak)
`src/MinerPak.jl` usa as fórmulas exatas da matriz posição–valor de Miner & Pak (arXiv:1303.7313,
Lemas 4.2 e 5.3; texto em `docs/miner-pak.txt`): ΣD = Σ_{j,k} P_n(j,k)|j−k|. Confere com a força
bruta de 123 até n = 14 e com o DP de 132 até n = 60 (`checks/check_minerpak.jl`). Termos de 123
até n = 300 em `out/totals_123.tsv`.
- ΣD(123): P-recursiva de ordem 4, grau 4 (`scripts/rec_exact.jl out/totals_123.tsv 3 4 4`),
  característico 8(λ−4)²(λ+4)(553λ+71); NÃO algébrica com grau ≤ 6 em F e ≤ 30 em x; sem forma
  fechada com 4^n, C(2n,n), (−4)^n, (−1)^n C(2n,n). [CONJECTURA quanto à recorrência]

### Provas
- ΣD e ΣS em Av(231): **provadas** em `docs/prova_231.md` (lema do caminho + identidades racionais
  em s = √(1−4x) conferidas por sympy em `checks/symbolic231.py`).
- Av(132) e Av(123): **provadas** em `docs/provas_132_123.md` — a distribuição completa do
  deslocamento h_n(d) tem forma fechada nas duas classes (Teoremas 1 e 2); ΣD, ΣS saem como corolário.
  ΣD(123) = 2n(n−1)Cat_{n−1} − 2Σ_{b≤(n−1)/2}(n−1−2b)Cat_b Cat_{n−1−b}.
- Teorema 1 (132): h_n(d) = #{π : posição de n > |d|}. Teorema 2 (123): h_n(d) = 2Cat_{n−1} − [n+d ímpar]Cat_aCat_b.

### Médias (estatística)
- Av(132): E[D] = n(n+1)/2 − 4^(n−1)/Cat_n (exata, da fórmula fechada).
- Av(231): E[D] ~ √π·n^{3/2}(1 − (√2/Γ(3/4)) n^{−1/4} + …) — convergência lenta por causa do n^{−1/4}.
- Av(123): E[D]/n² → ~0,5 (numérico).

### Interpretação (para a prova)
231-evitante ↔ árvore binária (α = subárvore esquerda, β = direita, n = raiz). O termo de cada
nó é |R(v) − rd(v)|, R = tamanho da subárvore direita, rd = nº de passos à direita da raiz até v.
Sem o módulo a soma é 0. A composição C(x²C²) sugere uma prova bijetiva/por decomposição.

## Literatura (lida em 2026-12-03)
- **Elizalde, tese MIT 2004** (`docs/elizalde-thesis.pdf`/.txt). §2.2.2 "shifted tunnels": W_r(x,z)
  conta túneis com ponto médio a distância r do centro; pela Prop. 2.4 (cruz (i,j) ↔ túnel) isso é a
  distribuição de #{i : π(i) − i = ±r} em Av(132). ∂W_r/∂x|_{x=1} = zC(C − C_{<r}) = **nosso Teorema 1**.
  ⇒ Teorema 1 NÃO é novo (citar Elizalde §2.2.2); ΣD(132), ΣS(132) são corolários fáceis (não vi enunciados).
  Prop. 5.2/5.30: só d = 0 em Av(123) (bate com nosso Teorema 2 em d = 0). §5.7: 123 é "o único caso
  não resolvido" para fp/exc. Thm 5.8: fixed points em 312 por fração contínua.
- **Miner–Pak 2014**: matriz posição–valor, assintótica, pontos fixos (§7: 231 "more involved",
  só assintótica de E[fp]). Não somam diagonais d ≠ 0 nem tratam footrule.
- Busca web (2026-12-03): nada sobre a distribuição de π(i) − i em Av(123) para d ≠ 0, nem footrule
  em classes de padrões. [ainda sem Google Scholar sistemático]

- **Hoffman–Rizzolo–Slivken I** (arXiv 1406.5156, `docs/hrs-part1.txt`), Thm 1.3: em Av(231) o processo
  π(i)−i restrito a SE (|SE| > n − n^{.75+ε}) acompanha −√(2n)e(t). Isso daria só √2·A para Σ|d|; os
  pontos fora de SE (d grande positivo) carregam a outra metade (Σd = 0) ⇒ nosso Teorema 4 (2√2·A)
  não decorre de HRS; citar e explicar. Part II (1506.04174): pontos fixos em 231/123 (assintótica).
- **Petersen–Tenner** (J. Comb. 2015): depth = Σ(w(i)−i)₊ = D/2; só S_n e 321. Sem 132/231/123.
- **Levantamento 2026** (arXiv 2602.16355) ainda lista fp/exc em Av(123) como aberto.
- Takács (Thm 5, 1992): área de Dyck / comprimento de caminhos de árvore plana / n^{3/2} → √2·∫e
  (citado via arXiv 1908.08354 — TODO verify na fonte).

**Avaliação de novidade:** novo (provável): Teorema 2 (123, todo d), ΣD/ΣS(123), GF de ΣD(231)
(composição de Catalan), ΣS(231), H231 bivariada, assintótica E[D] ~ √π n^{3/2} com correção n^{−1/4}
em 231. Conhecido: Teorema 1 (Elizalde). Enquadramento do paper: "deslocamento e footrule em
permutações que evitam um padrão de tamanho 3", com 132 como caso conhecido reinterpretado.

- H231(x,u) = xC·C(xu)/(1 − xC(1 + 1/u)) (lema do caminho), = força bruta n ≤ 9 (`checks/check_H231.jl`).
- **Teorema 3 (231)**: h_n(d) = Σ_j Cat_{j+d}(j+1)/(n−j−d)·C(2n−2j−2d, n−2j−d−1); GF por d com C(x²C²)
  (`docs/prova_231.md`, `checks/check_h231.jl`). d = 0 = Elizalde §5.6.3 (pontos fixos).
  ΣD(231) GF = 2x·FP(x)/(1−4x), FP = GF de pontos fixos de Elizalde — explica a composição de Catalan.

## Próximos passos
1. Lei-limite (`docs/lei_limite.md`): 231 → Airy PROVADO (módulo referência Takács/Aldous a conferir);
   132 lei desconhecida (razão 1,318, assim. 0,717, curt. 3,40) — identificar via bijeção de Elizalde;
   123: falta algoritmo para a distribuição de D. `src/MomentDP.jl` dá momentos até n = 200 em ~45 s.
2. Google Scholar sistemático + artigos de Elizalde pós-2004 (EJC/JCTA) antes de escrever.
3. (Opcional) prova bijetiva do Teorema 1 — mas ele já está em Elizalde §2.2.2; baixa prioridade.
4. Rascunho do paper: `paper/main.tex` (5 p., compila). Referências resolvidas em 2026-12-03:
   Diaconis–Graham (JRSS B 39, 1977), Elizalde EJC 11 (2004) R51, Miner–Pak AAM 2014 (doi), HRS I RSA 50
   (2017) 394–419, Kaigh 1976, Vatter DMTCS 28:1 (2026) #10 (frase conferida no PDF). Takács substituído
   por argumento direto: Σ rd = (área de Dyck − n)/2 (identidade exata; totais conferidos até n = 60) +
   Kaigh. Asymptótica E_123[D] = n²/2 − 3n/4 + O(√n) com prova no texto.
   Pendente: URL do repositório (decisão do usuário) e revisão humana dos enunciados.

## 2026-12-03 (tarde): busca sistemática e lei de 132

- Busca sistemática: `lit/RELATORIO.md`. Teoremas 2–4 e ΣD seguem inéditos; ΣS é corolário de
  Bóna/Homberger via expansão de S em padrões (reenquadrar no paper e citar).
- **Lei-limite de 132, candidato [CONJECTURA, forte evidência numérica]:**
  X = C(n+1,2) − D, X/n^{3/2} → 2√2·F, F = ∫_0^{e(1/2)} min(1/2 − g_y, d_y − 1/2) dy,
  g_y/d_y = último/primeiro instante antes/depois de 1/2 em que a excursão atinge o nível y.
  Origem: D = Σ_túneis |ponto médio − centro| (via Elizalde, Prop. 2.4 — a conferir exatamente),
  layer-cake e correção nos túneis que cruzam o meio.
  Simulação (`scripts/funcional132.jl`, 10^5 caminhos): E[F] = 0,1525 / 0,1544 / 0,1553 para
  N = 1000 / 4000 / 16000 (erro ~ N^{-1/2}, extrapola ≈ 0,1562; alvo √π/(8√2) = 0,1567);
  N = 16000: razão 1,322, assimetria 0,724, curtose 3,43 vs momentos exatos extrapolados
  1,318 / 0,717 / 3,40.
  Falta: (1) provar a identidade exata de D em túneis; (2) controlar o erro discreto → contínuo;
  (3) calcular E[F] e E[F²] em forma fechada (teste decisivo: E[F²] vs 1,318·E[F]²).

## 2026-12-03 (noite): lei de 132 PROVADA e paper revisado

- **[PROVADO] Teorema (lei de 132):** X = C(n+1,2) − D satisfaz a identidade exata
  X(π) = M(ϕ(π)) + rank(π), M(Γ) = Σ_{r=1}^{n} min_{|k−n|≤r−1} Γ(k) (prova em `docs/lei_132.md`;
  conferida em todos os caminhos n ≤ 14 por `checks/check_rank132.jl`; D = soma sobre túneis
  conferida em distribuição n ≤ 10 por `checks/check_tunnels132.jl`). Daí, por Kaigh e mapeamento
  contínuo, X/n^{3/2} → 2√2·F, F = ∫_0^{1/2} min_{|t−1/2|≤r} e(t) dr; E[F] = √π/(8√2).
- **[PROVADO] Lema:** S = 2(inv + #231 + #312 + #321) para toda permutação
  (`checks/S_pattern_identity.py`). ΣS vira corolário de Bóna/Homberger; paper reenquadrado.
- Paper (EN e PT, 7 p.): Lema S, trabalhos relacionados (HRS2, Li, KTZ, Berman–Tenner, AGL, CDT,
  Bóna, Homberger), Teorema 132 com prova; problema aberto agora é a lei de F em forma fechada.
- Pendente: busca específica sobre o funcional F (mínimo da excursão em janela simétrica) antes de
  afirmar que é novo; revisão humana de STATEMENTS.md.

- **[CONJECTURA, 39 dígitos] E[F²] = 13/192 − 1/(9π)** (`docs/lei_132.md` §5): recorrência adivinhada
  para ΣX² (ordem 5, grau 4; n ≤ 200), extensão até 20000, ajuste com logs, PSLQ (resíduo 6e−40).
  No paper como Conjectura; problema aberto: prová-la (pontes de Bessel-3) e achar a lei de F.

## 2026-12-04: E[F²] PROVADO

- **[PROVADO] E[F²] = 13/192 − 1/(9π)** (`docs/lei_132.md` §6). Redução: decomposição da excursão em
  1/2, tempos de passagem como subordinador estável-½, potencial V(a,b) = (a+b)^{-3/2}/(2√(2π));
  E[F²] = J/(4π), J = ∫∫ min(A,B)(1−A−B)^{-3/2} ι(A/(A+B)), ι(x) = ½[asen√(2x) + (4x−1)√(2x(1−2x))].
  Integral final elementar por partes: J = 13π/48 − 4/9. Scripts: `checks/simb_I.py`,
  `checks/simb_F2.py`, `checks/simb_iota.py`, `checks/simb_F2_partes.py`, `checks/simb_K1.py`
  (K1 = π/4 reproduz E[F]), `checks/reducao_F2.py`.
- [CONJECTURA] Função geradora elíptica de ΣX² (`scripts/gf_X2_elliptic.jl`, n ≤ 200); recorrência
  mínima de ordem 4, grau 6 (`scripts/minrec_X2.jl`).
- Paper: Conjectura → Proposição com prova (EN e PT, 8 p.); resumo cita os dois momentos.
