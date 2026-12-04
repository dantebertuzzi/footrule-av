# Redução da prova de E[F], E[F²] a integrais elementares (ver docs/lei_132.md §6):
#   E[F]  = K1 / (2√(2π)),  K1 = ∫∫_{[0,1/2]²} min(a,b) (a+b)^{-3/2} (1−a−b)^{-3/2} da db        (alvo π/4)
#   E[F²] = J / (4π),       J  = ∫∫_{[0,1/2]²} min(A,B) (1−A−B)^{-3/2} I(A,B) dA dB,
#                           I(A,B) = ∫_0^A ∫_0^B min(a,b) (a+b)^{-3/2} (A+B−a−b)^{-3/2} da db   (alvo 13π/48 − 4/9)
from mpmath import mp, mpf, quad, pi, sqrt
mp.dps = 20
def K1():
    f = lambda a, b: min(a, b) * (a + b) ** mpf(-1.5) * (1 - a - b) ** mpf(-1.5)
    return quad(lambda a: quad(lambda b: f(a, b), [0, a, mpf(1)/2]), [0, mpf(1)/2])
print("K1 =", K1(), "  π/4 =", pi / 4)
# I(A,B) por linhas a+b = s: g(s) = ∫ min(a, s−a) da no segmento admissível; I = ∫ g(s) s^{-3/2}(A+B−s)^{-3/2} ds
def g(s, A, B):
    lo, hi = max(0, s - B), min(A, s)
    if hi <= lo: return mpf(0)
    m = s / 2
    def F(t):  # primitiva de min(t, s−t) em t
        return t * t / 2 if t <= m else m * m / 2 + (s * t - t * t / 2) - (s * m - m * m / 2)
    return F(hi) - F(lo)
def I(A, B):
    S = A + B
    pts = sorted(set([0, min(A, B), max(A, B), S]))
    return quad(lambda s: g(s, A, B) * s ** mpf(-1.5) * (S - s) ** mpf(-1.5), pts)
mp.dps = 12
J = quad(lambda A: quad(lambda B: min(A, B) * (1 - A - B) ** mpf(-1.5) * I(A, B), [0, A, mpf(1)/2]), [0, mpf(1)/2])
print("J  =", J, "  13π/48 − 4/9 =", 13 * pi / 48 - mpf(4) / 9)
print("E[F²] =", J / (4 * pi), "  alvo 13/192 − 1/(9π) =", mpf(13) / 192 - 1 / (9 * pi))
