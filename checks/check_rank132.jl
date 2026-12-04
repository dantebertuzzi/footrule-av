# Identidade exata (só caminhos de Dyck): C(n+1,2) − T(Γ) = M(Γ) + (n − Γ(n))/2.
include(joinpath(@__DIR__, "tunnels_common.jl"))
for n in 1:parse(Int, get(ARGS, 1, "14"))
    ok = all(s -> binomial(n + 1, 2) - T(s, n) - M(s, n) == (n - sum(s[1:n])) ÷ 2, dycks(n))
    println("n=$n: $ok")
end

# Forma por janelas: M(Γ) = Σ_{r=1}^{n} min_{|k−n| ≤ r−1} Γ(k)
W(s, n) = (Γ = vcat(0, cumsum(s)); sum(minimum(Γ[n+1-(r-1):n+1+(r-1)]) for r in 1:n))
for n in 1:parse(Int, get(ARGS, 1, "14"))
    println("n=$n janelas: ", all(s -> M(s, n) == W(s, n), dycks(n)))
end
