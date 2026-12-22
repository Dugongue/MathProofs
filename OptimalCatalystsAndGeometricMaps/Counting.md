# Optimal integral tensor catalysts encode entire sets of computations

At the group lower bound every auxiliary tensor has an intrinsic finite list of integer contents. These lists are exactly the primitive diagonal solutions. Counting them up to reciprocal duality is #EXP-complete, even with guaranteed feasibility at three times the bound. Without this last identification the hard instances have exactly two lists per accepting computation. We count actual coefficient multisets, not reduction maps.

We use the integral tensor setting of [Ganz](https://hexagonmath.org/2612.03148v1), [the simultaneous cut proof](../IncidenceAndCatalystLaws/Products.md), [the group bound](../CatalystBoundsAndGeometricRealizations/Saturation.md) and [the three-response counting theorem](../ThreeResponsesAndTreeConsistency/Triangle.md). For the distinction between catalytic and assisted transformations see also [Arithmetic Tensor Geometry, Section 4.1](https://hexagonmath.org/pdf/2612.04265v2).

## 1. Intrinsic data at equality

Use the ladder construction of Saturation, Theorem 1. A finite abelian group $G$ has generating steps $g_j$ and nonempty lists $D_j\subseteq\{-1,0,1\}^d$ projecting to $g_j$ under a given homomorphism $\pi$. Write $s=|G|$. For each coordinate take two distinct primes, disjoint across coordinates, with $m$ their total product. Each test has a ladder with two unit paths and one rung per choice $u$, of weight $h$ with valuation vector $\iota(u)=(u_i,-u_i)_i$ **relative to** $m$. Identify one initial vertex of the first paths. Write $W$ for the sum of the weighted edge tensors $a_e\otimes b_e\otimes a_e$ with endpoint differences and separate middle labels. Write $r$ for the number of vertices minus one.

A solution is an integral restriction
$$
 W\otimes C\longrightarrow m\Delta_r\otimes C
$$
by three linear maps, with grouped slots, unit diagonal $\Delta_r$ and nonzero integral $C$ of middle flattening rank $s$. Lower rank is impossible. In the rational middle contraction space of $C$ use the lattice of contractions by integral covectors. On each rational line of least positive matrix rank choose the primitive lattice generator up to sign. Its **content** is the positive gcd of its matrix entries.

**Theorem 1.** For every solution there are exactly $s$ such lines, forming a basis of the contraction space over the rationals. The primitive generators have identical Smith invariant factors after dividing each matrix by its own content.

**Proof.** We spell out the equality step in the proof of Products, Theorem 1. After restriction to saturated outer supports, the two outer maps are rational isomorphisms. Put $q$ equal to the minimum positive contraction rank. For each output position $a$, pulling back $m E_{aa}\otimes N$ for a rank-$q$ contraction gives
$$
 h_e a_e a_e^t\otimes N'
$$
with one unique edge and another rank-$q$ contraction. Integral lattice membership is preserved, by the edge coefficient isolation in that proof. Rank-$q$ contractions are partitioned by their emitted edges on every finite word of output positions. Representatives of different types are linearly independent, since a first distinguishing edge splits a minimal dependence. The same argument gives a direct sum of their spans. Indeed a shortest dependence among an internally independent selection from each type must involve different types. Until the first distinction all updates are injective linear maps on the selected span, and at the distinction independent edge matrices split the dependence into shorter ones.

The strongly connected component supplied by the cut proof for the rung tests has at least $s$ types by the covering walk in Saturation. Thus every type lies in it and spans one line. Every nonzero rational multiple remains in that type. This proves the basis assertion.

On a transition $i\to k$ of this component use the primitive generator $N_i$. Its update is an integral multiple of $N_k$. Consequently for every $1\le l\le q$, writing $\delta_l$ for the gcd of size-$l$ minors,
$$
 h_e^l\delta_l(N_k)\mid m^l\delta_l(N_i).
$$
Indeed the outer maps are integral, and the endpoint difference and the output unit are primitive, so the assertion follows by Cauchy–Binet. On every directed cycle the relative valuation increments sum to zero by Products, Theorem 1. Multiplying the divisibilities around the cycle forces equality on each edge, for every $l$. Dividing by the $l$th power of the equality for $l=1$ shows the normalized determinantal divisors agree throughout. This is exactly the Smith assertion. $\square$

**Theorem 2.** Divide all contents by their common gcd and forget their order. The resulting multisets for arbitrary solutions are precisely the multisets of positive weights of diagonal solutions of length $s$ with gcd one. They are in bijection with integral potentials
$$
 P:G\to\mathbb Z^d,\qquad P(x+g_j)-P(x)\in D_j
$$
modulo translation of the argument and addition of a constant vector. In particular the weights are distinct.

**Proof.** For a potential use the exponents $\iota(P(x))$ shifted to have minimum zero in each coordinate. This gives a diagonal solution by the tree construction in Saturation, Theorem 1. Its minimum contraction lines are the individual diagonal positions and the primitive lattice generators have the stated contents.

Conversely on each selected edge $i\to k$ Theorem 1 gives $h_e c_k=m c_i$ for contents $c_i$. Hence the negative valuation vectors change by exactly the relative increments. All other prime valuations are constant, and paired valuations have constant sum. Project the first entries of the negative pairs by $\pi$. The covering walk traverses every translated labelled edge, with a unique state at each element of $G$. Thus the first entries give a potential $Q$. To obtain the positive valuation convention take $P(x)=-Q(-x)$, whose increments are again allowed. Minimum-zero normalization exactly removes the common gcd. Conversely from any resulting multiset the projection of the first entries of its valuations labels all its elements up to a common translation, since $\pi P(x)-x$ is constant. This proves injectivity and distinctness. $\square$

Define the reciprocal of a primitive multiset by replacing $c$ with $L/c$ for its lcm $L$. This is again primitive. On potential classes it acts by $P(x)\mapsto-P(-x)$.

**Theorem 3.** Counting these intrinsic multisets, either directly or modulo reciprocal, belongs to #EXP on structured inputs with binary cyclic orders. The same holds for the diagonal version.

**Proof.** Fix $P(0)=0$. Every entry has absolute value at most $s-1$ by simple directed paths. Guess a full table with fixed length unique signed encodings. Check all increments and require lexicographic minimality among all translations recentered at zero, also testing the reciprocal when requested. Exponentially many operations on exponentially large tables still fit single exponential time in the input length. Each orbit has exactly one minimal table. Apply Theorem 2. $\square$

## 2. Encoding functions on partially visible inputs

**Theorem 4.** Given a dependency quantified Boolean formula in CNF with any number of response bits, one can construct lists in polynomial size whose potential classes consist of exactly two copies of the set of winning response tuples, interchanged by reciprocal. The group has exponent dividing six.

**Proof.** A response is a Boolean function on its prescribed subset of the universal bits. Compile the matrix into a deterministic circuit with binary gates, input nodes for universal and response bits and a designated output required to be one. Wires can be read repeatedly. Always add a dummy universal bit ignored by every response, and include its own unused input node, so the color alphabet is nonempty even for a contradictory constant output. Use distinct addresses for the nodes in a binary address block of logarithmic length, padding to a power of two with forced zeros.

Let $A$ be the binary vector space of universal bits and address bits. A site $(x,a)$ carries a color consisting of the address $a$, the output bit of that node and two input bits. Unused inputs are zero. Impose the gate truth table locally and require output one at the designated node. There are polynomially many colors. Require these conditions.

1. The address must be correct. At a universal input the node value equals the corresponding bit of $x$.
2. For every wire from address $a$ to address $b$, along the address step $a+b$ require the output at the source to equal the appropriate input at the target whenever the source address is $a$. Impose this also with endpoints reversed.
3. Along a universal bit flip, require equality of the response output at every response address that cannot see that bit.

These give exactly the winning tuples. Invariance under individual invisible flips is equivalent to factoring through the visible bits. All gate inputs and outputs are then unique. The wire and flip relations are symmetric. We implement the absolute site tests of item 1 by differences alone.

Take $G=A\times\mathbb Z/3$ with last generator $f$. Use the three layers of [Saturation, Theorem 2](../CatalystBoundsAndGeometricRealizations/Saturation.md), including all coordinate flips and all wire directions as horizontal steps $h$. Use the indicated binary relations on mixed edges $h+f$, intersecting coincident requirements. Give each binary site coordinate one integer potential coordinate projecting modulo two. On step $h$ and $h+f$ use arbitrary signs on the support of $h$, zero elsewhere. On $f$ all these increments vanish. Each support has logarithmic size at most, so these lists remain polynomial. Each integer coordinate depends only on its own bit by the other flips and $f$. Its two values differ by one. Thus by translations of argument and value there is a unique horizontal normalization in which the potential on these coordinates is the binary site itself.

Recall that the marker changes around $f$ in the cited construction are $R=(1,0), M=(-1,1), B=(0,-1)$ in some cyclic order common to every site. Along each mixed flip $h+f$ restrict the $R$ option as follows. Its red basis label is a color. If the increment on the flipped coordinate is $+1$, require the color to satisfy the corresponding test of item 1 for bit one. If it is $-1$, require the test for bit zero. An address bit tests that bit of the recorded address, and a universal bit tests only the node reading that bit. Other colors in the latter test are unrestricted. There are no additional restrictions on $M,B$.

In order $R,M,B$ the mixed $R$ label is the destination color, so this imposes item 1 exactly. The proof of Saturation, Theorem 2 shows that after fixing the starting layer and an additive constant the three color potentials are exactly zero, the red basis vector of the site color, and its blue counterpart, in that order. Thus no multiplicity remains in this orientation. Conversely every valid coloring gives these potentials. Reciprocal preserves all lists because the difference on an edge is copied from the oppositely located edge in the same direction. It reverses the cyclic order, which translations cannot do. This pairs the two orientations bijectively without fixed classes. $\square$

**Theorem 5.** Counting the primitive content multisets modulo reciprocal is #EXP-complete under parsimonious reductions, even with guaranteed feasibility at rank at most $3s$. Counting without reciprocal identification is #EXP-complete under polynomial-time metric reductions. In particular it is NEXP-hard to distinguish exactly two such multisets from at least four, even with a supplied description of one optimal diagonal solution by a polynomial-size circuit on state indices.

**Proof.** Use the parsimonious three-response theorem cited above. To guarantee feasibility, apply Saturation, Theorem 4 with a second system using the ordinary bit potentials, the three marker layers and a constant color, ignoring all color tests. All increments of that second system can be listed in polynomial size by the same support bound. In a solution at equality the added marker coordinates must be constant, by the forward and reverse tests there. Thus extension induces a bijection on potential classes commuting with reciprocal. Theorems 2–4 give the first assertion. For the second divide the resulting count by two.

For the last assertion add a response bit with empty view selecting either the original test or a default branch on which all other response values must be zero. This adds exactly one winning tuple. The default coloring is evaluable by a polynomial circuit at any site by ordinary gate evaluation, with the unused inputs fixed. Use the forward potentials. For primitive normalization one needs to know which basis coordinates occur. To make this explicit, for the default branch the set of possible local gate values could itself require a satisfiability test. Instead supply a diagonal solution without primitive normalization, translating all paired exponents by a fixed bound of two to make them nonnegative. The exponents before translation lie between minus one and one in the displayed construction. Multiplication of the specified prime powers has polynomial bit cost per position. Common scaling does not affect the restriction or optimality. The default gives two primitive lists before reciprocal identification, and any further winning tuple contributes two more. $\square$

These counts concern intrinsic integer data. They do not classify arbitrary auxiliary tensors up to isomorphism or count all choices of integral maps.

## 3. Counting up to integral change of bases

**Theorem 6.** Restrict catalysts to diagonal tensors of format $s\times s\times s$ with nonzero entries and gcd one, or to their integral unimodular orbits. Counting their integral isomorphism classes at the group bound is #EXP-complete under metric reductions. Identifying each class also with its reciprocal gives parsimonious completeness.

**Proof.** Unimodular changes in the middle preserve the contraction lattice. Those in the outer slots carry its minimum-rank lines bijectively to one another and preserve matrix contents by divisibility in both directions. Thus an isomorphism preserves the multiset of absolute weights. Conversely equal multisets give an isomorphism by a simultaneous permutation and sign changes on one slot. Restriction with return of the catalyst is invariant under these changes by composition with their inverses on the input and the changes themselves on the output. Hence reciprocal on positive representatives is well defined on classes, and both conclusions follow from Theorems 2, 3 and 5. $\square$
