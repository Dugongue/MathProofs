# Intrinsic label subspaces from repeated summands

Let $k$ be a fixed finite field. Write a tensor as $A:V\to\operatorname{Hom}_k(X,Y)$ and require $hA(v)=B(fv)g$. This note applies the [commutative algebra theorem](Radical.md) and, for flags, the [triangular theorem](Triangular.md). In each application the full determinant triples of the original transporters are computed in deterministic polynomial time. The arguments are informal.

## 1. Matched subspaces

Suppose a polynomial-time construction gives polynomially many candidate matches $(L_i,L_i')$ of equal-dimensional label subspaces, covering all ordinary transporters. The subspaces may be supplied over explicit extensions of polynomial degree, a common extension for each matched pair. Compute the following spaces over $k$ by linear equations, expanding extension coefficients separately for each pair.

$$
 \Lambda=\{a\in\operatorname{End}_k(V):aL_i\subseteq L_i\ \forall i\},
 \qquad
 U=\{f:V\to V': fL_i\subseteq L_i'\ \forall i\}.
$$

Here the maps on subspaces are extended by scalars. Suppose $\Lambda$ is commutative. Then $U$ is a right $\Lambda$-module, and if it contains an invertible $f_0$, it is exactly $f_0\Lambda$. Indeed each inclusion for $f_0$ is an equality by dimension. To find $f_0$, compare $U$ as a module with the right regular module of $\Lambda$. For each field factor of $\Lambda/\operatorname{rad}\Lambda$, the corresponding component of $U/U\operatorname{rad}\Lambda$ must have dimension one over that field. If so, lift an element with every component nonzero. It generates $U$, since the radical is nilpotent. Test its invertibility as a label map. If an invertible map existed, every generator would be $f_0$ times a unit, so a failed test excludes this match. Now the admissible label isomorphisms are $f_0\Lambda^\times$. Apply the commutative algebra theorem to each surviving match and take the union of the triples.

For a matched pair of rational full flags one can instead choose adapted bases. Between them the unknown label matrices are precisely the invertible upper triangular matrices. Apply the triangular theorem with these basis changes, accounting for the target basis determinant divided by the source basis determinant. Both procedures keep the other two modes unrestricted.

## 2. Recovering distinguished subspaces without supplied marks

For any proper rational subspace $L\subset V$, use the elementary pencil

$$
 E_L(v): k\longrightarrow V/L,\qquad x\longmapsto x(v\bmod L).
$$

Fixing a basis of $V$ gives a list of parallel arrows from $X$ to $Y$. The elementary pencil is indecomposable. An endomorphism on its one-dimensional input is scalar, and the arrow images span the output, forcing the same scalar there. Two elementary pencils for the same ordered labels are isomorphic precisely when their kernels $L$ agree.

We explain how to read their multiplicities from a raw tensor. Compute the endomorphism algebra

$$
 R=\{(s,t)\in\operatorname{End}(X)\times\operatorname{End}(Y):
 t A(v)=A(v)s\ \forall v\}.
$$

In a semisimple complement to its radical, take the diagonal matrix units in each simple factor $\operatorname{Mat}_m(K)$ over its center field $K$. The usual finite-algebra algorithms in fixed characteristic are described in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495) and the section construction in [the split transport argument](Torus.md). Each diagonal idempotent cuts out an indecomposable pencil, since its corner algebra modulo the radical is a field and admits no nontrivial idempotent. In a given factor the $m$ such pencils are isomorphic by matrix units. Different factors cannot give isomorphic pencils, since mutually inverse corner maps would still have mutually inverse products in the quotient, where the cross corners vanish.

These type counts are independent of choices. In any decomposition into indecomposable pencils the corresponding projections are primitive idempotents of $R$. Their images modulo the radical are primitive, since a further splitting would lift in the corner algebra by the same semisimple section construction. Hence each factor again gives $m$ projections. Rank-one idempotents in one factor are conjugate by units there, and units lift. Two idempotents $e,f$ agreeing modulo the radical are conjugate by the unit $fe+(1-f)(1-e)$ intertwining them. This proves the assertion. To recognize an elementary type, check that its input dimension is one and its arrow images span the nonzero output. The kernel of evaluation on any nonzero input vector then gives $L$.

Changing the label basis takes invertible linear combinations of all arrows. It preserves the endomorphism equations, transports indecomposable types bijectively and carries each elementary kernel along the label map. Thus elementary types distinguished by multiplicity give intrinsic subspace matches, even when many isomorphic summands can mix.

## 3. Two raw families with arbitrary additional data

Choose distinct proper subspaces $L_1,\ldots,L_b$ and any additional pencil $D:V\to\operatorname{Hom}(X_D,Y_D)$. Put $a=\dim X_D$. Take the direct sum in the input and output modes with common label $v$,

$$
 A(v)=D(v)\ \oplus\ \bigoplus_{i=1}^b E_{L_i}(v)^{\oplus i(a+1)}.
$$

Allow arbitrary changes of bases in all three modes. The $b$ most frequent elementary types occur in strict order. Each added multiplicity can increase by at most $a$ from $D$, and every other elementary type occurs at most $a$ times. Thus the ordered kernels can be recovered with neither a decomposition nor a value of $a$ supplied.

* For a commutative algebra of unbounded nilpotence index take $V=W\oplus W$, $b=4$, and use the two coordinate summands, the graph of the identity and the graph of a single nilpotent Jordan block $J$ on $W$ of dimension at least two. An endomorphism preserving the first two is block diagonal. Preserving the third makes its two blocks equal, and preserving the fourth makes that block commute with $J$. A cyclic vector shows that its commutant is $k[J]$. The resulting diagonal copy of $k[J]$ has radical of nilpotence index $\dim W$.
* For the triangular case take $b=\dim V-1$ and the nonzero proper members of a full flag, listed by increasing dimension.

More generally it suffices to check the strict multiplicity distinctions from the raw source, including separation from unselected types, and test commutativity of the resulting algebra or the full flag condition. Against an arbitrary target reject mismatched intrinsic data and use Section 1 otherwise. Apply the determinant calculation to the **whole tensor**. No step assumes that an unknown transporter splits across the summands. These are sufficient classes for same-field many-one reduction by decision. The construction does not assert an equivalence between the unrestricted problem on $D$ and the problem with additional summands.
