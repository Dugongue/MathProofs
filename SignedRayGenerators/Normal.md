# Completely normal bases and their trace duals with positive rational weights

Let $L/K$ be a finite abelian extension of number fields, with group $G$ of order $n$ and exponent $m$. An element is **completely normal** if its orbit under every subgroup $H$ is a basis of $L$ over $L^H$. For a normal generator $x$ over $K$, write $x^\vee$ for the unique element satisfying

$$
\operatorname{Tr}_{L/K}(g(x) x^\vee)=\mathbf 1_{g=1}
\qquad(g\in G).
$$

Its orbit is the dual basis by invariance of trace. Duality here always uses $K$ as base. Complete normality is then required separately of each of the two generators.

Existence of completely normal elements over infinite fields goes back to Faith. For trace lifting and infinite completely normal families see Patrik Lundström, [*An infinite completely normal basis theorem*](https://arxiv.org/abs/2610.22247). We give a quantitative construction starting with a specified normal basis, controlling its dual and the size and sign of the coefficients at the same time.

## A bound from cyclotomic intersection

Put

$$
C=L\cap K(\mu_m),\qquad U=\operatorname{Gal}(L/C),\qquad
s=\#\{H\mid U\le H<G\}.
$$

Thus $s$ counts proper subgroups of the cyclotomic quotient $G/U$.

**Theorem 1.** Given any normal generator $a$ of $L/K$ and $0<\varepsilon<1/2$, put

$$
B=1+\left\lfloor\frac{n-1+ns}{\varepsilon}\right\rfloor.
$$

There are positive integers $b_g$ of sum $B$ with $b_1>(1-\varepsilon)B$ such that

$$
x=B^{-1}\sum_{g\in G} b_g g(a)
$$

and $x^\vee$ are both completely normal. For every intermediate field $E$, the two ordinary traces to $E$ are again dual and completely normal. If $C=K$, every normal generator already has these properties.

For a signed ray field one can take $a$ to be a single marked value of Howe, Huffman, Kohlmeyer and Kruer, [*Division Points and Arithmetic Frobenius for Signed Ray Class Fields*](https://hexagonmath.org/2612.02201v1), Theorem 1. Artin translates then supply the summands. Only normality is used from that theorem. The assertion concerns field bases and gives no integrality or polynomial running time guarantee.

### Resolvents and descent

Work in a fixed algebraic closure. For $\psi\in\widehat H$ define

$$
R_{H,\psi}(z)=\sum_{h\in H}\psi(h)^{-1} h(z),\qquad
r_\chi(z)=R_{G,\chi}(z).
$$

The $H$-orbit is a basis precisely when all its resolvents are nonzero. Indeed, the embedding matrix of the orbit, after inverting the column indices, has entries $(h k^{-1})(z)$ and is diagonalized by the characters of $H$. The embedding matrix criterion follows from separability.

It suffices to check subgroups containing $U$. If $R_{H,\psi}(z)=0$, every $u\in U$ extends to $L K(\mu_m)$ fixing $K(\mu_m)$ by Galois theory. Applying these extensions gives vanishing of the corresponding sums on every $H$-coset in $HU$. Extend $\psi$ to a character of $HU$ and add the coset sums with the inverse character weights of their representatives. The resulting resolvent on $HU$ vanishes. Character extension here follows by adjoining one generator at a time and taking a root of the prescribed value on its first power in the old subgroup. This proves the reduction and the assertion for $C=K$.

Fourier inversion gives

$$
R_{H,\psi}(z)=\frac{|H|}{n}\sum_{\chi|_H=\psi} r_\chi(z),
\qquad
r_\chi(z^\vee)=\frac{1}{r_{\chi^{-1}}(z)}
$$

for normal $z$. For the second identity, multiply the two opposite resolvents and group the terms by the ratio of their indices. The inner sums are the defining trace pairings. If $N=\operatorname{Gal}(L/E)$, the resolvents of $\operatorname{Tr}_{L/E}z$ on $G/N$ equal the original resolvents for characters trivial on $N$. Consequently trace preserves normality and commutes with duality. It also preserves complete normality since each subgroup resolvent downstairs equals the resolvent for the inverse image subgroup and inflated character upstairs.

## Lifting a prescribed distribution

**Theorem 2.** Fix $N\le G$ and $E=L^N$. Suppose $p$ is a strictly positive rational probability distribution on $G/N$, of denominator $Q$, with $p(1)>1/2$. Assume

$$
y=\sum_{\bar g\in G/N}p(\bar g)\bar g(\operatorname{Tr}_{L/E}a)
$$

and $y^\vee$ are completely normal. For any multiple $B$ of $Q$ satisfying

$$
\frac{|N|-1+ns}{B}<\min\left(\frac1Q,\ p(1)-\frac12\right),
$$

there is a strictly positive distribution $w$ on $G$ in multiples of $1/B$ with pushforward $p$, with

$$
w(1)\ge p(1)-\frac{|N|-1+ns}{B},
$$

such that $x=\sum_g w(g)g(a)$ and $x^\vee$ are completely normal. Their traces to $E$ are $y$ and $y^\vee$.

**Proof.** On the affine space of weights of pushforward $p$, extend the linear forms in the weights to the algebraic closure, keeping every conjugate of $a$ fixed as a coefficient. For rational weights and hence as an identity of these forms we have

$$
r_\chi(x)=r_\chi(a)\sum_g w(g)\chi(g),
$$

where the coordinates $r_\chi(x)$ for characters trivial on $N$ are fixed and nonzero, being the corresponding resolvents of $y$. All others are independent affine coordinates by Fourier inversion and normality of $a$. At positive real weights with $w(1)>1/2$, every Fourier multiplier has modulus at least $2w(1)-1$, so normality over $K$ holds automatically for the rational choices below.

For each $U\le H<G$ and $\psi\in\widehat H$, let $S$ be the set of characters extending $\psi$, of size $d=n/|H|$. By the two Fourier formulas, we must avoid zero for the sum of the coordinates indexed by $S$ and for the sum of their inverses. The latter tests the dual at $\psi^{-1}$. If all coordinates in $S$ are fixed then $N\le H$, since the ratios of members of $S$ fill the annihilator of $H$. Also $\psi$ is trivial on $N$. Both tests follow from the assumptions downstairs.

Otherwise let $f>0$ coordinates be free. The sum is a nonzero linear or affine polynomial. Multiply the inverse sum by the product of the free coordinates. The result is nonzero, since each term omitting one free variable has coefficient one and the fixed terms contribute only to the full product. Its degree is at most $f$ if $f<d$ and at most $d-1$ otherwise. Hence the two polynomials together cost at most $d$ in degree. Their product over all required tests is a nonzero polynomial of degree at most

$$
\sum_{U\le H<G}|H|\frac{n}{|H|}=ns.
$$

In each $N$-coset choose one representative, choosing $1$ in the identity coset. Give every other element weight $(1+t_g)/B$ and the representative the remaining mass of its coset. This is an invertible affine parametrization. A nonzero polynomial of degree at most $D$ in these parameters cannot vanish on all nonnegative integral tuples with $\sum_g t_g\le D$. Indeed, in the polynomial basis $\prod_g\binom{t_g}{j_g}$ with $\sum j_g\le D$, evaluation on this simplex is triangular with diagonal one in order of total degree.

Use $D=ns$. Each coset loses at most $(|N|-1+ns)/B$ from its representative. The bounds guarantee strict positivity and identity mass greater than $1/2$. An avoiding tuple therefore gives both complete normalities, and the trace assertions follow by pushforward and duality. This proves Theorem 2. Taking $N=G$ and $p(1)=1$ proves Theorem 1. $\square$

## A uniform construction on the abelian closure

**Corollary.** Suppose $(a_L)$ is any system of normal generators indexed by finite abelian extensions of $K$ in a fixed closure, compatible under ordinary trace. For each $0<\varepsilon<1/2$ there are compatible strictly positive rational probability distributions $w_L$ with $w_L(1)>1-\varepsilon$ for all $L$ such that

$$
x_L=\sum_{g\in\operatorname{Gal}(L/K)}w_L(g)g(a_L)
$$

and $x_L^\vee$ form two trace-compatible systems of completely normal generators.

**Proof.** Enumerate the finite abelian extensions and take successive composita starting at $K$. At step $i\ge1$ lift by Theorem 2 with denominator sufficiently large that the loss at the identity is less than $\varepsilon 2^{-i}$. Push distributions down to every intermediate field. These choices are consistent by transitivity, and the identity mass can only increase on passing to a quotient. The descent formulas prove the assertion for both families. $\square$

The uniform bound has a direct numerical meaning. On each character the ratio of the new resolvent to the old lies in the disk of radius $2\varepsilon$ about $1$. For the dual bases the ratios differ from $1$ by at most $2\varepsilon/(1-2\varepsilon)$, independently of the degree. These estimates concern the relative change of the resolvents, without requiring a lower bound on their original absolute sizes.
