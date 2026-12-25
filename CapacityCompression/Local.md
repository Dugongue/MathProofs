# Exact finite compression away from the minimizing face

Every spectral point outside one closed face has a neighborhood where the limiting price in this construction is already the normalized price of one finite graph. The equality holds simultaneously on every compact set avoiding the face, in particular on every finite list of computable evaluations. The minimum nevertheless has halting degree.

Write $`E_m`$ for an edgeless graph, $`\sqcup`$ for disjoint union, $`\boxtimes`$ for strong product and $`\vee`$ for join. A price $`f`$ on nonempty finite graphs is a normalized positive evaluation, additive on unions of disjoint components, multiplicative on strong products and monotone under maps preserving distinctions, meaning distinct nonadjacent pairs. Their space $`X`$ is compact in pointwise topology. We use [Zuiddam's theorem and fractional Haemers examples](https://arxiv.org/abs/1807.00169), [Vrana's interpolation](https://arxiv.org/abs/1903.01857) and the [join identity](https://arxiv.org/pdf/2512.05357#page=5). Ordinary Shannon capacity $`\Theta(G)=\sup_n\alpha(G^n)^{1/n}`$ is minimum price and join takes maximum price. Log prices interpolate affinely on all transitive graphs simultaneously, by interpolating probabilistic refinements, which share the uniform maximizing distribution there.

## A complementary pair

Use the pair of [Chen, Chen, Liang, Mao and Zuoning](https://arxiv.org/pdf/2612.24294#page=49). On nonzero binary six-vectors put $`b(x,y)=x\cdot y+(\sum_i x_i)(\sum_i y_i)`$. Distinct vectors are nonadjacent in $`P`$ when $`b=1`$ and in $`Q`$ when $`b=0`$. This alternating form is nondegenerate since its matrix squares to the identity. For $`b(x,y)=1`$ the form-preserving transvection $`u\mapsto u+b(u,x+y)(x+y)`$ sends $`x`$ to $`y`$. For distinct orthogonal vectors there is a common vector pairing to one with both. Thus both graphs are transitive.

The six basis vectors and their sum pair to one. The seven nonzero vectors spanned by three disjoint basis pair sums pair to zero. Each graph has a seven-clique and seven-code. Thus $`7\le f(P),f(Q)\le9`$ and $`f(P)f(Q)\ge63`$ by the diagonal product code. For the upper bound cover an $`n`$th power by translates of the product clique. Taking $`\lceil9^n(1+n\ln63)\rceil`$ independent uniform translates leaves fewer than one vertex uncovered in expectation. Assigning vertices to covering cliques preserves distinctions into an edgeless graph. Take $`n`$th roots.

Over the binary field $`1+b`$ fits $`P`$ with rank at most seven, meaning that the diagonal is one and entries at distinct nonadjacent pairs vanish. For $`Q`$ use the even sets on eight sites given by $`(x,\sum x_i,0)`$, complementing those of size six. They remain distinct with intersection parities unchanged. Assign two-sets the vectors $`2(e_i-e_j)`$ for $`i<j`$, and four-sets $`S`$ the vectors $`2\mathbf1_S-\mathbf1`$. These have squared length eight in a seven-dimensional hyperplane and distinct sets with even intersection are orthogonal since complementary four-sets cannot occur. The Gram matrix divided by eight fits $`Q`$. Fractional Haemers points over the binary field and reals are bounded by the respective fitting ranks. They give price pairs $`(7,9)`$ and $`(9,7)`$.

Put $`U=f(P)/7,V=f(Q)/9`$. Then $`UV\ge1`$, and every pair $`(x,1/x)`$ for $`1\le x\le9/7`$ occurs by interpolation. Every such fiber contains a pointwise minimal evaluation, since passing to a smaller point preserves both prices and compactness gives lower bounds to descending chains.

## A limiting price

Enumerate the halting set without repetitions as $`e_1,e_2,\ldots`$ with indices starting at zero. Set

```math
t_n=9/8+\sum_{j=1}^n4^{-e_j-4},\qquad
b_n=1/2-\sum_{j=1}^n2^{-e_j-4},\qquad a_n=t_n-b_n/t_n.
```

Write $`t,b,a`$ for their limits. Here $`1<t<9/7`$, $`b\ge3/8`$ and $`a_n>0`$. The tail after any digit in the base-four series is at most one third of its weight. Thus $`t`$ has precisely halting degree, in particular it is transcendental. Define

```math
W_n=\max\left(U,\max_{0\le j\le n}(a_j+b_j V)\right),\qquad W=\sup_n W_n .
\tag{1}
```

Each $`W_n`$ equals $`f(G_n)/D_n`$ for an explicit finite graph and positive integer. Clear the denominators of $`1/7,a_j,b_j/9`$ by $`D_n`$. Use disjoint copies of $`P`$ for the first term, and disjoint unions of singletons and copies of $`Q`$ for the others. Join the resulting graphs. The prices converge uniformly by convergence of the line coefficients and boundedness of $`V`$.

**Exact minimum.** The minimum of $`W_n`$ is $`t_n`$ with minimizing set precisely $`U=t_n,V=1/t_n`$. The minimum of $`W`$ is $`t`$ with minimizing set $`S`$ precisely $`U=t,V=1/t`$. In fact $`U<t_n`$ forces $`V>1/t_n`$, raising the last line strictly above $`t_n`$. At the indicated pair all earlier lines are at most $`t_j`$. Equality forces the stated pair. Use the limiting line for $`W`$. Thus all asymptotically minimizing evaluations have $`U\to t,V\to1/t`$ by compactness. The ordinary capacities divided by $`D_n`$ converge to $`t`$. For the raw codes one can choose lengths tending to infinity effectively with $`\alpha(G_n^{m_n})^{1/m_n}/D_n>t_n-2^{-n}`$ by strict lower comparison and the definition of capacity.

## Pointwise exactness

**Theorem.** At every spectral point the limiting price is already exact at some finite stage. On each compact subset of $`X\setminus S`$, one stage gives $`W`$ throughout a neighborhood. On $`S`$ itself **every stage is exact**. Nevertheless no stage is exact on any neighborhood of any point of $`S`$.

For $`V>1/t`$, changes in successive lines are

```math
(a_n+b_n V)-(a_{n-1}+b_{n-1}V)
=(t_n-t_{n-1})\left(1+\frac{b_{n-1}}{t_nt_{n-1}}\right)
-(b_{n-1}-b_n)(V-1/t_n).
```

The ratio $`(t_n-t_{n-1})/(b_{n-1}-b_n)=2^{-e_n-4}`$ tends to zero. Thus the lines eventually decrease strictly, uniformly near the given point. If $`V\le1/t`$ and the point is outside $`S`$, then $`U>t`$ and the limiting line lies strictly below $`U`$, again throughout a neighborhood. A finite subcover proves the compact assertion. On $`S`$ the term $`U`$ already gives equality. But from any point of $`S`$ one can interpolate toward the point with $`U=V=1`$ through pairs $`(x,1/x)`$ with $`t_n<x<t`$ arbitrarily close to $`t`$. The interpolation is continuous in pointwise topology by the maximum formula for probabilistic refinements. At such points $`W_n=x`$ while $`W\ge t`$.

In particular any finite collection of spectral evaluations, even including **all** true minimizers as additional tests, is matched exactly by one rationally normalized graph whose capacity after normalization is strictly below $`t`$. The wrong answer survives every such finite collection of tests. The neighborhood assertion is stronger than agreement at the computable evaluations, since every point of $`S`$ has a noncomputable price on the same graph $`P`$.

## Preserving reoptimization with auxiliaries

Let $`C`$ be any positive continuous weight on $`X`$. If all minimizers of $`CW`$ avoid $`S`$, then for all sufficiently large $`n`$,

```math
\min_X CW_n=\min_X CW,\qquad
\operatorname{argmin}_X CW_n=\operatorname{argmin}_X CW.
\tag{2}
```

Indeed choose an open neighborhood of the minimizers with closure disjoint from $`S`$. On the closure use local exactness. Outside the neighborhood there is a positive gap for the limiting optimum, so uniform convergence excludes new minimizers there. The same proof is uniform over a compact family of such weights in the uniform norm. The union of the minimizing sets is compact by closedness of the joint minimizing relation, and one uses the uniform gap on the remaining compact product. In particular (2) realizes whole families of optimized values by one graph after rational normalization when $`C(f)=f(Z)`$ for auxiliary graphs $`Z`$.

For example with $`C=U^k`$ and $`k\ge1`$, each product reduces at fixed $`U=x`$ to $`V=1/x`$ by monotonicity and the section. The functions $`x^{k+1}`$ and $`a_j x^k+b_j x^{k-1}`$ are strictly increasing. Their maximum, including the limiting line if needed, has unique minimizing coordinate $`x=1`$. Thus a single stage works simultaneously for **all** these integer powers by stabilization at that endpoint.

## A local sufficient condition for one graph

Suppose a finite graph $`B`$, positive integer $`m`$ and positive rational $`q`$ give $`R(f)=q f(B)^{1/m}`$. If at even one $`f_*\in S`$ the value agrees with $`W`$ and $`R\ge W`$ on a neighborhood of $`f_*`$, then

```math
q\Theta(B)^{1/m}=t.
```

In fact $`R`$ then has a local minimum. Interpolate in probabilistic refinements toward any lower point. The log value is a maximum of affine functions of the interpolation parameter, hence convex, so it drops immediately, a contradiction. Only one local lower comparison is needed.

One can weaken this to a neighborhood **within the minimal evaluations** if $`f_*`$ is minimal. If there were a lower point, interpolate as before and pass below the resulting points to minimal evaluations. They still give strictly lower values. They converge to $`f_*`$ as the interpolation parameter tends to zero because any cluster point lies below $`f_*`$ and must equal it. This proves the assertion. The local test explains why the exact matches of every $`W_n`$ on the whole minimizing set by themselves do not suffice.
