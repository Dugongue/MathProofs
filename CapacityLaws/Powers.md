# Recovering the spectrum from optimal codes

Let $\alpha$ count the maximum size of a code in a finite nonempty simple graph. Two letters are distinguished if they are distinct and nonadjacent. A code requires every pair to be distinguished. Write $XY$ for strong product, in which distinction in either coordinate suffices, $X+Y$ for disjoint union, $1$ for the one-vertex graph and $mX$ for a union of $m$ copies. Concatenation gives $\alpha(XY)\ge\alpha(X)\alpha(Y)$. Repeating a fixed block and padding proves

$$
\Theta(X)=\lim_{n\to\infty}\alpha(X^n)^{1/n}
=\sup_{n\ge1}\alpha(X^n)^{1/n}.
$$

All logarithms are natural. The central conclusion is that **a single sequence of nested finite products can recover the capacities of every finite graph by ratios of independence numbers**. Its subsequences recover whole systems of multiplicative upper bounds, including every minimal point in the asymptotic spectrum. The same products work unchanged with $\Theta$ in place of $\alpha$. Existence of the sequence comes without an effective cutoff.

## 1. A finite menu of graphs

Fix $G_1,\ldots,G_d$. Set $G^a=\prod_i G_i^{a_i}$ for nonnegative integer vectors, and let $v_i$ be the order of $G_i$. A price vector $x$ is feasible if

$$
x_i>0,\qquad x^a=\prod_i x_i^{a_i}\ge\alpha(G^a)
\quad\text{for every }a.
$$

Thus $x_i\ge1$. Call a feasible vector minimal if no different feasible vector is coordinatewise smaller or equal. Set $K=\{\log x:x\text{ feasible}\}$. This closed convex set is upward closed, contains $(\log v_i)_i$, and is preserved by truncating any coordinate $i$ at $\log v_i$. For the last assertion group a code by its letters from the $a_i$ copies of $G_i$.

For positive integers $c_i$ put $U=\sum_i c_i G_i$ and $T=\Theta(U)$. Regard a letter of $U$ as specifying an index $i$, a copy and an internal letter. For a word in $U^n$ its type $q$ lists the fractions of each index. Write $H(q)=-\sum_i q_i\log q_i$, with $0\log0=0$.

**Theorem 1.** The minimum

$$
T=\min_{w\in K}\sum_i c_i e^{w_i}
$$

has a unique minimizer $w$. Put $x_i=e^{w_i}$ and $p_i=c_i x_i/T$. For each possible type $q$, the largest size $M_n(q)$ of a code restricted to that type satisfies

$$
\frac1n\log\frac{M_n(q)}{T^n}
=-D(q\Vert p)-[w\cdot q-h(q)]+o(1),
\qquad
h(q)=\lim_{m\to\infty}\frac1m\log\alpha(G^{\lfloor mq\rfloor}).
$$

Here $D(q\Vert p)=\sum_{q_i>0} q_i\log(q_i/p_i)$. The error is uniform, the bracket is nonnegative and it vanishes at $p$. In particular every sequence of codes of size $T^n e^{-o(n)}$ has exponentially small fractions of words outside each fixed neighborhood of $p$.

**Proof.** Write $b(a)=\log\alpha(G^a)$. Adding a factor $G_i$ increases $b$ by an amount in $[0,\log v_i]$ by fixing a letter or grouping by that letter. For rational $q\ge0$ the limit for $h$ exists by repetition along multiples of a common denominator and the bounded changes for rounding. The same bounds give

$$
|b(a)-b(a')|\le\sum_i |a_i-a_i'|\log v_i.
$$

Approximating by a finite rational net on each bounded box gives a continuous extension $h$ and uniform convergence there. Concatenation implies superadditivity and rescaling gives positive homogeneity, first on rational vectors and then by continuity. Thus $h$ is concave. Feasibility of $e^w$ is equivalent to $w\cdot q\ge h(q)$ throughout the simplex by taking limits in one direction and repeating each integer vector in the other.

Different index and copy patterns distinguish automatically. Each pattern leaves exactly the product $G^{nq}$, up to permutation. Hence

$$
M_n(q)=\binom{n}{nq_1,\ldots,nq_d}\prod_i c_i^{nq_i}\,\alpha(G^{nq}).
$$

The logarithm of the multinomial is $nH(q)+O_d(\log(n+1))$ by comparing sums of logarithms with integrals. Summing over at most $(n+1)^d$ types and using density gives

$$
\log T=\max_q \left[H(q)+q\cdot\log c+h(q)\right].
$$

The maximizer $p$ is unique by strict concavity and has full support. Moving a mass $\delta$ from a positive coordinate to a zero one would gain $\delta\log(1/\delta)+O(\delta)$ in entropy with other changes only $O(\delta)$. Move from $p$ a fraction $t$ toward any $q$, use concavity to bound the change in $h$ below by $t(h(q)-h(p))$, and let $t$ decrease to zero. Optimality implies

$$
h(q)\le h(p)+(q-p)\cdot\log(p/c).
$$

Consequently $w_i=\log(Tp_i/c_i)$ belongs to $K$ and $w\cdot p=h(p)$. Any feasible vector bounds $\alpha(U^n)$ by the $n$th power of its weighted sum by the pattern expansion. This proves the minimum formula and strict convexity gives uniqueness. Substitution proves the type formula. Relative entropy is nonnegative with equality only at $p$ by $\log u\le u-1$, so compactness and the polynomial number of types give the last claim. $\square$

## 2. Local ratios and stability under additional factors

For a finite graph $A$, let $r(A)$ be its least clique cover size divided by $\alpha(A)$. In particular $1\le r(A)\le |V(A)|$. Grouping a code by a partition of $A$ into cliques gives

$$
\alpha(A)\alpha(B)\le\alpha(AB)\le r(A)\alpha(A)\alpha(B).
$$

Also $r(AB)\le r(A)r(B)$ by taking products of covers. The bounds below thus allow even very large auxiliary graphs with efficient clique covers.

**Theorem 2.** For $B_n(A)=\alpha(AU^n)$, put

$$
\Delta_n(A)=\log\frac{r(A)\alpha(A)T^n}{B_n(A)}.
$$

For $n\ge1$,

$$
\left|\frac{c_i B_{n-1}(AG_i)}{B_n(A)}-p_i\right|
\le \sqrt{\frac{\Delta_n(A)}{2n}},
\qquad
0\le\Delta_n(A)\le\log r(A)+\log\frac{T^n}{\alpha(U^n)}.
\tag{1}
$$

In particular if the menu includes $G_0=1$ with $c_0>0$ (reindexing), then uniformly along every sequence $\log r(A_n)=o(n)$,

$$
\frac{\alpha(A_n U^{n+1})}{\alpha(A_n U^n)}\longrightarrow T,\qquad
\frac{\alpha(A_n U^n G_i)}{\alpha(A_n U^n)}\longrightarrow x_i.
\tag{2}
$$

For any $a_n$ with $k_n=\sum_i a_{n,i}=o(n)$ the latter assertion strengthens to

$$
\log\frac{\alpha(A_n U^n G^{a_n})}{\alpha(A_n U^n)}
=a_n\cdot w + o(k_n)
\tag{3}
$$

with zero error when $k_n=0$. For varying inserted lengths the error is per inserted factor.

**Proof.** Every maximum code must be maximum separately on each index and copy pattern. For a uniformly chosen word of such a code let $\nu$ be the law of its index sequence. If the sequence has counts $a$, its probability is

$$
\frac{c^a\alpha(AG^a)}{B_n(A)}
\le e^{\Delta_n(A)}\prod_i p_i^{a_i}.
$$

The bounds on $\Delta_n(A)$ follow from the cover estimate and Theorem 1. The law is exchangeable and $D(\nu\Vert p^{\otimes n})\le\Delta_n(A)$. Its single-coordinate marginal $q$ has $q_i=c_i B_{n-1}(AG_i)/B_n(A)$ by deletion. Subtracting $D(\nu\Vert q^{\otimes n})\ge0$ shows $nD(q\Vert p)\le\Delta_n(A)$. Grouping all indices except $i$ into one category only decreases relative entropy by nonnegativity of conditional relative entropy. The resulting binary divergence as a function of $q_i$ vanishes with its first derivative at $p_i$ and has second derivative at least four, proving (1). The one-index case is immediate.

For a unit index $x_0=1$ by truncation and minimality of the optimizer. Take $n+1$ in (1), first use $i=0$, then divide the other identities by the unit identity. This gives (2) since $\log(T^n/\alpha(U^n))=o(n)$. Inserting up to $k_n$ factors one at a time changes $\log r(A_n)$ by at most $k_n\max_i\log v_i$ as an upper bound on the increase. Thus the errors per insertion in the logarithms go uniformly to zero. Summing proves (3). $\square$

## 3. Extending finite prices to the whole spectrum

A spectral point $f$ assigns real values to nonempty graphs up to isomorphism. It maps $1$ to one, is additive for disjoint union, multiplicative for strong product and monotone for maps preserving distinction. Every such point satisfies

$$
\alpha(X)\le\Theta(X)\le f(X)\le |V(X)|.
$$

Indeed a maximum code embeds the independent graph of its size into $X$ and $X$ maps injectively into the independent graph of its order. Apply these bounds to powers. The set of spectral points is compact in the topology of pointwise convergence, being defined by closed relations in a countable product of compact intervals. Minimality refers to pointwise order.

**Theorem 3.** Every minimal feasible vector for any finite menu is the restriction of a minimal spectral point. Every feasible vector dominates such a restriction. In particular

$$
\Theta(X)=\min_{f\ \mathrm{minimal}} f(X).
$$

The last identity is the capacity duality of [Zuiddam, *The asymptotic spectrum of graphs and the Shannon capacity*](https://arxiv.org/abs/1807.00169), with the minimum restricted to minimal points. We derive it here from the finite code ratios.

**Proof.** First, every feasible vector dominates a minimal one by minimizing the coordinate sum among feasible vectors below it. Let $y$ be the logarithm of a specified minimal vector. We show that it is a limit of minimizers of $\sum_i c_i e^{w_i}$ with positive integer coefficients. Minimize $\sum_i e^{m(w_i-y_i)}$ on $K$ for integers $m\to\infty$. The minimizers $z_m$ satisfy $z_{m,i}\le y_i+(\log d)/m$ by comparison with $y$. Every cluster point belongs to $K$ and lies below $y$, hence $z_m\to y$. The positive gradient at $z_m$ has nonnegative inner product with $w-z_m$ for every $w\in K$, by differentiating on line segments. Choosing positive coefficients for $\sum_i c_i e^{w_i}$ to match this gradient there makes $z_m$ its unique minimizer. Approximate these coefficients by positive rationals and clear denominators. The minimizers vary continuously at positive coefficients by uniqueness and compactness after truncation.

Next extend the menu by any finite list, including $1$. Every original feasible vector extends to a feasible vector on the enlarged menu by assigning orders to the new graphs, using grouping by the extra letters. For a fixed original positive objective add arbitrarily small positive rational coefficients on the extra indices. As those tend to zero, the optimizers restricted to the original menu tend to the original optimizer by compactness and uniqueness on the projection. Clear denominators again. Thus along menus enlarged by the first $j$ members of an enumeration of all graphs including $1$, we can choose integer mixtures $U_j$ whose optimal prices converge on the original menu to $e^y$.

By (2) choose $n_j$ large enough that $L_j=U_j^{n_j}$ satisfies

$$
\left|\frac{\alpha(L_j X)}{\alpha(L_j)}-x_X^{(j)}\right|<1/j
$$

for every graph $X$ on the enlarged menu with corresponding optimal price $x_X^{(j)}$. Require also that $\alpha(L_j XY)/\alpha(L_j X)$ approximate $x_Y^{(j)}$ to the same accuracy for each pair there, allowed by (2) with auxiliary $X$. Take a diagonal subsequence of the bounded ratios $\alpha(L_j X)/\alpha(L_j)$ converging for all $X$. The limit is normalized, additive and monotone because each ratio has these properties. The pair estimates give multiplicativity by cancellation. It is therefore a spectral point and extends $e^y$. Duplicate entries pose no problem, since their ratios coincide.

To obtain a minimal point below this extension minimize $\sum_{\ell\ge1}2^{-\ell} f(X_\ell)/|V(X_\ell)|$ over spectral points below it for the enumeration $(X_\ell)$. The sum is continuous by uniform convergence. The restriction cannot decrease by minimality of $e^y$, since every spectral restriction is feasible. Finally the one-element menu has least feasible price $\Theta(X)$ by definition. $\square$

**The capacity version of the ratio law.** If $G_0=1$ and $\log r(A_n)=o(n)$, (2) and (3) hold also with $\Theta$ throughout. Indeed all spectral points attaining $T$ at $U$ have the same prices $x_i$ by Theorem 1. Any minimizer of $f(A_n U^n)$ has

$$
T\le f(U)\le T\,r(A_n)^{1/n},
$$

by comparison with a minimizer for $U$, since $\alpha(A_n)\le f(A_n)\le r(A_n)\alpha(A_n)$. The last inequality follows from mapping the cliques of a partition to distinct independent letters. Thus such minimizers tend in their menu values to $x$ by compactness. The same holds for minimizers with $A_n G_i$ in place of $A_n$. The ratio $\Theta(A_n U^n G_i)/\Theta(A_n U^n)$ lies between the evaluations of $G_i$ at a numerator and a denominator minimizer, giving the result. The argument for $U$ and for successive insertions is identical.

## 4. A lattice law without a unit term

Let $P$ be any nonzero polynomial in $d$ variables with nonnegative integer coefficients. Write

$$
U=P(G)=\sum_{j=1}^s c_j G^{u_j},
\qquad c_j>0,\qquad
\Lambda=\sum_{j=1}^s\mathbb Z(1,-u_j)\subseteq\mathbb Z^{1+d}.
$$

Put $T=\Theta(U)$ and take any spectral point $f$ attaining $T$ there. Write $z_i=f(G_i)$. The values $z^{u_j}$ are independent of this choice by Theorem 1 for the menu of monomials.

**Theorem 4.** Suppose $a,b$ are fixed nonnegative integer vectors, $r$ is an integer and $(r,b-a)\in\Lambda$. For $\log r(A_n)=o(n)$, where $r(A_n)$ still denotes the cover ratio, one has

$$
\frac{\alpha(A_n U^{n+r}G^b)}{\alpha(A_n U^n G^a)}
\longrightarrow T^r z^{b-a}.
$$

In particular, for a one-variable polynomial with at least two distinct exponents put $g=\gcd_j|u_j-u_1|$ and $s_0=g/\gcd(g,u_1)$. Then

$$
\frac{\alpha(U^{n+s_0})}{\alpha(U^n)}
\longrightarrow P(\Theta(G))^{s_0}.
$$

Consecutive ratios therefore converge for $g=1$, including $U=G+G^2$ for every $G$.

**Proof.** A step $(-1,u_j)$ has limiting ratio $z^{u_j}/T$ by (1) on the monomial menu. All fixed extra factors are absorbed into the auxiliary graph. A step $(1,-u_j)$ uses the reciprocal relation. Express the displacement by these steps and take all steps adding monomial exponents first. Every intermediate exponent is nonnegative since the final vector is, and all lengths tend to infinity. Multiplication proves the formula. In one variable $(s_0,0)$ belongs to the lattice by Bézout's identity, and $T=P(\Theta(G))$ by Theorem 3 and monotonicity of $P$ on positive numbers. $\square$

The lattice condition is sufficient. The proof makes no assertion of necessity or of consecutive-ratio convergence for unsmoothed powers of an arbitrary graph.

## 5. One sequence for all graphs

Let $\mathcal M$ be the set of minimal spectral points and $C$ its pointwise closure.

**Theorem 5.** There exist finite graphs $L_j=L_{j-1}U_j^{n_j}$ with $L_0=1$ and $n_j$ strictly increasing, such that for every sequence of auxiliaries with $\log r(A_j)\le\sqrt{n_j}$, the two functions

$$
X\longmapsto\frac{\alpha(A_j L_j X)}{\alpha(A_j L_j)},
\qquad
X\longmapsto\frac{\Theta(A_j L_j X)}{\Theta(A_j L_j)}
$$

differ by a quantity tending pointwise to zero, and both have exactly $C$ as their set of subsequential pointwise limits. The same subsequences work for all allowed auxiliaries. In particular, simultaneously for every $X$,

$$
\boxed{\displaystyle
\Theta(X)=\liminf_{j\to\infty}\frac{\alpha(L_j X)}{\alpha(L_j)}.}
$$

For any specified minimal spectral point the sequence can instead be chosen to converge to it everywhere.

**Proof.** First fix a minimal spectral point $f$. On the first $j$ graphs in the enumeration starting with $1$, choose a minimal feasible vector below the restriction of $f$. Extend this vector to a spectral point by Theorem 3. Every cluster point of these extensions is below $f$, hence coincides with $f$. Thus on any finite test list one can approximate $f$ arbitrarily closely by a minimal vector on a sufficiently enlarged menu, then by optimal prices for a positive integer mixture on that menu by the approximation in Theorem 3.

The space $C$ is compact metrizable by countability. Choose $f_j\in\mathcal M$ with cluster set $C$, for instance by listing successively finite $1/k$-nets of $C$ from $\mathcal M$ for $k=1,2,\ldots$. For convergence to one point use $f_j=f$ instead. At step $j$ choose $U_j$ as above with prices within $1/j$ of $f_j$ on the first $j$ graphs. Now take $n_j$ so large that both ratios in the theorem approximate these prices to within $1/j$ there, uniformly for $\log r(A_j)\le\sqrt{n_j}$. This follows from (2) and its capacity version since $L_{j-1}$ is fixed at this stage and $\log r(A_j L_{j-1})\le\sqrt{n_j}+\log r(L_{j-1})$. Thus both sequences track $f_j$ pointwise with errors tending uniformly over the allowed auxiliaries to zero. The liminf is the minimum of evaluation at $X$ over $C$, which equals $\Theta(X)$ by Theorem 3. $\square$

**Application to tied optimizers.** Fix graphs $B,X_1,\ldots,X_d$ and positive integers $c_i$, and put $V=\sum_i c_i X_i$. Let $\mathcal F_B$ be all spectral points with $f(B)=\Theta(B)$. Then

$$
\lim_{m\to\infty}[\Theta(mB+V)-m\Theta(B)]
=\min_{f\in\mathcal F_B} f(V).
$$

All minimizers on the right agree on the individual $X_i$. Indeed take a minimizing spectral point $f_m$ for $mB+V$. Comparing with any point of $\mathcal F_B$ gives $f_m(B)\to\Theta(B)$ and $f_m(V)\le\min_{\mathcal F_B}f(V)$. By compactness every cluster point minimizes on the face, which proves the limit by squeezing. Two different optimal price lists on that face would have a feasible coordinatewise geometric mean on the menu $B,X_1,\ldots,X_d$ by convexity of $K$. A spectral point below that mean by Theorem 3 would still minimize on $B$ and would have strictly smaller $V$ value, a contradiction. Consequently the common individual prices are recovered as the iterated limits

$$
\lim_{m\to\infty}\lim_{n\to\infty}
\frac{\alpha((1+mB+V)^n X_i)}{\alpha((1+mB+V)^n)}.
$$

This follows from (2) since adding the unit adds one to every spectral evaluation and preserves the minimizers. The order of limits requires no uniformity in the mixture.
