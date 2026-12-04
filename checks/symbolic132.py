# Prova simbólica para Av(132).
# (1) H(x,u) = xC·C(xu)/(1 − xC(xu) − (x/u)C(x/u))  é igual a
#     N(x,u) + N(x,1/u) − xC²,  N(x,u) = xC·(C − u·C(xu))/(1 − u)
#     [N codifica h_n(−t) = Σ_{r≥t} Cat_r Cat_{n−1−r}, t ≥ 0].
#     Variáveis algébricas C, P = C(xu), Q = C(x/u) com x C² = C − 1, xu P² = P − 1, (x/u) Q² = Q − 1.
# (2) ΣD = x C·(θ² + θ)C,  ΣS = x C·(2θ³ + 3θ² + θ)C/3,  θ = x d/dx  →  fórmulas fechadas.
import sympy as sp
x, u, C, P, Q = sp.symbols('x u C P Q')
rels = [x*C**2 - C + 1, x*u*P**2 - P + 1, (x/u)*Q**2 - Q + 1]
H = x*C*P/(1 - x*P - (x/u)*Q)
N  = lambda Pv, uv: x*C*(C - uv*Pv)/(1 - uv)
rhs = N(P, u) + N(Q, 1/u) - x*C**2
num = sp.numer(sp.together(H - rhs))
num = sp.expand(num * u**10)                      # limpa potências negativas de u
G = sp.groebner([sp.expand(r*u) for r in rels], C, P, Q, x, u, order='lex')
print("(1) H = N(u) + N(1/u) − xC² módulo as relações:", G.reduce(num)[1] == 0)
# (2) com s = √(1−4x): x = (1−s²)/4, C = 2/(1+s), d/dx = (−2/s) d/ds
s = sp.symbols('s', positive=True)
xs = (1 - s**2)/4; Cs = 2/(1 + s); th = lambda e: sp.simplify(xs*sp.diff(e, s)*(-2/s))
t1 = th(Cs); t2 = th(t1); t3 = th(t2)
GD = xs*Cs*(t2 + t1); GS = xs*Cs*(2*t3 + 3*t2 + t1)/3
# alvo ΣD: (2n−1)!/((n−1)!)² − 4^(n−1) = n·C(2n−1,n) − 4^(n−1);  Σ_n n C(2n−1, n) x^n = (x/2) d/dx(1/s)·... :
# Σ_{n≥1} C(2n−1,n) x^n = (1/s − 1)/2,  logo Σ n C(2n−1,n) x^n = θ((1/s − 1)/2)
targetD = th((1/s - 1)/2) - xs/(1 - 4*xs)
print("(2) ΣD(132) = (2n−1)!/((n−1)!)² − 4^(n−1):", sp.simplify(GD - targetD) == 0)
# alvo ΣS: (n/12)((n+1)(n+2)Cat_{n+1} − 3·4^n);  (n+1)(n+2)Cat_{n+1} = (n+1)·C(2n+2,n+1)
# Σ_n C(2n+2,n+1) x^n = (1/s − 1)/x ; multiplicar por (n+2) e depois por n: operadores em θ
B = (1/s - 1)/xs
targetS = (th(th(B) + B) - 3*th(1/(1 - 4*xs)))/12
print("(2) ΣS(132) = (n/12)((n+1)(n+2)Cat(n+1) − 3·4^n):", sp.simplify(GS - targetS) == 0)
# controle negativo: trocar −xC² por −2xC² tem de falhar
bad = sp.expand(sp.numer(sp.together(H - (rhs - x*C**2))) * u**10)
print("controle negativo (deve ser False):", G.reduce(bad)[1] == 0)
