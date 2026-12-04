# Força bruta independente do DP: filtra S_n pelo padrão (teste O(n³)) e soma as estatísticas.
function eachperm(f, n)              # gera S_n por recursão simples (sem dependências)
    p = collect(1:n)
    rec(k) = k > n ? f(p) : for j in k:n
        p[k], p[j] = p[j], p[k]; rec(k+1); p[k], p[j] = p[j], p[k]
    end
    rec(1)
end
contains(p, pat) = any(1:length(p)-2) do a
    any(b -> any(c -> sortperm([p[a],p[b],p[c]]) == invperm(pat), b+1:length(p)), a+1:length(p)-1)
end
function brute(patv, n)
    tD = 0; tS = 0; h = Dict{Int,Int}()
    eachperm(n) do p
        contains(p, patv) && return
        d = sum(abs(p[i]-i) for i in 1:n); tD += d; tS += sum((p[i]-i)^2 for i in 1:n)
        h[d] = get(h, d, 0) + 1
    end
    tD, tS, h
end
