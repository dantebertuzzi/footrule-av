# Lema do caminho (231): ΣD e ΣS = x·Σ_{r,m≥0} Cat_m f(m−r) x^{r+m} C(x)^{2r+2}, f = |·| ou (·)².
# Confere a fórmula de soma (antes de simplificar) contra o DP, como série exata.
N = 120
mul(p, q) = [sum(p[i+1]*q[n-i+1] for i in 0:n) for n in 0:N]
Cat = [binomial(big(2n), n) ÷ (n+1) for n in 0:N]
C2 = mul(Cat, Cat); pw = [vcat(big(1), zeros(BigInt, N))]   # C^(2r+2) = C2^(r+1)
for r in 1:N+1; push!(pw, mul(pw[end], C2)); end
for (col, f, nome) in ((3, abs, "ΣD"), (4, x->x^2, "ΣS"))
    F = zeros(BigInt, N+1)
    for r in 0:N, m in 0:N
        e = r + m + 1; e > N && continue
        c = Cat[m+1]*f(m-r); c == 0 && continue
        F[e+1:end] .+= c .* pw[r+2][1:N+1-e]
    end
    a = [parse(BigInt, split(l, "\t")[col]) for l in readlines("out/totals_231.tsv")[2:end]]
    println("$nome(231): fórmula do caminho = DP, n = 1..$N: ", F[2:end] == a[1:N])
end
