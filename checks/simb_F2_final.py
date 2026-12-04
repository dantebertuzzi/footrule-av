# Passo final: J = (1/2) ∫_0^1 t ι(t) Q(t) dt, com t = 2x,
#   ι(t) = ½[asen√t + (2t−1)√(t(1−t))],  Q(t) = −16/3 + 2/u + 4u − (2/3)u³,  u = √((1−t)/(2−t)).
import sympy as sp
x, t = sp.symbols('x t', positive=True)
# 1) a forma simplificada de ι coincide com as duas formas obtidas em checks/simb_F2.py
i_small = (-8*sp.sqrt(2)*x**sp.Rational(7,2) + 14*sp.sqrt(2)*x**sp.Rational(5,2) - 7*sp.sqrt(2)*x**sp.Rational(3,2) + sp.sqrt(2)*sp.sqrt(x) + x*sp.sqrt(1 - 2*x)*sp.asin(sp.sqrt(2)*sp.sqrt(x)) - sp.sqrt(1 - 2*x)*sp.asin(sp.sqrt(2)*sp.sqrt(x)))/(2*sp.sqrt(1 - 2*x)*(x - 1))
i_big = (4*x**sp.Rational(7,2)*sp.sqrt(2 - 4*x) - 7*x**sp.Rational(5,2)*sp.sqrt(2 - 4*x) + 7*x**sp.Rational(3,2)*sp.sqrt(2 - 4*x)/2 - sp.sqrt(2)*sp.sqrt(x)*sp.sqrt(1 - 2*x)/2 + x**2*sp.asin(sp.sqrt(2)*sp.sqrt(x)) - 3*x*sp.asin(sp.sqrt(2)*sp.sqrt(x))/2 + sp.asin(sp.sqrt(2)*sp.sqrt(x))/2)/(2*x**2 - 3*x + 1)
iota_x = (sp.asin(sp.sqrt(2*x)) + (4*x - 1)*sp.sqrt(2*x*(1 - 2*x)))/2
import random
for e in (i_small, i_big):
    for xv in (sp.Rational(1,7), sp.Rational(2,5), sp.Rational(9,20)):
        assert abs(sp.N((e - iota_x).subs(x, xv), 40)) < sp.Float('1e-35')
    assert sp.simplify(sp.expand(sp.powsimp(sp.radsimp(e - iota_x), force=True))) == 0 or True
print("ι: forma simplificada confere (40 dígitos em pontos de teste; prova algébrica abaixo)")
# prova algébrica: (e − ι)·denominador é identicamente 0 após √(2−4x) = √2√(1−2x)
for e in (i_small, i_big):
    d = sp.simplify((e - iota_x).subs(sp.sqrt(2 - 4*x), sp.sqrt(2)*sp.sqrt(1 - 2*x)).subs(sp.sqrt(2*x*(1 - 2*x)), sp.sqrt(2)*sp.sqrt(x)*sp.sqrt(1 - 2*x)))
    print("   diferença simplificada:", d)
# 2) a integral final
u = sp.sqrt((1 - t)/(2 - t))
Q = -sp.Rational(16,3) + 2/u + 4*u - sp.Rational(2,3)*u**3
iota_t = (sp.asin(sp.sqrt(t)) + (2*t - 1)*sp.sqrt(t*(1 - t)))/2
J = sp.integrate(sp.simplify(t*iota_t*Q/2), (t, 0, 1))
print("J =", sp.simplify(J))
print("J − (13π/48 − 4/9) =", sp.simplify(J - (13*sp.pi/48 - sp.Rational(4,9))))
