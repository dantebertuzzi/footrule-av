# Momentos M_k(n,s) = Σ_{σ∈Av_n(pat)} D_s(σ)^k, k = 0..K, pelo mesmo DP com deslocamento de ShiftDP.
module MomentDP
export moments
shifts(pat, n, k) = pat == 231 ? (0, -1) : pat == 132 ? (n-1-k, -(k+1)) : error("padrão")
function moments(pat, N; K=4)
    B = [binomial(big(a), b) for a in 0:K, b in 0:K]
    memo = Dict{Tuple{Int,Int},Vector{BigInt}}()
    M(n, s) = n == 0 ? vcat(big(1), zeros(BigInt, K)) : get!(memo, (n, s)) do
        acc = zeros(BigInt, K+1)
        for k in 0:n-1
            m = n-1-k; a, b = shifts(pat, n, k); c = big(abs(n-1-k+s))
            A = M(k, s+a); Bm = M(m, s+b)
            # Σ (Dα + Dβ + c)^p = Σ_{i+j+l=p} p!/(i!j!l!) A_i B_j c^l
            AB = [sum(B[q+1, i+1]*A[i+1]*Bm[q-i+1] for i in 0:q) for q in 0:K]
            for p in 0:K; acc[p+1] += sum(B[p+1, q+1]*AB[q+1]*c^(p-q) for q in 0:p); end
        end
        acc
    end
    [M(n, 0) for n in 1:N]
end
end
