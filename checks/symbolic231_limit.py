# Lei-limite em 231: D = 2·Σ_v rd(v) − 2·Σ_v min(rd(v), R(v)), e Σ rd = Σ R (pois Σ(R − rd) = 0).
# F_R(x) = Σ_n x^n Σ_{árvores} Σ_v R(v) = x·Σ_{r,m} Cat_m m x^{r+m} C^{2r+2} = x C² θC / (1 − xC²).
# Mostra: 2F_R − F_D = √2·(1−4x)^{-3/4} + O((1−4x)^{-1/2})  ⇒  E[Σ min] = Θ(n^{5/4}) = o(n^{3/2}).
import sympy as sp
s = sp.symbols('s', positive=True)
x = (1 - s**2)/4; C = 2/(1 + s); th = lambda e: sp.simplify(x*sp.diff(e, s)*(-2/s))
FR = sp.simplify(x*C**2*th(C)/(1 - x*C**2))
print("F_R(s) =", sp.factor(FR))
FD = (1 - sp.sqrt(s*(2 - s)))/s**2
diff = sp.series(2*FR - FD, s, 0, 0).removeO()
print("2F_R − F_D perto de s = 0 (s = √(1−4x)):", sp.simplify(diff))
print("2F_R − 1/s²  (deve ser O(1/s)):", sp.series(2*FR - 1/s**2, s, 0, 1))
