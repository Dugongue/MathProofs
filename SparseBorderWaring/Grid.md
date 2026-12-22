# A smoothable algebra whose length counts a polynomial-space output

Work over an algebraically closed field of any characteristic. A divided-power monomial $X^{[\alpha]}$ reads the coefficient of $x^\alpha$. Multiplication by $x_i$ on functionals lowers the index by one without a scalar. We call these operations contractions. Products on disjoint variable sets denote tensor products. We omit brackets for squarefree monomials.

**Theorem.** Given a polynomial-space decision with acceptance bit $\chi$, a polynomial-time construction gives a list of homogeneous divided-power monomials and binomials with unit coefficients. The contraction span is the dual of a smoothable local algebra of length $K-\chi$, with $K$ explicitly computable. Each generator is squarefree or has two terms of the same exponent pattern with one square each. Degrees can vary across the list.

For an integer output $0\le w<2^q$ computable in polynomial space with a known polynomial bit bound, the length can instead be $B+w$ with $B$ polynomial-time computable. The [border rank application](Border.md) uses the list directly, without printing its full contraction span.

We use the tape encoding of [Huang, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) and the all-assignment clock of [Exact thresholds](../IntegralDerivativeGeometry/Threshold.md). We alter the transitions to make each edge accessible by a family of points. The cost of smoothing is an explicit extra space of quadratic functionals.

## A forest with two kinds of edges

Use $m\ge2$ binary tape cells and polynomially many controls including the head position. A horizontal rule changes control while requiring and preserving bit $b$ at cell $i$. A vertical rule in a private control $h$ flips bit $b$ to $1-b$ at cell $i$ without changing control. No control has two vertical rules.

From start $s$ on blank tape, write the input, run the decision and clean the tape on acceptance, reaching a distinguished sink $t$ on blank tape. Reject elsewhere. Enforce determinism and termination from every control and every tape. Before converting to the two types, attach a binary clock of polynomial width, larger in capacity than the number of configurations of the original decider. On each simulated step increment it with an acyclic carry scan, halting on overflow. Initialization and cleanup are acyclic. From an internal substep on malformed data, the computation either stops or reaches a boundary in bounded time. Every further complete simulation step strictly increases the clock until exit. Fixed alphabet and multiple tracks can be implemented by fixed-length bit codes and finite sequences of single-cell steps. Invalid codes may halt. Addresses and constant input writes need polynomially many rules.

Replace a preserving rule by two horizontal steps with a private intermediate control. Replace a changing rule by four steps. Enter $h$ on the old bit, flip there, leave $h$ on the new bit for a private control, and go to the destination on that same new bit. Private controls are new per rule. At $h$ the two possible bits specify different actions. These subdivisions preserve determinism and termination including on arbitrary initial private configurations.

The full configuration graph has one sink per undirected component since the eventual sink is constant along each edge. Each component is a tree since every nonsink has exactly one outgoing edge. The blank $s,t$ configurations are connected exactly on acceptance. When connected their distance is even since the trajectory consists of even subdivisions. Let $v$ be the number of controls **including** one additional isolated control $r$ and $e$ the number of rules after subdivision, before any closing path.

## The list

Write $X_{i,0},X_{i,1}$ for the pair of dual variables at position $i$, and $Z_u$ for the dual variable of control $u$. Write $R$ for the product of all $2m$ tape variables, $R_i$ for the product omitting cell $i$, $R_{ij}$ for the product omitting both cells, and
$$
 Q_i=X_{i,0}^{[2]}+X_{i,1}^{[2]},\qquad X_0=\prod_i X_{i,0}.
$$
Use these generators.

1. Pure tape generators $R$ and $Q_iR_i$ for all $i$.
2. For every control $u$, the missing-cell generators $Z_u R_j$ for all $j$ and $Z_u Q_i R_{ij}$ for $i\ne j$.
3. For each horizontal rule from $u$ to $u'$ use $(Z_u+Z_{u'})X_{i,b}R_i$. For each vertical rule use $Z_h(X_{i,0}+X_{i,1})R_i$.
4. The closing path consists of $(Z_s+Z_r)X_0$ and $(Z_r+Z_t)X_0$.

Let $V$ be the contraction span. Its orthogonal space in the polynomial ring is an ideal by contraction stability. The quotient $C$ has dual $V$ by finite-dimensional duality, since all sufficiently high degrees annihilate the list. It is graded local.

## Counting a basis

A squarefree tape subset can have zero, one or two literals at each cell. Call it full when it meets every cell. There are $4^m$ subsets and $3^m$ full ones.

* The pure part has all squarefree tape monomials and $Q_i$ times every subset outside cell $i$. Its dimension is $4^m+m4^{m-1}$. Different quadratic contributions have disjoint monomial supports.
* For each state take every squarefree tape monomial missing at least one cell and every $Q_i$ times a subset outside $i$ missing at least one **other** cell. Multiply by its state variable. The dimension per state is $4^m-3^m+m(4^{m-1}-3^{m-1})$.
* On full squarefree subsets each rule contributes one sum of endpoint monomials for each full choice outside its read cell. All $e3^{m-1}$ vectors are independent. Indeed fix the set of doubled positions. Rules there are disabled. Setting those positions to zero embeds the remaining graph into the configuration forest with those rules removed. Different doubled sets have disjoint vertex supports. Edge sums in a forest are independent over every field by leaf elimination.
* The closing vectors increase the dimension by $2-\chi$. In a tree, modulo the edge sums, the vertex vectors are alternating signs of one free generator. The path through the new vertex $r$ therefore costs two when the endpoints are disconnected and one when they are at even distance in a common component. In the latter case keep only the first closing vector.

These spaces exhaust the span. Contracting a state yields a pure functional. Contracting away the read cell of a transition leaves a missing cell. Contracting only at other cells gives a listed edge or a missing-cell vector. The closing path has no proper full subset. Quadratic generators have precisely the lower contractions already counted. Thus
$$
 K=4^m+m4^{m-1}+v\big(4^m-3^m+m(4^{m-1}-3^{m-1})\big)+e3^{m-1}+2 .
$$

## A family of points with tangent directions

Use a parameter $\tau$ and put $a=\tau^2$. The ordinary nodes have each tape coordinate zero or $\tau$. For every cell $i$ also allow its two coordinates to equal $(a,a)$ with all other cells ordinary. Only one cell at a time is allowed this exceptional value. State coordinates are zero. Each node carries its evaluation functional and some carry first derivatives along state directions. The tape subset of an ordinary node consists of the nonzero positions.

* At an ordinary node with a missing cell give all state directions. At a full ordinary node give exactly the horizontal edge directions $Z_u+Z_{u'}$ supported there in the basis above and any retained closing directions there. A direction means the vector of coefficients in the indicated state variables.
* At an exceptional node at $i$, if another cell is missing give all state directions. Otherwise give direction $Z_h$ for each vertical rule at $i$.

The horizontal and closing directions at any one ordinary node are independent by the basis argument. Vertical directions are distinct coordinate directions. The sum of one plus the number of directions over all nodes equals $K-\chi$, term by term in that argument. This description can use the unknown bit to choose a basis. The printed list never needs that bit.

At each node the local scheme of these evaluations and first derivatives has square-zero maximal ideal. It is smoothable by moving one point away from the node along each independent direction, keeping the node. The first differences divided by the motion parameter specialize to the directional derivatives. The disjoint union is smoothable over the algebraic closure of the fraction field.

## The limit

Write $E$ for evaluation in specified coordinates. Tensor products on different cells mean evaluations or their indicated linear combinations on the product. At an ordinary coordinate the functionals $E_0$ and $(E_\tau-E_0)/\tau$ limit to the constant and first coefficient. Applying these differences to any subset produces its squarefree dual monomial. They work with a fixed state derivative if it is available at every node used in the difference.

For the extra quadratic direction in a cell use
$$
 \frac{E_{a,a}-E_{0,0}-(a/\tau)(E_{\tau,0}+E_{0,\tau}-2E_{0,0})}{a^2-a\tau}.
$$
Its values on constants and linear terms vanish, on the two squares equal one, and on the mixed product equal $a/(a-\tau)$, which tends to zero. Higher powers tend to zero by substitution, also in characteristic two. Thus it limits to $Q_i$. Tensor with ordinary differences on any subset of other cells. For a state-decorated quadratic a different cell stays missing throughout, so the state derivative is always available.

Ordinary differences give every missing-cell state vector. For a horizontal vector take the same differences on its subset with its fixed direction. Every smaller subset either misses a cell or still has exactly the prescribed read literal and supports the same horizontal rule. For a retained closing vector every proper subset misses a cell.

For a vertical rule use the state derivative $Z_h$ and the cell difference
$$
 (E_{a,a}-E_{0,0})/a .
$$
Tensor with ordinary differences on the required outside subset. At the zero cell the state derivative is available by absence of that cell. At the exceptional cell either another cell is missing or the vertical direction is present by construction. The limit is the required sum of the two read literals times the outside monomial and state. This is why the forest basis kept **all** vertical edges, including those on full subsets with doubled cells.

For flatness map the polynomial ring over $k[[\tau]]$, with $k$ the ground field, to the product of the evaluation and state tangent algebras just described over the fraction field. Its image lies in the corresponding finite free power series lattice since all point and direction coordinates are integral. The image is a finite torsion-free module over the discrete valuation ring, hence free. Over the fraction field it has rank $K-\chi$ by the Chinese remainder theorem and independence of the directions. Every difference above is integral on polynomials, factors through the image and gives a functional on its special fibre. The independent limits span $V$ of that very dimension, so the special fibre is exactly $C$. Smoothability follows by closedness of the locus of limits of split algebras. Equivalently choose a basis of the free module and specialize its multiplication law in the orbit closure of the split algebra.

## One output, with a known additive constant

For bit $i$ of $w$ use the construction for $\chi_i=1-w_i$. Multiply every generator of this list by the same product of $i$ fresh squarefree variables. This tensors the quotient with $i$ dual-number algebras, multiplying its length by $2^i$ and preserving smoothability by taking products of smoothings. Use disjoint variables for different bits and take the union of the resulting lists. Their contraction spaces share only the constant, so the new length is
$$
 \sum_{i=0}^{q-1}2^i(K_i-1+w_i)-(q-1)=B+w.
$$

The quotient is the fibre product over the residue field of the local factors. This operation preserves smoothability here. In the space of algebra laws equipped with a character to the field, a smoothable local law with its unique character lies in the closure of split laws with a chosen character. Indeed over unital laws with fixed identity the scheme of characters is finite over the base, since each coordinate satisfies the monic characteristic polynomial of multiplication by its basis element. Its closed image from the closure of the marked split locus contains every smoothable law. A local law has just one geometric character. One can fix the identity in taking limits by a regular change of basis near the given law, since the unit is recovered by linear equations of full column rank there. The kernels of marked characters have local bases by projecting along the unit. On the common unit and the direct sum of these kernels take componentwise products with all mixed products zero. This varies regularly and is split for marked split inputs. It therefore smooths the required fibre product.

All lists have polynomial length and polynomial degrees. All constants in the dimension formulas have polynomial bit length. No basis of exponential size is part of the reduction.
