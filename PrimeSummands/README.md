# Prime summands, parity and the concentration of prime factors

For a large even target $n$, the question is whether some prime $p$ has a prime complement $m=n-p$. We obtained a lower bound for a statistic of the actual primes and a second route using two signed correlations. **Goldbach remains open.** The two constructions below distinguish specific substitute sets from the primes and test what the available estimates imply.

## Actual primes

**Concentration.** Write $\Omega$ for the number of prime factors with multiplicity. Keep $p$ in a central interval if all prime divisors of $m$ exceed or equal $n^a$. For each survivor put
$$
J(m)=\sum_{r^v\parallel m}v\,(\log r/\log m)^2
$$
over prime divisors $r$. The value is one on primes. At $a=1/4+o(1)$ the [concentration estimate](Concentration.md) gives, for every sufficiently large even target,
$$
0.337<\bar J(a)\le 0.6184+0.389\,R/S(a),
$$
where $S(a)$ is the number retained, $R$ the local prime-pair count and the bar denotes the average over survivors. A mean of at least $0.619$ would therefore suffice. The two bounds leave room for $R=0$.

The same argument gives more than $0.01\mathfrak S(n)H/(\log n)^2$ prime first summands whose complement has at most two prime factors, each at least $n^{0.23}$. Here $H$ is the interval length and $\mathfrak S$ the Goldbach singular series. The interval lies in $[n/4,3n/4]$ and $H\ge n/(\log n)^A$ for fixed $A>0$. This permits all the complements to be semiprime.

**Parity on both sides.** A prime necessarily has odd factor count. The [two signed sums](Signed.md) use this first on $m$ to remove semiprimes and then on the possible first summand to bound the triple products left over. With the interval and normalization of that note, one choice of parameters gives
$$
R\ge 0.032M-\tfrac12 A(n)+\tfrac14 B(n).
$$
Both divisor sums stop below $X^{0.48}$ for $X/2<n\le X$. We prove a mean-square bound with arbitrary logarithmic savings. The missing step is a bound such as $2A(n)-B(n)<0.128 M$ for each sufficiently large even target. The finite range would also need to be covered. The letters and intervals are local to each note.

## What distinguishes the constructions

| Test | What a substitute can reproduce | How genuine primes differ |
|---|---|---|
| [Large least prime factor](SharperModel.md) | All labels can have no prime divisor below a fixed power, a bounded number of factors, and only complements of even factor count. The progression errors allow prescribed fixed relative tolerance in this version. | A weighted count on zero residue classes at medium primes detects two forced divisors of each label. The count vanishes for genuine central primes. |
| [A common set across targets](Shared.md) | A single set at one scale can give the predicted pair asymptotics with itself and with primes at every surrounding even target, yet miss one prescribed sum in both cases. | The replacement produces too many nearly balanced semiprime complements in a narrow band. A sieve bounds their number for actual primes by a factor of order $(\log X)^{-2/3}$ relative to the replacement scale. |

These are separate constructions. Neither is a counterexample involving two genuine prime summands. Ruling out their particular mechanisms still leaves the possibility of a different distribution of composite complements.

## Checks and supporting arguments

The [finite checks](Checks.md) include the signed numerical margins, a common-set experiment and the divisor tests. The [concentration proof](Concentration.md) contains its own integer enclosure. Earlier arguments on the [hybrid sieve](Hybrid.md), [prescribed divisors](ForcedFactors.md), [switching](Bilinear.md) and the [joint parity model](Joint.md) are included with their dependencies. The scripts verify specified finite calculations. The analytic proofs have not been formally verified.
