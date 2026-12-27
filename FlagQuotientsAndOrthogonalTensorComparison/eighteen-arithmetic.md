# Removing a central element of order three from a rigid comparison

Work over $k=\mathbb F_3$ with based diagrams of named linear and bilinear maps and pins. Rigidity means that the rational automorphism group on all vertices is trivial. We give a quotient construction in the defining characteristic, where averaging over the central group is unavailable.

**Theorem.** Suppose a specified automorphism $h$ of order three on the source is matched to $h'$ on the target. Require all original comparisons to intertwine them. In deterministic polynomial size one can construct another diagram whose rational comparisons are exactly the original comparisons modulo right composition by $\langle h\rangle$. This correspondence respects composition. Any requested product of original determinant signs is retained as a single vertex sign up to known frame corrections.

In particular, with explicit bounded lists of the rational automorphisms of both inputs, the fixed-sign problem reduces to ordinary tensor decisions and one rigid diagram sign query, **without restrictions on the order of the center or on geometric automorphisms**. This last statement uses two earlier quotient constructions as specified below.

## The module and its endomorphisms

Let $A=k[C_3]=k[t]/(t^3)$, where the group generator is $1+t$. Its coproduct $\Delta$ sends the generator to its tensor square, and its counit $\epsilon$ sends the generator to one. Regard the original spaces as $A$-modules via $h$. Let $V$ be their direct sum with one pinned trivial line, and put $U=V\otimes V$, with the diagonal group action. Name the copy of $V$ in $U$ given by tensoring with the fixed unit vector. Use this copy to carry all original data. The auxiliary complement in $U$ must have no free maps. Accordingly also mark the original tensor product map $V\times V\to U$. In concrete terms include the copy of $V$, its summands, the pinned unit, and the graph of the induced linear map $V\otimes V\to U$, as well as the original arrows on those summands.

The module $U$ contains a regular summand. If $t^2$ acts nontrivially on $V$ this follows by the unit line and Jordan form. Otherwise take $v$ with $tv\ne0$. On $v\otimes v$ the square of the diagonal nilpotent acts by $2tv\otimes tv\ne0$. The same conclusion holds for all positive tensor powers of $U$ since $U$ has a trivial summand.

Form
$$
W=\bigoplus_{i=0}^3 U^{\otimes i},\qquad B=\operatorname{End}_A(W).
$$
The new diagram includes $B$ as a unital algebra, the four summand projections, and the element acting as the generator on $W$. Include the corners $B_{ji}=\operatorname{Hom}_A(U^{\otimes i},U^{\otimes j})$ by inclusion and every tensor-product arrow
$$
B_{ji}\times B_{ls}\longrightarrow B_{j+l,i+s}
$$
within the degree range. Include also the flip on $U^{\otimes2}$ as a named element. All data are polynomial in the original dimensions.

To mark any $A$-stable subspace $L\subseteq W$ use the subspace of $B$ of maps with image in $L$, by inclusion. Its images span $L$, since maps from a regular summand can send its generator to any element of $L$. Use this to mark the data described above, representing linear and bilinear maps by graphs in different summands. A graph of an endomorphism between subspaces of the same summand can use a second copy via a named split inclusion $U\to U^{\otimes2}$ given by the pinned unit, or equivalently be encoded by an extended operator using the named direct summands. To fix a vector exactly mark the graph from $U^{\otimes0}=k$. Finally mark the subspace
$$
\{(u,w)\in U\oplus U^{\otimes3}: [w]=\Phi(u)\in S^3U\},
$$
where $\Phi(u)=u^3$ is the ternary linear Frobenius arrow, extended **linearly** under scalar extension. This subspace is stable under the rational generator.

## Lifting a comparison over the algebraic closure

Extend scalars to the algebraic closure for this argument. We keep the same notation. Every algebra comparison $B\to B'$ respecting the generator is conjugation by an $A$-module isomorphism $g:W\to W'$. Indeed choose an idempotent $e$ projecting onto one regular summand. Its image $e'$ has a regular image module as well: $e'B'e'$ has dimension three, is local, and the generator minus one has nonzero square there. Jordan form therefore gives exactly one length-three block. The identification $Be\cong W$ by evaluation at the regular generator intertwines left multiplication and identifies the central action of $A$. Transporting this identification to the target gives $g$. The marked projections give components $g_i$ and we normalize $g_0=1$ by a scalar.

The commutant of $\operatorname{End}_A(U)$ is $A$ acting on $U$. To see this, restrict a commuting map to a regular summand and then commute with the maps taking its generator to arbitrary vectors. The same holds for $U^{\otimes2}$. Therefore
$$
c=(g_1\otimes g_1)^{-1}g_2\in(A\otimes A)^\times .
$$
Indeed compatibility with tensor products of endomorphisms forces commutation with both endomorphism algebras separately. The tensor product commutant assertion follows by expanding in independent matrices in one factor at a time. The flip forces $c$ to be symmetric. Compatibility with tensoring an identity by a map $k\to U$ onto the trivial summand forces $(1\otimes\epsilon)c=1$ and likewise on the other side.

The analogous ratio for $g_3$ against $g_2\otimes g_1$ belongs to $A\otimes A$ acting on $U^{\otimes2}$ and $U$. It is the same $c$: compatibility with any split $A$-injection $i:U\to U^{\otimes2}$ tensored by the identity gives $c_{2,1}(i\otimes1)=(i\otimes1)c$. Such an injection exists by the trivial summand and both actions on the smaller pair are faithful. Likewise for $g_1\otimes g_2$. Comparing the two expressions for $g_3$ yields
$$
(c\otimes1)(\Delta\otimes1)c=(1\otimes c)(1\otimes\Delta)c .
$$

Here the use of the algebraic closure is important. Define a coalgebra on $A$ by $a\mapsto c\Delta(a)$ with counit $\epsilon$. The displayed identity gives coassociativity, symmetry gives cocommutativity, and normalization gives the counit law. Its dual is a nonzero finite commutative unital algebra, hence has a character over the algebraic closure. Dually there exists $a$ with $\epsilon(a)=1$ and
$$
c\Delta(a)=a\otimes a.
$$
This $a$ is a unit because $A$ is local. Replace $g$ by $g a$ using the central action of $A$ on $W$. Conjugation is unchanged, and the equations now give $g_i=g_1^{\otimes i}$ for every $i$.

Preservation of the marked Frobenius subspace says $S^3g_1\,\Phi=\Phi' g_1$. On the original bases this says entrywise $g_1^{(3)}=g_1$. Thus the lift is rational, even though the coalgebra argument took place over the closure. The other marked graphs recover exactly the original comparison and its prescribed tensor-square action on $U$. Every genuine rational comparison conversely induces these data.

Two normalized tensor lifts of the same algebra comparison differ by a centralizer of $B$, hence by an element $a\in A^\times$ with $\epsilon(a)=1$ and $\Delta(a)=a\otimes a$ by faithfulness on $U\otimes U$. In the group basis comparison of coefficients shows that such an element is exactly a group element. This proves the claimed quotient and compatibility with composition.

## Determinants

For an original vertex $X$ in $U$ keep the subspaces
$$
L_j=\ker(t:X\to X)\cap t^j X,\qquad j=0,1,2,
$$
inside $B_{10}=\operatorname{Hom}_A(k,U)$ via evaluation at one. Their maps are uniquely forced. For every $j$ the map $t^j$ identifies $\ker t^{j+1}/\ker t^j$ with $L_j$ on $X$. Consequently the determinant on $X$ is the product of the determinants on the three indicated spaces up to the fixed source and target frame corrections, computed using bases adapted to the kernel filtration. Direct sums of the indicated vertices encode any requested sign. All additional vertices for inclusions or sums are forced and introduce no kernel.

## Bounded rational groups

Test ordinary equivalence and then pin a feasible matching of the two supplied rational automorphism lists by asking ordinary comparisons intertwining the listed matrices. There are constantly many permutations to try. Such ordinary diagram queries reduce by fixed-signature packing to [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). The remaining rational automorphisms are exactly the center. The fixed-sign promise permits keeping just one successful matching.

For clarity one may force rationality geometrically at any stage by adjoining symmetric powers through degree three, their surjective product arrows and the ternary linear Frobenius arrow on each original vertex. This adds no rational choices and forces all geometric maps to have ternary entries. Repeatedly quotient the central three-part using the theorem, with matched generators and induced lists on the quotient. For the remaining two-part split by the eigenspaces of one central involution at a time and use the scalar quotient construction of *Removing central signs before a rigid determinant query*. The refined diagram has marked eigenspaces, so every remaining automorphism commutes with the designated involution. The scalar quotient removes the entire subgroup acting scalarly on the refined vertices, which contains that involution. The requested sign descends by the fixed-sign promise. All its operator images are obtained functorially, so the residual abelian list is still available. Finally apply *Rigid comparison after removing an odd central stabilizer* to the residual group of order coprime to six, using the Frobenius arrows just described. The number of steps and all degree bounds are constant for bounded initial order. No lists of geometric points beyond the supplied rational groups are needed.

The list condition is substantive. This argument does not find unknown rational automorphisms of arbitrary inputs. Nor does rigidity of a named diagram mean literal rigidity of a plain three-tensor, which always has a scalar kernel in the independent three-mode action.
