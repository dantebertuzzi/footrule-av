import sympy as sp
from sympy.solvers.recurr import rsolve_hyper
n = sp.symbols('n', integer=True)
P = [[8832, 17120, -23328, -64896, -47616, -14336, -1536], [-7200, -21672, -10040, 16880, 18848, 6592, 768],
     [9168, 33776, 43412, 25492, 6976, 720, 0], [-3528, -12888, -17410, -11528, -4010, -700, -48],
     [384, 1400, 1906, 1283, 458, 83, 6]]
coeffs = [sp.factor(sum(c * n**j for j, c in enumerate(p))) for p in P]
for i, c in enumerate(coeffs): print(f"P_{i} =", c)
print(rsolve_hyper([sp.expand(c) for c in coeffs], 0, n))
