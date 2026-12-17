# Orbit counts with arbitrary order, repeated dimensions and permutations

## Claim

Use the groups and conventions of [the balanced estimate](Balanced.md). Let the dimensions be $n_1,\ldots,n_m,c$ with $m\ge2$, $2\le n_i\le c$ and $N=\prod_i n_i\to\infty$. Allow **any subgroup** $\Pi$ of permutations preserving dimensions. Write $z$ for the scalar isometry count per factor. Uniformly in these choices and in the field, the number of orbits is
$$
 \frac{z^m Q^{Nc}\,\mathbb E S}{|\Pi|\,|G_c|\prod_i |G_{n_i}|}
 (1+O(Q^{-\eta N}))
$$
for an absolute $\eta>0$. Here $S$ is the pointwise stabilizer order of the image of a uniform $c$ by $N$ matrix under the last isometry group.

Modulo scalar tuples of product one, the entire stabilizer equals that pointwise group except with probability $O(Q^{-\eta N})$ for uniform tensors. For uniform orbits the corresponding model uses the same random matrix with probability proportional to $S$. More precisely one can sample a uniform orbit followed by a uniform representative. Its tensor law differs from that weighted law by $O(Q^{-\eta N})$ in total variation, and the probability of any extra symmetry is that small. This includes permutations moving a marked largest factor in a tie.

In particular the rigidity threshold and the fixed-offset laws of [the earlier counting result](../TensorOrbitCounts/TensorOrbits.md) apply with $ab$ replaced by $N$ for labeled and unlabeled arrays. This is an assertion about symmetry and counting, with no complexity conclusion.

## Method

Let $H$ denote the stabilizer modulo the scalar kernel. It suffices to prove
$$
 \mathbb E(|H|-S)\ll Q^{-\eta N}\mathbb E S.
$$
Indeed uniform orbit sampling followed by a uniform representative weights tensors by $|H|$. Its normalized density is a mixture of the normalized $S$ density and the normalized excess density. Under $S$ weighting the exceptional event also has small mass: each strict subgroup has index at least two, so on that event $S\le |H|-S$. Ordinary sampling follows from $\mathbb E S\ll\min S$, recalled below. The orbit count follows by summing stabilizers.

Let $h=c$ except $h=c-1$ in the even symmetric case, $k=h-N$, $d_0=\max(k,0)$. The elementary pointwise formula in the earlier result gives $S\asymp q^{f(d)}$ with $f(d)$ respectively $d(d-1)/2,d(d+1)/2,d^2$ in odd symmetric, even symmetric and Hermitian cases. Here $d$ is the nullity of a uniform $N$ by $h$ matrix (restrict the column pairings to the hyperplane orthogonal to the all-ones vector in the even symmetric case). Counting matrices by rank gives $\Pr(d)\le 16 Q^{-d(d-k)}$. After multiplication by $q^{f(d)-f(d_0)}$ this is bounded by $16Q^{-j(j-1)/2}$ for $j=d-d_0$. This summable majorant and monotonicity give the comparison.

For the identity permutation and $c\le N$ use [the balanced estimate](Balanced.md). In the remaining cases we use its two single-group counting bounds and notation $D(X),x_X,A_X$. We have $A_X\ge x_X$ and $A_X\ge 2x_X(1-x_X)$ by bounding the sum of squares after removing the largest Jordan column. Set $b=\max_i n_i$. Below, the logarithmic cost in base $Q$ of grouping integer parameters or summing over permutations is $O((1+\log N)^2)$ since $m\le\log_2 N$.

## Wide arrays, no permutation

Suppose $c\ge N$. Pass to the set $\Omega$ of $G_c$-orbits. Its size is $Q^{Nc}\mathbb E S/|G_c|$. A fixed $G_c$-orbit for a given small-factor action contributes exactly $|G_c|$ pairs of a tensor and a compensating last isometry, by orbit-stabilizer. Thus the ratio to bound is the sum of fixed fractions on $\Omega$ over nonidentity effective small actions. The same observation works with any permutation fixing the last slot.

For every isometry $X$ of the domain of dimension $N$, put $A=A_X$. The Gram bound in the proof of Theorem 1 of [the earlier counting result](../TensorOrbitCounts/TensorOrbits.md) gives
$$
 |\Omega^X|/|\Omega|\le Q^{-N^2 A/4+O(N\sqrt A+\log(N+1))}.
$$
Indeed the fraction of commuting forms is at most $Q^{-N^2A/2}$ by the symmetric or Hermitian centralizer bound. Nullity $r$ costs $O(Q^{-r^2/2})$ of all forms and allows at most $Q^{r^2/4+O(r+1)}$ image orbits by specifying a kernel and, if needed, a preimage of the canonical vector. The denominator is at least a constant times the total form count by embedding a nonsingular standard space. Sum using the smaller fraction, splitting at $r=N\sqrt A$. This uses no product assumption on $X$.

For $X=\bigotimes_i P_i$ nonscalar, $x=x_X\ge1/b$, $A\ge\max_i A_{P_i}$. Write $\rho'=\sum_i n_i^2/N^2$. For $m=2$ this is at most $1/4+o(1)$ and for $m\ge3$ it is at most $m/4^{m-1}\le3/16$. If $x\ge1/25$, the first counting bound costs at most $N^2 A\rho'/2+O(\sum n_i)$ in the exponent. Otherwise use the second, costing at most $N^2 x\rho'+O(x\sum n_i+m)$. In the latter case $A/4\ge0.48x$. In both cases a fixed positive multiple of $N^2A\ge N$ remains after errors since $\sum n_i=O(N)$ and $N\sqrt A=o(N^2A)$. This proves the wide estimate.

## Permutations fixing the last slot

A twisted nontrivial cycle on equal factors of size $l$ has maximum eigenspace fraction at most $(1+1/l)/2$. Conjugate by independent changes of bases around the cycle to leave just one twist, the product around it, and triangularize that twist over the algebraic closure. Filter the tensor basis by sum of indices. The associated graded operator is a weighted cyclic permutation. The constant index strings have fraction at most $1/l$, and every other cycle of strings contributes at most one eigenvector per eigenvalue for at least two strings. Nullity cannot exceed the sum of diagonal block nullities. Tensoring other actions cannot increase the maximum fraction by triangularization. Thus $x_X\ge1/4$ and $A_X\ge3/8$ (use $A_X\ge x_X$ above $1/2$).

Whenever a nonidentity permutation among the smaller slots is possible,
$$
 \sum n_i^2/(Nb)\le 1/4+o(1).
$$
For unbounded $m$ use $m/2^{m-1}$. For bounded $m$, the largest term contributes $b/N\le1/4$ for $m\ge3$ and each other term is at most $1/b$ since $N\ge bn_i$ for such terms. For $m=2$ both dimensions must coincide and the sum tends to zero. Also $\rho'\le1/16+o(1)$: for bounded $m\ge3$ the largest term is at most $1/16$ and all others vanish, and for unbounded $m$ use $m/4^{m-1}$.

For $c\ge N$ the preceding Gram bound therefore dominates even the cost of the entire product of smaller groups, at most $(1/32+o(1))N^2$ in the exponent against a loss of at least $3N^2/32$ before errors. For $c\le N$ use the balanced intertwiner bound with $A=A_X$ and $B=A_C$ for the last isometry. The loss divided by $Nc$ is at least $(A+B)/2$. The entire smaller product costs at most $1/8+o(1)$ and the last group at fixed centralizer dimension costs at most $B/2+o(1)$. This leaves fixed positive slack.

## Permutations moving the last slot

Now $b=c$, and put $a=N/c$. The cycle estimate gives a loss of at least $(1-1/c)/2$ as a fraction of $Nc$. For $a\ge3$ the entire group costs at most $1/a+o(1)$ on this scale when $m$ is bounded, since the two largest terms give $1/a$ and every other term is at most $1/(2c)$. Then $c$ grows. For unbounded $m$ the entire group costs $o(1)$ by the same product estimates, and the loss is at least $1/4$.

The only remaining format is $2,c,c$ with a swap and $c\to\infty$. On the swapped factors conjugate to $J=(I\otimes Y)\mathrm{flip}$, with $Y$ the product of the two isometries. For any eigenvalue, the eigenspace of $J$ has dimension at most $(D(Y)+c)/2$. Indeed $J^2=Y\otimes Y$, whose eigenspaces have dimension at most $D(Y)$ by the intertwiner inequality. Split into ordered pairs of Jordan blocks of $Y$. For unequal block indices the two summands exchange, so an eigenvector is determined by one component and at most half the corresponding square-eigenspace dimension survives. For equal indices the square-eigenspace dimensions sum to at most $c$ by the minimum block length formula. This argument includes characteristic two.

After tensoring the size-two factor the fixed dimension is at most $D(Y)+c$. At prescribed $D=D(Y)$, the number of choices of twists costs at most $c^2/2+(c^2-D)/2+O(c)$ in the exponent by choosing one isometry freely and then the product. The net loss is at least $c^2-D/2-O(c)$, which suffices. Summing proves the claim.
