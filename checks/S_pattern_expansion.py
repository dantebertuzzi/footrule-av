# Testa se S(π) = Σ(π(i)−i)² é combinação linear de contagens de padrões de tamanho ≤ 3
# (com coeficientes polinomiais em n), para cada n ≤ 7.
from itertools import permutations, combinations
import sympy as sp
P3=[(1,2,3),(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1)]
def std(t): s=sorted(t); return tuple(s.index(x)+1 for x in t)
def feats(p):
    inv=sum(1 for a,b in combinations(p,2) if a>b)
    c={q:0 for q in P3}
    for t in combinations(p,3): c[std(t)]+=1
    return [1,inv]+[c[q] for q in P3]
for n in range(3,8):
    rows=[];y=[]
    for p in permutations(range(1,n+1)):
        rows.append(feats(p)); y.append(sum((p[i]-(i+1))**2 for i in range(n)))
    A=sp.Matrix(rows); b=sp.Matrix(y)
    sol=(A.T*A).pinv()*A.T*b
    res=max(abs(x) for x in (A*sol-b))
    print(n,"resíduo",res,"coef:",[sp.nsimplify(v) for v in sol])
