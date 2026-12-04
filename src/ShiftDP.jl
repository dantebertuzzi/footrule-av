# Totais e distribuições de estatísticas de deslocamento em Av_n(132) e Av_n(231)
# por decomposição π = α n β com variável catalítica s (deslocamento):
#   D_s(σ) = Σ_i f(σ(i) − i + s),  f(x) = |x| (footrule) ou x² (Spearman).
# 231: α < β.  α: shift s;          n na posição k+1: n−1−k+s;  β: shift s−1.
# 132: α > β.  α: shift s+(n−1−k);  n: n−1−k+s;                 β: shift s−(k+1).
module ShiftDP
export counts, totals, dist

counts(N) = (C = zeros(BigInt, N+1); C[1] = 1;
             for n in 1:N, k in 0:n-1; C[n+1] += C[k+1]*C[n-k]; end; C)  # C[n+1] = Catalan(n)

shifts(pat, n, k) = pat == 231 ? (0, -1) : pat == 132 ? (n-1-k, -(k+1)) : error("padrão")

"T[(n,s)] = Σ_{σ∈Av_n(pat)} Σ_i f(σ(i)−i+s), para n ≤ N."
function totals(pat, f, N)
    C = counts(N); memo = Dict{Tuple{Int,Int},BigInt}()
    T(n, s) = n == 0 ? big(0) : get!(memo, (n, s)) do
        acc = big(0)
        for k in 0:n-1
            m = n-1-k; a, b = shifts(pat, n, k)
            acc += T(k, s+a)*C[m+1] + C[k+1]*T(m, s+b) + C[k+1]*C[m+1]*f(n-1-k+s)
        end
        acc
    end
    [T(n, 0) for n in 1:N]
end

"Distribuição de D = Σ|σ(i)−i| em Av_n(pat): vetor de coeficientes de q^d."
function dist(pat, N)
    memo = Dict{Tuple{Int,Int},Vector{BigInt}}()
    mul(p, q) = (r = zeros(BigInt, length(p)+length(q)-1);
                 for i in eachindex(p), j in eachindex(q); r[i+j-1] += p[i]*q[j]; end; r)
    add!(r, p) = (length(r) < length(p) && append!(r, zeros(BigInt, length(p)-length(r)));
                  r[1:length(p)] .+= p; r)
    P(n, s) = n == 0 ? BigInt[1] : get!(memo, (n, s)) do
        acc = BigInt[0]
        for k in 0:n-1
            m = n-1-k; a, b = shifts(pat, n, k); e = abs(n-1-k+s)
            t = mul(P(k, s+a), P(m, s+b)); add!(acc, vcat(zeros(BigInt, e), t))
        end
        acc
    end
    [P(n, 0) for n in 1:N]
end
end
