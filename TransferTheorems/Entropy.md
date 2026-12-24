# One stationary realization minimizing a continuum of entropy rates

Let $`X`$ be an iid field with a fixed law on a finite alphabet $`A`$ over $`\mathbb Z^d`$, $`d\ge1`$. A finite menu of deterministic sensors reads translates of a common radius $`r`$ cube in the maximum norm and returns a symbol in a fixed finite alphabet. A schedule specifies a sensor at each site. Let the nonempty schedule space be closed and shift invariant, with the number of distinct restrictions to a cube of side $`n`$ equal to $`2^{o(n^d)}`$.

A match is a stationary law on hidden fields with the same entire output law as $`X`$ for **each** schedule separately. Optionally require also the iid marginal on every set of at most $`k`$ hidden sites for any fixed $`k`$. These are separate marginal requirements. Write $`Q_n=[0,n)^d\cap\mathbb Z^d`$, $`V_n=n^d`$ and $`Y^\sigma`$ for the output under schedule $`\sigma`$ on $`X`$.

**Theorem 10.** There is one match $`\mu`$ such that for every real $`0\le\alpha\le1`$,
```math
 \lim_{n\to\infty}\frac{H_\alpha(\mu_{Q_n})}{V_n}
 =a(\alpha):=\lim_{n\to\infty}\frac{\max_\sigma H_\alpha(Y^\sigma_{Q_n})}{V_n}.
```
Both limits exist. Every match has lower limit at least $`a(\alpha)`$ at every order. At order zero this minimizes the topological entropy of the support, and at order one it minimizes Shannon entropy rate. The result includes any finite list of fixed translation-equivariant local factors by taking constant schedules. The maximizing schedule need not be fixed across orders or sizes.

All logarithms are base two. With sums over positive masses, put $`Z_\alpha(p)=\sum p_i^\alpha`$ and $`H_\alpha=(1-\alpha)^{-1}\log Z_\alpha`$ below order one. Use Shannon entropy at one. We use additivity for independent laws and monotonicity under deterministic maps. Splitting each atom into at most $`D`$ parts increases entropy by at most $`\log D`$, by concavity or the Shannon chain rule. No general Rényi subadditivity is required.

### Tests that compose across tiles

A schedule test on a cube records all outputs whose neighborhoods lie in it, together with the raw hidden symbols within the first and last $`2r`$ layers in each coordinate. Also include, as separate tests, each raw marginal of size at most $`k`$ when requested. Include a constant test. The number $`L_n`$ of tests has $`\log L_n=o(V_n)`$. Write $`a_n(\alpha)`$ for the largest iid test entropy divided by $`V_n`$.

Every test on a larger cube tiled by smaller equal cubes and a remainder factors through one test per tile and the full remainder. For a schedule test use its translated restriction on each tile. Any sensor crossing a face reads only boundary layers in every tile it meets, and the exterior strip of the large cube is supplied too. For a raw test distribute the sites among the tiles. By independence, for fixed $`n`$ and large side $`m`$ this gives
```math
 V_m a_m(\alpha)\le \lfloor m/n\rfloor^d V_n a_n(\alpha)
 +(V_m-\lfloor m/n\rfloor^d V_n)\log |A|.
```
Hence $`a_n`$ tends pointwise to its infimum. The discrepancy from the maximum in the theorem after normalization tends to zero, since the missing outputs and appended strip use $`O(n^{d-1})`$ letters and the extra raw tests at most $`k`$. Data processing from the enlarged hidden cube $`Q_{n+2r}`$ gives the stated lower limit for any match.

If $`a(1)=0`$ then $`a(0)=0`$. Otherwise, positive limiting support entropy implies a positive density along some sequence of sites with nonconstant sensors under the iid law, since support size is bounded by the output alphabet size to the number of such sites. Packing disjoint neighborhoods greedily retains a fixed positive fraction. Their independent outputs each have entropy bounded below by a positive constant from the finite menu, a contradiction.

### Compression with persistent labels

Choose increasing sides $`n_j`$ tending to infinity, each a multiple of the preceding one, and abbreviate $`v_j=V_{n_j}`$. If $`a(1)>0`$, start large enough that
```math
 \log(v_j^2+2)/v_j<a(1)/2
```
throughout. At stage $`j`$ form the independent product of the preceding tile law on its aligned subtiles, starting with iid at stage one. Its test marginals are exactly the iid test marginals by the factorization above. Replace it by an extreme point $`\mu_j`$ among laws on the same support set (allowing zero weights) preserving every test marginal separately.

When $`a(1)>0`$, impose additional marginal constraints in the same replacement. After stage $`i`$ give each positive word $`w`$ the label
```math
 t_i(w)=\min(\lfloor-\log\mu_i(w)\rfloor,v_i^2).
```
At every later stage $`j`$, for each $`i<j`$ preserve the joint label vector of **all** aligned $`i`$-tiles, separately for each $`i`$. Its prescribed law is the product of the stage $`i`$ label law. This is feasible by induction and the initial product at stage $`j`$. The support restriction ensures all labels used are defined. When $`a(1)=0`$ omit labels entirely.

In the marginal constraint matrix rows are test-value pairs or label-vector values, and columns are words. Positive columns at an extreme point are linearly independent, since a dependence permits small perturbations in both directions preserving all marginal sums and total mass. A nonsingular square submatrix on those columns has a nonzero determinant term. Thus each positive word is assigned a distinct row containing it. Its mass is bounded by that row's prescribed mass. For each $`0\le\alpha<1`$ this proves
```math
 Z_\alpha(\mu_j)
 \le L_{n_j} 2^{(1-\alpha)v_j a_{n_j}(\alpha)}
       +(j-1)2^{(1-\alpha)v_j a(1)/2},
```
with the last term omitted in the zero case. Indeed each earlier label vector has at most $`(v_i^2+1)^{v_j/v_i}`$ possibilities. Since $`a(\alpha)\ge a(1)`$, this gives
```math
 \limsup_j H_\alpha(\mu_j)/v_j\le a(\alpha).
```
The same extreme points work for every order.

### A stationary limit

Tile the lattice independently with stage $`j`$ words and choose a uniform phase modulo $`n_j`$ in each coordinate. Keep the induced phases at all earlier sizes. Take a subsequential weak limit jointly with these phases, using diagonal compactness of the finite-coordinate distributions. Its field marginal $`\mu`$ is stationary. Each finite set of sensor neighborhoods, or requested raw sites, fits in one large tile with probability tending to one under the random phase. The conditional test law there is exact, so $`\mu`$ is a match.

For fixed $`i`$, conditional on the phase at size $`i`$, aligned $`i`$-words are supported on the stage $`i`$ support. Their labels, when used, are iid with the stage $`i`$ label law. Indeed both statements hold for every later tiling conditional even on its full phase, by the support restriction and the joint marginal constraints inside each independent large tile. They pass to the limit on every finite collection. Independence of the words themselves is unnecessary.

Cover $`Q_m`$ by at most $`b=(\lceil m/n_i\rceil+1)^d`$ aligned tiles, padding to exactly $`b`$ if needed. At order zero this gives at most $`v_i|\operatorname{supp}\mu_i|^b`$ words, including phase choices. Sending $`m`$ and then $`i`$ to infinity proves the upper bound at zero. This suffices at all orders if $`a(1)=0`$.

Otherwise fix $`0<\alpha<1`$. In stage $`i`$ let $`p_t`$ be the mass of label $`t`$ and $`K_t`$ its number of words. Adjoin phase and labels before projecting to the cube. Conditional on a label vector there are at most the product of the corresponding $`K_t`$ word choices. Concavity and label independence give
```math
 Z_\alpha(\mu_{Q_m})\le v_i^{1-\alpha}
 \left(\sum_t p_t^\alpha K_t^{1-\alpha}\right)^b .
```
In each ordinary bin the ratio between masses is at most two. Its term is at most $`2^\alpha`$ times the sum of the individual $`\alpha`$-powers there. In the capped bin each mass is at most $`2^{-v_i^2}`$, giving a term at most $`|A|^{v_i}2^{-\alpha v_i^2}`$. Taking logarithms, then sending $`m`$ and $`i`$ successively to infinity, gives the claimed upper bound. Finally $`a(\alpha)=\inf_n a_n(\alpha)`$ tends to $`a(1)`$ from the left by monotonicity and continuity of each finite maximum. The Shannon upper bound follows by comparison to every smaller order. This completes the proof.

A feature of the construction is that later replacements preserve only the joint vectors of coarse probability labels at each earlier scale. Preserving the full joint words would retain the preceding entropy, while separate single-tile support bounds alone would control only order zero.
