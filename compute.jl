include("src/ShiftDP.jl"); using .ShiftDP
N = parse(Int, get(ARGS, 1, "200"))
for pat in (132, 231)
    TD = totals(pat, abs, N); TS = totals(pat, x->x^2, N)
    open("out/totals_$(pat).tsv", "w") do io
        println(io, "n\tcatalan\tsumD\tsumS"); C = counts(N)
        for n in 1:N; println(io, "$n\t$(C[n+1])\t$(TD[n])\t$(TS[n])"); end
    end
end
