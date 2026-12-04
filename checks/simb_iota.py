# Prova algébrica de ι(x) = ½[asen√(2x) + (4x−1)√(2x(1−2x))] a partir das duas formas de checks/simb_F2.py.
# Com x = w²/2: √x = w/√2, √(1−2x) = c, c² = 1 − w², √(2−4x) = √2 c, √(1−x) não aparece (eliminado
# por asen√x + asen√(1−x) = π/2). Multiplica pelo denominador e reduz módulo c² = 1 − w².
import sympy as sp
w, c, L = sp.symbols('w c L', positive=True)     # L = asen(w)
r2 = sp.sqrt(2)
x = w**2/2; sx = w/r2
small = (-8*r2*sx**7 + 14*r2*sx**5 - 7*r2*sx**3 + r2*sx + x*c*L - c*L) / (2*c*(x - 1))
big = (4*sx**7*r2*c - 7*sx**5*r2*c + sp.Rational(7,2)*sx**3*r2*c - r2*sx*c/2 + x**2*L - 3*x*L/2 + L/2) / (2*x**2 - 3*x + 1)
target = (L + (4*x - 1)*w*c)/2
for name, e in (('x ≤ 1/3', small), ('1/3 < x ≤ 1/2', big)):
    num = sp.together(e - target).as_numer_denom()[0]
    red = sp.rem(sp.expand(num), c**2 - (1 - w**2), c)
    print(name, '→ resto módulo c² = 1 − w²:', sp.simplify(red))
