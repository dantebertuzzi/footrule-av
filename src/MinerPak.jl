# Matriz posição–valor de Miner & Pak (arXiv:1303.7313, Lemas 4.2 e 5.3; texto em docs/miner-pak.txt).
# P_n(j,k) = #{σ ∈ S_n(123): σ(j) = k},  Q_n(j,k) = #{σ ∈ S_n(132): σ(j) = k}.
module MinerPak
export P123, Q132, totals_pv
b(n, k) = (k < 1 || k > n) ? big(0) : ((n-k+1)*binomial(big(n+k-1), n)) ÷ (n+k-1)   # ballot
cat(r) = binomial(big(2r), r) ÷ (r+1)
P123(n, j, k) = j + k <= n+1 ? b(n-k+1, j)*b(n-j+1, k) : b(j, n-k+1)*b(k, n-j+1)
Q132(n, j, k) = sum((b(n-j+1, k-r)*b(n-k+1, j-r)*cat(r) for r in max(0, j+k-n-1):min(j, k)-1); init=big(0))
"ΣD, ΣS e Σ (contagem) a partir da matriz M(n,j,k), n = 1..N."
function totals_pv(M, N)
    D = BigInt[]; S = BigInt[]; T = BigInt[]
    for n in 1:N
        d = s = t = big(0)
        for j in 1:n, k in 1:n
            m = M(n, j, k); d += m*abs(j-k); s += m*(j-k)^2; t += m
        end
        push!(D, d); push!(S, s); push!(T, t)
    end
    D, S, T
end
end
