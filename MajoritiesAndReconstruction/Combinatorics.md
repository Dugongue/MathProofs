# Recovering a tree from repeated branches at its centroid

## Results

Let $T$ be a finite tree on at least three vertices with a unique centroid $v$. Its branches are the components of $T-v$, rooted at their neighbors of $v$. Let $b$ be the largest branch order. Count copies by rooted isomorphism.

**Theorem.** The ordinary chromatic symmetric function distinguishes $T$ from every other tree under any one of the following hypotheses.

1. Some branch of order $b$ occurs at least three times.
2. Some branch of order $s$ with $b/2<s<b$ occurs at least four times.
3. Among the branches of order $b$ there are two pairs of identical copies. Write $u<w$ for the respective numbers of terminal vertices in the two types, where a terminal vertex has no children. No other branch of order $b$ has either count, and an odd number have counts strictly between $u$ and $w$.

There is no upper bound on the number of other types. Their orders may tie the largest order. The rival need satisfy none of the hypotheses.

For example, join the roots of three copies of an arbitrary rooted tree on $b$ vertices to a new vertex. Attach any further rooted trees of orders at most $b$ there. The first result applies. For an example of the third result, use five branches of order $b\ge4$. Take two paths rooted at an end, two stars rooted at the center and one path rooted at an interior vertex. The terminal counts are $1,b-1,2$ for the three respective types.

These are sufficient criteria for [Stanley's question](https://doi.org/10.1006/aima.1995.1020). For related work see [the rooted forest polynomial](https://arxiv.org/abs/2002.08186), [centroid reconstruction from large components](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/) and [criteria for two equal branches](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/two-branches/). The many-branch criterion in the centroid reference allows arbitrary types when the largest order occurs at least $b-1$ times. Here three identical copies suffice for arbitrarily large $b$. The argument below does not settle the conjecture for arbitrary trees.

## The polynomial and the missing weights

Write $U_T$ for the sum over subsets of edges of $T$, taking the product of $x_j$ over the component orders $j$ of each spanning forest. Inclusion-exclusion on equal colors across edges replaces each $x_j$ by the power sum $p_j$ and gives a term with $k$ components the sign $(-1)^{n-k}$, where $n$ is the order of $T$. Since the power sums indexed by partitions form a basis over the rationals, the chromatic symmetric function gives $U_T$.

The two-component terms record all edge splits. No edge has equal sides. Indeed the endpoints of such an edge would both be centroids. Orient each edge toward its larger side. Each vertex has at most one outgoing edge since two larger sides there would be disjoint. Counting edges gives a unique sink, the centroid. The smaller sides are the descendant subtrees away from the sink, strictly decreasing in order along each outward path. Consequently their largest order is $b$ and the same statements hold for every rival with the same invariant.

For a rooted tree $A$ let $P_A$ be its forest polynomial with the root component variable omitted, and put $F_A=P_A+U_A$. Give each $x_j$ weight $j$. Then
$$
P_A=\prod_{B}F_B,\qquad
U_A=\sum_{k=0}^{|A|-1}x_{|A|-k}[P_A]_k ,
$$
where $B$ runs over child branches and brackets select a weight. The first formula splits according to retaining or cutting the attachment, and the second restores the root component. Each $F_B$ has constant term one and is monic linear in $x_{|B|}$ with no higher variable. It is irreducible over the rationals as a polynomial in all the variables. Its part below weight $|B|$ gives $P_B$. Unique factorization followed by induction recovers any rooted tree from $P_A$, starting with $P_A=1$ for a singleton.

Let $P$ and $Q$ be the two centroid-rooted polynomials in a comparison, with $P$ corresponding to $T$. Put $N=n-1$. The largest weight is at most $N$. A component of order greater than $b$ contains the centroid. In the terms of $U_T$ having such a component there is exactly one to remove, and omitting its variable recovers the rooted polynomial through weight $N-b$. Hence every monomial of $E=Q-P$ has weight in
$$
N-b < \mathrm{weight}\le N .
$$

## A short interval of weights and real roots

Fix a branch order $s>b/2$, with $s\ge2$. The case $s=1$ can occur here only for $b=1$, which forces a star by the split data. Keep $x_s=X$ free and specialize every other $x_j=c_j t^j$ with positive real constants $c_j$ and $t$ approaching zero from above. Both $P$ and $Q$ become real-rooted polynomials in $X$. In fact each branch factor has weight at most $b<2s$, so it is constant or linear in $X$ and has positive constant coefficient at fixed $t$.

Suppose $E\ne0$. Take the constants outside the zero set of a nonzero coefficient so the specialized difference is nonzero. Write
$$
E(X,t)=t^r e(X)+O(t^{r+1})
$$
at its first nonzero power of $t$. This is coefficientwise, so it also holds with derivatives in $X$. Every exponent $j$ occurring in $e$ satisfies
$$
N-b<r+sj\le N .
$$
If $s=b$ this allows just one exponent. Otherwise it allows at most two consecutive exponents. In particular $e$ has at most a simple zero at $-1$.

Suppose a branch of order $s$ occurs $q$ times. Its factor is $X+V$ with $V\to1$, giving a root $\alpha(t)=-V$ of multiplicity at least $q$ in $P$. Also $Q$ has at least $q$ roots approaching $-1$, counted with multiplicity. To see this, the coefficient of $x_s$ alone in either rooted polynomial counts the single cuts detaching a subtree of order $s$. It is the same for both trees by the split data, and at least $q$. Each branch factor can supply at most one such cut since two distinct descendant subtrees of the same order are disjoint and its order is less than $2s$. Thus at least $q$ factors of $Q$ tend to $1+X$.

We use the following elementary fact. For a real-rooted polynomial $R$ and a real point $a$ away from the roots,
$$
\left(\frac{R'(a)}{R(a)}\right)^2-\frac{R''(a)}{R(a)}
=\sum_{\beta}\frac{1}{(a-\beta)^2},
$$
by logarithmic differentiation, with roots repeated according to multiplicity. If $a$ and even one root converge to the same finite point, the right side tends to infinity. Thus the two ratios cannot both stay bounded.

## A repeated root

Take $d=0$ if $e(-1)\ne0$ and $d=1$ otherwise. Then $e^{(d)}(-1)\ne0$. If $q\ge d+3$, the first three values
$$
Q^{(d+j)}(\alpha,t)=E^{(d+j)}(\alpha,t),\qquad j=0,1,2,
$$
agree because all these derivatives of $P$ vanish. Here derivatives are in $X$. The value for $j=0$ divided by $t^r$ tends to a nonzero limit, and the other two divided by $t^r$ stay bounded. Yet $R=Q^{(d)}$ is real-rooted with a root approaching $-1$, by Rolle's theorem with multiplicities. This contradicts the logarithmic derivative identity at $a=\alpha$.

For $s=b$ the leading polynomial is a monomial, so $d=0$ and three copies suffice. For $b/2<s<b$ we have $d\le1$ and four copies suffice. In either case $E=0$, giving rooted reconstruction.

## Two double roots

Now take $s=b$ and the third hypothesis. For a largest branch of order $b$ with $\ell$ terminal vertices its factor has the form
$$
X+1+\ell c_1 t+O(t^2).
$$
Indeed single cuts detaching one vertex count its terminal vertices. The two pairs therefore give distinct roots $\alpha,\gamma$ of multiplicity exactly two for small $t>0$, with an odd number of other roots of $P$ between them. The numbers $P''(\alpha)$ and $P''(\gamma)$ have opposite signs. After removing the two squared factors, precisely the intervening linear factors change sign between these points.

Assume again that $E\ne0$ and take the preceding specialization. At either double root $a$ we have $Q(a)=E(a)$ and $Q'(a)=E'(a)$. Since $e(-1)\ne0$, the ratios $Q'(a)/Q(a)$ and $E''(a)/Q(a)$ stay bounded, and $Q(\alpha),Q(\gamma)$ have the same nonzero sign for small $t$. The logarithmic derivative identity forces $Q''(a)/Q(a)$ to tend to negative infinity. Subtracting $E''(a)/Q(a)$ gives the same conclusion for $P''(a)/Q(a)$. This requires $P''(\alpha)$ and $P''(\gamma)$ to have the same sign, a contradiction.

Thus $P=Q$ in all three cases. The decisive property of the missing terms is that their total weights occupy only a short interval. After one variable is kept free this restricts the leading difference and makes the collision of real roots detectable even though the individual missing coefficients were never supplied.
