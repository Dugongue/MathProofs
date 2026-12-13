# A slowly varying factor in the count of integral points off infinitely many primes

Research note. Informal proof, pending independent verification and priority review. We address the proposed asymptotic following [Cao and Wang, Question 1.11, version 2](https://arxiv.org/pdf/2511.00824v2), concerning groups with almost strong approximation. The property itself and the qualitative density theorems of that paper are unaffected.

## 1. The phenomenon

Let $G/\mathbb Q$ have a smooth equivariant compactification $X$ with height $H$. For $S$ containing the infinite place and a compact open $W\subset G(\mathbb A^S)$ consider
$$
R(B)=
\frac{\#\{g\in G(\mathbb Q):H(g)\le B,\ g\in W\}}
{\#\{g\in G(\mathbb Q):H(g)\le B\}}.
$$
The proposed shape in Question 1.11 is a constant times a power of $\log B$ with exponent $-d(1-\delta_L(S_L))$, where $L$ is the minimal splitting field specified there. In the cases here $S_L$ consists of all places above $S$, and the density is Dirichlet density.

**Theorem.** For every prime number $n$ there exists a $\mathbb Q$-simple torus of dimension $n-1$ with $X=\mathbb P^{n-1}$ and a computable $S$ satisfying the hypotheses of [Cao and Wang, Theorem 1.10](https://arxiv.org/abs/2511.00824), with
$$
\delta_L(S_L)=1/2,\qquad
R(B)=(\log B)^{-1/2+o(1)},\qquad
\sqrt{\log B}\,R(B)\longrightarrow0.
\tag{1}
$$
Here $W$ is the standard integral compact open. Thus no real exponent gives an asymptotic with a nonzero constant. Even the two-sided order of magnitude cannot be a fixed power of $\log B$. The tori have unbounded dimension and cannot be isogenous to products of lower-dimensional groups.

A separate elementary construction in §5 gives examples with $\delta_L(S_L)=1$ for every absolutely simple adjoint group $\mathrm{PGL}_m$, $m\ge2$. There $R(B)\to0$, though the predicted exponent vanishes.

## 2. A counting formula for projectivized number fields

Let $K/\mathbb Q$ be cyclic of prime degree $n$. Such fields exist by taking a degree-$n$ subfield of a prime cyclotomic field. Consider
$$
G=(\mathrm{Res}_{K/\mathbb Q}\mathbb G_m)/\mathbb G_m
\ \subset\ \mathbb P(K).
$$
The embedding identifies $G$ with the complement of the norm divisor and multiplication extends the action to all of projective space. The rational character module is the augmentation representation of a cyclic group of prime order, irreducible over $\mathbb Q$ by irreducibility of the cyclotomic polynomial. It is faithful. Thus $G$ is $\mathbb Q$-simple and the minimal splitting field is $L=K$.

Use a fixed integral basis of $\mathcal O_K$ and the usual projective height, the maximum of coefficients of a primitive integer representative. Include all ramified primes in $S$, and at $p\notin S$ use the integral points of the analogous quotient torus over $\mathbb Z_p$. For a primitive $\alpha\in\mathcal O_K$ this means that $\alpha$ is a unit at all primes above $p$. Indeed a primitive vector has minimum coefficient valuation zero, so a rational local scalar making it a unit would itself have to be a unit. Equivalently the norm polynomial must be a unit on that representative. Hence the principal ideal $(\alpha)$ must be supported above $S$.

Let $\mathcal P$ consist of the unramified primes in $S$ splitting completely in $K$. Suppose
$$
\#\{p\in\mathcal P:p\le x\}\sim \frac{\theta}{n}\frac{x}{\log x},
\qquad 0<\theta\le1.
$$
Then $\delta_K(S_K)=\theta$, since each such prime contributes $n$ degree-one primes and primes of higher residue degree have density zero. Define
$$
M(x)=\frac1{\log x}\exp\left(n\sum_{\substack{p\le x\\p\in\mathcal P}}\frac1p\right).
$$

**Counting formula.** With this height and integral model,
$$
R(B)\asymp M(B^n).
\tag{2}
$$
The implicit constants may depend on the field, the basis and the set of places.

Call an integral ideal primitive if it is not divisible by any rational prime ideal $p\mathcal O_K$. Let $f(a)$ count primitive ideals of norm $a$ supported above $S$. This is nonnegative multiplicative. Outside the ramified primes $f(p)=n$ for $p\in\mathcal P$ and $f(p)=0$ otherwise. Also $f(p^j)\le\binom{j+n-1}{n-1}$, by counting exponent vectors of prime ideals above $p$, or by comparison of local Euler factors with $(1-t)^{-n}$. In particular for any fixed $1<c<2$ these coefficients are $O_{K,c}(c^j)$.

Apply [Wirsing's mean-value theorem in the form of Lemma 10 here](https://arxiv.org/pdf/1504.01550). We obtain
$$
F(x)=\sum_{a\le x}f(a)\sim
\frac{e^{-\gamma\theta}}{\Gamma(\theta)}
\frac{x}{\log x}
\prod_{p\le x}\left(\sum_{j\ge0}\frac{f(p^j)}{p^j}\right)
\sim c_K x M(x)
\tag{3}
$$
for a positive constant, possibly depending on $S$. The second equivalence follows by taking logarithms since the higher-order errors are $O_K(p^{-2})$. In particular $F(tx)/F(x)\to t$ for every fixed $t>0$, by the prime harmonic sum over a fixed multiplicative interval.

## 3. Passing between ideals and generators

Write $X_0=B^n$. An element of height at most $B$ has every archimedean absolute value at most $C B$, so its ideal norm is at most $C^n X_0$. For a fixed principal ideal of norm $a$ the number of generators with these bounds is
$$
O_K\left((1+\log(C^n X_0/a))^{r_1+r_2-1}\right),
$$
after enlarging constants for the chosen basis. Indeed their logarithms lie in a translate of the unit lattice of Dirichlet's theorem. The upper bounds on all coordinates and their fixed weighted sum cut out a simplex of diameter bounded by a constant times the indicated logarithm. The torsion factor is finite.

Split norms into dyadic intervals ending at $Y= C^n X_0$. For $a$ between $2^{-j-1}Y$ and $2^{-j}Y$ the multiplicity is polynomial in $j+1$. By (3), $F(y/2)\le(3/4)F(y)$ above a fixed bound. The sum over those intervals is $O(F(Y))$, and the finitely many small norms contribute at most a polynomial in $\log Y$. This gives the upper bound.

For a lower bound, for each ideal class occurring among the counted ideals fix an integral ideal $J$ in the inverse class supported above $S$. Such a $J$ exists by taking a suitable nonnegative power of an ideal in the given class. There are only finitely many choices. For each primitive $I$ counted by $F(cX_0)$ the product $I J$ is principal. The unit lattice has bounded fundamental domain in the logarithmic hyperplane, so a generator can be chosen with every archimedean absolute value at most a constant times $(\mathrm N(IJ))^{1/n}$. Its coefficients are bounded by $B$ if $c>0$ is small enough. Dividing out their common positive gcd gives a primitive generator of an allowed principal ideal and a point counted in the numerator.

This map has bounded multiplicity. If $p^k$ divides the coefficient gcd of a generator of $IJ$, then $IJ$ is divisible by $p^k\mathcal O_K$. Since $I$ is primitive, some prime ideal above $p$ has valuation in $I$ strictly less than its ramification index. Hence $k$ is bounded in terms of $J$ and vanishes outside its rational prime support. For each fixed $J$ and gcd $m$, the output point determines the primitive principal ideal $I'$ and recovers $I=(m)I'J^{-1}$. Thus the lower bound is $\gg F(cX_0)$. Formula (3) and the standard primitive lattice count $\asymp B^n$ for the denominator prove (2). In this count every nonzero rational vector has nonzero field norm.

## 4. A computable set of interior density

List the unramified split primes of $K$ in increasing order as $q_1,q_2,\ldots$. Initially take every $q_{2j}$. The corresponding reciprocal sum up to $x$ is
$$
\frac1{2n}\log\log x+O(1).
$$
Indeed the alternating difference of reciprocal sums is bounded. The full split prime sum is $(1/n)\log\log x+O(1)$ by the prime ideal Mertens theorem, or by Mertens in arithmetic progressions for our cyclotomic subfield.

From the even indices remove those of the form $2j_m$ with
$$
j_m=m\left\lfloor\log_2\lfloor\log_2 m\rfloor\right\rfloor,\qquad m\ge16.
$$
This increasing sequence has density zero among indices. The removed prime set $\mathcal E$ has a divergent reciprocal sum since $q_k\sim nk\log k$ and $j_m\asymp m\log\log m$. Its partial reciprocal sum $E(x)$ is nevertheless $o(\log\log x)$ by partial summation and zero relative prime density. The index rule uses only integer operations.

Take $S$ to include the infinite place, the ramified places and the retained primes. The set $\mathcal P$ has parameter $\theta=1/2$. In particular the split part of $S$ has positive Dirichlet density, as required by Theorem 1.10 there. Formula (2) gives
$$
R(B)\asymp\frac{\exp(-n E(B^n))}{\sqrt{\log B}},
$$
which proves (1). The slowly varying correction comes from a set invisible to the prime density.

## 5. An elementary endpoint example for projective linear groups

Take $G=\mathrm{PGL}_m$, $m\ge2$, in its smooth equivariant compactification $\mathbb P(\mathrm{Mat}_m)$ with the projective height. Here the connected center is trivial and the Cartier dual of the central kernel $\mu_m$ is constant, so $L=\mathbb Q$. Let $S$ contain infinity and all primes except a computable set $\mathcal E$ of density zero and divergent reciprocal sum, for instance the primes with indices $j_m$ from §4 in the sequence of all rational primes. The hypotheses hold with $\delta_L(S_L)=1$.

A primitive integral matrix representing a rational point of $G$ belongs to $\mathrm{PGL}_m(\mathbb Z_p)$ precisely when its determinant is a unit at $p$. For any finite $T\subset\mathcal E$ the numerator with all conditions is bounded by the count of all integral matrices in the height box invertible modulo each $p\in T$. By the Chinese remainder theorem and equidistribution in a fixed box modulus, the fraction among all integer matrices tends to
$$
\prod_{p\in T}\frac{|\mathrm{GL}_m(\mathbb F_p)|}{p^{m^2}}
=\prod_{p\in T}\prod_{j=1}^m(1-p^{-j}).
$$
The denominator of $R(B)$ is $\asymp B^{m^2}$, by the primitive lattice count and the negligible singular locus. Thus $\limsup R(B)$ is bounded by a constant independent of $T$ times the displayed product. Letting $T$ exhaust $\mathcal E$ gives zero. The identity always supplies a point of $W$, so the zero limit is not explained by local incompatibility.

These examples refute the proposed power law at the stated generality. They do not preclude a version for sets of places with extra regularity, such as convergence of the centered prime harmonic sum.
