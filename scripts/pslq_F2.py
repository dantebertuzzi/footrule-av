# PSLQ para c0 = 8 E[F²] (36 dígitos confiáveis, de scripts/const_F2.jl).
from mpmath import mp, mpf, pi, sqrt, log, pslq, catalan, zeta
mp.dps = 36
c0 = mpf('0.258724545614408291966428865115530023')
bases = {
 'Q[1, π]':            [c0, 1, pi],
 'Q[1, π, π²]':        [c0, 1, pi, pi**2],
 'Q[1, π, √2, π√2]':   [c0, 1, pi, sqrt(2), pi*sqrt(2)],
 'Q[1, π, log2, πlog2]': [c0, 1, pi, log(2), pi*log(2)],
 'Q[1, π, √3, π√3]':   [c0, 1, pi, sqrt(3), pi*sqrt(3)],
 'Q[1, π, G, ζ3]':     [c0, 1, pi, catalan, zeta(3)],
 'Q[1, π, log(1+√2), π log(1+√2)]': [c0, 1, pi, log(1+sqrt(2)), pi*log(1+sqrt(2))],
}
for k, v in bases.items():
    r = pslq(v, maxcoeff=10**6, maxsteps=10**6)
    print(k, '->', r)
