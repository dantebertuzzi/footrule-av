# Identidade com coeficientes constantes: S(π) = Σ_q c_q · #q(π), q ∈ {21, 132, 213, 231, 312, 321},
# conferida em todo S_n, n ≤ 7.
from itertools import permutations, combinations
import sympy as sp
P=[(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1)]
def std(t): s=sorted(t); return tuple(s.index(x)+1 for x in t)
def feats(p):
    c={q:0 for q in P}
    for t in combinations(p,3):
        s=std(t)
        if s in c: c[s]+=1
    return [sum(1 for a,b in combinations(p,2) if a>b)]+[c[q] for q in P]
rows=[];y=[]
for n in range(1,8):
    for p in permutations(range(1,n+1)):
        rows.append(feats(p)); y.append(sum((p[i]-i-1)**2 for i in range(n)))
A=sp.Matrix(rows); b=sp.Matrix(y)
sol=(A.T*A).LUsolve(A.T*b)
print("coef [21,132,213,231,312,321]:", list(sol), " resíduo:", max(abs(x) for x in A*sol-b))
