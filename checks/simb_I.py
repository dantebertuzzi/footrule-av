# I(A,B) = ∫_0^A∫_0^B min(a,b)(a+b)^{-3/2}(A+B−a−b)^{-3/2} da db em forma fechada (A ≤ B),
# por fatias s = a + b: g(s) = ∫ min(a, s−a) da no segmento admissível (polinômio por trechos).
import sympy as sp
A, B, s, a = sp.symbols('A B s a', positive=True)
S = A + B
w = s**sp.Rational(-3, 2) * (S - s)**sp.Rational(-3, 2)
def seg(lo, hi):   # ∫_lo^hi min(a, s−a) da, com lo ≤ s/2 ≤ hi ou não, dado por caso
    return lo, hi
def pieces(case):
    # case 'small': 2A ≤ B ; case 'big': B < 2A (com A ≤ B)
    P = []
    P.append((0, A, s**2 / 4))
    if case == 'small':
        P.append((A, 2*A, s*A - s**2/4 - A**2/2))
        P.append((2*A, B, A**2 / 2))
        P.append((B, S, (A**2 - (s - B)**2) / 2))
    else:
        P.append((A, B, s*A - s**2/4 - A**2/2))
        lo = s - B
        P.append((B, 2*A, s*A - s**2/4 - A**2/2 - lo**2/2))
        P.append((2*A, S, (A**2 - lo**2) / 2))
    return P
