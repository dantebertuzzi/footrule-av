# Prova simbólica (sympy) das simplificações, com s = √(1−4x): x = (1−s²)/4, C = 2/(1+s).
# Toda expressão vira função racional de s; diferença 0 após simplify ⇒ identidade de séries.
import sympy as sp
s = sp.symbols('s', positive=True)
x = (1 - s**2)/4; C = 2/(1 + s)
d_dx = lambda e: sp.diff(e, s) * (-2/s)                 # ds/dx = −2/s
A = [C]; [A.append(sp.simplify(x*d_dx(A[-1]))) for _ in range(2)]   # Σ Cat_m m^k x^m
z = sp.symbols('z'); B = [1/(1 - z)]; [B.append(sp.simplify(z*sp.diff(B[-1], z))) for _ in range(2)]
zz = x*C**2
Bz = [b.subs(z, zz) for b in B]
# 1) Σ_v (m − r) = 0 (soma sem módulo): A1·B0 − A0·B1 = 0
print("Σ(m−r) = 0:", sp.simplify(x*C**2*(A[1]*Bz[0] - A[0]*Bz[1])) == 0)
# 2) ΣD: 2x·C²·C(y)·Σ_{j≥1} j (xC²)^j  com  C(y) fator comum; checar (C−1)/(2−C)² = x/(1−4x)
print("(C−1)/(2−C)² = x/(1−4x):", sp.simplify((C - 1)/(2 - C)**2 - x/(1 - 4*x)) == 0)
print("1 − √(1−4y) = 2y·C(y), y = x²C²: √(1−4y) =", sp.simplify(sp.sqrt(sp.factor(1 - 4*x**2*C**2))))
# 3) ΣS(231): x·C²·(A2·B0 − 2·A1·B1 + A0·B2) = GF de n·4^(n−1) − (2n−1)·C(2n−2,n−1)
lhs = x*C**2*(A[2]*Bz[0] - 2*A[1]*Bz[1] + A[0]*Bz[2])
inv_s = 1/s                                             # Σ C(2k,k) x^k
rhs = x/(1 - 4*x)**2 - x*(2*x*d_dx(inv_s) + inv_s)
print("ΣS(231) = n·4^(n−1) − (2n−1)·C(2n−2,n−1):", sp.simplify(lhs - rhs) == 0)
