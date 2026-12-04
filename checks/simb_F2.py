# Prova simbólica de E[F²] = 13/192 − 1/(9π) a partir da redução (docs/lei_132.md §6):
#   E[F²] = J/(4π),  J = 2 ∫_0^{1/2} x ι(x) Q(1/(2(1−x))) dx,
#   ι(x) = I(x, 1−x) (A = x ≤ B = 1−x, S = 1),  Q(ρ) = ∫_0^ρ R² (1−R)^{-3/2} dR.
import sympy as sp
x, s, R, rho = sp.symbols('x s R rho', positive=True)
exec(open(__file__.replace('simb_F2.py', 'simb_I.py')).read())
def anti(k):   # antiderivada de s^k s^{-3/2}(1−s)^{-3/2} em (0,1)
    return {0: 2*(2*s - 1)/(sp.sqrt(s)*sp.sqrt(1 - s)),
            1: 2*sp.sqrt(s)/sp.sqrt(1 - s),
            2: 2*sp.sqrt(s)/sp.sqrt(1 - s) - 2*sp.asin(sp.sqrt(s))}[k]
for k in range(3):   # confere as antiderivadas
    assert sp.simplify(sp.diff(anti(k), s) - s**k * s**sp.Rational(-3,2)*(1 - s)**sp.Rational(-3,2)) == 0
def integ(poly, lo, hi):
    """∫_lo^hi poly(s) s^{-3/2}(1−s)^{-3/2} ds via antiderivadas; hi = 1 tratado como limite."""
    p = sp.Poly(sp.expand(poly), s)
    F = sum(c * anti(m[0]) for m, c in zip(p.monoms(), p.coeffs()))
    up = sp.limit(F, s, 1, '-') if hi == 1 else F.subs(s, hi)
    lo_v = sp.limit(F, s, 0, '+') if lo == 0 else F.subs(s, lo)
    return up - lo_v
def iota(case):
    tot = 0
    for (lo, hi, expr) in pieces(case):
        e = expr.subs({A: x, B: 1 - x})
        lo_, hi_ = [sp.sympify(t).subs({A: x, B: 1 - x}) for t in (lo, hi)]
        if hi_ == 1:   # último trecho: a soma converge, mas o termo isolado diverge em s → 1
            p = sp.Poly(sp.expand(e), s)
            F = sum(c * anti(m[0]) for m, c in zip(p.monoms(), p.coeffs()))
            tot += sp.limit(sp.simplify(F), s, 1, '-') - F.subs(s, lo_)
        else:
            tot += integ(e, lo_, hi_)
    return sp.simplify(tot)
i_small, i_big = iota('small'), iota('big')        # x ≤ 1/3 e 1/3 < x ≤ 1/2
print("ι(x), x ≤ 1/3:", i_small); print("ι(x), 1/3 < x ≤ 1/2:", i_big)
Qr = sp.simplify(sp.integrate(R**2 * (1 - R)**sp.Rational(-3, 2), (R, 0, rho)))
Qx = sp.simplify(Qr.subs(rho, 1 / (2*(1 - x))))
print("Q:", Qx)

# Q à mão: Q(ρ) = −16/3 + 2/u + 4u − (2/3)u³, u = √(1−ρ); aqui ρ = 1/(2(1−x)).
u = sp.sqrt((1 - 2*x) / (2*(1 - x)))
Qh = -sp.Rational(16, 3) + 2/u + 4*u - sp.Rational(2, 3)*u**3
assert sp.simplify(sp.diff(-sp.Rational(16,3) + 2/sp.sqrt(1-R) + 4*sp.sqrt(1-R) - sp.Rational(2,3)*(1-R)**sp.Rational(3,2), R) - R**2*(1-R)**sp.Rational(-3,2)) == 0
# simplificação asen√x + asen√(1−x) = π/2
simp = lambda e: sp.simplify(e.subs(sp.asin(sp.sqrt(1 - x)), sp.pi/2 - sp.asin(sp.sqrt(x))))
i_small, i_big = simp(i_small), simp(i_big)
print("ι simplificado, x ≤ 1/3:", i_small); print("ι simplificado, 1/3 < x ≤ 1/2:", i_big)
import mpmath as mm
mm.mp.dps = 30
f1 = sp.lambdify(x, 2*x*i_small*Qh, 'mpmath'); f2 = sp.lambdify(x, 2*x*i_big*Qh, 'mpmath')
Jn = mm.quad(f1, [0, mm.mpf(1)/3]) + mm.quad(f2, [mm.mpf(1)/3, mm.mpf(1)/2])
print("J numérico   =", Jn); print("13π/48 − 4/9 =", 13*mm.pi/48 - mm.mpf(4)/9)
