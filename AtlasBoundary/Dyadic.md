# Dyadic covering costs for weighted configurations in binary vector spaces

Let $C(A)$ be the least number of cosets of a single subspace of order at most $|A|$ covering a nonempty $A$ in a finite binary vector space. Put $K(A)=|A+A|/|A|$. We keep the factor two in $C(A)\le2K(A)^c$. The infimum for a freely chosen prefactor is a different question.

[Song and Yue, §§6–7](https://hexagonmath.org/2612.08763v1) give an upper bound with prefactor five and a quadratic lower construction using two Hamming radii. [Uyar](https://aliuyar.dev/math/marton-pfr-exponent-below-5/) reports a bound with prefactor two. We extend the two-radius construction to arbitrary finite supports and prove an exact reduction to at most two positive weights. We solve the quadratic test on configurations whose positive support sums to at least half its affine span. This does not settle the unrestricted exponent.

## A finite test with one common subspace

Fix a finite binary space $G$, nonempty $T\subseteq G$, a power of two $P$ with $1\le P\le 2|G|$, and weights $0\le f(x)\le1$ on $T$. Put
$$
 S=\{x:f(x)>0\},\quad M=\sum f(x),\qquad P/2\le M\le P.
$$
Write $T/V$ for the image in the quotient. Define
$$
 B_P(T)=\min_{V\le G}|T/V|\max(1,2|V|/P),
$$
$$
 D(f,T)=\frac{|S+S|+\sum_{z\notin S+S}\max_{x\in S,\ z+x\in T} f(x)}{M},
$$
where empty maxima are zero. In particular $D\ge1$. Zero weight points may be essential in the covering count.

**Theorem.** For any $c\ge0$ the following are equivalent.

1. $C(A)\le 2K(A)^c$ universally.
2. $B_P(T)\le 2D(f,T)^c$ universally.
3. The test in 2 holds for the following flags alone. Take $U\subseteq S\subseteq T$ with $f=1$ on $U$, $f=\lambda$ on $S\setminus U$, and zero elsewhere. Either the weights are binary or $M$ is one of $P/2,P$ and $0<\lambda<1$ is determined by $M$.

The first assertion implies the second even when $M=P$, where rounding to the next allowable subgroup size would lose a factor two. For the reverse implication take $T=A$, all weights one, and $P=2^{1+\lfloor\log_2|A|\rfloor}$. Then $D=K(A)$ and $B_P(T)=C(A)$. Indeed any $V$ of size greater than $P/2$ can be cut down to size $P/2$ at cost at most $2|V|/P$. Smaller subspaces are already allowed.

## Realization by thin and thick fibres

Put $b=\dim G$ and $s=b+1-\log_2 P$. In $\mathbb F_2^d\times G$ use a Hamming ball about zero over each $x\in T$. Over $T\setminus S$ take radius $s$. Over $x\in S$ take the largest radius with normalized volume at most
$$
 (1-d^{-1/4}) f(x).
$$
For sufficiently large $d$ every radius is at least $s$. Denote the resulting set by $A_d$. The largest mass of a layer of the binary cube is $O(d^{-1/2})$ by the central binomial estimate. Thus the normalized sizes over $S$ tend to their prescribed values. The radii over $S$ divided by $d$ tend to $1/2$ by binomial concentration, including when $f(x)=1$ since the missing fraction is of order $d^{-1/4}$. The thin fibres have exponentially small normalized volume up to a fixed polynomial. Consequently
$$
 2^{-d}|A_d|\longrightarrow M,\qquad |A_d|<2^d P
$$
eventually, including the upper endpoint.

The sum of two centered balls has radius the sum of the radii capped at $d$, by splitting a support in two. Two thick fibres sum to normalized volume tending to one. Adding a thin fibre to a thick one changes normalized volume by $O(s/\sqrt d)$. Thin pairs contribute vanishing volume. All balls in a common output fibre are nested, so their union has the largest of their volumes. This proves $K(A_d)\to D(f,T)$.

Every admissible covering subspace extends to a subspace $H$ of order $2^d P/2$. The quotient by $H$ has dimension $s$. From the images of the first $d$ standard basis vectors choose a basis of their span. Every element in this span uses at most $s$ of the vectors. Hence the thin ball already maps onto the image of the entire first factor, and $A_d$ occupies exactly as many $H$-cosets as $\mathbb F_2^d\times T$.

If $V$ is the projection of $H$ to $G$, this number equals
$$
 \frac{2^d|T+V|}{|H|}=\frac{2|V|}{P}|T/V|.
$$
Necessarily $|V|\ge P/2$, and conversely each such $V$ occurs by taking the product with a subspace of order $2^d P/(2|V|)$ in the first factor for large $d$. Any smaller $V$ can be enlarged to size $P/2$ without increasing the objective when $P\ge2$. Thus $C(A_d)\ge B_P(T)$, with equality eventually if $M>P/2$. Passing to the limit proves 1 implies 2.

## Why two weights suffice

Fix the positive support $S$ temporarily and order it by decreasing weights. Allow ties and also allow final weights to become zero. In this closed ordered region, **keeping the old set $S+S$ in the numerator**, the numerator is affine. Outside $S+S$ each maximum is the first eligible weight or zero. Intersect the ordered cube with the two mass inequalities. On this polytope the ratio of the affine numerator to $M$ is minimized at a vertex, since on a convex combination it is a weighted average with coefficients proportional to the component masses.

At a vertex there cannot be two distinct values strictly between zero and one. Otherwise perturb the two constant blocks in opposite directions preserving total mass. A single fractional block also allows perturbation unless one mass constraint is tight. Finally, when zero weights are removed from the positive support, each lost full contribution in $S+S$ is replaced by at most one and the remaining maxima do not increase. This proves 3 implies 2. In particular the entire minimization for fixed $P,T$ uses just finitely many rational numbers. In the two-weight case the numerator is exactly
$$
 |(S+S)\cup(U+T)|+
 \lambda |(S+T)\setminus((S+S)\cup(U+T))|.
$$
Thus the overlap of the three sumsets controls the reduction.

## A quadratic regime and its sharp subcase

Translate so that $0\in S$, put $W=\langle S\rangle$, and define
$$
 p=|W|/P,\qquad t=|T/W|,\qquad \eta=|S+S|/|W|.
$$
Here $p$ is dyadic with $p\ge1/2$. The estimates below hold jointly.
$$
 B_P(T)\le 2pt,\qquad D(f,T)\ge\eta |W|/M+t-1\ge\eta p+t-1.
$$
The first uses $V=W$. For each of the $t-1$ nonzero occupied quotient points choose one representative in $T$. Its translate of $S$ lies outside $W$ and contributes at least $M$ to the numerator, disjointly across these representatives.

**Proposition.** If $\eta\ge1/2$ then $B_P(T)\le2D(f,T)^2$.

Indeed $D\ge t$ since $|S+S|\ge M$. For $p\le1$ this suffices. For $t\ge2$ use $(p/2+t-1)^2\ge 2p(t-1)\ge pt$. For $t=1$ and $p\ge4$ use $(p/2)^2\ge p$. This leaves $p=2,t=1$. If $S+S=W$, then $D\ge2$. Otherwise $|S+S|\ge3|S|/2$. For if the inequality failed, any $z=x+y\in S+S$ would have $|S\cap(S+z)|>|S|/2$ by intersecting $S+x$ and $S+y$. For any two such $z$ the two intersections would overlap, so their sum would belong to $S+S$, making it a subgroup. Hence in the remaining case $D\ge3/2>\sqrt2$.

More generally for $p\ge1$ the estimates give
$$
 B_P(T)\le (D+1)^2/(2\eta).
$$
In particular any violation of the quadratic test must have $\eta<(1+1/D)^2/4$ as well as $\eta<1/2$.

When $\eta=1$ and $p\ge1$, the upper bound $2pt$ at cost $p+t-1$ is attained for every power of two $p\ge1$ and integer $t\ge1$. Take $P=1$, a subspace $W$ of order $p$, $S=W$, and constant weight $1/p$ there. Take $T$ to consist of $t$ full cosets of $W$, including $W$. Then $D=p+t-1$, while $B_1(T)=2|T|=2pt$ since $|T+V|\ge |T|$. This recovers the numerical profile of the Song–Yue example. In fact the same covering number and limiting cost hold for **arbitrary choices of the ambient quotient points**. The realization uses no classification of the optimizing covering subspaces.

The unrestricted obstruction is a flag with a sparse sumset inside the span of its positive support. The reduction supplies a finite optimization on each base space, with no bound on the necessary base dimension. In particular it gives neither a proof of the universal quadratic test nor a flag violating it.

## Dimension cost near the quadratic examples

For powers of two $p\ge1$, integer $t\ge1$ and $0<\varepsilon\le1/2$, one can realize
$$
 C(A)=2pt,\qquad K(A)\le (1+\varepsilon)(p+t-1)
$$
in dimension $O(\varepsilon^{-2}\log^3(2pt))$. Here is a quantitative argument for the radii that avoids needing an absolute layer error much smaller than $1/p$.

Use $G=W\oplus\mathbb F_2^{\lceil\log_2 t\rceil}$ and the last example above. Put $s=\dim G+1$, $d=\lceil C_0s^3/\varepsilon^2\rceil$ for a sufficiently large absolute constant $C_0$, and $V(j)=2^{-d}\sum_{i\le j}\binom di$. Over $W$ use a common ball of radius $r$ maximal with $V(r)\le(1-\varepsilon/8)/p$. Elsewhere over $T$ use radius $s$. The binomial tail inequality gives $r\ge\lfloor d/2-\sqrt{ds}\rfloor$ since $\exp(-2s)<1/(2p)$.

For $r\le j<d$ we have $V(j+1)/V(j)\le1+C_1\sqrt{s/d}$ for an absolute $C_1$. Indeed put $l=\lfloor\sqrt{d/s}\rfloor$. Each of the $l$ binomial coefficients just before index $j+1$ is at least a constant times the coefficient there. Each backward ratio $i/(d-i+1)$ is at least $1-C_2\sqrt{s/d}$ throughout those steps, and the product of $l$ such lower bounds stays bounded away from zero. Thus by maximality and the choice of $d$,
$$
 V(r)\ge(1-\varepsilon/4)/p,\qquad V(r+s)\le(1+\varepsilon/4)V(r).
$$
Use $V(j)=1$ for $j>d$. Also $|G|V(2s)\le\varepsilon/16$ by the same tail bound, since $2s\le d/4$, $|G|=2^{s-1}$ and $2^{s-1}e^{-d/8}\le\varepsilon/16$.

Consequently $1/2<2^{-d}|A|<1$ and the thin-ball quotient argument gives exactly $2pt$ occupied cosets at the optimum. The sumset above $W$ contributes at most $p$ in normalized volume, the other occupied cosets contribute at most $(t-1)pV(r+s)$, and all remaining fibres at most $\varepsilon/16$. Division by $pV(r)$ bounds the doubling by
$$
 \frac{p+\varepsilon/16}{1-\varepsilon/4}+(t-1)(1+\varepsilon/4)
 \le (1+\varepsilon)(p+t-1).
$$
In particular taking $p=t$ and fixed small relative error gives quadratic growth already in dimension of order at most the cube of the logarithm of the doubling parameter.
