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
