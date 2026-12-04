# Confere F(x) = 2x²C(x)²·C(x²C(x)²)/(1−4x) contra ΣD(231) do DP (série exata em inteiros).
N = 300
mul(p, q) = [sum(p[i+1]*q[n-i+1] for i in 0:n) for n in 0:N]
Cat = [binomial(big(2n), n) ÷ (n+1) for n in 0:N]               # C(x)
Y = vcat(big(0), big(0), mul(Cat, Cat)[1:N-1])                  # y = x²C(x)²
compose(c, y) = (r = zeros(BigInt, N+1); yp = vcat(big(1), zeros(BigInt, N));
                 for k in 0:N; r .+= c[k+1] .* yp; yp = mul(yp, y); end; r)  # c(y), y = O(x²)
CY = compose(Cat, Y)
G = 2 .* mul(Y, CY)                                             # 1 − √(1−4y) = 2y·C(y)
F = [sum(G[k+1]*big(4)^(n-k) for k in 0:n) for n in 0:N]        # ÷(1−4x)
a = [parse(BigInt, split(l, "\t")[3]) for l in readlines("out/totals_231.tsv")[2:end]]
println("série da forma fechada = ΣD(231) do DP, n = 1..$N: ", F[2:N+1] == a[1:N])
