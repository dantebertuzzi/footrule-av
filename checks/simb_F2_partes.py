# Integral final por partes (docs/lei_132.md §6). J = (1/2)∫_0^1 t ι(t) Q(t) dt, onde
#   ι(t) = ½[asen√t + (2t−1)√(t(1−t))],
#   Q(t) = −16/3 + (2/3)(8t² − 28t + 23)/((2−t)^{3/2}(1−t)^{1/2}).
# Objetivo: J = 13π/48 − 4/9, isto é, E[F²] = J/(4π) = 13/192 − 1/(9π).
import sympy as sp
t, u = sp.symbols('t u', positive=True)
uu = sp.sqrt((1 - t)/(2 - t))
Qorig = -sp.Rational(16,3) + 2/uu + 4*uu - sp.Rational(2,3)*uu**3
Qnew = -sp.Rational(16,3) + sp.Rational(2,3)*(8*t**2 - 28*t + 23)/((2 - t)**sp.Rational(3,2)*sp.sqrt(1 - t))
for tv in (sp.Rational(1,5), sp.Rational(1,2), sp.Rational(9,10)):
    assert abs(sp.N((Qorig - Qnew).subs(t, tv), 50)) < 1e-45
# prova algébrica: com p = √(1−t), q = √(2−t), 3q³p·(Qorig − Qnew) = 6q⁴ + 12p²q² − 2p⁴ − 2(8t²−28t+23)
pp, qq = 1 - t, 2 - t      # p², q²
assert sp.expand(6*qq**2 + 12*pp*qq - 2*pp**2 - 2*(8*t**2 - 28*t + 23)) == 0
print("Q reescrito: ok")
G = (4*t**2 - 2*t - 8)*sp.sqrt((1 - t)/(2 - t))
# d/dt[P √((1−t)/(2−t))] = [2P'(1−t)(2−t) − P] / (2(2−t)^{3/2}√(1−t)); basta a identidade polinomial
Pp = 4*t**2 - 2*t - 8
assert sp.expand(2*sp.diff(Pp, t)*(1 - t)*(2 - t) - Pp - 2*t*(8*t**2 - 28*t + 23)) == 0
for tv in (sp.Rational(1,5), sp.Rational(3,4)):
    assert abs(sp.N((sp.diff(G, t) - t*(8*t**2 - 28*t + 23)/((2 - t)**sp.Rational(3,2)*sp.sqrt(1 - t))).subs(t, tv), 50)) < 1e-45
print("G' confere: ok")
# Peças
P1 = sp.integrate(t*sp.asin(sp.sqrt(t)), (t, 0, 1))                         # ∫ t asen√t
P2 = sp.integrate(t*(2*t - 1)*sp.sqrt(t)*sp.sqrt(1 - t), (t, 0, 1))          # ∫ t(2t−1)√(t(1−t))
Ia = -sp.Rational(1,2)*sp.integrate((4*t**2 - 2*t - 8)/(sp.sqrt(t)*sp.sqrt(2 - t)), (t, 0, 1))   # ∫ asen√t G' (por partes; borda nula: G(1) = 0)
Ib = sp.integrate(t**sp.Rational(3,2)*(2*t - 1)*(8*t**2 - 28*t + 23)/(2 - t)**sp.Rational(3,2), (t, 0, 1))
P1, P2, Ia, Ib = [sp.nsimplify(sp.simplify(v), [sp.pi]) if False else sp.simplify(v) for v in (P1, P2, Ia, Ib)]
print("∫ t asen√t =", P1, "|  ∫ t(2t−1)√(t(1−t)) =", P2)
print("I_a =", Ia, "|  I_b =", Ib)
int_tiota = (P1 + P2)/2
int_second = (Ia + Ib)/2
J = sp.simplify(sp.Rational(1,2)*(-sp.Rational(16,3)*int_tiota + sp.Rational(2,3)*int_second))
print("J =", J)
print("J − (13π/48 − 4/9) =", sp.simplify(J - (13*sp.pi/48 - sp.Rational(4,9))))
print("E[F²] = J/(4π) =", sp.simplify(J/(4*sp.pi)))
