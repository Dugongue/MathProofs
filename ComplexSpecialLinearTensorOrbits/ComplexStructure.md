# Every stabilizer period on polystable complex tensor cubes

For a complex tensor $T$ in three ordered spaces of dimension $N$ let
$$
 \chi(A,B,C)=\det(A)\det(B)\det(C),\qquad
 P(T)=\chi(\operatorname{Stab}_{\mathrm{GL}_N^3}(T)).
$$
The order of this image is the stabilizer period of Bürgisser and Ikenmeyer, [*Fundamental invariants of orbit closures*](https://arxiv.org/pdf/1511.02927), §4.1. It measures the ambiguity of the determinant product on maps between two tensors in the same general linear orbit.

**Theorem.** For every positive integer $m$ there is a concise tensor with closed special-linear orbit and $P(T)=\mu_m$, the group of $m$th roots of unity. For $m\ge4$ one can take $N=2(m+1)^2$ and nonnegative integer entries at most $(m+1)^3$. For every $m$ one can take $N=2(7m+1)^2$ with nonnegative integer entries.

We prove a classification for a family obtained by taking the tensor product of three diagonal matrix pencils and cyclically rotating the modes. Both ordinary and special-linear equivalence in this family are determined by three configurations on the projective line and explicit scalar data. The main issue is excluding arbitrary mixing of the pencil factors by transformations of the large spaces.

## The family

Take three lists $a_i,b_j,c_k$ of nonzero vectors in $\mathbb C^2$, each of length $n\ge3$ with distinct projective points within each list. Write
$$
 A=\bigoplus_{j,k} A_{jk},\qquad B=\bigoplus_{k,i} B_{ki},\qquad C=\bigoplus_{i,j} C_{ij},
$$
where each summand is a marked copy of $\mathbb C^2$. An upper index in parentheses specifies the summand. Set
$$
 T(a,b,c)=\sum_{i,j,k} a_i^{(jk)}\otimes b_j^{(ki)}\otimes c_k^{(ij)} .
$$
Thus $N=2n^2$. The tensor is concise. For example in the first flattening the other two block labels determine $i,j,k$, and the $a_i$ span every $A_{jk}$.

All these tensors have closed $\mathrm{SL}(A)\times\mathrm{SL}(B)\times\mathrm{SL}(C)$ orbit. To see this, first put each list in a position where its unit vectors $v_i$ satisfy $\sum_i v_iv_i^*=(n/2)I$. For a list of unit representatives minimize $\sum_i\log\|g v_i\|^2$ over $g\in\mathrm{SL}_2(\mathbb C)$. If the singular values are $r,r^{-1}$ with $r\ge1$, at most one vector has projection of magnitude below a fixed $\varepsilon>0$ onto the expanding right singular line. This follows by compactness and pairwise distinctness. Thus the objective is at least $2(n-2)\log r+2(n-1)\log\varepsilon$ for $\varepsilon\le1$. It attains a minimum. Differentiation by left multiplication with exponentials of traceless Hermitian matrices gives the required identity after unit normalization.

These changes stay in the general linear orbit. Apply each common two-dimensional transformation on every corresponding block. A separate rescaling of $a_i$ can be implemented by scaling all $B_{ki}$ for that $i$, and similarly around the cycle. In the balanced representative the first reduced matrix, obtained by contracting the last two modes against the conjugate tensor, is block diagonal with blocks $\sum_i a_i a_i^*=(n/2)I$. Both other reductions have the same property. The Kempf–Ness criterion gives closedness. General linear changes preserve this property by normality of the special-linear group.

## Recovering the blocks intrinsically

The connected stabilizer is the torus of block scalars
$$
 \alpha_{jk}=s_j/t_k,\qquad \beta_{ki}=t_k/u_i,\qquad
 \gamma_{ij}=u_i/s_j
$$
for nonzero complex parameters. Indeed the block scalar equations are $\alpha_{jk}\beta_{ki}\gamma_{ij}=1$ for every triple. Fixing one $i$ gives the displayed factorization for $\alpha$, and substitution gives the other two, with common rescaling of all parameters irrelevant.

It remains to rule out other infinitesimal symmetries. Write $(D,E,F)$ for a stabilizer Lie algebra element. In the block
$$
 A_{j'k'}\otimes B_{ki}\otimes C_{ij}
$$
the contribution from the first mode is $D_{j'k',jk}a_i\otimes b_j\otimes c_k$. If both indices change there is no contribution from either other mode. If only $j$ changes, the only possible other term comes from the third mode and has middle vector $b_{j'}$, independent of $b_j$. If only $k$ changes, the other term has last vector $c_{k'}$, independent of $c_k$. Therefore every off-diagonal block of $D$ kills every $a_i$ and vanishes. The cyclic arguments give the same conclusion for $E,F$.

On each surviving triple the infinitesimal stabilizer equation forces $D_{jk,jk}a_i$ to be proportional to $a_i$, by projecting the first factor modulo that line. At least three distinct invariant lines in dimension two force a scalar. The same holds on the other modes. The resulting equations are exactly the Lie algebra of the displayed torus. Equality of dimensions and connectedness give the assertion.

In each mode the torus characters on different blocks are distinct. Any isomorphism between two tensors of this family conjugates the connected stabilizers, so it permutes the weight spaces in each mode. The nonzero triples determine the shared indices. For example two blocks $A_{jk},B_{k'i}$ occur together in a nonzero triple exactly when $k=k'$. Their incidence graph has one complete bipartite component per $k$. Using all three pairs, the block permutations are necessarily
$$
 (j,k)\mapsto(\sigma_b j,\sigma_c k),\qquad
 (k,i)\mapsto(\sigma_c k,\sigma_a i),\qquad
 (i,j)\mapsto(\sigma_a i,\sigma_b j).
$$
A first-mode block map must send every $[a_i]$ to $[a'_{\sigma_a i}]$. Three distinct points determine the projective map uniquely, so all those maps are proportional to one common map $g_a$. The same argument applies to the two other lists.

## Full equivalence and the determinant product

Ordinary equivalence is now exactly projective equivalence of each of the three unordered configurations, separately and in the given mode order. For sufficiency write
$$
 g_a a_i=d_i a'_{\sigma_a i}.
$$
Apply $g_a$ on every first-mode block, permute the $i$ labels in the other two modes and scale the map from each $B_{ki}$ by $d_i^{-1}$. This replaces just the first list. The two cyclic operations complete the equivalence.

The determinant product for this first replacement is
$$
 D_a(g_a)=(\det g_a)^{n^2}\left(\prod_i d_i\right)^{-2n}.
$$
Indeed every block permutation has determinant one since block sizes are even, and each inverse scalar acts on $n$ blocks of dimension two. Rescaling the lift $g_a$ does not change the formula. Define $D_b,D_c$ cyclically.

For automorphisms the component group is the product of the three projective symmetry groups. The homomorphism to the three point permutations is surjective by the replacements, and its kernel is precisely the connected torus by uniqueness of the projective maps. The determinant product is one on that torus, as follows by multiplying the displayed parameter formulas. Hence $P(T)$ is generated by the values of the three $D$ formulas on their respective symmetry groups.

Given one projective matching in each mode, the tensors are special-linearly equivalent exactly when
$$
 D_a(g_a)D_b(g_b)D_c(g_c)\in P(T).
$$
In fact all determinant products on transporters form the coset of this value by $P(T)$. Once the product is one, multiply the three maps by scalars whose $N$th powers are the inverse determinants. The product of the scalars is an $N$th root of unity, so one choice can be adjusted to make their product one as well. The adjusted maps preserve the same transport and have determinant one separately.

## Prescribing the period

Use identical configurations in all three lists, with representatives $(1,z)^t$. For $m\ge4$ take
$$
 Z=\{0\}\cup\mu_m .
$$
A Möbius symmetry must preserve the unit circle. Its image contains at least $m-1\ge3$ points on that circle and is a generalized circle. It therefore fixes the unique remaining point of the configuration, zero. It preserves the disk and hence is a rotation. The group is exactly $z\mapsto\zeta z$ for $\zeta\in\mu_m$. With lift $\operatorname{diag}(1,\zeta)$ all $d_i$ equal one, giving $D_a=\zeta^{n^2}=\zeta$ since $n=m+1$. This proves the first size bound.

For all $m\ge1$ use instead
$$
 Z=\{0\}\cup\bigcup_{r=1}^7 t_r\mu_m
$$
with algebraically independent parameters over the cyclotomic field. A symmetry is determined by three points and their three images. At least one $t_r$ occurs among none of those six points. The transformation is therefore defined over the field generated by the other parameters and the roots of unity. Its value at $t_r$ cannot belong to that field, by invertibility. Hence it equals $\zeta t_r$ for some $\zeta\in\mu_m$. Transcendence forces the rational-function identity $g(z)=\zeta z$. These rotations all occur.

One may specialize to distinct positive integer parameters. For every unwanted permutation the matching of three points defines a candidate map rationally in the parameters, and at least one remaining match fails by a nonzero polynomial after clearing denominators. Avoiding this finite set of zero loci and all collisions is possible by Zariski density of positive integer tuples. Rotations persist. Now $n=7m+1$ again gives $D_a=\zeta$, proving the second bound, including trivial period.

## Integer representatives

Identify $A$ with $\mathbb C^2\otimes\mathbb C^n\otimes\mathbb C^n$ using its two block labels, and similarly for the other modes. In all six label factors send the basis vector indexed by $z\in Z$ to $(1,z,\ldots,z^{n-1})^t$. These Vandermonde maps are invertible. They preserve the period by conjugation of stabilizers and preserve closedness of the special-linear orbit. Each entry now factors as three power sums $\sum_{z\in Z}z^e$, one for each independent summation index. The exponent is the sum of the two corresponding label exponents and the exponent zero or one from the vector $(1,z)^t$. A zeroth power sum is $n$. In positive degree each orbit $t_r\mu_m$ contributes zero if $m$ does not divide $e$ and otherwise contributes $m t_r^e$. This proves integrality and nonnegativity. In the first construction each power sum is at most $m+1$, as claimed.

Finally [Bürgisser–Ikenmeyer, Theorem 5.3](https://arxiv.org/pdf/1511.02927) implies that the positive degrees of homogeneous special-linear invariants nonzero on this tensor have greatest common divisor $Nm$. This is a statement about degrees detected at one closed orbit. It gives no assertion that the smallest such degree equals the gcd.
