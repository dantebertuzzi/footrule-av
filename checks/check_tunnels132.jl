# Passo 1 da lei de 132.
# (a) D sobre Av_n(132) tem a mesma distribuição que T(Γ) = Σ_túneis |(p−1+q)/2 − n| sobre caminhos de Dyck.
# (b) Compara X_T = C(n+1,2) − T com M(Γ) = Σ_{y<Γ(n)} min(n − g_y, d_y − n).
include("brute.jl")
function dycks(n)                      # todos os caminhos de Dyck de semicomprimento n (±1)
    out = Vector{Vector{Int}}()
    function rec(s, h, u)
        length(s) == 2n && (push!(out, copy(s)); return)
        if u < n; push!(s, 1); rec(s, h + 1, u + 1); pop!(s); end
        if h > 0; push!(s, -1); rec(s, h - 1, u); pop!(s); end
    end
    rec(Int[], 0, 0); out
end
function T(s, n)
    st = Int[]; tot = 0
    for (k, x) in enumerate(s)
        if x == 1; push!(st, k) else p = pop!(st); tot += abs((p - 1 + k) ÷ 2 - n) end
    end
    tot
end
function M(s, n)
    Γ = vcat(0, cumsum(s)); c = n + 1; tot = 0
    for y in 0:Γ[c]-1
        g = c; while Γ[g] > y; g -= 1; end
        d = c; while Γ[d] > y; d += 1; end
        tot += min(c - g, d - c)
    end
    tot
end
hist(v) = sort([(k, count(==(k), v)) for k in unique(v)])
N = parse(Int, get(ARGS, 1, "10"))
for n in 1:N
    Dp = Int[]
    eachperm(n) do p
        contains(p, [1,3,2]) || push!(Dp, sum(abs(p[i] - i) for i in 1:n))
    end
    ds = dycks(n); Tt = [T(s, n) for s in ds]
    ok = hist(Dp) == hist(Tt)
    diff = [binomial(n + 1, 2) - T(s, n) - M(s, n) for s in ds]
    println("n=$n  distribuição D = T: $ok   X_T − M: min ", minimum(diff), " max ", maximum(diff))
end

# (c) Diferença exata: X_T − M = (n − Γ(n))/2 ?
for n in 1:N
    ds = dycks(n)
    ok = all(s -> binomial(n + 1, 2) - T(s, n) - M(s, n) == (n - sum(s[1:n])) ÷ 2, ds)
    println("n=$n  X_T − M = (n − Γ(n))/2 para todos os caminhos: $ok")
end
