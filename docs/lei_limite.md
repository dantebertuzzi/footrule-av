# Lei-limite do footrule

## Av(231): Airy (Teorema 4)
**Enunciado.** Para σ uniforme em Av_n(231), D(σ)/n^{3/2} → 2√2·A em distribuição, onde
A = ∫₀¹ e(t) dt é a área da excursão browniana normalizada (lei de Airy; E[2√2 A] = √π).

**Prova.**
1. Pelo Lema 1 (`prova_231.md`), d(v) = R(v) − rd(v) e Σ_v d(v) = 0. Como |d| = d + 2(−d)₊ e
   (rd − R)₊ = rd − min(rd, R): D = 2·Σ_v rd(v) − 2·Σ_v min(rd(v), R(v)).
2. E[Σ_v min(rd, R)] = Θ(n^{5/4}): com F_R = Σ_n x^n Σ_T Σ_v R(v) = xC²θC/(1 − xC²) = (1−s)²/(2s²(1+s))
   e Σ R = Σ rd, tem-se 2F_R − F_D = √2 s^{−3/2} − 3 s^{−1} + O(s^{−1/2}), s = √(1−4x)
   (`checks/symbolic231_limit.py`); transferência de singularidade e Cat_n ~ 4^n/(√π n^{3/2}) dão
   E[2Σ min] ~ (√(2π)/Γ(3/4))·n^{5/4}. Como min ≥ 0, Markov: Σ min / n^{3/2} → 0 em probabilidade.
3. Rotação (filho esquerdo = primeiro filho, direito = próximo irmão; ou a versão espelhada, que tem a
   mesma lei): Σ_v rd(v) = PL(T') − n, T' árvore plana uniforme com n+1 nós, PL = comprimento total
   de caminhos. Takács/Aldous: PL/n^{3/2} → √2·A. [TODO verify: referência exata e normalização
   (Takács 1991; Aldous 1991 "Continuum random tree II")]
4. Slutsky. ∎

**Numérico.** Momentos exatos até n = 200 (`scripts/limit_moments.jl`, `out/moments_231.tsv`):
E[X²]/E[X]² = 1,0867 em n = 200; extrapolação com correção n^{−1/4}: 1,065 (Airy: 1,0610). A correção
n^{−1/4} vem do termo Σ min e torna a convergência lenta (assimetria/curtose ainda longe em n = 200).

## Av(132): lei desconhecida
X = n(n+1)/2 − D, E[X] = 4^{n−1}/Cat_n ~ (√π/4) n^{3/2}. Momentos padronizados extrapolados
(correção n^{−1/2}, n = 80..200): razão E[X²]/E[X]² ≈ 1,318, assimetria ≈ 0,717, curtose ≈ 3,40.
NÃO é Airy (1,061; 0,701; 3,560) nem ∫₀¹|B| (1,325; 1,27; 4,76). M2 é P-recursiva (ordem 6, grau 6).
Pista: via a bijeção ϕ de Elizalde (cruz ↔ túnel, deslocamento ↔ distância do ponto médio ao centro),
X = Σ_T min(m_T, 2n − m_T) − n(n−1)/2 — um funcional da excursão que mistura área e posição dos túneis.
[CONJECTURA: existe lei-limite; identificar]

## Av(123): falta a distribuição de D (só os totais estão prontos).
