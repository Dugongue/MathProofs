# Few witnesses for tensor isomorphism from low-rank changes of basis

This is an informal proof. The classification input is the large primitive linear group theorem of Jaikin-Zapirain and Pyber. No unambiguity hypothesis on tensor problems is used.

## 1. Scope

Let $X,Y$ be dense three-tensors of positive mode dimensions, of the same format over $k=\mathbb F_q$ of characteristic $p$, given in an explicit polynomial basis, of total input length $N$. Use named factors with independent basis changes. Fix one mode of dimension $d$. Take $G\leq \mathrm{GL}_d(q)$ to be the projection to this mode of the **ordinary** stabilizer of $X$.

**Theorem 1.** Each row below gives a promise $\mathsf{FewP}$ verifier for both ordinary and special-linear comparison. Polynomial bounds and constants are fixed for the family. Neither generators nor invariant subspaces are supplied.

| Source condition on $G$ | Sufficient size bound |
|---|---|
| It has a completely reducible invariant subquotient of dimension $d-O(\sqrt d)$ | $q^{d^{3/2}}\le N^{O(1)}$ |
| There is a completely reducible invariant subquotient of dimension $d-O(d^{1/3})$ with bounded normalized field degrees on primitive blocks as defined below | $q^{d^{4/3}}\le N^{O(1)}$ |
| The action remains irreducible and primitive over the algebraic closure, and preserves no nontrivial tensor product decomposition over $k$ | $q^d\le N^{O(1)}$ |

The first row includes every completely reducible action, even imprimitive ones. An invariant subquotient is $W/U$ for invariant subspaces $U\subseteq W$. Primitive here means that the group preserves no nontrivial direct sum decomposition by permuting the summands. The tensor product exclusion in the last row rules out containment in a conjugate of a tensor product of two linear groups with both dimensions greater than one. The same rows work with the projected special-linear stabilizer as the source condition for special-linear comparison. Arbitrary prescribed nonzero determinants in all three modes are allowed.

For the second row choose a decomposition of the subquotient into irreducible modules. Split each into a finest system of imprimitivity, allowing a single block. On each resulting block $V_i$, consider the group induced by its setwise stabilizer. Require a fixed bound $e$ on the degree over $k$ of every field of endomorphisms containing $k I$ that this induced group normalizes by conjugation. Existence of one such set of decompositions suffices. In particular $e=1$ works when all block actions remain irreducible and primitive over the algebraic closure. Indeed a proper normalized extension field would split the extended space into more than one simultaneous eigenspace, permuted by the group. Every field embedding occurs since the block is a vector space over the extension.

The proof gives a verifier on all inputs meeting each size bound. It never accepts an erroneous comparison. Its polynomial bound on the number of accepting strings uses the source condition. No recognition of that condition or two-sided unambiguity is claimed.

Write
$$
 D_r(H)=\langle g\in H \mid \operatorname{rank}(g-I)\le r\rangle .
$$
This subgroup is normal in $H$ since rank distance from the identity is invariant under conjugation. The proof separates the cost of listing its generators from the number of remaining cosets.

## 2. A group bound

**Theorem 2.** Let $H\leq\mathrm{GL}_d(q)$ and $1\le r\le d$. If $H$ acts completely reducibly then
$$
 \log_q[H:D_r(H)]=O\bigl(d\log(d+1)+d^2/r\bigr).
 \tag{1}
$$
More generally if a completely reducible invariant subquotient has dimension $d-a$ with $0\le a<r$, the bound is
$$
 O\bigl(da+d\log(d+1)+d^2/(r-a)\bigr).
 \tag{2}
$$
If this subquotient admits primitive blocks with normalized field degrees at most $e$ as in Section 1, there is also the bound
$$
 O\bigl(da+d\log(d+1)+ e d^2/(r-a)^2\bigr).
 \tag{3}
$$
Under the last row of Theorem 1 there is an absolute constant $r_0$ with
$$
 \log_q[H:D_{r_0}(H)]=O(d).
 \tag{4}
$$
All constants in Theorem 2 are absolute. We use $D_r(H)=H$ for $r\ge d$.

### A small conjugacy class in each natural classical group

For a matrix $x$ on an $h$-space write
$$
 s(x)=\min_{\lambda\in\overline{k}}\operatorname{rank}(x-\lambda I).
$$
This depends only on its projective image. In a finite simple classical group of sufficiently large natural dimension, **every element of minimum nonidentity conjugacy class size has bounded $s(x)$** on its natural module. This formulation allows arbitrary abstract identifications of different copies of a simple group.

Here are details. Write $Q$ for the size of the field of definition of the natural matrices, using the square field size for the unitary groups. Use the natural perfect group $L$ of type $\mathrm{SL},\mathrm{Sp},\mathrm{SU}$ or $\Omega$ and its simple image. We use the classical group facts in [Taylor, The Geometry of the Classical Groups](https://www.maths.usyd.edu.au/u/don/papers/gcg.pdf), including Witt extension, the form group indices and simplicity modulo scalars. We only need large dimensions, with orthogonal odd dimension used only in odd characteristic. The odd-dimensional orthogonal module in characteristic two has an invariant polar radical, so it cannot occur as an absolutely irreducible natural factor.

In each group a noncentral element of rank distance at most two from the identity exists. Use an elementary transvection in the linear case. In the form cases use an elementary transvection on a totally isotropic two-space and its inverse transpose or inverse conjugate transpose on the paired two-space, acting identically elsewhere. In the orthogonal case this lies in $\Omega$ by taking three hyperbolic pairs and expressing the elementary matrix on one side as a commutator in $\mathrm{GL}_3$. Thus the minimum nonidentity class size is at most $Q^{4h}$, by factoring rank at most two matrices into two rectangular matrices.

Conversely set $t=\min(\lfloor s(x)/2\rfloor,\lfloor h/16\rfloor)$ for a lift $x\in L$. One can choose vectors $v_1,\ldots,v_t$ such that all $2t$ vectors $v_i,xv_i$ are independent. Indeed, modulo the span of previously chosen pairs, if the images of $v,xv$ were dependent for every $v$, the two maps to this quotient would be proportional. To see this, add vectors from the kernel of the quotient map to lifts of two independent images. The other map must vanish on that kernel. The induced endomorphism preserves every line and is scalar. This contradicts the definition of $s(x)$.

The orbit of the ordered $2t$ vectors under the full linear or isometry group has at least $Q^{2t(h-4t)}$ elements. For forms, fix $2t$ hyperbolic pairs, use the first half of the pairs as the respective first projections of the vectors, and choose their components in the orthogonal complement of these pairs arbitrarily. The components in the paired half can realize the required Gram data and quadratic values. Indeed off-diagonal entries are assigned one pair at a time by one free coefficient per unordered pair. For diagonal entries use a free coefficient for a quadratic value or the surjective field trace for a Hermitian value. Alternating forms have no diagonal constraints. Witt extension now applies. For the linear group use independent vectors with fixed projections to a $2t$-space.

At most $Q^{ht}$ tuples correspond to any given conjugate of $x$, since the first vector of each pair then determines the second. Restriction to $L$ costs an index at most $Q^{O(1)}$ and projectivization costs a further factor at most $Q$. The projective class has size at least
$$
 Q^{ht-8t^2-O(1)}\ge Q^{ht/2-O(1)}.
$$
Comparison with $Q^{4h}$ proves the assertion, including the case $t=\lfloor h/16\rfloor$ since then $h$ itself is bounded. Call an absolute support bound $c_0$.

### One primitive block

Let $B$ be an irreducible primitive subgroup on $V=k^b$ containing all scalar matrices. It is irreducible and primitive over the prime field as well. Any invariant subspace is closed under $k$-scalars. If a scalar $\lambda$ moves a block in a prime-field decomposition to a different block, then $(1+\lambda)v=v+\lambda v$ for a nonzero vector $v$ in the first block has nonzero components in two blocks. This contradicts preservation of the decomposition by the scalar $1+\lambda$. The scalar $-1$ cannot move a block. Thus a prime-field decomposition would also be one over $k$.

Use [Jaikin-Zapirain and Pyber, Random generation of finite and profinite groups and group enumeration, Section 5, Proposition 5.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n2-p04-p.pdf#page=18). In the notation of its setup the field is
$$
 E=Z\bigl(\operatorname{End}_{\mathbb F_p F^*(B)}(V)\bigr),
$$
where $F^*(B)$ is the generalized Fitting subgroup. This field is normalized by $B$ because $F^*(B)$ is characteristic. It contains $k I$, since the scalar group is central in $B$, belongs to $F^*(B)$ and commutes with its endomorphism algebra. Put $w=[E:k]$ and $n=b/w$.

If $|B|>|V|^{c_4}$ for the absolute constant of that proposition, then over $E$ we have $V=U'\otimes U$ with $h=\dim_E U$, and $B$ preserves this tensor decomposition by compatible semilinear maps. Moreover $B$ contains a normal subgroup $L$ acting on $U$ alone, with $[B:L]\le |V|^5$. Indeed this is the layer of the second factor in parts (4), (6) and (7) of the proposition, normal since it is characteristic in that factor. It acts either as a natural alternating group on its deleted permutation module or as a natural classical group defined over a subfield of $E$.

For the alternating case $|L|\le (h+2)!$. For bounded $h$ we have $|L|\le |E|^{h^2}\le q^{O(b)}$. In these cases and the case below the order threshold,
$$
 |B|\le q^{O(b\log(b+1))}.
$$
Otherwise we have a classical $L$ of sufficiently large natural dimension, with simple projective image $S=L/Z(L)$ and scalar center of size at most $|E|$. In particular
$$
 |S|\le |E|^{h^2}=q^{wh^2}\le q^{bh}.
 \tag{5}
$$

### Many blocks and linked simple groups

Assume complete reducibility. Enlarge $H$ by all $k$-scalars to $\widehat H$. This does not change the invariant subspaces, systems of blocks over $k$, or normalized fields on their blocks. Every commutator in $\widehat H$ belongs to $H$. Split the module as a direct sum of irreducible modules and each of those into a finest system of imprimitivity. There are at most $d$ resulting blocks, with dimensions $b_i$ summing to $d$. The group induced on a block by its setwise stabilizer is irreducible and primitive. A proper invariant subspace or a finer block system would transport to all blocks in the same orbit and contradict the choice. Denote these induced groups by $B_i$.

Take the kernel $K$ in $\widehat H$ of permutation of the blocks, of index at most $d!$. Apply the primitive analysis to the induced groups, taking compatible choices by transport along each orbit. This is possible because each chosen $L_i$ on a large classical block is normal in $B_i$. Restrict $K$ to $K_1$ by requiring the small-order block actions to be trivial and all remaining block actions to lie in the corresponding $L_i$. This gives a normal subgroup of $\widehat H$, at total index cost $q^{O(d\log(d+1))}$.

The image of $K_1$ on block $i$ is normal in $B_i$ and therefore in $L_i$ for each remaining block. Its image in $S_i=L_i/Z(L_i)$ is trivial or onto. The joint kernel of these simple projections on $K_1$ has order at most $q^{O(d)}$ since only scalar matrices over the respective $E_i$ remain.

After removing trivial coordinates, the joint image is a product of diagonal copies of simple groups, each supported on a disjoint set $J$ of blocks. Indeed, project away the last coordinate and induct. The kernel in that last simple group is either full or trivial by normality. In the trivial case the last coordinate is a surjective homomorphism from the preceding product. Its commuting normal factor images force it to be an isomorphism on exactly one factor and trivial on the others.

For such a set $J$ put
$$
 b_J=\sum_{i\in J} b_i,\qquad u_J=\sum_{i\in J} b_i/h_i.
$$
In its simple group choose a nonidentity element with smallest class size. On **every** linked coordinate it has support at most $c_0$, since class size is preserved by abstract isomorphism. Choose a second element not commuting with it. Lift both by $K_1$, with trivial projections on the other diagonal copies. The commutator acts trivially off $J$. On block $i\in J$ its rank distance from the identity over $k$ is at most $2c_0 b_i/h_i$. Indeed for invertible $x,y$ the rank of $[x,y]-I$ equals that of $xy-yx$, at most $2s(x)$ by subtracting a scalar from $x$. The complementary tensor factor multiplies this rank bound by $n_i/h_i$, and restriction of scalars from $E_i$ to $k$ multiplies it by $w_i=[E_i:k]$.

If $2c_0u_J\le r$, the commutator belongs to $D_r(H)$ and projects nontrivially just to this diagonal copy. Conjugating it by $K_1$ generates the whole simple copy in the image. Indeed $D_r(H)$ is normalized by $\widehat H$ and the commutator belongs to $K_1$. Thus these copies incur no index cost.

For every remaining $J$, some $i\in J$ has $h_i<2c_0 b_J/r$, since otherwise $u_J\le r/(2c_0)$. By (5) its simple group has order at most $q^{2c_0 b_J^2/r}$. The sum of the squares of the $b_J$ is at most $d^2$. Combining all costs bounds $[\widehat H:D_r(H)]$ as in (1), which suffices for $H$.

### Bounded field degrees and subquotients

Under the normalized field hypothesis each $w_i\le e$. By (5) each remaining diagonal copy now has size at most $q^{e h_i^2}\le q^{4 e c_0^2 b_J^2/r^2}$, proving (3) for $a=0$.

For positive $a$, project to the subquotient. The kernel has order at most $q^{2da}$, since a matrix acting identically on $W/U$ has a fixed identity block of side $d-a$ in an adapted basis. Any lift of an element at rank distance at most $r-a$ has distance at most $r$, by deleting the rows for $U$ and the columns outside $W$. Apply (1) or its bounded-field version to the image, proving (2) and (3).

### The primitive improvement

For (4) there is just one block and $E=k$ by the eigenspace observation in Section 1. Since the group is $k$-linear, the compatible semilinear factors in Proposition 5.7 must be linear. Therefore the absence of a nontrivial tensor decomposition forces $\dim U'=1$ if $h>1$. Below the order threshold or for bounded $h$ the order is $q^{O(d)}$. For the natural classical case the simple copy is absorbed for $r\ge 2c_0$ by the commutator argument, and the index and scalar center cost only $q^{O(d)}$. In the alternating case a 3-cycle has rank distance at most two on the deleted permutation module. Take its commutator with a noncommuting element of $L$, obtaining a nonidentity element of rank distance at most four in $H\cap L$. Its conjugates by $L$ generate $L$ by simplicity for large degree and all lie in $D_4(H)$, which is normalized by $\widehat H$. Again only $q^{O(d)}$ index remains. This proves Theorem 2.

## 3. Testing one projected map

Fix a proposed first map $A\in\mathrm{GL}_d(q)$ and twist the slices of $X$ accordingly, writing them as $M_i$ and the target slices as $N_i$. A lift amounts to invertible maps $P,Q$ satisfying
$$
 P M_i=N_i Q\quad\text{for every }i.
$$
For covariant tensors the three maps are $A,P,Q^{-t}$. This is module isomorphism, with two vertex projections and the indicated arrows acting on the direct sum of the two endpoint spaces. [Brooksbank and Luks, Testing isomorphism of modules](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) gives a deterministic polynomial-time test and a lift when possible.

For completeness we describe how to get the entire set of possible determinant triples in time polynomial in $N,q$. With one lift known, the others are its right translates by the units of the source strict endomorphism algebra $R$, given by the same linear equations with $M_i$ on both sides. The radical $J$ and the simple factors of $R/J$ can be handled without matrix-unit searches.

Let $[R,R]$ denote the linear span of commutators. For $p^e\ge\dim R$ the map $x\mapsto x^{p^e}\bmod [R,R]$ is additive and Frobenius semilinear. Expand the power into words. Every nonconstant cyclic orbit has size divisible by $p$ and all rotations give equal classes. Its kernel contains $J$. The radical consists exactly of $x$ for which $xy$ belongs to this kernel for all $y$. Indeed a nonzero image of $x$ in a simple matrix factor over a finite extension admits a multiplier with nonzero matrix trace, by matrix units. The trace of a $p^e$-power is the corresponding power of the trace and commutators have zero trace. Here we used Artin–Wedderburn and the finite division ring theorem. This computes $J$ by linear equations.

Compute the center of $R/J$ and its $q$-Frobenius fixed algebra. The latter is a product of copies of $k$, one per simple factor. Simultaneously splitting multiplication by a basis into eigenspaces, testing all $q$ eigenvalues, produces the primitive central idempotents. For a simple factor of matrix size $m$ over a field of degree $l$, read $l$ from its center dimension and $m$ from its dimension $lm^2$.

Filter each endpoint module $V$ by $J^j V$. On its associated graded the factor contributes a multiple $a_V$ of its natural simple module, obtained by taking the dimension of the corresponding central summand and dividing by $lm$. The determinant on that summand is the $a_V$-th power of the field norm of the matrix determinant. Norms of finite fields are onto, all quotient units lift across $J$, and $1+J$ has determinant one. Hence the ambiguity for the endpoint determinants in covariant coordinates is generated, over all factors and all $z\in k^\times$, by
$$
 (z^{a_{\rm left}},z^{-a_{\rm right}}).
$$
Multiply the resulting subgroup by the determinant pair of the initial lift and append the fixed first determinant. This yields the required list. It uses only polynomially many operations for $q$ polynomial in $N$.

## 4. Exactly one string per surviving coset

For each row choose the indicated radius as in Section 5. Enumerate matrices $I+UV$ with $U$ of shape $d\times r$ and $V$ of shape $r\times d$, rejecting singular matrices. They cover the full rank ball. By Section 3 retain exactly the projected ordinary self-comparisons in that ball. They generate $D=D_r(G)$. All enumeration takes place in the deterministic part of the verifier.

For each generator record the attainable determinant triples. Generate the subgroup $B\le(k^\times)^3$ from all of them, including the triples above the identity. This is exactly the determinant image of the preimage of $D$ in the ordinary stabilizer. Indeed a product of chosen lifts projects to the corresponding word, and the difference from any other lift is in the kernel. All triples can be traversed in time polynomial in $q$.

The sole guess is an invertible $d\times d$ matrix $A$ in a fixed unique encoding. Require that

1. $A$ lifts to an ordinary comparison.
2. $A$ is lexicographically first in $AD$ in column order.
3. For prescribed determinants, the requested triple belongs to $\delta B$, where $\delta$ is the triple of any one lift of $A$.

The second condition uses the faithful permutation action on $k^d$. For the current representative $A_0$, minimize $A_0g e_i$ over $g$ in the subgroup fixing previously processed basis vectors. This uses the orbit of $e_i$ under that subgroup, followed by applying $A_0$ to each orbit point. Update the representative by a transporter and continue with the next point stabilizer. These are polynomial-time operations on the explicit permutation domain by [Furst, Hopcroft and Luks, Polynomial-Time Algorithms for Permutation Groups](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). Greedy minimization is exact because after any feasible prefix the remaining choices are a left coset of that pointwise stabilizer.

Every nonempty set of projected ordinary comparisons is a single left coset of $G$. The determinant test uses the entire coset $AD$ even when the first representative itself fails the determinant constraints. Thus the verifier has **one accepting string per feasible coset $AD$** and at most $[G:D]$ accepting strings, with equality on ordinary positive inputs.

Alternatively for prescribed determinants, use the projected special-linear stabilizer as the group throughout. Membership in its rank ball and feasibility of the guessed first map follow directly from Section 3 by testing the requested triples. The nonempty set of feasible projected comparisons is then one coset of this stabilizer, so the same conclusion holds with its own index.

## 5. Choice of radius and consequences

The deterministic work is $q^{O(dr)}N^{O(1)}$, taking $r\le d$. In the first row suppose $a\le c\sqrt d$ and take $r=\min(d,\lceil(c+1)\sqrt d\rceil)$. When $r=d$ the index is one. Otherwise (2) gives $q^{O(d^{3/2})}$ accepting strings. In the second row suppose $a\le c d^{1/3}$ and take $r=\min(d,\lceil(c+1)d^{1/3}\rceil)$ in (3), giving $q^{O(d^{4/3})}$. In the third row take the constant radius from (4). All three bounds give polynomial time and polynomial ambiguity under the stated size restrictions, proving Theorem 1.

With no hypothesis on $G$, guessing the first map directly gives at most $q^{d^2}$ accepting strings. The first row therefore changes the sufficient dimension range from $O((\log_q N)^{1/2})$ to $O((\log_q N)^{2/3})$ within its scope, and the second to $O((\log_q N)^{3/4})$. These are comparisons with the elementary guess bound, without a priority claim. The number of acceptable lifts in the other two modes is unrestricted. For example if the projection contains $\mathrm{SL}_d(q)$, rank-one changes already generate that subgroup, leaving index at most $q-1$. If the projection is generated by its rank ball, the verifier is unambiguous on positive instances.

## 6. Why the field degree enters the bound

Let $F=\mathbb F_{q^s}$, $s\ge2$, and take the $k$-bilinear tensor $F\times F^m\to F^m$, $(a,v)\mapsto av$, with $m\ge2$. Its projected ordinary stabilizer on the vector input is the full group of invertible semilinear transformations with field part in $\operatorname{Gal}(F/k)$. In fact $C(av)=A(a)B(v)$ forces $C=A(1)B$ and $B(av)=\sigma(a)B(v)$ where $\sigma=A/A(1)$ is $k$-linear, unital and multiplicative by applying this identity twice. The converse follows by taking $A=\sigma$ and $C=B$. On a covariant dual factor the projected group is represented by inverse transposes, which preserve the rank distances involved.

Here $d=ms$. Nonidentity linear changes over $F$ have rank distance at least $s$ over $k$. If the field part is nontrivial, fixed vectors span a space of dimension at most $m$ over the fixed field. Indeed fixed vectors independent over that field are independent over $F$, by applying the semilinear map to a shortest dependence normalized at one coefficient and subtracting. The fixed field has degree at most $s/2$ over $k$, so the rank distance is at least $d/2\ge s$. Hence $D_{s-1}=1$, while
$$
 \log_q|\mathrm{GL}_m(F)|\ge s m(m-1)\ge d^2/(2s)
$$
by the product formula. The projected action is irreducible by transitivity on nonzero vectors. It is even absolutely irreducible, since its commuting algebra consists of $F$-scalar maps fixed by all the field automorphisms, hence is $k$, and the image algebra is a full matrix algebra by Artin–Wedderburn. This exhibits the scale of the $d^2/r$ term in (1) on actual tensor projections. It also illustrates why ordinary absolute irreducibility alone does not justify the bounded-field estimate. The example concerns this verifier's index and asserts no complexity lower bound.
