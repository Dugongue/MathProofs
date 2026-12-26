# Generic forms after a complete intersection of points

Let $k$ be an infinite field of arbitrary characteristic. A general tuple means a tuple in a nonempty Zariski open subset of the coefficient space. Write $[\,\cdot\,]_+$ for truncation starting at the first nonpositive coefficient.

## A numerical region for the entire series

Take $n-1$ general forms of degrees $d_i\ge2$ in $R=k[x_1,\ldots,x_n]$, $n\ge2$. Denote their quotient by $A$. Put

$$
N=\prod_i d_i,\qquad \sigma=\sum_i(d_i-1),\qquad
\sum_{t\ge0}H(t)z^t=\frac{\prod_i(1-z^{d_i})}{(1-z)^n}.
$$

Set $H(t)=0$ for $t<0$. Adjoin any finite list of general forms $f_1,\ldots,f_r$ of positive degrees $e_1\le\cdots\le e_r$.

**Theorem 1.** The multiplication map
$$
\bigoplus_j A_{T-e_j}\longrightarrow A_T,\qquad
(g_j)_j\longmapsto\sum_j f_jg_j
$$
has maximal rank simultaneously for every $T\ge\sigma-1$. If
$$
\sum_j H(\sigma-1-e_j)\le N-1, \tag{1}
$$
it has maximal rank in every degree, and
$$
\operatorname{Hilb}_{A/(f_1,\ldots,f_r)}(z)
=\left[\frac{\prod_i(1-z^{d_i})\prod_j(1-z^{e_j})}{(1-z)^n}\right]_+ .
$$

The initial regular sequence can already contribute Koszul terms of arbitrarily high order before truncation. For instance, take $m$ quadrics in $m+1$ variables. Then $\sigma=m$, $N=2^m$, and for $1\le c<m$ we can take
$$
r\le\left\lfloor\frac{2^m-1}{\sum_{i=0}^{c-1}\binom mi}\right\rfloor
$$
additional forms of degree $m-c$. For fixed $c$ the bound grows exponentially. With five quadrics in six variables and five further cubics, the quotient has dimension one in degree four and vanishes in degree five.

The proof also gives a numerical test over a fixed arithmetically Cohen–Macaulay curve. We first establish the linear algebra behind both statements.

## Adding a subspace by pointwise multiplication

Let $Z$ be a reduced set of $N$ projective points over an algebraically closed field. Choose representatives and write $C_t\subset k^N$ for their degree-$t$ evaluation space, of dimension $H(t)$. In this argument we use $k$ for the algebraically closed ground field. Multiplication is coordinatewise. Say that $Z$ is in uniform position if restriction of $C_t$ to any $a$ coordinates has rank $\min(a,H(t))$ in every degree.

**Lemma 2.** Suppose $Z$ is in uniform position, $W\subset C_T$, $1\le e\le T$, and
$$
L=\min(\dim W,H(T)-H(T-e))<H(e).
$$
For general $f\in C_e$,
$$
\dim(W+fC_{T-e})=\min(H(T),\dim W+H(T-e)).
$$

Indeed, choose $L$ coordinates on which $W$ has rank $L$. There exists $f\in C_e$ vanishing on these and nowhere else. Uniform position gives one further independent condition at each other coordinate, and finitely many proper subspaces cannot exhaust the space satisfying the prescribed vanishings. The remaining $N-L$ coordinates suffice to detect every element of $C_{T-e}$, so multiplication by $f$ is injective there. Its image vanishes on the chosen coordinates, where $W$ has rank $L$. This gives the claimed dimension, and the rank condition is open.

In particular the lemma holds for every $W$ when
$$
H(e)+H(T-e)\ge H(T)+1. \tag{2}
$$

**Proposition 3.** Suppose the first differences $h_i=H(i)-H(i-1)$ are positive and symmetric for $0\le i\le\sigma$, and vanish thereafter. Assume $\sigma\ge1$. For the coordinate ring of any such uniform set, both conclusions of Theorem 1 hold with this $H,N,\sigma$ and the corresponding base series $\sum H(t)z^t$.

**Proof.** We have $h_0=h_\sigma=1$, $H(\sigma-1)=N-1$, and
$$
H(a)+H(\sigma-1-a)=N
$$
for all integers $a$. Thus (2) holds at $T=\sigma-1$ for every active degree $e\le T$. At $T\ge\sigma$, it holds for $1\le e\le\sigma$ by strict growth up to $\sigma$, and for $e>\sigma$ by $H(e)=N$ and $H(T-e)\ge1$ when active. Starting from zero, add the images one at a time by Lemma 2. This proves maximal rank for each such $T$. The open conditions are simultaneous since for $r\ge1$ the first form alone fills degree $e_1+\sigma$ if nonzero on every point, and all higher degrees are then filled. The empty list is immediate.

Under (1), the map at $\sigma-1$ is injective. A relation in a lower degree would persist after multiplication by a power of a linear form nonvanishing on every point. This proves maximal rank in all degrees.

We check the formal truncation, including pair terms. For $r=1$ there are no pair terms, so assume $r\ge2$. Condition (1) implies $e_1+e_2\ge\sigma$, since otherwise the first two summands are at least $H(e_2)$ and $N-H(e_2)$ respectively. If $e_1+e_2\ge\sigma+1$, then
$$
H(e_1-1)+H(e_2-1)\ge N
$$
by symmetry. Thus the formal coefficient is nonpositive by degree $e_1+e_2-1$, before pair terms enter.

It remains to consider $e_1+e_2=\sigma$. At $T=\sigma$ each contributing pair adds one, with no triple terms. If $e_1<e_2$, then $H(e_1)+H(e_2)=N+h_{e_1}\ge N+1$. This covers the first pair, and each other pair involves index one and a further generator of degree $e_2$, which subtracts at least one. If $e_1=e_2=a$, let $q$ be the number of forms of degree $a$. We have $q\le N-1$ by (1), as $H(a-1)\ge1$. Hence
$$
2(qH(a)-N)=(q-2)N+qh_a\ge(q-2)(q+1)+q\ge q(q-1).
$$
Again the formal coefficient is nonpositive. In both cases maximal rank gives zero in that degree. Before pair terms enter the actual Hilbert function is the positive part of the formal coefficient by maximal rank. A vanished graded piece stays zero since the algebra is standard graded. This proves the truncation. $\square$

## Uniformity in arbitrary characteristic

**Lemma 4.** Let $Y\subset\mathbf P^s$ be a geometrically integral projective curve. The section by a general form of any degree $b\ge2$ consists of $N=b\deg Y$ distinct points in uniform position over the algebraic closure.

**Proof.** Work over the algebraic closure. For a line the assertion follows by univariate interpolation. Otherwise let $V$ be the vector space of ambient degree-$b$ forms. At each smooth point $p$, a linear form transverse to the curve gives a local parameter after dehomogenizing. Thus values and first derivatives give two independent conditions, and the singular points comprise a finite set. The incidence of a repeated smooth zero has dimension at most $\dim V-1$. A general section therefore avoids the singularities and has $N$ simple zeros.

Over the smooth locus, the incidence of ordered distinct pairs of zeros is a vector bundle over the ordered distinct pairs of points, since evaluation at two different points has rank two. It is irreducible. Restriction to the open set of simple sections yields a finite étale cover there by properness and the simple zero condition. Equivalently the generic ordered pairs form a single Galois orbit, since the generic fiber is integral and separable. The geometric Galois group is doubly transitive.

We construct a section with precisely one double zero. Fix a smooth $q_0$ and choose a smooth $p$ outside its tangent line, possible since $Y$ is not a line. Only finitely many smooth $q$ have tangent line through $p$, since this is a closed condition on the smooth locus missing $q_0$. In the space $V_p$ of forms vanishing to order at least two at $p$, order at least three is a proper condition by squaring a transverse linear form and padding to degree $b$ with factors nonzero at $p$. At every $q\ne p$ the system $V_p$ is base point free by squaring a separating linear form. Moreover at a smooth $q$ whose tangent misses $p$, linear forms through $p$ span both first jets at $q$. Indeed one can choose one nonvanishing at $q$ and another vanishing there but transverse. Multiplying both by the same linear form through $p$ nonvanishing at $q$ and padding by factors nonzero there preserves this rank inside $V_p$. Repeated zeros at these $q$ thus form an incidence of dimension at most $\dim V_p-1$. Avoid also the finitely many exceptional points other than $p$, including the singularities. A general $F_0\in V_p$ consequently has the desired divisor.

Let $G$ have independent indeterminate coefficients and let $K$ be the algebraic closure of their rational function field over the ground field. The section $F_0+uG$ over $K((u))$ is generic over the ground field since its coefficients are algebraically independent. Each simple zero lifts uniquely over $K[[u]]$ by Hensel's lemma in a smooth local parameter. The remaining two geometric zeros specialize to $p$ by properness and uniqueness of the simple lifts, which also holds over finite extensions. Neither is rational over $K((u))$. At such a rational lift a parameter at $p$ would have positive integral valuation, making $F_0$ vanish to valuation at least two while $uG$ has valuation one in a local trivialization. Since the generic zeros are separable, the Galois action over $K((u))$ contains a transposition fixing the simple lifts. This action is a subgroup of the generic permutation group by extension of fields. The argument applies also in characteristic two.

Double transitivity and a transposition give the full symmetric group by conjugation. In each degree a set of $H(t)$ independent evaluation coordinates exists by rank, and permutations carry it to every subset of that size, preserving independence since the evaluation maps are defined over the generic field up to coordinate rescaling. This proves uniformity on the geometric generic fiber. It persists on an open set by the minor conditions on the finite cover ordering the points, whose closed failure loci have closed images after restricting to constant generic ranks. Only degrees through $N-1$ need checking, since products of separating linear forms interpolate all values by that degree. $\square$

## Applications to curves and complete intersections

Let $B$ be the homogeneous coordinate ring of a geometrically integral arithmetically Cohen–Macaulay curve $Y$. For a general section $F$ of degree $b\ge2$, set $A=B/(F)$. This quotient is Cohen–Macaulay of dimension one and has no irrelevant torsion, so it is the homogeneous coordinate ring of the section in Lemma 4. Its Hilbert function is
$$
H(t)=\dim B_t-\dim B_{t-b}.
$$

**Corollary 5.** If the first differences of this function are positive and symmetric through the last nonzero index $\sigma$, then Proposition 3 applies, giving the series $[\operatorname{Hilb}_B(z)(1-z^b)\prod_j(1-z^{e_j})]_+$ under (1). Without symmetry, the following finite test still suffices for maximal rank in every degree. Write $\sigma$ for the first degree from which $H=N$ and choose $t_0\ge0$ satisfying
$$
\sum_j H(t_0-e_j)\le H(t_0).
$$
For each $t_0\le T\le e_r+\sigma$ and each active $j$ require
$$
\min\left(\sum_{i<j} H(T-e_i),H(T)-H(T-e_j)\right)<H(e_j).
$$
Then the same series formula holds if $r=1$ or if $r\ge2$ and $\sum_j H(e_1+e_2-1-e_j)\ge H(e_1+e_2-1)$. In particular all lists with every $e_j\ge\sigma$ and positive satisfy the series formula.

Indeed the test gives maximal rank from $t_0$ up by Lemma 2 and eventual interpolation, and injectivity propagates downward as before. The additional inequality ensures vanishing before pair terms. When every $e_j\ge\sigma$ take $t_0=0$. For active $j$ we have $H(e_j)=N$ and $H(T-e_j)\ge1$. The pair test follows from $2H(\sigma-1)\ge N$. Indeed $(1-z)\operatorname{Hilb}_A(z)$ is $(1+\cdots+z^{b-1})$ times the Hilbert series of the Artinian reduction of $B$ by two general linear parameters. The latter has nonnegative coefficients of sum $N/b$, so the last difference $N-H(\sigma-1)$ is at most $N/b\le N/2$.

**Proof of Theorem 1.** Use the first $n-2$ forms to cut out a smooth integral complete intersection curve, with the empty intersection interpreted as the projective line for $n=2$. This follows by successive Bertini smoothness for very ample embeddings and connectedness of positive-dimensional projective complete intersections over the algebraic closure. This curve is arithmetically Cohen–Macaulay. Apply Lemma 4 to the last form. The first differences of $H$ are the coefficients of $\prod_i(1+z+\cdots+z^{d_i-1})$, positive and symmetric through $\sigma$. Proposition 3 now proves the assertions. The ranks used here are open conditions on the regular sequence locus of constant graded dimensions. Existence over the algebraic closure therefore gives the claims for general tuples over every infinite field. $\square$

## Context

The geometric ingredient is classical sectional monodromy. See A. Entin, [Monodromy of hyperplane sections of curves and decomposition statistics over finite fields](https://arxiv.org/abs/1805.05454), Theorem 2, for the reflexive and quasireflexive settings. Lemma 4 gives the needed degree-$b$ case directly, including quadrics. For a different sufficient region for Fröberg's conjecture using degree growth and at most $n+2$ forms see V. D. Trung, [The initial ideal of generic sequences and Fröberg's Conjecture](https://arxiv.org/abs/1803.04997), Theorem 4.6. Condition (1) allows arbitrarily many additional forms as the initial degrees or dimension vary. It does not decide the conjecture for general degree lists.