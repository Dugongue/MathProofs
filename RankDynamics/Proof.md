# A single periodic square lattice for all compact orthogonal actions of the permitted types

A matrix on a lattice has finitely many row and column types at each site. Each row uses columns at its site or at adjacent sites, by the same rule everywhere. For a list of unit vectors $u_j$ in dimension $r$ consider
$$
D(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|.
$$
A Gram space records all pairwise inner products of minimizing lists, with the product topology. We take fibres of **one fixed entry** of the Gram matrix. The input to the fibre operation is a real number. Neither the lattice nor its coefficients depend on that input.

**Theorem 1.** Fix $k\ge1$, let $l$ be the first even integer greater than $k$, and put $b=2l+1$. There is one translation invariant matrix on $\mathbb Z^2$ with the following properties.

* Every column has Euclidean norm one and at most 67 nonzeros. Every row has at most two nonzeros. All entries lie in a finite set of nonnegative rationals independent of $k$. The minimum is $1/4$ in each dimension from $b$ to $b+k$.
* In dimension $b+k$ a marked frame of $b$ columns is orthonormal on every minimum. Fix it to the first standard vectors. Among the nonempty fibres of one Gram entry the resulting spaces with their residual $O(k)$ action realize precisely the nonempty compact metrizable $O(k)$-spaces whose point stabilizers are full pointwise stabilizers of linear subspaces of $\mathbb R^k$. Actions are continuous and realization is by equivariant homeomorphism.
* For every nonempty compact metrizable $B$ with closed filtration $B_0\subseteq\cdots\subseteq B_k=B$, a value of the same entry gives exactly this filtration of Gram spaces in consecutive dimensions $b,\ldots,b+k$, up to homeomorphisms respecting inclusions. In particular **one matrix for dimensions five and six realizes all compact metrizable pairs**.

The spatial translation action is on the full system. A nonzero value of the observed entry selects an origin. There is no effectiveness requirement on this real number.

The geometric input is *Orthogonal actions and arbitrary rank filtrations in one two-term matrix*, Sections 2–5. There the matrix depends on the space and constraints can have arbitrary locations. Here even the spatial incidence pattern is fixed. For perspective, [Aubrun and Sablik](https://arxiv.org/abs/1602.06095) treat simulation of effective subshifts with a finite alphabet. We use continuous states with rational polynomial constraints and require uniqueness of auxiliary choices, including at points of lower rank.

## 1. A local implementation principle

We detail the parts of the geometric input needed to pass to a lattice. At each cell use a frame
$$
e_0,\ldots,e_l,P_1,\ldots,P_l
$$
and identify corresponding frame vectors along edges. Use $H$ for the remaining $k$-space. A vector register in the closed unit ball of $H$ is stored by the unit
$$
U=\sqrt{1-\|v\|^2}\,e_0+v.
$$
It suffices to impose orthogonality to the other frame axes and nonnegative projection on $e_0$. Thus the register is uniquely stored, including zero. Its scalar products are read by subtracting the product of the $e_0$ coordinates from the unit products. Scalar registers in $[-1,1]$ are stored by the units $p e_1+\sqrt{1-p^2}\,e_2$. In particular their values are Gram entries.

The cited comparison and arithmetic constructions impose polynomial equations and weak inequalities with rational coefficients in the scalars and inner products of vector registers. All extra units are determined continuously and equivariantly. The key point for dimension changes is that the unwanted components in a comparison block have Gram matrix $(1-c^2-s^2)I_l$, which has rank at most $k<l$ and hence vanishes. Thus no extra directions appear. Scalar registers can be freely assigned before imposing the tests. For any finite disjunction of closed basic conditions one can use a zero test on the product of violations of the alternatives. For each alternative sum the squares of its equation errors and of the negative parts of quantities required nonnegative. Absolute values have unique nonnegative square roots of squares. Scale to bounded ranges throughout, or clear denominators and average signed monomials. A conditional copy of two vectors uses vanishing squared distance. No choice of a witness to a disjunction is introduced.

A fixed finite list of cell and neighbor tests therefore has an implementation with finitely many types. Copy needed neighbor units into a cell by unit equalities and perform every remaining comparison there. Frame alignment uses such equalities too. To recall the normalization, an inequality on a pairwise product at a fixed rational threshold $c$ strictly between the endpoints is obtained as $\|aX+dY\|\le1$, where $a^2+d^2+2cad=1$. Rational parametrization through $(1,0)$ gives either sign of $ad$ with $|a|,|d|\le2$. Equality and opposition use $\|2X\mp Y\|\le1$. Use positive and negative copies in pairs, one pair per occurrence, with a spare pair if necessary. Force opposition within pairs and from a positive copy to the next negative copy along a finite chain. Allocate occurrence slots by relative position and type. Thus the signed coefficients become nonnegative and each column occurs at most three times. Fill its squared norm to 16 by expressing the deficit as four rational squares, replacing each by sixteen copies of the square of one quarter of its root as singleton rows. Include a unit singleton before filling, on its own copy slot. Divide by four. This uses only finitely many coefficients uniformly, since the comparison construction uses a fixed rational list even when the number of tests varies. Each logical satisfying assignment has exactly one lift once the frame is fixed. The same prescription at each site is translation invariant.

## 2. A fixed instruction set

After fixing the frame, write $G=O(k)$. Every space in the theorem embeds equivariantly as a closed invariant subset of
$$
K=\bigl([-1,1]\times\overline{\mathbb B}(H)\bigr)^{\mathbb N}.
$$
Indeed invariant scalars separate orbits. At $x$ any unit-ball vector fixed by the stabilizer defines an equivariant function on the orbit, and extension to the whole space followed by averaging gives a continuous equivariant vector function with that value. One can extend coordinates and project radially before averaging. The stabilizer hypothesis makes these functions separate points of a single orbit. Second countability gives countably many separating functions by covering the complement of the diagonal in the square. Compactness gives the embedding.

The scalars and the inner products of all pairs of vector entries separate $G$-orbits of $K$, since a Gram isometry extends orthogonally. Hence every closed invariant subset is specified by countably many weak rational polynomial inequalities on these coordinates. In the countable product of invariant coordinates exclude open rational balls on finite coordinate lists covering the complement of the compact image. Taking the inverse image recovers exactly the subset by invariance.

An instruction stream can test any such list. A head starts at zero on a one-sided row of input cells carrying the sequence in $K$. It moves one step in either direction or stays put and can save a vector in a register, read its product with the current vector, or read a scalar. Left moves at zero may be taken to stay put. Include scalar instructions for constants zero and one, copying, negating, multiplying, halving, adding when the result lies in range and testing nonnegativity. A failed test or overflow has no successor. A fixed finite number of registers suffices. Clear denominators of each polynomial, repeat signed monomials with multiplicities, and divide each term by the same power of two at least the total multiplicity before adding. Every partial sum then stays in range. One register holds the sum, another the running monomial and a third the next factor. The instruction sequence itself specifies every movement and repetition. No scalar input is expanded in digits. Pad with idle steps for a finite list.

## 3. Removing the spatial boundary

Choose an integer $m$ large enough to assign each instruction one distinct digit from $0,2,\ldots,2m-2$ in base $2m$. For current code $z$ and next code $z'$ impose
$$
0\le z,z'\le1,\qquad 2mz=d+z'.
$$
The possible intervals of $z$ are disjoint. An infinite execution starting with the code of a stream therefore reads exactly that stream. This relation is a finite union of closed polynomial tests.

Give each lattice site two labels in $\{-1,0,1\}$. The first is constant vertically and across a rightward edge the allowed pairs are
$$
(-1,-1),\quad(-1,0),\quad(0,1),\quad(1,1).
$$
Use the transposed rule for the second label, with time increasing upwards. At a joint zero the observed scalar is $(1+z)/2$ with $z$ the initial code. Elsewhere it is zero. Thus specifying this entry in $[1/2,1]$ at the origin fixes both axes and the code. The active cells are exactly the closed upper right quadrant.

On the bottom active row let the input sequence be free. Copy the input upwards unchanged. At time zero put the head at the corner, with the prescribed code and all work registers zero. All other head fields are zero at cells without a head. Make the next row by the deterministic head rule of Section 2. More explicitly a head decodes one digit and specifies a destination offset in $\{-1,0,1\}$ together with its updated registers and shifted code. The next head at a cell is present exactly when a predecessor sends to that cell. Require at most one sender, and copy its data. Treat the boundary as in Section 2. This uses a fixed finite neighborhood, reducible to adjacent copies by a fixed choice of routes. Rejection is forbidden. Every inactive cell has default zero data except for its labels and frame. The unmarked all-inactive pattern exists by using constant negative labels. It gives cost $1/4$ already in the frame dimension, and the singleton gives the lower bound.

Induction on time shows that the marked system has exactly one history for each input passing every test. Conversely every such input gives that history. Projection to the input is a continuous equivariant bijection from a compact space to a Hausdorff space, hence a homeomorphism. Necessity of the stabilizer condition on any fibre follows because the stabilizer fixes precisely the list of residual components pointwise. The fixed space of that subgroup is their span, so the total rank equals $b$ plus its dimension.

Finally, for $B_0\subseteq\cdots\subseteq B_k$ use the compact space over $B$ of orthogonal lists of $k$ vectors with lengths at $x$ given by continuous functions into $[0,1]$ vanishing exactly on $B_0,\ldots,B_{k-1}$ respectively. Use one for an empty set. This is an admissible action, with one orbit over each $x$. Its residual span has dimension the first $j$ with $x\in B_j$. Equal Gram data identify exactly the orthogonal orbits. A configuration in the top dimension belongs to the Gram space at dimension $b+j$ exactly when its rank is at most $b+j$, since the minimum is common. Compactness now identifies all inclusions at once. $\square$

### Uniform coding

The construction can even use a single fixed schedule of movements and arithmetic. Enumerate every rational open ball on every finite list of invariant coordinates. In the instruction stream for each ball replace its final sign test by either that test or an idle step. Reset the work registers before the next computation. Each binary choice of exclusions gives an entry value varying continuously and injectively with the choices, since distinct digits have disjoint ranges. The resulting Cantor set of parameter values is independent of the compact space. Empty fibres are allowed in this parameter set.
