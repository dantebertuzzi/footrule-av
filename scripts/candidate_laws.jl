# Momentos de leis candidatas: Airy (área da excursão, momentos exatos conhecidos) e ∫₀¹|B_t|dt (simulação).
using Random, Statistics
function stdmoments(m)  # m = [E X, E X², E X³, E X⁴]
    mu = m[1]; v = m[2] - mu^2
    ((m[2]/mu^2), (m[3] - 3mu*m[2] + 2mu^3)/v^1.5, (m[4] - 4mu*m[3] + 6mu^2*m[2] - 3mu^4)/v^2)
end
airy = [sqrt(pi/8), 5/12, 15*sqrt(2pi)/128, 221/1008]
println("Airy (exato, Takács): razão, assimetria, curtose = ", round.(stdmoments(airy), digits=4))
Random.seed!(1); R = 200_000; L = 4000
absB = zeros(R); exc = zeros(R)
Threads.@threads for r in 1:R
    s = 0.0; a = 0.0
    for t in 1:L; s += randn(); a += abs(s); end
    absB[r] = a / L^1.5
end
m = [mean(absB.^k) for k in 1:4]
println("∫|B| (simulação, R=$R, L=$L): E=", round(m[1],digits=4), " (exato (2/3)√(2/π)=", round(2/3*sqrt(2/pi),digits=4), ")  razão, assim., curt. = ", round.(stdmoments(m), digits=3))
