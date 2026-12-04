# Prova simbólica para Av(123).
# Miner–Pak (Lema 4.2): para j+k ≤ n+1, P_n(j,k) = b(j+a, j)·b(k+a, k), a = n+1−j−k;
# Σ_i b(i+a,i) y^i = y C(y)^{a+1}  ⇒  região superior U = xPQ/(1 − xPQ), P = C(xv), Q = C(x/v),
# H(x,v) = Σ x^n v^{k−j} P_n(j,k) = 2U − xPQ  (reverso-complemento; a = 0 contado uma vez).
# Alvo: h_n(d) = 2Cat_{n−1} − [n+d ímpar]·Cat_a Cat_b  ⇔  H = 2x(vP − Q)/(v − 1) − xPQ.
import sympy as sp
x, v, P, Q = sp.symbols('x v P Q')
rels = [sp.expand(x*v*P**2 - P + 1), sp.expand(x*Q**2 - v*Q + v)]   # (x/v)Q² = Q − 1, vezes v
G = sp.groebner(rels, P, Q, x, v, order='lex')
lhs = P*Q/(1 - x*P*Q); rhs = (v*P - Q)/(v - 1)
num = sp.expand(sp.numer(sp.together(lhs - rhs)))
print("PQ/(1 − xPQ) = (vP − Q)/(v − 1) módulo as relações:", G.reduce(num)[1] == 0)
bad = sp.expand(sp.numer(sp.together(lhs - (v*P + Q)/(v - 1))))
print("controle negativo (deve ser False):", G.reduce(bad)[1] == 0)
# ΣS(123) = Σ_d d² h_n(d) = 2Cat_{n−1}·Σ_{|d|≤n−1} d² − Σ_{a+b=n−1} (a−b)² Cat_a Cat_b
#        = 2Cat_{n−1}(n−1)n(2n−1)/3 − [2 C·θ²C − 2(θC)²]_{n−1}   →  alvo 4^n + C(2n,n)(n²−4n−3)/3.
s = sp.symbols('s', positive=True)
xs = (1 - s**2)/4; Cs = 2/(1 + s); th = lambda e: sp.simplify(xs*sp.diff(e, s)*(-2/s))
# Σ_n 2Cat_{n−1}(n−1)n(2n−1)/3 x^n = x·Σ_m 2Cat_m m(m+1)(2m+1)/3 x^m = x·(2/3)(2θ³+3θ²+θ)C
t1 = th(Cs); t2 = th(t1); t3 = th(t2)
part1 = xs*sp.Rational(2, 3)*(2*t3 + 3*t2 + t1)
part2 = xs*(2*Cs*t2 - 2*t1**2)
lhs = part1 - part2
# alvo: Σ_{n≥1} [4^n + C(2n,n)(n²−4n−3)/3] x^n;  Σ_{n≥0} C(2n,n)x^n = 1/s  (termo n=0: 1 + (−3)/3 = 0)
B0 = 1/s; Bn = lambda k: B0 if k == 0 else th(Bn(k-1))
target = 1/(1 - 4*xs) + (Bn(2) - 4*Bn(1) - 3*B0)/3
print("ΣS(123) = 4^n + C(2n,n)(n²−4n−3)/3:", sp.simplify(lhs - target) == 0)
