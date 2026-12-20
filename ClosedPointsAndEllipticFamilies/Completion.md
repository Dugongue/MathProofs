# Binary rank-two completion preserving the arithmetic of a projective curve

## 1. Exact preservation

For a partial matrix with specified entries in $\{0,1\}$, give each blank a separate coordinate and impose the vanishing of all three-rowed minors. Call the resulting affine scheme over $\mathbb Q$ its completion scheme. We require a specified identity block of size two, so every geometric solution has rank exactly two.

**Theorem.** Given a smooth projective geometrically integral curve $C/\mathbb Q$ and any positive integer $B$, one can effectively construct a binary partial matrix whose completion scheme $Z$ is isomorphic to a nonempty open $U\subset C$ with the following properties.

* Every closed point of degree at most $B$ belongs to $U$. This includes all such points even when there are infinitely many.
* For every finite extension $L/\mathbb Q$ and every list of positive degrees $d_1,\ldots,d_s$, the maximum of
$$
 [L\mathbb Q(x_1)\cdots\mathbb Q(x_s):L]
$$
over distinct closed points of the respective degrees, allowing all embeddings and taking zero for an empty choice set, is identical on $C$ and $Z$.
* In each degree, the count of points with residue field linearly disjoint from $L$ is identical on the two schemes, counting an infinite set as infinite.

The construction is unconditional. In particular it needs no algorithm for finding the rational points of a high-genus curve. It preserves the whole low-degree scheme of solutions in the sense of the open immersion, with no auxiliary free parameters. The distinction from an existential reduction is significant since auxiliary affine coordinates can introduce points over many extra fields.

## 2. Keeping all small degrees in an affine chart

Increase $B$ to at least $2g$, where $g$ is the genus. Find a closed point $P$ of degree greater than $B$. For existence take a nonconstant map to the line and pull back a closed point of the line of degree greater than $B$. Any point of the fibre works. This is effective by factoring finite fibres. Compute a presentation of $C\setminus\{P\}$ with regular coordinate functions, for example by embedding with a sufficiently large multiple of $P$ and using the affine chart complementary to its defining hyperplane. Riemann–Roch gives very ampleness in degree at least $2g+1$.

Every nonconstant function $f$ regular on this chart has a pole at $P$ and no other pole. Hence its degree as a map to the line is at least $\deg P>B$. This applies to **all** nonconstant intermediate polynomial expressions in a presentation, irrespective of cancellation.

We will repeatedly choose a positive integer $c$ such that a finite list of functions $c+f_i$ have no zero of degree at most $B$ on the chart. Constant functions exclude at most finitely many integers. For nonconstant functions use Hilbert irreducibility with integral specializations, simultaneously for the maps $-f_i$. One may use the Galois closure of the compositum over $\mathbb Q(t)$ and specialize with full Galois group away from the branch locus. Each original fibre remains a single point of the original degree. Positive integers can be used by Hilbert irreducibility with approximation at the real place, or by choosing the sign of an unbounded family after including both $f_i$ and $-f_i$ in the list. Search by increasing positive integers, testing constant exceptions and factoring the zero divisors of the other functions. The search terminates. This step avoids having to enumerate the small-degree points.

## 3. Arithmetic with units and no free variables

Clear denominators in the presentation. Express its polynomial equations by straight-line addition and multiplication gates and constants zero and one, moving negative terms to the other side. Introduce variables for intermediate results, with their defining equations. The scheme is unchanged since these variables are uniquely determined. All the variables $x$ thus denote regular functions on the chart.

For each variable choose a positive integer $c_x$ by §2 so that $x+c_x$ avoids zero at all protected points. Represent $x$ as $x^+-x^-$ with $x^-=c_x$ pinned and $x^+$ a unit. This replaces the chart by an open subscheme. For zero identify the two labels and for one require $x^-+1=x^+$. Every positive integer pin is built by repeated additions of one, whose intermediate values are units over $\mathbb Q$.

Addition and multiplication now ask for equalities of sums of units, respectively
$$
 x^++y^++z^-=x^-+y^-+z^+,
$$
$$
 x^+y^++x^-y^-+z^-=x^+y^-+x^-y^++z^+.
$$
Name each product by its defining gate. Equalities of variables are handled by the same expansion of differences. Start the two sums in each equality with the **same pinned** positive integer $c$, taking it by §2 for the finite list of partial sums on both sides. All new intermediate sums can then be required to be units. Identify the final labels. The equations are equivalent by cancellation, and every added variable is uniquely specified. Every function used in choosing shifts is polynomial on the original chart before any inversion.

Consequently the scheme of unit labels with addition, multiplication and one pins is exactly an open subscheme containing all protected points. This is a scheme assertion over every commutative $\mathbb Q$-algebra. Localization enforces invertibility and all named variables are eliminated by their defining identities.

## 4. The binary matrix

We include the full coordinate construction to keep track of uniqueness over rings. Anchor the top left block at $I_2$. The remaining matrix entries are the pairings of the two coordinates in each row and column against one another. Indeed the bordered three-rowed minor with the anchors gives exactly this equality, and conversely these pairings factor the matrix through a free module of rank two. Thus this description holds scheme-theoretically.

Pin coordinates by pairing with the anchor vectors. Make the fixed row and column $(1,1)$ in this way. Make $(1,-1)$ in either orientation by pinning its first coordinate to one and its pairing against the opposite $(1,1)$ to zero. The same prescription with the second coordinate pinned gives $(-1,1)$. A row $(-1,0)$ is forced by its second coordinate zero and its pairing with $(-1,1)$ equal to one. Similarly force a row $(0,-1)$ using $(1,-1)$. All prescribed matrix entries are binary.

For each label introduce a row $R=(x,1)$ with second coordinate pinned. Pin its first coordinate when a one is required. The following instructions use fresh vectors for each label. A zero coordinate is always pinned. All other pairings mentioned in the list are set to one except where explicitly set to zero.

1. Pair $R$ with a column $U=(u,0)$. This forces $x$ to be a unit with inverse $u$.
2. Give a row $D$ zero pairing with $(1,-1)$ and unit pairing with $U$. Then $D=(x,x)$. Pair $D$ with a column $V=(0,v)$, giving $v=x^{-1}$.
3. Give a column $K$ unit pairing with $(-1,0)$ and zero pairing with $R$, so $K=(-1,x)$. Pair a row $Q=(0,w)$ with $K$, giving $w=x^{-1}$.
4. Give a column $J$ zero pairing with $(1,-1)$ and unit pairing with $Q$. Then $J=(x,x)$. Pair a row $P'=(t,0)$ with $J$, giving $t=x^{-1}$.

Thus a fresh row coordinate can be forced to $x$ by unit pairing with $U$ or $V$, and a fresh column coordinate by unit pairing with $P'$ or $Q$. To impose $xy=z$ use zero pairing of a fresh row $(x,z)$ with a fresh column $(y,-1)$, pinning the latter second coordinate by the fixed signed row. For $x+y=z$ introduce labels $u,v$ with $uz=x$, $vz=y$, and give a fresh row $(u,v)$ unit pairing with $(1,1)$. These labels are uniquely determined units.

All remaining entries are forced by the anchor identities. The forward and inverse maps on coordinates use only polynomial operations and inversion of required units. This proves the claimed isomorphism, including in the presence of nilpotents on a test algebra. It also proves the construction is effective.

## 5. Why the same matrix works for all degrees

In each degree $d>B$ a point on $C$ gives an actual degree-$d$ line bundle. By Riemann–Roch the complete linear system is base-point-free with at least two sections. As in [§3 of the closed-point theorem](Arithmetic.md), there is a degree-$d$ map to the line. Hilbert irreducibility gives infinitely many degree-$d$ points disjoint from any specified finite extension. A finite deletion does not affect this assertion. If there is no point of that degree, the open cannot have one either. This proves the counting assertion.

For the mixed maximum keep unchanged the low-degree choices in a maximizing tuple on $C$. Starting with $L$ and all their residue fields, replace the high-degree choices one at a time by points of $U$ disjoint from the entire compositum so far, avoiding repeated points. Each step multiplies the degree by the full prescribed degree, at least the contribution of the original point. The reverse inequality follows from inclusion. If there were no tuples on $C$ there are none on $U$. This proves the theorem. $\square$

**Consequences.** The [finite description and eventual growth law](Arithmetic.md) now hold on these completion schemes with exactly the same maxima and growth ratios as on the original curves. Under the finiteness and effective general-type hypotheses stated there, those maxima are computable from the original curve data. The construction of the matrix itself has no such hypotheses.

Applied to the [K3 family](Geometry.md), this gives binary partial matrices whose smooth completion curves have pairwise geometrically nonisogenous elliptic compactifications of rank at least 18. Every rational point of each compactification corresponds to a unique rational completion. A single matrix can retain all points through any prescribed degree bound. The construction asserts no uniform bound on matrix sizes across the family.

## 6. The inverse problem in dimension at most one

**Corollary.** Given any partial matrix over a number field $K$ and a rank bound, suppose the scheme cut out by the specified entries and the rank minors has dimension at most one. With no promise about how the matrix was made, the finite lists of [the closed-point theorem](Arithmetic.md) exist for its completions, and the mixed maximum formula and eventual ratio hold. Under hypotheses S and V of that theorem one can compute these data from the input. No smoothness, irreducibility or anchor block is required.

Indeed pass to the reduction, set aside the finitely many isolated, singular and intersection points, and treat the remaining smooth integral curves separately. Each is an open of its smooth projective model. If $F$ is the algebraic closure of $K$ in the function field, this model is a geometrically integral curve over the number field $F$. In detail, normalize its projective closure. Its ring of global regular functions is $F$, so the model factors through $\operatorname{Spec} F$, and geometric integrality follows from regularity of the function field over $F$ in characteristic zero.

For degree $d$ over $K$ use this component only if $[F:K]$ divides $d$, and apply the theorem over $F$ in degree $d/[F:K]$. Delete the missing boundary points from its exceptional set. All infinite families with prescribed disjointness survive finite deletion. Regard each field label over $F$ as an extension of $K$. A residue field containing that label contains it over $K$, and the lifting assertion for an arbitrary finite extension of the label is unchanged. Take the union of the finite lists, adding the set-aside points of the required degree as exceptions. These are exactly the two properties used in the mixed maximum and eventual ratio proofs. The stronger ratio bound for high genus is not needed here.

Reduction, component decomposition, normalization, the boundary and constant fields are computable by polynomial algebra over number fields. Beyond the finitely many boundary and exceptional degrees the component lists use just the index and genus rule over their respective constant fields. Thus the conditional algorithm returns a finite description for every degree, including the empty scheme and zero-dimensional cases. $\square$
