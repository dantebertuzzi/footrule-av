# Busca equação algébrica P(x,F)=0 módulo p (rápida), graus maiores.
include("../src/Guess.jl"); using .Guess: P, mulm, nullspace_mod
col = parse(Int, ARGS[2]); dFmax = parse(Int, ARGS[3]); dxmax = parse(Int, ARGS[4])
a = [Int(mod(parse(BigInt, split(l, "\t")[col]), P)) for l in readlines(ARGS[1])[2:end]]
N = length(a); F = vcat(0, a[1:N-1])
mulser(p, q) = [foldl((s, i) -> mod(s + mulm(p[i+1], q[n-i+1]), P), 0:n; init=0) for n in 0:N-1]
pw = [vcat(1, zeros(Int, N-1))]; for i in 1:dFmax; push!(pw, mulser(pw[end], F)); end
found = false
for dF in 1:dFmax, dx in 0:dxmax
    k = (dF+1)*(dx+1); k + 30 > N && continue
    M = zeros(Int, N, k)
    for i in 0:dF, j in 0:dx; M[j+1:N, i*(dx+1)+j+1] = pw[i+1][1:N-j]; end
    if nullspace_mod(M) > 0
        println("achou: grau em F = $dF, grau em x = $dx (incógnitas $k, equações $N)"); global found = true; break
    end
end
found || println("nenhuma equação com grau em F ≤ $dFmax e grau em x ≤ $dxmax")
