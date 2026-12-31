# Recovering a hidden fixed space of slices

## 1. A one-mode criterion

Write a dense three-tensor as an injective pencil $M:S\to\operatorname{Hom}_k(Y,Z)$ over $k=\mathbb F_q$ of characteristic $p$. All three positive dimensions are arbitrary. For a second pencil $M'$ with matching dimensions, the comparison equation for invertible maps $a,b,c$ is
$$
                          M'(a s)=c M(s)b^{-1}.
$$
There may be any list of simultaneous prescriptions on products of powers of the determinants of $a,b,c$, with signed binary exponents. Dualizing spaces inverts the corresponding determinant characters. In particular the results concern both ordinary and special-linear comparison.

Let $N$ be the explicit input length. On one object let $H$ be its ordinary rational stabilizer, $Q=O_p(H)$ its largest normal $p$-subgroup, and
$$
                W=S^Q,\qquad
                S_2(Q)=\{s\in S:(g-1)s\in W\text{ for all }g\in Q\}.
$$
Only the action on the slice parameters enters these two subspaces. For a subspace $R\le S$ define the simultaneous endomorphism algebra of its slices by
$$
 A_R=\{(u,v)\in\operatorname{End}_k(Y)\times\operatorname{End}_k(Z)
                            \mid vM(s)=M(s)u\text{ for }s\in R\}.
$$
Write $b(R)$ for the largest $k$-dimension of a simple $A_R$-module. Equivalently it is the maximum of $j[E : k]$ over the factors $\mathrm{Mat}_j(E)$ of the semisimple quotient. This is a bound on simple dimensions, with no bound on multiplicities or the dimension of the radical.

**Theorem 1.** Fix a positive integer $C$ and integer format bounds $d,b\ge1$ given in the input or computable in polynomial time, with
$$
                          q^{d^2+b^2}\le(2+N)^C .
$$
Suppose on each side that $\dim W\le d$ and $b(W)\le b$. Each of the following additional promises suffices.

1. $q^{d\dim S_2(Q)}\le(2+N)^C$.
2. The dimension of $W$ is specified correctly.
3. $Q$ is a Sylow $p$-subgroup of $H$.
4. $q^{d^2 r(Q)}\le(2+N)^C$, where $r(Q)$ is the minimum number of generators of $Q$.
5. Every nonzero proper subspace $R<W$ satisfies $b(R)>b$.

Then the exact comparison count including zero is in promise $\mathsf{FUP}$, and both decisions belong to promise $\mathsf{UP}\cap\mathsf{coUP}$. One can recover stabilizer generators and orders, and one comparison on success. No generators, fixed spaces or flags are supplied. Only option 2 needs the exact dimension. Options 1, 3, 4 and 5 may be used in any combination without specifying which holds on either side.

**Corollary 2.** Suppose $d$ and $[k : \mathbb F_p]$ are bounded and $q^{b^2}$ is polynomial in $2+N$. The same conclusions follow from $\dim W\le d$, $b(W)\le b$ and the following condition on the actual $Q$-modules. Regard $M(W)$ as the lower-left matrix block in $B=\operatorname{End}_{kQ}(Y\oplus Z)$. Require
$$
                    M(W)\cap\operatorname{rad} B=0 .                \tag{1}
$$
In particular it suffices that **every nonzero slice in $W$ be invertible**. No condition is placed on any later layer of $S$ and no condition on the augmentation widths of $Y$ or $Z$ is used.

The proof will bound the second layer by using translations of eigenvalues in characteristic $p$. The computation itself needs no eigenvalue choices. The endomorphism algebra $B$ in (1) is different from $A_W$. The units of the latter fix the slices in $W$ individually, while the former consists of endomorphisms commuting with the entire core action on the two matrix modes.

## 2. Ordered slices and the remaining pencil

We describe deterministic operations inside the bounds of Theorem 1. First, if the subspaces $R,R'$ are given with dimensions at most $d$ and $b(R),b(R')\le b$, we can find the whole comparison coset requiring $aR=R'$, or report emptiness. This includes extra determinant conditions. We can also compute the ordinary stabilizer $L=H_{\{R\}}$ and its kernel $L_0=H_{(R)}$ on $R$.

Choose bases of $R,R'$ and try all invertible maps between them, at most $q^{d^2}$ choices. For a fixed choice compare the two **ordered** tuples of slice matrices. This is constructive module isomorphism by [Brooksbank and Luks, Theorem 3.5](https://ix.cs.uoregon.edu/~luks/ModIso.pdf#page=8). On $Y\oplus Z$ use the two projections and the operators sending $Y$ to $Z$ by the ordered slices and killing $Z$, as generators of an action of a free algebra. An intertwining isomorphism is exactly an invertible pair $b_0,c_0$ carrying the ordered arrows. Pull the target back by such a pair. The remaining group fixing the arrows exactly is $A_R^\times$.

Find flags on $Y,Z$ invariant under $A_R^\times$ with grade dimensions at most $b$. Use radical powers and split each grade into simple summands for $A_R/\operatorname{rad} A_R$. On a matrix factor the diagonal idempotents and connecting matrix units give the decomposition by transporting a field basis of the first corner. These flags need be invariant only under the units acting on the given modules. The decomposition itself need not be canonical. All operations, including testing $b(R)$, use the radical procedure of [Matrix factors, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Matrix.md) on the faithful module $Y\oplus Z$, and the field and matrix procedure of [Projective generators, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Slices.md). These procedures are deterministic here because $q$ is polynomially bounded.

Inside the two flag parabolics impose the ordered slice equations first. One may do this by the triangular block operation in [Full stabilizers by normalizers, Section 4](../TensorStabilizersByFlagsAndWeights/Fullness.md) on the ordered vectors in $Y^*\otimes Z$. No desired pair is lost since every ordered solution after pullback belongs to $A_R^\times$. Now require the subspace $M(S)\le Y^*\otimes Z$ to be carried to its pulled-back target. Use the subspace operation of [Leaving one mode free, Lemma 1](../UnambiguousTensorComparisonBySliceAlgebras/FreeMode.md), with the dual flag on $Y^*$. The operation works with the current subgroup in place of the initial parabolic. In brief, match the leading subspaces in the ordered grade blocks. Present the remaining subspace as a graph over them and impose its blocks in increasing distance from the diagonal. On each block the displacement is a cocycle with linear image of order at most $q^{4b^2}$ since it uses at most four original grades. On the kernel of the linear part it is additive, so its image and kernel use prime-field linear equations and group chains. Enumerating the small image with lifts then gives the full updated coset.

The map $a$ on $S$ is forced by the induced map on $M(S)$ by injectivity, including the basis corrections from $b_0,c_0$. Evaluate the determinant characters on representatives and generators and impose each remaining equation by its image of order at most $q-1$. Each fixed choice on $R$ gives a coset with generators, or emptiness. Different choices are disjoint, so counts add. For a nonempty union choose one representative. Relative representatives from the other choices, together with their homogeneous subgroups and that of the first, generate the homogeneous group of the union since the union is itself a coset. For $L_0$ take identity on $R$.

All pointwise group computations are inside known flag groups on the endpoints, which are faithful since they determine the map on $S$. For $L$ keep the image on $R$ first in a chain and use the pointwise group for its kernel. The resulting operations are polynomial including orders, membership, image traversal and generator compression.

## 3. Recovering the local core

Here we explain how to compute $K=O_p(L)$ despite the fact that the chosen composition flags need not be preserved by $L$.

First compute $B_0=O_p(L_0)$ from its grade images. It is the intersection of the inverse images of their $p$-cores. This intersection is normal and a $p$-group since the common kernel is unitriangular. The reverse containment follows by normality in each projected image. The individual images have polynomial order, so testing the orders of normal closures in their multiplication tables suffices. In particular $B_0$ is normal in $L$.

One simple method when $q,d,b$ are bounded is to take sums of the $L$-translates of the successive subspaces in each ascending composition flag for $L_0$. There are at most $[L:L_0]\le q^{d^2}$ distinct translates of each subspace. The new flags are $L$-stable and successive dimensions grow by at most $b[L:L_0]$ before repetitions are removed. Use the same grade-image computation on them.

For the full numerical range, work modulo $B_0$ and denote images by bars. Then $O_p(\bar L_0)=1$. The group $O_p(\bar L)$ must centralize $\bar L_0$ since the commutator belongs to their intersection. Compute its possible elements one coset of $L_0$ at a time. Let $u$ be a lift of an element of $L/L_0$ of $p$-power order. To find a member of $uL_0$ centralizing $L_0$ modulo $B_0$, require for $a\in L_0$ and every generator $z$ of $L_0$ that
$$
                      a z a^{-1}\equiv u^{-1}zu\pmod{B_0}.
$$
At each grade project modulo the $p$-core of the corresponding image of $L_0$. This list of tests is exact by the intersection description of $B_0$. Each is a conjugation transporter in a polynomial-size group. Impose the tests successively by projecting the current coset for $a$, retaining all lifts of the required image coset by the corresponding kernel. Choose one resulting element $x=ua$ if possible.

In $\bar L$ any two centralizing lifts over this coset differ by an element of $Z(\bar L_0)$, a $p'$-group since $O_p(\bar L_0)=1$. This center commutes with every centralizing lift. Therefore there is just one $p$-element among those lifts. It is obtained by taking the $p$-part of $x$ and reducing modulo $B_0$. For example, power by an exponent which is one modulo the full $p$-part of $|L|$ and zero modulo its coprime part. The coset is preserved since its image has $p$-power order.

To test if the resulting lift $y$ belongs to $O_p(L)$ form the group generated by $B_0$ and the conjugates of $y$ by a transversal of $L_0$ in $L$. This is its full normal closure together with $B_0$, because $\bar y$ centralizes $\bar L_0$. Test for $p$-power order by the group chains. Collect all successes and $B_0$. They generate $O_p(L)$, since all its elements modulo $B_0$ must occur by centralization and uniqueness. No general matrix-group recognition procedure is required.

## 4. The unique certificate

Guess just $R\le S$ in its unique echelon form with the stated dimension and algebra bounds. Compute $L$ and $K$ by Sections 2 and 3. Require
$$
                                R=S^K .
$$
Then $L=N_H(K)$ by the characteristic property of $K$ in $L$ and invariance of the fixed space under the normalizer. In particular $Q\cap L\le K$ by normality, so $N_{QK}(K)=K$. A proper subgroup of a finite $p$-group has larger normalizer, by counting its fixed cosets. Hence
$$
                                Q\le K,\qquad R\subseteq W .
$$
The true $W$ passes these tests with $L=H$ and $K=Q$. In option 2 require the specified dimension, forcing equality. In option 3 every $p$-subgroup lies in $Q$, again giving equality. In option 5 use $S^K\ne0$ by counting vector orbits. A proper $R<W$ is excluded by the algebra bound on the guess.

For example if $\dim W\le2$ and all nonzero fixed slices are invertible, there is no need for the absolute field-degree restriction of Corollary 2. A line of invertible slices has endomorphism algebra $\operatorname{End}_k(Y)$, so option 5 applies when $\dim Y>b$. Otherwise $\dim S\le b^2$ by injectivity. In that case $q^{d\dim S_2(Q)}$ is polynomial for fixed $d=2$ and option 1 applies after a constant adjustment.

For the union of options 1, 3, 4 and 5 we construct a polynomial list of subspaces. The list contains $W$ whenever option 1 or 4 holds. Under either option 3 or option 5 we already know the guess is correct. For each listed $E$ which satisfies $\dim E\le d$ and $b(E)\le b$, compute $H_{\{E\}}$ by Section 2 and require
$$
                              H_{\{E\}}\le L .
$$
Test the generators on $R$. This forces $L=H$ whenever $W$ occurs on the list, and the true guess passes every test.

**Listing procedure.** Start with $D=K$. At any node list $S^D$ and stop extending if its dimension is at least $d$. Otherwise form
$$
                     S_2(D)=\{v\in S:(g-1)v\in S^D,\ g\in D\}.
$$
Generators suffice in this formula. For every $v\in S_2(D)\setminus S^D$ continue with the stabilizer $D_v$. The map $g\mapsto(g-1)v$ is additive into $S^D$, so the subgroup is obtained as its kernel. Fixed dimension increases strictly along every path. Cut off a node before enumeration when $q^{d\dim S_2(D)}>(2+N)^{2C}$. The number of retained nodes is polynomial because the depth is at most $d$ and the branching at most $(2+N)^{2C/d}$.

Assuming option 1 with $2C$ in place of $C$, along a path with $Q\le D$, we have $S_2(D)\subseteq S_2(Q)$, so no cutoff applies. Also $S^D\subseteq W$, and $W$ is invariant under $H$. If $S^D<W$, the $p$-group $D$ has a nonzero fixed vector on $W/S^D$, by counting vector orbits. A representative $v\in W$ occurs among the trials and satisfies $Q\le D_v$. This proves coverage. No width in layers beyond the second was used.

Option 4 implies option 1 with $2C$ in place of $C$. Indeed a minimum generating set $g_i$ of $Q$ gives the injection
$$
                      S_2(Q)/W\longrightarrow W^{r(Q)},
                  \qquad [v]\longmapsto ((g_i-1)v)_i.
$$
Hence $d\dim S_2(Q)\le d^2(1+r(Q))$. This also explains why one can take the union of the four promises.

Once $W$ is recovered on each input, run Section 2 on those two subspaces. Every actual comparison carries one to the other because it identifies the ordinary stabilizers. This gives the full comparison count and, in the nonempty case, a comparison by deterministic choices. Both the zero and the positive outputs have unique completed computations under the stated promises. This proves Theorem 1. $\square$


## 5. A logarithmic bound by translations of eigenvalues

We prove Corollary 2. Put $d_0=\dim W$ and $n=\dim Y+\dim Z$. Our estimate is
$$
                 \dim S_2(Q)\le d_0+d_0^2\log_p n .                 \tag{2}
$$
This gives option 1 after increasing the polynomial exponent since $k$ has bounded absolute degree and $d$ is bounded. When a nonzero $w\in W$ gives an invertible $M(w)$, its inverse is also a $Q$-intertwiner. The two off-diagonal blocks multiply to a nonzero idempotent. Thus the block of $M(w)$ cannot be in the radical, which proves the last assertion of the corollary from (1).

Here is a slightly more general formulation of the argument. Suppose there are $l$ nonzero $kQ$-modules $P_j$ of dimensions at most $n$, and intertwiners
$$
                       B_j:P_j\to Y,\qquad D_j:Z\to P_j
$$
such that for every $0\ne w\in W$ at least one $D_jM(w)B_j$ is invertible. We prove (2) with $d_0^2$ replaced by $d_0 l$.

Under (1) one can take $l\le d_0$. In the semisimple quotient of $B$ choose matrix coordinates over its field factors so that the projections onto $Y$ and $Z$ are complementary diagonal idempotents. The matrix-entry maps on the block of $M(W)$ have zero joint kernel by (1). Keep at most $d_0$ of them with zero joint kernel by decreasing the common kernel dimension. For a chosen entry take the primitive idempotent for its column in the $Y$ corner and lift to an idempotent $e$ in that corner of $B$. This can be done by iterating $x\mapsto3x^2-2x^3$ from a lift, since the idempotent error squares up to a polynomial factor and the radical is nilpotent. Take $P_j=eY$, let $B_j$ be inclusion and let $D_j$ lift the reverse matrix unit in $eB\,\operatorname{pr}_Z$, with image in $eY$. The endomorphism $D_jM(w)B_j$ has the indicated entry for residue in the field quotient of $eBe$. Nonzero residue implies invertibility by nilpotence of the radical. These data serve only in the proof.

Start with all of $S_2(Q)$ and intersect successively with fixed spaces of elements $g_1,\ldots,g_t$ of $Q$, choosing each element to decrease the current intersection until it is $W$. Each step decreases dimension by at most $d_0$ since all differences land in $W$. Choose $v_i$ from the preceding intersection moved by $g_i$. Put $w_i=(g_i-1)v_i\ne0$. Thus $g_j$ fixes $v_i$ whenever $j<i$.

Assign to each $i$ an index $h$ for which $D_h M(w_i)B_h$ is invertible. Fix $h$ and retain just the $i$ assigned to it in **reverse** order. On $P_h$ write
$$
             T_i=D_h M(v_i)B_h\,(D_h M(w_i)B_h)^{-1}.
$$
Conjugation by $g_i$ sends $T_i$ to $T_i+I$ by equivariance, since the denominator is a $Q$-endomorphism. Every later group element in the reversed list commutes with $T_i$.

A list of length $a$ with these properties on a nonzero space has dimension at least $p^a$. Extend scalars to the algebraic closure. At the first operator the generalized eigenspaces come in $p$-cycles of equal dimensions under the associated conjugating map, as translation by one has order $p$. Pick any nonzero such space of dimension at most the old dimension divided by $p$. All subsequent group elements preserve it and commute with its spectral projection, since they commute with the first operator. Compress **each later operator** by inclusion and this projection. Its own translation identity survives on the smaller space, as do the remaining commutations. No simultaneous invariant space for the operators themselves is needed. Iteration proves the claim.

Consequently $t\le l\log_p n$, giving the estimate by summing the dimension decreases. This proves Corollary 2. $\square$

## 6. An example with many slice parameters

Fix a prime $p$ and $k=\mathbb F_p$. Let $E$ have degree $r\ge2$ over $k$, where $p\nmid r$. Choose $t$ elements $\alpha_1,\ldots,\alpha_t$ of degree exactly $r$ in distinct Frobenius orbits, with $p\nmid t$. On
$$
                       U=\bigoplus_{j=1}^t E^2
$$
let $A$ be multiplication by $\alpha_j$ on summand $j$. Use $n=p^a\ge5$ and $Y=Z=U^n$. Let $P$ be the cyclic forward shift of the $n$ summands, $D_u$ the diagonal with entries $u_i I$ for $u\in k^n$, and $A^{(n)}$ the diagonal with $n$ copies of $A$. Take the pencil
$$
                      M(u,v)=D_u+v C,\qquad C=A^{(n)}+P,\qquad v\in k .
$$
It is injective and contains the identity. We claim that the ordinary group is
$$
                   C_n\times k^\times\times\mathrm{GL}_{2}(E)^t .
$$

The nonzero slices of least rank are precisely the $n$ coordinate diagonal lines with zero removed. Indeed a slice with $v\ne0$ has kernel of $k$-dimension at most $\dim_k U$ by propagating along the cycle. Thus the two endpoint maps permute the individual summands by the same permutation, by the images and kernels of these diagonal lines. The off-diagonal blocks of $C$ then force a rotation. Remove this rotation and write $B_i,C_i$ for the input and output endpoint maps on the summands. For some $a_i,h\in k^\times$ and $s_i\in k$ the equations are
$$
         C_i=a_i B_i,\qquad C_{i+1}=h B_i,\qquad
         a_i B_i A B_i^{-1}=h A+s_i I .
$$
The first two equations make all $B_i$ proportional over $k$. Hence the third makes all $a_i$ equal and all $s_i$ equal, by linear independence of $I,A$. Periodicity gives $(h/a_i)^n=1$, so $h=a_i$ since $n$ is a power of $p$. Conjugacy of $A$ and $A+(s_i/h)I$ implies that translation by $s_i/h$ permutes the $rt$ distinct geometric eigenvalues. This forces $s_i=0$ since $p\nmid rt$. Thus all $B_i$ are the same map commuting with $A$, with the output multiplied by a common $k$-scalar. The commutant preserves the summands indexed by $j$ by the distinct irreducible polynomials, acting $E$-linearly there. Conversely these maps and the rotations work independently, proving the claim.

The $p$-core is precisely the rotation group since each general linear factor has trivial $p$-core, by its natural irreducible action and the fixed-vector argument. Hence $W$ is spanned by $I,C$. Every nonzero member is invertible since $P$ is unipotent and $\alpha_j+1\notin k$ for every $j$. Fixing these two slices gives the centralizer of $C$. The element $A^{(n)}$ belongs to $k[C]$, since a sufficiently large $p$-power acting trivially on $E$ sends $C$ to $A^{(n)}+I$. Thus the centralizer is
$$
                        \prod_{j=1}^t \mathrm{Mat}_2(E[z]/z^n)
$$
by the regular cyclic shift module, with $z=P-I$. This gives $b(W)=2r$.

Take $r$ of order $\sqrt{\log n}$ coprime to $p$ and $t$ of order $p^r/r$ coprime to $p$. Such choices exist for large $n$ since at most $r p^{r/2}$ elements of $E$ lie in proper subfields, and each full-degree orbit has size $r$. Now $q^{b(W)^2}$ is polynomial, the slice dimension is $n+1$, and the quotient by the core has nonnormal Sylow $p$-subgroups of unbounded order. On **both** matrix modes any $p$-subgroup of the stabilizer preserves a direct sum of $t$ nonzero spaces indexed by $j$. In particular its fixed space and its space of coinvariants both have dimension at least $t$ by the fixed-vector argument and duality. Already the first augmentation grade has superpolylogarithmic dimension, also after dualizing either mode. Thus one cannot place two modes under a polynomial bound on $q$ raised to the square of the augmentation width in this example. The proof uses the hidden fixed slice space whose dimension remains two. No identification with this example is required.
