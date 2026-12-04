from mpmath import mp, mpf, pi, sqrt, log, pslq
mp.dps = 36
c0 = mpf('0.258724545614408291966428865115530023')
B = {
 '1, π, 1/π': [1, pi, 1/pi],
 '1, π, 1/π, log2, log2/π': [1, pi, 1/pi, log(2), log(2)/pi],
 '1, π, 1/π, π², log2': [1, pi, 1/pi, pi**2, log(2)],
 '1, π, 1/π, √2, √2/π': [1, pi, 1/pi, sqrt(2), sqrt(2)/pi],
 '1, π, 1/π, log(1+√2)': [1, pi, 1/pi, log(1+sqrt(2)), sqrt(2)*log(1+sqrt(2))/pi],
 '1, π, 1/π, √3, √3/π': [1, pi, 1/pi, sqrt(3), sqrt(3)/pi],
 '1, π, 1/π, log3, log3/π': [1, pi, 1/pi, log(3), log(3)/pi],
}
for k, v in B.items():
    print(k, '->', pslq([c0] + v, maxcoeff=10**5, maxsteps=10**6))
