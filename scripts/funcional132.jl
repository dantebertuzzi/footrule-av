# Candidato para a lei-limite de X = C(n+1,2) − D em Av_n(132) (heurística por túneis):
#   X / n^{3/2} → 2√2 · F,  F = ∫_0^{e(1/2)} min(1/2 − g_y, d_y − 1/2) dy,
# g_y / d_y = último instante antes / primeiro depois de 1/2 em que a excursão e atinge o nível y.
# Simulação: caminho de Dyck uniforme de comprimento 2N (lema cíclico), versão discreta de F.
using Random, Statistics
function dyck(N, rng)
    s = shuffle(rng, vcat(fill(1, N), fill(-1, N + 1)))
    h = cumsum(s); k = argmin(h)            # rotação pelo lema cíclico (primeiro mínimo)
    s = vcat(s[k+1:end], s[1:k]); pop!(s)   # remove o último passo −1
    vcat(0, cumsum(s))                      # alturas Γ(0..2N)
end
function Fdisc(Γ, N)
    c = N + 1                               # índice de Γ(N) (meio)
    H = Γ[c]; tot = 0.0
    for y in 0:H-1
        g = c; while Γ[g] > y; g -= 1; end
        d = c; while Γ[d] > y; d += 1; end
        tot += min(c - g, d - c)
    end
    tot / (2N)^(3/2)                        # tempo em unidades de 2N, nível em √(2N)
end
rng = Xoshiro(1); N = parse(Int, get(ARGS, 1, "4000")); R = parse(Int, get(ARGS, 2, "20000"))
F = [Fdisc(dyck(N, rng), N) for _ in 1:R]
m = mean(F); v = var(F); z = (F .- m) ./ sqrt(v)
println("N=$N R=$R  E[F]=", round(m, digits=4), " (alvo √π/(8√2) = ", round(sqrt(pi)/(8sqrt(2)), digits=4), ")")
println("E[F²]/E[F]² = ", round(mean(F.^2)/m^2, digits=3), "   assimetria = ", round(mean(z.^3), digits=3),
        "   curtose = ", round(mean(z.^4), digits=3), "   (dados exatos extrapolados: 1,318; 0,717; 3,40)")
