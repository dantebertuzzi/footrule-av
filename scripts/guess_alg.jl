# Adivinha uma equação algébrica P(x, F) = 0 para F = Σ a_n x^n (a_1 na posição x^1).
include("../src/ExactNull.jl"); using .ExactNull
function guess_alg(a; N=120, dFmax=4, dxmax=10, slack=25)
    mulser(p, q) = [sum(p[i+1]*q[n-i+1] for i=0:n) for n=0:N-1]
    F = vcat(big(0), a[1:N-1])
    for dF in 1:dFmax, dx in 1:dxmax
        pw = [vcat(big(1), zeros(BigInt, N-1))]; for i=1:dF; push!(pw, mulser(pw[end], F)); end
        cols = [vcat(zeros(BigInt, j), pw[i+1][1:N-j]) for i=0:dF for j=0:dx]
        k = length(cols); k + slack > N && continue
        w = exact_kernel(Rational{BigInt}.(hcat(cols...))); w === nothing && continue
        return dF, dx, k, [[w[i*(dx+1)+j+1] for j=0:dx] for i=0:dF]
    end
    nothing
end
col = parse(Int, ARGS[2])
a = [parse(BigInt, split(l, "\t")[col]) for l in readlines(ARGS[1])[2:end]]
r = guess_alg(a)
if r === nothing; println("nenhuma equação algébrica encontrada")
else dF, dx, k, c = r
    println("grau em F = $dF, grau em x = $dx, incógnitas $k, equações 120")
    for i in 0:dF; println("  coef. de F^$i: ", c[i+1]); end
end
