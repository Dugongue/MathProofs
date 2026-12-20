# Fixed families and changes of field

The following decision problem uses just a cubic $H$ in the [Hessian family](Hessians.md), with its format giving $d$. All such cubics have minimum complex symmetric border rank. Ask whether their rank-three directions modulo the rank-at-most-two subspace contain more than $d$ distinct rational projective points over the specified ground field. Equivalently ask for a linearly dependent finite set of distinct such points. The answer is exactly projective feasibility of the input quadrics. This follows from the $d$ independent marked-by-construction directions and the additional solution scheme, all inside their linear span. Neither test needs the directions to be marked as part of the input.

## The fixed integer family

Let $U(e,n,w)$ be a fixed universal Diophantine polynomial over the integers, with tuple of witnesses $w$. Thus every computably enumerable subset of the natural numbers is represented by choosing an index $e$ and asking for an integer zero in $w$ at input $n$. This uses the Davis–Putnam–Robinson–Matiyasevich theorem on a universal computably enumerable relation, converting nonnegative variables by sums of four squares.

There is one fixed rational affine-linear family $H(e,n,w)$ of cubics of a single format such that

$$
U(e,n,w)=0
\iff H(e,n,w)\text{ has more than }d
\text{ geometric quotient directions}.
$$

Indeed use the homogeneous recurrence construction of [Sections](Sections.md) with parameters $(e,n,w)$ and the single polynomial $U$. Its projective scheme is either empty or a single reduced point after evaluation at integers. The Hessian construction now proves the equivalence. Thus asking whether **some integer choice of the remaining coefficients' parameters** gives an extra direction represents every computably enumerable set with one fixed architecture. The external arithmetic conjecture or preprint concerning rational witnesses is not needed here. For the same reason, the integer-parameter existence problem for the constrained cube test of [Cubes](Cubes.md) and the transverse smoothings of [Halves](Halves.md) admits the same representation.

This distinguishes a varying integer witness from the fixed-input arithmetic theorem of [Arithmetic](Arithmetic.md). Using its cited integer-definability input, there is also a single affine line of fully specified cubics whose additional rational quotient direction test is computably enumerable complete, while every completion has additional directions. The projective rational formulation is essential for that stronger claim.

## Computational alternatives and field resources

The construction works simultaneously over characteristic-zero extensions of the field of coefficients. A ground-field symmetric rank-one matrix up to projective scale has a ground-field vector direction by taking a nonzero pivot column, so this assertion needs no square roots. The relative description of the rank locus is over the ground field. Therefore the circuit construction in [Frontiers](Frontiers.md) assigns any monotone Boolean circuit on prime square roots to a single cubic's additional-direction test. Its precise resource set is preserved in every grouped power by the plane formulation in [Persistence](Persistence.md) when one counts planes spanned by ground-field vectors. In the negative case each coordinate projection of such a plane must lie in the union of the known lines on ground-field points, hence in one of them by infinitude of the field. This argument allows additional geometric points over larger fields.

For a graph $G$ the minimum field degree of an extra direction is exactly $2^{\tau(G)}$. Taking threshold circuits gives exponentially many incomparable minimal successful prime subsets with polynomial input size. Here field resources control a geometric feature inside a fixed minimum-border-rank family.

For another distinction, the Boolean gate construction in [Cubes](Cubes.md) gives an NP-complete decision on the recognized input presentations by Boolean witness verification. The bounded real construction in [Arithmetic](Arithmetic.md) gives an existential-real-complete decision on the corresponding presentations, by direct membership using projective coordinates. More generally one may quantify Boolean input parameters in alternating blocks and use the circuit recurrence with one output, obtaining the usual quantified Boolean formula tests. Encode a wire by its gate equation on a fixed assignment with $c=1-ab$ for NAND, or use the Boolean system with input wires fixed by linear equations multiplied by every coordinate. For every complete assignment the geometric predicate equals the circuit value. Prefixing quantifiers therefore preserves each fixed alternation test and unrestricted polynomial-length Boolean alternation. These are parameter problems with different quantifiers. They are not complexity classifications of the unrestricted rank of a single cubic.