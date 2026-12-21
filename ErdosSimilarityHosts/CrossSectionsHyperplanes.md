# Coefficients outside thin hyperplane neighborhoods and a full-dimensional space with no exceptions

We strengthen the simultaneous conclusion of [Null projections and large simultaneous scale fibres](../ErdosSimilarityFibres/CrossSections.md). The construction uses the same host and the same deletion estimates. We refine the choice of its fine periodic frequencies.

The [multiple-frequency argument](AllCoefficients.md) removes every exceptional coefficient. Here we keep only one fine periodic stripe and quantify the exceptional sets for that version.

## Statement

Let $\mathcal U$ be any countable family of sequences of nonzero real numbers converging to zero. Fix $\epsilon>0$ and a Hausdorff gauge $g$ with $g(r)/r\to\infty$. Also prescribe any countable subfield $K_0\subset\mathbb R$ and, for each $m\ge1$, a gauge $h_m$ with $h_m(r)=o(r^{m-1})$ as $r\downarrow0$.

There exist a compact set $E\subseteq[0,1]$ of measure greater than $1-\epsilon$, a subset $E_*$ of full measure in $E$, and a $\sigma$-compact $K_0$-linear subspace $G\subset\mathbb R$ of Hausdorff dimension one containing $K_0$, with the following properties. Write
$$
 S_x(u)=\{t\ne0:x+t u_i\in E\text{ for all }i\}.
$$
For each $u$ the union of $S_x(u)$ over all bases is null for a common Hausdorff gauge $f$ with $f(r)/r\to\infty$, and for every fixed nonzero $t$ the set of bases $x$ with $t\in S_x(u)$ is Lebesgue null.

For every $m$, there is an exceptional coefficient set $Z_m\subset(\mathbb R\setminus\{0\})^m$ satisfying
$$
 \mathcal H^{h_m}(Z_m)=0,\quad \dim_H Z_m\le m-1,\quad Z_m\cap G^m=\varnothing.
$$
For every coefficient list $(c_1,\ldots,c_m)$ outside $Z_m$, **every** tuple of bases $x_l\in E_*$, every choice $u^{(l)}\in\mathcal U$ and every $\eta>0$,
$$
 \mathcal H^g\left((0,\eta)\cap\bigcap_{l=1}^m c_l^{-1}S_{x_l}(u^{(l)})\right)=\infty .
$$
These intersections also have Hausdorff dimension one. Moreover each $Z_m$ can be made null for any prescribed countable family of finite Borel measures on coefficient space. Thus the simultaneous conclusion can include lists with many repeated or linearly dependent entries.

For coefficient lists normalized by $c_1=1$ and $m\ge2$, one can also require the exceptional set of $(c_2,\ldots,c_m)$ to have Hausdorff dimension at most $m-2$. In particular there are at most dimension-zero exceptions in the ratio for a pair of scales.

## Isolating the uniform estimate

We recall the one step of the construction that uses generic coefficients. At stage $h\ge2$, work with the first $h$ sequences, $m\le h$ and $1/h\le |c_l|\le h$. The finite unions of open arcs chosen first restrict the later deletions to specified positions. At eligible bases only finitely many terms from each sequence can enter these arcs, since all remaining displacements are uniformly small. In the notation of Section 3 of the linked proof, the velocity vector $v(c)$ for a fixed sequence list consists of at most $N$ terms $c_l u_i^{(l)}$, with the retained indices already fixed. The depth $b$ and $0<p<1/100$ are given. We must choose one arbitrarily large integer $Q$ so that for $1\le j\le b$ and every dyadic interval $J\subseteq[1,2]$ of length $2^{-b}$, at least the fraction
$$
 c_*=\tfrac12\lceil4/p\rceil^{-N}
$$
of $u\in J$ satisfy
$$
 \|Q2^{-j}u\,v(c)\|_\infty<p/2
$$
modulo one, for all coefficient lists declared successful at this stage. All other uses of $Q$ in that proof impose only lower bounds. The constants $N,p$ and $c_*$ are fixed before $b$ is chosen.

Take a continuous cutoff on the torus of the velocity vector, equal to one on the closed maximum ball of radius $p/4$ about zero, supported in the open ball of radius $p/2$ and valued in $[0,1]$. Its normalized Haar integral on **every** closed subgroup is at least $2c_*$. Indeed two independent Haar points have probability at least $\lceil4/p\rceil^{-N}$ to fall in the same one of the equal grid cubes by Cauchy–Schwarz. Their difference is Haar on that subgroup and has the requisite small coordinates on this event.

Approximate the cutoff uniformly within $c_*/8$ by a trigonometric polynomial. For each frequency vector $w$ of the polynomial the relevant number
$$
 L_w(c)=w\cdot v(c)
$$
is a homogeneous linear form in $c$. Compare integration along the interval with Haar measure on the closure of $\{s v(c)\bmod1:s\in\mathbb R\}$. If $L_w(c)=0$, the corresponding character is one on both sides. Otherwise its Haar integral vanishes and its normalized integral on $J$ in the variable $u$ has modulus at most
$$
 \frac{2^j}{\pi Q\, |J|\, |L_w(c)|}.
$$
The finite lists of sequences, intervals and characters therefore admit a common constant $C_h>0$ such that the desired bound holds whenever no form satisfies
$$
 0<|L_w(c)|< C_h/Q.
$$
Indeed take $C_h$ large enough to make the total polynomial integration error below $c_*/4$, allowing also for the two uniform approximation errors. Forms identically zero can be dropped. Exact resonances never count as failures.

## The exceptional sets

For each $m$ use the limsup of the finite unions of these punctured slabs in the stage boxes. A slab from a nonzero form has thickness $O_h(1/Q)$ in a box of bounded size at that stage. It can be covered by $O_h(Q^{m-1})$ balls of diameter $O_h(1/Q)$. For this statement the constants are allowed to depend on all the nonzero forms at the stage. Thus $Q$ can be chosen so large that for every $m\le h$ the covers have diameters at most $2^{-h}$ and total cost below $2^{-h}$ for both $h_m$ and the gauge $r^{m-1+1/h}$. The corresponding tail covers give the two claims about Hausdorff measure and dimension.

On $c_1=1$ each form restricts to an affine function. Constant functions give no exceptional slabs once $Q$ is large. The other slabs there have covers by $O_h(Q^{m-2})$ balls of diameter $O_h(1/Q)$, so also require total cost below $2^{-h}$ for $r^{m-2+1/h}$ if $m\ge2$. This proves the ratio assertion.

For every fixed stage the punctured slabs shrink to the empty set as $Q\to\infty$. Thus for the first $h$ prescribed finite measures at each length $m\le h$, we can ensure the union has measure below $2^{-h}$ for each. The limsup is null by summability.

## Eliminating the exceptions on a large vector space

Let $K$ be the countable field generated by $K_0$ and all coordinates of all the prescribed sequences. By [Yavicoli, Large sets avoiding linear patterns, Theorem A](https://arxiv.org/abs/1706.08118), there is a compact set $P_0\subset\mathbb R$ of positive Hausdorff measure for the gauge $r\log(1/r)$ near zero, whose distinct points are linearly independent over $K$. Apply that theorem to all nonzero linear forms in at least two variables with coefficients in $K$. Including the form $(x,y)\mapsto x$ excludes zero since the compact set has more than one point. The gauge implies dimension one. Divide $P_0$ by one of its points to obtain a compact set $P$ with the same independence and dimension, containing 1.

Set $G=\operatorname{span}_K P$. This is a countable union of images of finite powers of $P$ under linear maps, hence $\sigma$-compact. It contains $K$ and has Hausdorff dimension one.

Enumerate $K$. At stage $h$ consider coefficient lists represented as
$$
 c_l=\sum_{s=1}^{r} b_{ls} z_s,\qquad r\le h,
$$
where all $b_{ls}$ are drawn from the first $h$ field elements, $z_s\in P$ and distinct generators are required to be pairwise at distance at least $1/h$. Use only tuples of distinct generators. For each fixed matrix and each of the finitely many forms above, its value becomes a linear combination of the $z_s$ over $K$. Either its coefficients are all zero, or it is nowhere zero on this compact space of separated generators and hence bounded away from zero there. Ignore empty spaces. Taking $Q$ sufficiently large excludes all failures on these lists. Every fixed tuple from $G$ with nonzero entries has a representation that meets the stage requirements for all sufficiently large $h$. Therefore the exceptional limsup is disjoint from $G^m$.

## Assembly

Use these choices of $Q$ in Section 3 of [the simultaneous construction](../ErdosSimilarityFibres/CrossSections.md), imposing also the required lower bound in Section 2 there. Its later random deletion argument uses a finite net of velocities with actual representatives from the successful tuples. The only periodic estimate it needs is the fraction $c_*$ proved above. The enlargement from phase tolerance $p/2$ to $3p/4$ during transfer and the final margin $p$ are unchanged. In particular its lower bound on the fraction of allowed descendants depends on $p,N$ and is available before $b$ is fixed, independently of the size of $Q$.

Each tuple outside the limsup passes from some stage onward. For every admissible choice of bases the infinite branching argument of Section 4 therefore applies. This gives the asserted measure and dimension, using $\min(g(r),r\log(1/r))$ near zero in that construction. The estimates excluding fixed scales and controlling the scale projection are unchanged.
