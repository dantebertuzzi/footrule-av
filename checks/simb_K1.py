# Consistência da redução: K1 = ∫∫_{[0,1/2]²} min(a,b)(a+b)^{-3/2}(1−a−b)^{-3/2} = π/4, logo
# E[F] = K1/(2√(2π)) = √π/(8√2), o valor já provado pelo lado discreto.
# Coordenadas a = R x, b = R(1−x), x ≤ 1/2 (dobrando): K1 = 2∫_0^{1/2} x dx ∫_0^{1/(2(1−x))} R^{1/2}(1−R)^{-3/2} dR.
import sympy as sp
x, R, v = sp.symbols('x R v', positive=True)
# ∫_0^ρ R^{1/2}(1−R)^{-3/2} dR = 2√(ρ/(1−ρ)) − 2 asen√ρ   (confere por derivação)
anti = 2*sp.sqrt(R/(1 - R)) - 2*sp.asin(sp.sqrt(R))
for Rv in (sp.Rational(1,5), sp.Rational(2,3)):
    assert abs(sp.N((sp.diff(anti, R) - sp.sqrt(R)*(1 - R)**sp.Rational(-3,2)).subs(R, Rv), 50)) < 1e-45
rho = 1/(2*(1 - x))
inner = 2*sp.sqrt(rho/(1 - rho)) - 2*sp.asin(sp.sqrt(rho))
K1 = sp.integrate(sp.simplify(2*x*inner), (x, 0, sp.Rational(1,2)))
print("K1 =", sp.simplify(K1), "  (alvo π/4)")
import mpmath as mm
mm.mp.dps = 40
K1n = mm.mpf(4)/3 - 4*mm.quad(lambda y: y*mm.asin(1/mm.sqrt(2*(1 - y))), [0, mm.mpf(1)/2])
print("K1 (1D, 40 dígitos) =", K1n, "  π/4 =", mm.pi/4, "  diferença =", K1n - mm.pi/4)
