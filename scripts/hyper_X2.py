# Soluções hipergeométricas da recorrência de a_n = Σ X² em Av_n(132) (scripts/rec_X2_132.jl).
import sympy as sp
from sympy.solvers.recurr import rsolve_hyper
n = sp.symbols('n', integer=True)
P = [[-84288, -79616, 321536, 318464, 62464], [38640, 48704, -126336, -154880, -33024],
     [-86496, -207200, -131648, -20416, 896], [62256, 116936, 77608, 21040, 1952],
     [-15648, -22712, -12828, -3232, -300], [1320, 1454, 593, 106, 7]]
coeffs = [sum(c * n**j for j, c in enumerate(p)) for p in P]
print(sp.factor(sp.Poly([p[-1] for p in P][::-1], sp.Symbol('L')).as_expr()))
sol = rsolve_hyper(coeffs, 0, n)
print(sol)
