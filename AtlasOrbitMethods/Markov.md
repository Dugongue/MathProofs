# Four divisions in the Markov collision norm

**ProofAtlas 470.** Suppose two distinct sorted positive triples have the same maximum $M$ in $a^2+b^2+M^2=3abM$. Write $N$ for the odd part of $M$. Then there is a coprime factorization $N=EF$ such that for **both** $T=E,F$,
$$
2^{49}T^{239}>(3M)^{70}.
$$
Thus both factors exceed $M^{70/239}$. This raises the exponent $12/41$ of [OpenAI Codex for Cinna Davis, Markov uniqueness and large prime-power factors](https://itsdavis.com/solved-conjectures/results/markov-uniqueness/) by $2/9799$. The conclusion gives a sufficient uniqueness test, not the universal conjecture. It does not use the large-height inputs in [Doan's recent preprint](https://hexagonmath.org/pdf/2612.00839v5).

## Input and new steps

Use the [two norm equations and first two divisions](https://itsdavis.com/solved-conjectures/results/markov-uniqueness/power-bounds/) from that work, building on [Heffern's collision invariants](https://hexagonmath.org/pdf/2611.00437v1). We recall the reduction to fix notation. In a collision $a<c<d<b<M$ for the two sorted triples $(a,b,M),(c,d,M)$. Pairwise coprimality follows by replacing the largest coordinate by the other quadratic root to descend to ones. The strict ordering between the triples follows by monotonicity of $3Mab-a^2-b^2$. No coordinate is divisible by three by reduction modulo three, and every odd prime dividing one is one modulo four by the other two squares. Reduction modulo four excludes $4\mid M$.

Take the two positive pairs
$$
(A,A')=(bd-ac,3Mac-bc-ad),\qquad
(B,B')=(bc-ad,3Mad-ac-bd).
$$
Expansion gives $AB=M^2(ab-cd)$ and $U^2+3MUV+V^2=M^4$ for each pair $(U,V)$. Positivity of the primed entries follows by dividing by $ac,ad$ respectively. For each odd prime power $p^j$ exactly dividing $M$, the two ratios $b/a,d/c$ modulo $p$ are equal or opposite square roots of $-1$. Exactly one of $A,B$ vanishes modulo $p$, so that entry is divisible by $p^{2j}$. Its partner must also be divisible by $p^{2j}$ by the norm equation. Put blocks assigned to $A$ in $F$, and those assigned to $B$ in $E$. When $M$ is even all four smaller entries are one modulo four, so both pairs have a further factor four. Dividing the first pair by $(M/E)^2$ and the second by $(M/F)^2$ and ordering each yields
$$
x^2+y^2+3Mxy=T^4,\quad 1\le x\le y,\quad (x,y)=1,\quad T\mid M.
$$
Indeed a common prime would divide $T$ and would have been assigned to the other pair.

The argument below extends the divisions through a fourth exchange. It controls the negative first quotient by running a congruence back to $x$, and rules out a zero third quotient using both companions $3M\pm2$. Every odd prime dividing either companion is one modulo four because $(b\pm a)^2+M^2=(3M\pm2)ab$ and the prime cannot divide $M$.

## Integer exchanges

Put
$$
u=(x^2+y^2)/T,\quad v=(u^4-x^6)/y,\quad w=(v^2+x^{10})/u.
$$
Here $u$ is integral and coprime to $x,y$, since $T$ is coprime to them. From $Tu\equiv T^4\equiv x^2\pmod y$ we get $u^4\equiv x^6\pmod y$. Then $vy\equiv-x^6$ and $y^2\equiv-x^2\pmod u$ give the third integrality. Also $v$ is coprime to $x,u$, and $w$ is coprime to $x,v$. If $v=0$ then $u=x=1$, $T=1+y^2$, and $3(M/T)y=T^3-1$. Modulo three the norm forces $3\mid y$. Writing $j=\nu_3(y)$, the two sides have valuations $1+j$ and $1+2j$, impossible.

For $v\ne0$ we also have
$$
z=(w^4-x^{34})/v\in\mathbb Z,\qquad w\mid z^2+x^{58}.
$$
Indeed $uw\equiv x^{10},u^4\equiv x^6\pmod v$. Then $vz\equiv-x^{34}$ and $v^2\equiv-x^{10}\pmod w$.

### Negative first quotient

If $v<0$, the relations $vy\equiv u^4$, $y^2\equiv Tu$, $T^3\equiv u$ modulo $x$ give $v^6\equiv u^{20}\pmod x$. Equality over the integers would give $u=1,v=-1$, so $y=x^6-1$, $T=x^2+y^2$ and $3(M/T)xy=T^3-1$. If $3\mid x$, then $T-1=x^2-2x^6+x^{12}$ has valuation $2\nu_3(x)$, making the right side's valuation too large. Otherwise $j=\nu_3(x^2-1)\ge1$ and $\nu_3(y)=j+1$ by factoring the cube. Thus $\nu_3(T-1)=j$ and $\nu_3(T^3-1)=j+1$ instead of $j+2$. Equality is impossible. Consequently
$$
x\le\max(|v|^6,u^{20}),\qquad
y^{12}\le x^{72}/|v|^{12}\le x^{70}u^{40}.
$$

### The zero third quotient

Suppose $v>0$ and $z=0$. Coprimality forces $x=w=1$, so
$$
u=1+v^2,\qquad y=(u^4-1)/v,\qquad T=(1+y^2)/u.
$$
For odd $v$, $y$ is odd. The two positive odd integers $L_\pm=T^2-1\pm y$ have the same gcd $g$ with $y$. Positivity follows from $T^4=1+y^2+3My>(1+y)^2$. Since
$$
L_\pm(T^2+1\mp y)=(3M\pm2)y,
$$
both $L_\pm/g$ must be one modulo four. Their difference $2y/g$ is two modulo four, a contradiction.

For even $v$, direct substitution gives $3M=TvP(v)$ where the coefficients of $P$ in descending powers of $v^2$ are
$$
(1,17,136,680,2375,6123,11986,18021,20772,18073,11480,5005,1336,177,11).
$$
This identity follows by multiplying $vyP(v)=T^3-u$ through by $u^3$ and expanding. Modulo three $P(v)\equiv-1-v^2$ for integer $v$, so $P(v)$ divides $M$. But this positive odd integer is three modulo four, impossible.

## Size estimate

For $v>0$ we claim $u^7\le 2^8 x^{70}v^{12}$. If $v^2\le x^{10}$ then $u\le2x^{10}$ since $w\ge1$. Otherwise
$$
u^7/v^{12}\le 2^7 v^2/w^7.
$$
If $v\le x^{34}$ the last ratio without the $2^7$ is at most $x^{68}$. For larger $v$, the nonzero $z$ and $vz=w^4-x^{34}$ force $z>0$ and $v\le w^4/z$. Hence $v^2/w^7\le w/z^2\le1+x^{58}$ by the fourth division. This proves the claim.

Since $y\le u^4/v$ on this branch, both signs give $y^{12}\le2^8 x^{70}u^{41}$. Therefore
$$
T^{41}\le 2^{41}y^{82}/u^{41}\le 2^{49}(xy)^{70}.
$$
Substituting $3Mxy<T^4$ proves the result.

## Computation

Call `markov.solve({"maximum":985})`. True certifies at most one sorted triple. Here the odd blocks are 5 and 197, and each side of a split must be at least 10. At 1325 the solver returns false with the surviving split 25 and 53. This is inconclusive. The solver finds the threshold with integer powers, uses the arithmetic engine to project the interval constraint, and searches products of half the blocks at a time. Trial division limits its practical range. Tests compare every admissible input through 500 against exhaustive divisor search. They also check the exceptional polynomial by substitution at 34 positive integers. After clearing $u^3$ the identity has degree at most 42 in $v$ and only even powers, so these evaluations suffice for interpolation.
