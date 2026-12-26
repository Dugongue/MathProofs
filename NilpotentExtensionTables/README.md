# Canonical nilpotent extensions with only the new arrows charged

Let $A$ be a finite dimensional associative unital algebra over a fixed coordinatized finite field $F$ of order $q$. Let $J$ be its Jacobson radical. Consider a two-sided ideal $I\subseteq J$ with $I^h=0$, taking the least positive $h$. The object to classify is the pair $(A,I)$ under algebra isomorphisms carrying the ideal along. If $I$ is specified by an intrinsic rule, this gives the unmarked problem. For instance one may take $I=J^k$.

Suppose first that $A$ is split basic. The quotient $C=A/I$ has the same vertices. Write $e_i$ for an orthogonal system of primitive idempotents summing to one and use the same notation for their images. Define
$$
 b=\max_{i,j}\dim e_i\big(I/(I\cap J^2)\big)e_j.
$$
In particular $b=0$ when $I\subseteq J^2$. The space measured by $b$ can be much smaller than the head $I/(JI+IJ)$ as a bimodule. We show that one can charge for the former alone by extracting a canonical family of generators of the missing part from relations in the quotient.

## 1. The result

Use the parameters $p,R$ of [socle corner canonization](../SocleCornerCanonization/README.md) **on $C$**. In brief, $p$ is the largest vertex color class after refinement by the arrow dimensions. For the intrinsic multigraded initial algebra of $C$, each homogeneous socle corner specifies a quotient by elements invisible to all products into that corner. In this quotient sum the squared dimensions of the generator colors of dimension greater than one. The maximum such sum rounded up to one is $R$. No grading or splitting of the input is required.

**Theorem 1.** The pair has a deterministic canonical multiplication table with distinguished ideal, an isomorphism to this representative and generators of its full automorphism group in time
$$
 q^{O\left(p^4 R+h p^2(R+b^2)\right)} N^{O(1)}
$$
for explicit input length $N$. For algebras with a supplied split semisimple quotient presentation $A/J\simeq\prod_i M_{m_i}(F)$, the same theorem holds with parameters measured in the basic corner and vertex colors initialized by the $m_i$. The quotient presentation is auxiliary.

**Corollary 2.** If $J^{2k}=0$ and $k\ge 2$, unmarked canonization with witnesses and full groups takes $q^{O(p^4R)}N^{O(1)}$ with the parameters measured on $A/J^k$. All the layers from $J^k$ on may be discarded for the purpose of measuring these parameters.

For the reduction to a basic corner, use the matrix units and inner adjustments of [the corner argument](../RadicalCornerCanonization/README.md). Conjugations preserve $I$, and matrix units recover it by rectangular replication of its corner just as for $A$. Products of ideals correspond under this identification by contraction of the matrix indices, so powers and quotients correspond as well. In the split basic case the characters and lifted idempotents can be obtained directly as in that argument. We work with an idempotent system, permitting vertex permutations respecting the colors. We restore the omitted inner automorphisms at the end.

## 2. The group operation used below

Canonize $C$ and keep its full group $H$ preserving the chosen vertex system up to allowed permutations, using [socle corner canonization, Sections 2–4](../SocleCornerCanonization/README.md). On this canonical model there is an invariant flag on $C$ with factor image orders at most $M=q^{O(p^2R)}$, compatible with endpoint spaces. We choose it deterministically on the canonical model. The cost of this preparation is $q^{O(p^4 R)}N^{O(1)}$.

Recall the following consequence of [small-image linear actions](../LocalAlgebrasWithoutIndex/README.md) and [the subspace argument](../MovingAlgebraModules/README.md). An explicit faithful group representation with invariant flags of factor image orders at most $T$ permits generator reduction, canonization of vectors and subspaces with transporters and full stabilizers, in deterministic time polynomial in $T$ and the written size. Invariant subquotients take induced flags. Sums take concatenated flags, duals reversed flags, and tensor products lexicographic flags with the two factor bounds multiplied. These operations can retain the original faithful representation throughout. In particular a multiplication table costs at most a polynomial in $T^3$.

All subsequent normalizations choose a movement to the canonical value, carry the remaining data with it and keep the entire stabilizer of that value. Use deterministic coordinates from each normalized object for subspaces, splittings and quotients. Flags are built in that order from normalized data. The vector operation canonizes by successive affine orbits, reducing by the translation subspace on each block and minimizing over the linear image. The subspace operation uses projections and graphs with the same affine operations. Thus only the group and fixed flag conventions matter, independent of generator choices.

## 3. The relation map

Put $E=\bigoplus_i Fe_i$, $L=J/I=\operatorname{rad} C$, $U=I/I^2$, and
$$
 D=I/(JI+IJ)=U/(LU+UL).
$$
Here $U$ is a $C$-bimodule by multiplication with arbitrary lifts. Choose an $E$-bimodule section $s:L\to J$. There is a natural map
$$
 \rho:K=\ker\big(L\otimes_E L\xrightarrow{\ \mu\ }L\big)
       \longrightarrow D,\qquad
 \sum_a x_a\otimes y_a\longmapsto
       \left[\sum_a s(x_a)s(y_a)\right].
$$
The output lies in $D$ since the sum vanishes modulo $I$. The section preserves endpoints and changing a lift alters the sum by an element of $JI+IJ$. Thus $\rho$ is intrinsic relative to the vertex system and is equivariant for simultaneous algebra and ideal isomorphisms.

**Lemma 3.** The image of $\rho$ is $(I\cap J^2)/(JI+IJ)$.

*Proof.* One inclusion is immediate. Write $z\in I\cap J^2$ as a sum of products of pairs from $J$. Their projected pairs give an element of $K$, and replacing the factors by section lifts changes $z$ only by $JI+IJ$. $\square$

Normalize $\ker\rho$ in $K$ under $H$. The space $K$ is an invariant subquotient of $C\otimes_F C$, so the factor bound is $M^2$. This fixes a model $D_0=K/\ker\rho$ for the image. The quotient $D/D_0$ has precisely the multiplicities measured by $b$. Normalize this array of dimensions under the residual group. Within a fixed ordered pair of vertex colors the whole array has orbit size at most $(p!)^2$. Process these arrays in fixed order by generator orbit search, using ordinary Schreier stabilizers and generator reduction. Equivalently implement the discrete action on the vertex set while keeping lifts and the kernel. Denote the corresponding based vertex-pair space by $Q$. Use a splitting to identify $D=D_0\oplus Q$.

The possible movements on $D$ that we allow are now the following. On $D_0$ use exactly the action induced by the residual group on $K/\ker\rho$. On $Q$ use arbitrary invertible block maps following the same vertex permutation. Include all shears $Q\to D_0$ within endpoint pairs. Every genuine comparison after the preceding normalizations has this form. The projection to a whole ordered color pair in $Q$ has action of order at most
$$
 (p!)^2 q^{p^2 b^2}
$$
since it contains at most $p^2$ blocks. These groups have explicit generators by lifting the residual generators by coordinate permutations and adjoining block general linear generators and elementary shears. With $D_0$ first and $Q$ grouped by color pairs, the factor bound is $q^{O(p^2(R+b^2))}$.


## 4. Recovering the first ideal quotient

Assume $I\ne0$. Form the based space
$$
 P=C\otimes_E D\otimes_E C
$$
and map it onto $U$ by choosing arbitrary endpoint lifts of $D$ to $U$ and extending by the bimodule operations. For a bimodule $V$ write
$$
 B^r V=\sum_{a+c=r} L^a V L^c
$$
with $L^0=C$. This filtration terminates by nilpotence of $L$. The induced map $P/B^1P\to U/B^1U$ is the prescribed isomorphism on $D$. Surjectivity on $U$ follows since a cokernel equal to its own $B^1$ must vanish. Also $B^1P$ surjects onto $B^1U$.

The simultaneous group on $C,D$ acts on $P$ by the three indicated factors. Enlarge it by every transformation $1+w$ where $w$ is a bimodule endomorphism with image in $B^1P$. Such $w$ raises the $B$ filtration strictly, and every such $1+w$ is invertible. This group of corrections is normalized by the simultaneous action. For generators take lifts of prime-field bases of
$$
 \{w:w(P)\subseteq B^rP\}/\{w:w(P)\subseteq B^{r+1}P\},
 \qquad r\ge1,
$$
inside the bimodule endomorphisms and add the identity to each. Successive cancellation works since products of two errors of level $r$ have level at least $2r$.

**Lemma 4.** Every compatible bimodule equivalence of $U$ inducing the prescribed movement of $D$ lifts to the enlarged group on $P$.

*Proof.* Apply the three-factor movement first. On the generating copy $1\otimes D\otimes1$ the desired map to the target $U$ and the target presentation now differ by an endpoint map into $B^1U$. Lift this difference to $B^1P$ and extend it by the bimodule operations, yielding $w$. The correction $1+w$ after the initial movement gives the required lift by generation. $\square$

Refine the $B$ filtration of $P$ by the flags induced on each quotient from the three-factor tensor flag. This is valid since $P$ is a quotient of the ordinary tensor product and the corrections act trivially on every $B$ quotient. Hence the factor order is at most
$$
 T=q^{O(p^2(R+b^2))}
$$
with an absolute implied constant large enough to include all preceding bounds. Normalize the presentation kernel in $P$ under this group. The quotient is now a fixed based model of $U$. The residual group acts there with the same factor bound and induces every movement needed by actual isomorphisms, by Lemma 4. Keep the faithful actions on the earlier spaces as well.

## 5. All deeper powers and the original multiplication

Write $U_a=I^a/I^{a+1}$, so $U_1=U$. Inductively model $U_a$ for $2\le a<h$ by the surjective linear map
$$
 U_1\otimes_F U_{a-1}\longrightarrow U_a
$$
given by multiplication. This is well defined since replacing either lift by an element of the next power changes the product by $I^{a+1}$. It is onto by the definition of ideal products. Normalize its kernel under the current group and take the resulting based quotient. The kernel is respected by every remaining algebra comparison, and the movement on the quotient is forced. The induced flag has factor order at most $T^a$ by induction. This step uses only a two-factor product of spaces of dimension at most $\dim A$ at a time. There is no need to write the tensor powers of $U_1$. All quotient spaces have their natural endpoint decompositions since the kernels respect the two outer endpoints.

Present $A$ linearly as
$$
 C\oplus U_1\oplus\cdots\oplus U_{h-1}
$$
by splitting each projection within endpoints and using exactly the named idempotents for $E\subseteq C$. Give the residual group its block diagonal action and adjoin all unitriangular movements adding terms of later layers inside each endpoint pair, fixing $E$ pointwise in these corrections. This correction group is normalized by the diagonal action and generated by elementary shears over a prime-field basis. The case $I=0$ needs only the original quotient procedure.

Every algebra equivalence respecting the vertex convention between normalized data is included. Its actions on $C,D$ were permitted by the intrinsic relation map. Its action on $U_1$ lifts by Lemma 4, and the higher actions were forced by the surjections. The discrepancy on the total filtered space is one of the allowed unitriangular movements. Conversely, any movement transporting the full multiplication is an algebra equivalence preserving the ideal, because the filtration is preserved and the ideal is the positive tail.

Use the power flag refined on each quotient by the constructed flags. All factor images have orders at most $T^h$, including on the faithful auxiliary spaces. Normalize the multiplication tensor and project the resulting stabilizer generators to the total algebra. This gives all vertex-system-preserving automorphisms, by the same lifting argument. Restore the full group by adjoining inner actions of unit generators, using matrix factor generators and $1+x$ on lifts of prime-field bases of successive radical powers. Any isomorphism may be adjusted to the vertex convention by such inner actions. Reassemble the rectangular blocks when necessary.

Every normalization uses a polynomial number of spaces of polynomial size, since $h\le1+\dim A$. Reduce generator lists after each step by retaining only elements enlarging the group, so the retained length is bounded by the logarithm of the order of the ambient matrix group. The group cost across the construction is polynomial in $N$ and $T^h$, in addition to the initial quotient preparation. The unbounded number of stages contributes only inside the polynomial in $N$. This proves Theorem 1. Corollary 2 follows by taking $I=J^k$, for which $h\le2$ and $b=0$. $\square$

## 6. A large bimodule head and no new arrows

Use vertices $u,v_1,\ldots,v_n,w$ with arrows $x_i:u\to v_i$ and $y_i:v_i\to w$, taking the path algebra with these vertices and no relations. Give the vertices distinct matrix sizes by rectangular replication. In the basic corner $J^3=0$ and $I=J^2$ has basis $x_i y_i$, all at the same endpoint pair. The bimodule head has multiplicity $n$ there. The quotient by $I$ has radical square zero with each arrow in its own endpoint color, so $p=R=1$. The entire head is the image of the relation map, and $b=0$.

The same bound holds after imposing **any subspace of relations** among the $x_i y_i$. Such choices leave the quotient unchanged, while the relation map records exactly which linear combinations vanish. Treating the head as an independent general linear block would charge for a potentially unbounded multiplicity even in this family.
