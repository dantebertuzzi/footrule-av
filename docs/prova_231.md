# Prova: ΣD e ΣS em Av_n(231)

**Bijeção.** σ ∈ Av_n(231) se escreve σ = α n β com α < β (todo valor de α menor que todo valor de β),
α ∈ Av_k(231), β ∈ Av_{n−1−k}(231) "deslocada". Recursivamente, σ ↔ árvore binária T com n nós
(raiz = n, subárvore esquerda = α, direita = β).

**Lema 1 (deslocamento local).** Para o nó v correspondente à entrada i,
σ(i) − i = R(v) − rd(v), com R(v) = tamanho da subárvore direita de v e rd(v) = número de passos
para a direita no caminho raiz → v.
*Prova.* A raiz está na posição k+1 com valor n: σ(i) − i = n − 1 − k = |β| = R(raiz), rd = 0.
Entradas de α mantêm posição e valor locais. Uma entrada de β com posição local p e valor local q
fica na posição k+1+p com valor k+q: o deslocamento diminui 1. Indução. ∎

**Lema 2 (caminhos).** Marcando um nó v: o caminho raiz → v tem ℓ passos, r deles à direita; cada
nó do caminho (exceto v) carrega uma subárvore pendurada (GF C(x)); v tem subárvore esquerda (C(x))
e direita de tamanho m (Cat_m x^m). Somando sobre as palavras: Σ_ℓ C(ℓ,r)(xC)^ℓ = (xC)^r/(1−xC)^{r+1}
= x^r C^{2r+1}, usando 1 − xC = 1/C. Logo, para qualquer f,
  Σ_{σ∈Av_n(231)} Σ_i f(σ(i)−i) = [x^n] x Σ_{r,m≥0} Cat_m f(m−r) x^{r+m} C^{2r+2}.

**Teorema (ΣD).** Como Σ_i(σ(i)−i) = 0 e |d| = d + 2(−d)₊,
  ΣD = 2·[x^n] x Σ_m Cat_m x^{2m}C^{2m+2} Σ_{j≥1} j (xC²)^j
     = 2xC²·C(x²C²)·(C−1)/(2−C)²   (xC² = C − 1)
     = 2x²C²·C(x²C²)/(1−4x)        ((C−1)/(2−C)² = x/(1−4x))
     = (1 − √(1 − 4x²C²))/(1 − 4x).
As duas simplificações e Σ(m−r)=0 são conferidas como identidades de funções racionais em
s = √(1−4x) em `checks/symbolic231.py`.

**Teorema (ΣS).** f(d) = d²: x C² (A₂B₀ − 2A₁B₁ + A₀B₂) com A_k = (x d/dx)^k C, B_k = (z d/dz)^k 1/(1−z)
em z = xC²; é igual à GF de n·4^{n−1} − (2n−1)·C(2n−2,n−1) (`checks/symbolic231.py`).

Conferências: Lema 2 = DP até n = 120 (`checks/check_path231.jl`); forma fechada = DP até n = 300.

**Assintótica.** Com s² = 1−4x, F = (1 − √(2s)·√(1−s/2))/s² = s^{−2} − √2·s^{−3/2} + O(s^{−1}), logo
ΣD = 4^n(1 − (√2/Γ(3/4)) n^{−1/4} + O(n^{−1/2})) e E[D] = ΣD/Cat_n ~ √π·n^{3/2}. [a conferir: termos
seguintes; numericamente bate em n = 300 com erro < 0,5%].

## Distribuição completa do deslocamento (Teorema 3)

Lema do caminho com u marcando σ(i) − i = R(v) − rd(v): passo à esquerda pesa xC, à direita xC/u;
v contribui xC(x)C(xu). Logo H231(x,u) = xC·C(xu)/(1 − xC(1 + 1/u)) (= força bruta, n ≤ 9).
Como 1/(1 − xC) = C e xC/(1 − xC) = xC² = C − 1: H = xC²·C(xu)·Σ_j (xC²)^j u^{−j}.
Com y = x²C²:
- d ≤ 0: G_d(x) = Σ_n h_n(d) x^n = x^{|d|+1} C^{2|d|+2} C(y);
- d ≥ 0: G_d(x) = x^{1−d} C^{2−2d} (C(y) − C_{<d}(y)).
Por Lagrange ([x^m]C^k = k/(2m+k)·C(2m+k, m)):
  h_n(d) = Σ_{j≥max(0,−d)} Cat_{j+d} (j+1)/(n−j−d) · C(2n−2j−2d, n−2j−d−1).
Conferido: força bruta n ≤ 10; Σ|d|h, Σd²h = DP até n = 200 (`checks/check_h231.jl`).
d = 0 recupera Elizalde (tese, Prop. em §5.6.3): FP(x) = (C−1)·C(x(C−1)) = xC²C(x²C²).
**Corolário:** Σ_n ΣD_n x^n = 2x·FP(x)/(1−4x), i.e. ΣD_n = 2 Σ_{k<n} 4^{n−1−k} FP_k.
