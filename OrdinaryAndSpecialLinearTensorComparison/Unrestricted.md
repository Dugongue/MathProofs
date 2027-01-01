# Unrestricted formats and change of field

Write $G$ for ordinary three-tensor comparison and $S$ for comparison under three independent determinant-one substitutions, with dense arrays and ordered slots. For a pair $z$ over $k$ let $G_z(K)$ and $S_z(K)$ denote its answers over each extension field $K/k$. This includes $K=k$.

## An unrestricted equivalence at the level of computability

**Theorem 1.** Over every computably presented field there is a computable bijection $b$ on instances, with computable inverse, satisfying

$$
G_z(K)=S_{b(z)}(K)\qquad\text{for every }z\text{ and every }K/k.
$$

The two underlying many-one reductions use only entries, zero and signs of one, work over any field, and take any fixed input format to a fixed output format. Thus no computable field separates the two unrestricted decisions by decidability, or even by computable many-one degree. The output format is essential. For example, a determinant-one problem on two-cubes can be undecidable over the same field where ordinary comparison of **all matrix pencils** is decidable.

Here and below take the computable presentation to have decidable syntax and computable field operations and equality. Use matching formats, or replace a mismatched pair by a fixed false comparison. Malformed strings can also be treated as false.

**Proof.** Two familiar constructions give the translations. We include the details of how they combine.

* From $G$ to $S$, add at least one unused coordinate in each slot. Any ordinary substitution extends to determinant one by its inverse determinant on one extra coordinate. Conversely equivalence descends to the quotients by the three contraction kernels. These quotients are unchanged by padding, and maps between them lift in the original format by choosing bases on the kernels. In particular no conciseness is necessary.
* From $S$ to $G$, use the [exterior-power marker](../TrilinearDeterminantMarkers/README.md) separately on each constrained space $V$ of dimension $n$. Give names to $E_j=\bigwedge^j V$ for $1\le j\le r=\lceil n/3\rceil$ with $E_1=V$. Mark $V\times E_{j-1}\to E_j$ by wedge multiplication for $2\le j\le r$. The image spans at every step, so the action is forced by the action $g$ on $V$. Mark the form
  $$
  (u,v,w)\longmapsto \operatorname{vol}(u\wedge v\wedge w)
  $$
  on grades as equal as possible with sum $n$, omitting zero grades and using the standard volume. This nonzero form is multiplied by $\det g$ in every characteristic. Use the original tensor as another constraint. The named spaces and all tensors of order at most three form a single ordinary TI comparison by [the named-system construction, Theorem 1(2) with zero weights](../DeterminantCharacterReductions/Markers-v2.md). That construction works over every field and copies entries and constants. Thus the marker argument applies verbatim beyond finite fields.

Both arguments hold after arbitrary extension, even for noncomputable extensions. Either translation has infinitely many distinct output instances with the very same answers over all extensions, effectively available by further padding. For the first translation use the original ordinary pair and increase the padding in each slot. For the second, pad the resulting ordinary comparison.

Enumerate the instance strings on two sides. Alternately take the first unmatched string on the left and match it to a fresh translated output on the right, then the first unmatched string on the right and match it to a fresh translated output on the left. Every string is matched after finitely many steps. Simulating until a given string is matched computes the bijection in either direction. No comparison is decided in this argument. $\square$

For a dense input of length $L$ the second translation costs polynomial in $L$ and the largest $\binom{n}{\lceil n/3\rceil}$ over constrained slots. This follows by writing the marked maps in standard basis wedges and using the polynomial size bound for named systems. Even in a field with costly arithmetic, the copying construction on valid inputs only needs fixed representations of the constants. In particular the reductions between decisions are polynomial on fixed formats and the reverse translation is polynomial whenever all constrained dimensions are $O(\log L)$. The back-and-forth bijection has no such time claim.

One can discard a constraint in a slot with a nonzero contraction kernel on the source. Given a comparison, precompose there by any map that fixes the quotient and has the required correction determinant on the kernel. This does not affect any other constraint. Thus in the ordinary efficient field model it suffices that the **kernel-free** slots have logarithmic dimension. When a preliminary computation is used, its cost must be included.

## Both predicates on the very same pair

**Theorem 2.** Suppose $\operatorname{char} k\ne2$, or $k$ is supplied with an element of finite odd order greater than one in characteristic two. Consider these two types of input, with answers recorded over *every* extension.

1. A single pair $z$, with answers $(G_z,S_z)$.
2. Two ordinary comparisons $u,v$, with answers $(G_u,G_u\wedge G_v)$.

There is a computable bijection of the two instance sets preserving both functions of the extension field whenever the field is computably presented. For the direction from type 2 to type 1 one can require the output to be concise alternating forms with scalar pair adjoints, and the translation has linear side growth for fixed scalar order. The bijection assertion itself also holds if type 1 is restricted to such forms.

**Proof.** For type 1 to type 2 take $u=z$ and use the second translation in Theorem 1 for $v$. Subgroup inclusion gives the required answer pair. For the other direction apply [the alternating construction, Theorem 1](Scalar.md). In either direction there are infinitely many effectively available outputs, by padding the ordinary inputs, before the alternating construction when applicable. Its dimensions tend to infinity with the padding. Conciseness, alternation and the scalar pair-adjoint condition are decidable by linear algebra. The same matching proof as above applies. $\square$

Consequently any two nested ordinary success predicates on field extensions occur together on a single pair in the restricted family. Indeed set $G_u$ equal to the larger predicate and $G_v$ to the smaller. Conversely every such pair of answers consists of two ordinary success predicates by Theorem 1. For the binary base field the answer instead consists precisely of the diagonal, by the Frobenius argument in [Relative field spectra](Scalar.md#relative-field-spectra).

## An all-characteristic version for affine torsors

There is a more general interpretation of the computable equivalence. The problem of deciding whether an affine torsor has a rational point reduces to either tensor problem, over the same field and simultaneously over all extensions. This works for group schemes, including nonreduced ones. The argument is effective even when factoring polynomials over the ground field is unavailable.

We use the usual [definition of a torsor](https://stacks.math.columbia.edu/tag/0497). The following construction uses elementary coordinate algebra as in [Milne, *Algebraic Groups*, on finite-dimensional subrepresentations](https://jmilne.org/math/Books/iAG2022.pdf#page=98). Compare the [characteristic-zero algebra construction](../IsomorphismAndProofComplexityCrossovers/torsors.md), which additionally describes the extra parameters of the final tensor transporter.

**Theorem 3.** Let $H$ be an affine group scheme of finite type over a field $k$, and $X$ a right $H$-torsor with affine coordinate presentation. From equations for these schemes and their structure maps one can construct a finite pair of named systems of vectors, linear maps and bilinear maps such that the comparisons over each commutative $k$-algebra $R$ are naturally in bijection with $X(R)$. The construction is computable over any computably presented field. One can also allow a geometrically empty instance, giving an always false comparison over fields.

Consequently, over fields, a single ordinary TI instance or a single determinant-one TI instance can test point existence. Conversely arbitrary tensor comparisons are point tests for possibly empty affine transporter torsors. These reductions hold for arbitrary formats. We make the exact bijection of witnesses only at the named-system stage.

**Proof.** Write $B=k[H]$, $A=k[X]$, with comultiplication $\Delta:B\to B\otimes B$, counit $\epsilon$ and coaction $\delta:A\to A\otimes B$. Retain the actual defining ideals throughout. Geometric emptiness is the unit-ideal test. Below assume nonemptiness.

Choose a finite-dimensional subspace $V\subset B$ containing one and a set of algebra generators, with $\Delta V\subset V\otimes V$. Require that the coactions of a chosen set of generators of $A$ lie in $A\otimes V$. Here are details of this choice. Start with all the required elements in $B$, using the second coefficients of the finitely many coactions in a basis of their first coefficients. For any one element $b$ write $\Delta b=\sum_i b_i\otimes c_i$ with the $c_i$ linearly independent. Coassociativity shows that the span of the $b_i$ is a right subcomodule, and it contains $b$ by the counit. Sum these finite spaces and use a basis $e_i$ of the sum. If $\Delta e_j=\sum_i e_i\otimes b_{ij}$, then
$$
\Delta b_{ij}=\sum_l b_{il}\otimes b_{lj},
\qquad e_j=\sum_i\epsilon(e_i)b_{ij}.
$$
Take $V$ to be the span of the $b_{ij}$.

Define
$$
U=\{a\in A\mid \delta a\in A\otimes V\}.
$$
It contains one and the chosen generators of $A$. It is defined by a linear kernel and hence commutes with scalar extension. After extending to an algebraic closure and choosing a point $x$ of $X$, the orbit isomorphism $h\mapsto xh$ identifies $A$ with $B$, and $U$ with $V$. Indeed $\Delta b\in B\otimes V$ implies $b\in V$ by the counit and the reverse holds by construction. This proves $\dim U=\dim V$ and $\delta U\subset U\otimes V$ by descent. The identification works for every $R$-point over every $R$, since over a field every $R$ is flat and such a point trivializes the torsor over $R$.

Computing $U$ does not require finding $x$. Enumerate polynomials representing elements of $A$, test the linear condition by normal forms in the two coordinate rings and keep independent solutions up to the known dimension. Equality and linear dependence of finite lists use ordinary Gröbner bases over $k$. This terminates by the dimension argument. All base changes above retain scheme structure, without passing to radical ideals.

For $i\ge1$ let $V^i,U^i$ be the spans of products of $i$ elements, including lower degrees since the spaces contain one. Write $B$ as a quotient of the polynomial algebra on a basis of $V$. Take $d\ge2$ bounding the degrees of a finite set of generators of the relation ideal of this presentation, obtainable by elimination. Use the following named data to compare the $V$ side to the $U$ side.

* Name the spaces in degrees $1$ through $d$, their consecutive inclusions, and the units in degree one.
* Mark the multiplications $V\times V^i\to V^{i+1}$ and their counterparts on $U$ for $1\le i<d$.
* Mark the maps $\Delta|_V$ and $\delta|_U$ by their coefficient operators in a common fixed basis of the last factor $V$. This last factor does not change basis in the comparison.

The point $x$ gives the pullback of $h\mapsto xh$. Use its **inverse** from $B_R$ to $A_R$ on all the named spaces, where the subscript denotes extension to $R$. This gives a comparison by equivariance.

Conversely a comparison on degree one sends every relation of degree at most $d$ to zero, by the unit, inclusion and multiplication constraints. It therefore extends to a unital algebra map $B_R\to A_R$. The coefficient operators make it equivariant on generators, hence on the whole algebra. The associated morphism $X_R\to H_R$ is an isomorphism. Indeed an equivariant map between right torsors becomes left multiplication by a group element after a faithfully flat trivialization and so is invertible by descent. Its inverse sends the identity to an $R$-point of $X$. All higher maps were forced because products span. These operations are inverse and respect base change.

Apply the named-system construction for field-valued comparisons, then pad to obtain the determinant-one version. Conversely for a proposed source and target use the equations for a change of basis, with inverse variables and the required determinant conditions. Right composition by the source stabilizer makes the nonempty transporter a torsor, since two maps differ uniquely by such a change, over every test algebra. Geometric nonemptiness supplies a trivialization after a field extension. This proves the converse. $\square$

**Cost distinction.** Only the relation degrees on the group side are needed. Given the finite spaces through that degree and their displayed maps, the last packing step is polynomial in these explicit data. For a finite group scheme and torsor supplied by full coordinate algebra tables one can simply take $V=B,U=A,d=2$, since the unit and multiplication tables present the algebras by relations of degree at most two. This gives a polynomial construction in those table sizes. General presentations need not supply the spaces cheaply. Even the usual coordinate presentation of $\mathrm{SL}_n$ includes a relation of degree $n$.

Over the [ordered fields constructed here](Fields.md), the proof in that note bounds every such point test by a positive formula. Even if the input torsor has nilpotents, field-valued points ignore them, and in characteristic zero the group is smooth. In the other direction already ordinary tensor transporters realize all positive formulas on that family.

## Polynomial time

For a fixed finite field of size greater than two there is an exact reformulation of the remaining question. The following are equivalent for same-field many-one reductions.

1. Unrestricted $S$ reduces to ordinary TI in polynomial time.
2. Unrestricted $S$ reduces in polynomial time to asking whether one alternating form $F$ from the construction with identity first comparison is special-linearly equivalent to $\zeta F$.

In (2) outputs must always belong to the stated family. The implication from (1) uses the scalar construction on the resulting ordinary query. The converse uses [Theorem 2 on alternating forms](Scalar.md), which needs only the arrays. One may even allow arbitrary independent bases on both sides in (2), interpreting the question in the supplied bases. The same implications hold uniformly in odd characteristic. In characteristic two with growing field size the cost of supplying the scalar and the dependence on its order must be retained.

This identifies an ordinary-TI-complete restriction within an ordinary orbit. It does not give the map in (2) from general $S$. The exterior powers in Theorem 1 can be exponentially large, so the computable equivalence does not resolve [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).
