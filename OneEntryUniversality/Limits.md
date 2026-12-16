# Limits and ordinal heights of values in optimal tensor decompositions

Fix an integral tensor with a known minimum decomposition. How complicated can the set of values read from its other minimum decompositions be? Even for one binary tensor, with one integer supplied as a selector, the closure of the values can have any computable ordinal as its last nonempty Cantor–Bendixson stage. For grouped powers the stage follows an exact ordinal addition law. A separate application identifies uniform computation of graph Shannon capacity with an effective height bound on near-maximizing certificates.

## 1. The realization theorem

Use a rank-one term $x\otimes y\otimes z$ of a minimum integral decomposition. Its matrix is $M=xy^t$. A marked term has $M_{00}=1$. We read coordinates from the zeroth column. A change of signs can arrange $x_0=y_0=1$.

**Theorem 1.** There is a single binary three-way tensor $U$ with a known minimum integral decomposition and fixed coordinate positions for $e,b,d$. Fixing the first coordinate to $e\in\mathbb N$ and varying the marked term and minimum decomposition gives sets

$$
S_e=\{b/d\}\subseteq\mathbb Q\cap[0,1],\qquad d\ge1.
$$

They form an effective enumeration of all computably enumerable subsets of this rational interval containing zero. Given a program enumerating such a set one can compute a selector for it. Every integral triple $(e,b,d)$, including those excluded by the integral test, occurs after base change to each nonzero commutative local ring, where we read the entries themselves without dividing. The same holds modulo any integer greater than one.

For the grouped power $U^{[a]}$, mark a term at the all-zero pivot. Read the three coordinates separately in each slot by keeping the other indices zero. At prescribed selectors $e_1,\ldots,e_a$ the attainable vectors of ratios are exactly $\prod_j S_{e_j}$.

**Single-entry version.** Use [the single-entry construction](Pencil.md) for the relation $R(e,b,d)$ below. In its tensor $T(e)$ the prescribed integer now occurs in the input. Since every selector admits $(0,1)$, the flattening bound is always attained, and searching for a decomposition at that length terminates. The unique pivot term, normalized to positive pivot, reads $3b,3d$ from its column. Their ratio gives the very same $S_e$ across minimum decompositions. Every specified integer pair scaled by three is attainable locally. This last assertion is only an inclusion. The arguments about $S_e$ use no uniqueness over local rings. For clarity the power assertions below use the fixed binary model, for which we prove the required product formula directly.

### Proof for the fixed binary model

Enumerate programs printing pairs of integers. Define $R(e,b,d)$ by accepting $(0,1)$ for every nonnegative selector and also every pair printed by program $e$ with $0\le b\le d$ and $d\ge1$. This is one computably enumerable relation over the integers. By the [Davis–Putnam–Robinson–Matiyasevich theorem, as in Poonen, Theorem 6.4](https://math.mit.edu/~poonen/papers/aws2003.pdf), write it as $\exists w\ f(e,b,d,w)=0$ over the integers. Use the equation

$$
(2t-1)(3t-1)f(e,b,d,w)=0.
$$

Neither auxiliary factor vanishes integrally. Over a local ring at least one of 2 and 3 is a unit, so a choice of $t$ works for every triple. Apply the Chinese remainder theorem for composite moduli.

Here is a direct proof of the matrix construction used in *Optimal binary tensor decompositions and Hom incidence on a fixed curve*. Present the equation by addition, subtraction, multiplication and equality gates with a unit wire $u$. Fresh copies tied by equalities allow each gate to use distinct wire names, so the bilinear forms below have coefficients in $\{0,1,-1\}$. Use index $0$ outside the wires. Require $M_{u0}=M_{0u}=M_{00}$. Form a list $B_h$ of linear forms on the wire-by-wire submatrix. Include $M_{iu}-M_{ui}$ for each wire $i\ne u$. Encode $ij=k$ by $M_{ij}-M_{ku}$ and addition by $M_{iu}+M_{ju}-M_{ku}$, with subtraction, equality and zero tests treated likewise. Include a final zero test on the output.

For each $h$ introduce two distinct slack indices $h+,h-$. Define a matrix module $W$ by the stated conditions on the pivot row and column, by $M_{s0}=M_{0s}=0$ at every slack index, and by

$$
M_{h+,h+}-M_{h-,h-}=B_h(M).
$$

On the pivot-one outer products, the slack coordinates vanish and both unit entries in the factors are one. The remaining entries record exactly the circuit solutions. The following binary basis is split over the integers.

* Take $D=E_{00}+E_{u0}+E_{0u}$, where $E_{ij}$ denotes a matrix unit.
* Take the free units $E_{i0},E_{0i}$ for wires other than $u$, and all units away from row and column zero with at least one slack index, excluding the slack diagonal.
* Take $(e_{h+}+e_{h-})(e_{h+}+e_{h-})^t$ for each slack pair, where $e_i$ denotes a coordinate vector.
* For each ordered wire pair $i,j$, let $v_{ij}$ sum the vectors $e_{h+}$ for positive occurrences of $M_{ij}$ in $B_h$ and $e_{h-}$ for negative occurrences. Take $(e_i+v_{ij})(e_j+v_{ij})^t$.

Eliminate the pivot, the wire submatrix, then the equal residual slack diagonals, then all free entries. This gives the inverse on the span by integral linear operations, hence a split basis. All elements except $D$ are simple and have zero pivot. Use these matrices as the $s$ third-mode slices of $U$. Replacing $D$ by any pivot-one solution gives a simple basis by a triangular change. Expanding the original slices in this basis yields a length-$s$ decomposition containing the marked matrix. A solution exists explicitly by searching for a certificate for $(0,0,1)$. Splitness forces rank at least $s$ over every nonzero commutative ring, by reduction to a field. Conversely in a length-$s$ decomposition the flattening factors as $M'=AY$, where $A$ lists the simple matrices and $Y$ is square. A left inverse for $M'$ gives a left inverse for $Y$, making $Y$ invertible over a commutative ring. Hence every marked matrix belongs to $W$.

Taking grouped powers gives the split bound $s^a$ and an attaining decomposition. Slicing a marked matrix of the power at the other zero indices gives a pivot-one outer product in $W$ in each slot, since its slice module is $W^{\otimes a}$. Conversely, tensor the $a$ bases constructed from the desired solutions. Their product contains the required all-pivot term. This proves Theorem 1.

## 2. Numerical optimization and Shannon capacity

Write $v_e=\sup S_e$. These values are exactly the lower semicomputable reals in $[0,1]$. Running maxima of the enumeration give one direction. For the other, use a computable increasing rational approximation from below, clipped to the interval, and adjoin zero. An algorithm that approximates all $v_e$ to error less than $1/2$ would decide halting by printing 1 precisely on halting.

More precisely, $v_e=1$ is $\Pi^0_2$-complete and attainment of $v_e$ is $\Sigma^0_2$-complete under computable many-one reductions. The first asks that each rational threshold below 1 be exceeded at some finite stage. The second asks for a printed value dominating all stages. For hardness take any computable predicate $P(i,u,v)$. At stage $s$ set $k_s$ to the least $u\le s$ with $P(i,u,v)$ true for all $v\le s$, or $s+1$ if there is none. The sequence is nondecreasing and bounded exactly when $\exists u\,\forall v\,P(i,u,v)$. Enumerate $k_s/(1+k_s)$ and zero. Boundedness is equivalent to attainment, and unboundedness is equivalent to supremum one.

Let $G$ be a nonempty graph on $g$ vertices. Select a program printing the pairs $0\le b\le d$, $d\ge1$, satisfying

$$
d^n\alpha(G^{\boxtimes n})\ge (bg)^n
\quad\text{for some } n\ge1,
$$

where $\alpha$ denotes independence number and the product is strong. Dovetail the finite tests. By concatenation of codes the supremum of $\alpha(G^{\boxtimes n})^{1/n}$ is the Shannon capacity $\Theta(G)$. Thus $v_{e(G)}=\Theta(G)/g$. The supremum belongs to $S_{e(G)}$ exactly when $\Theta(G)$ is rational and a finite block attains it. In this case $\Theta(G)$ is an integer since a positive integral power is integral. The rationality condition matters because a finite block can attain an irrational capacity.

**Height criterion.** The following are equivalent.

1. Graph Shannon capacity is uniformly computable to arbitrary positive rational precision.
2. Some total computable function $H(g,k)$ bounds the absolute value of every factor entry in at least one minimum integral decomposition with a marked score within $2^{-k}$ of $v_{e(G)}$, for every graph of order $g$.

Given the bound, search the finite box, testing the exact identities and required markings. Multiply the best score by $g$, choosing $k$ with $g2^{-k}$ below the requested precision. Conversely compute a strict rational upper bound on each normalized capacity with error below $2^{-k-1}$. Enumerate optimal decompositions until a marked score lies within $2^{-k}$ of that upper bound. Take the maximum height found across the finitely many labeled graphs on $g$ vertices. The same argument applies to the single-entry construction. This is an equivalence, leaving the computability question open.

## 3. Closedness and irrational accumulation points

Set $K_e=\overline{S_e}$ in $[0,1]$. The numerical optimum can be fixed at 1, with explicit attainment, while the following opposite cases encode well-foundedness of computable trees.

* $S_e=K_e$ is countable and rational.
* $K_e$ contains a copy of Cantor space consisting entirely of irrationals.

In particular the index set for closedness of $S_e$ is $\Pi^1_1$-complete and that for an irrational member of $K_e$ is $\Sigma^1_1$-complete. Here complexity refers to integer selectors under computable many-one reductions. We use the computable tree normal form and well-foundedness theorem in [Walter Dean, *Recursive Functions*, Propositions 3.11–3.12](https://plato.stanford.edu/archives/spr2026/entries/recursive-functions/).

Given a computable prefix-closed tree on finite sequences of naturals containing the empty node, enumerate $0,1$ and the following terminating base-four fractions. For each node $(m_1,\ldots,m_n)$ and each string of bits $b_1,\ldots,b_n$, put after the radix point the successive blocks

$$
0^{i+m_i}(1+b_i),\qquad i=1,\ldots,n.
$$

The exponent here denotes a run of zeros followed by one digit in $\{1,2\}$. These fractions lie below $1/2$. On sequences of digits $0,1,2$ the expansion map is a continuous injection from compact space, hence a homeomorphism onto its image. A limit other than 1 therefore has a unique digit string in this alphabet. If only finitely many digits are nonzero, the corresponding node already occurs by prefix closure, including the zero case. If infinitely many are nonzero, each successive block forces its tree prefix, giving an infinite branch. Growing zero runs rule out eventual periodicity, hence the limit is irrational. Conversely any branch admits all infinite choices of bits, yielding a continuous injection from Cantor space into the irrational limits. The isolated point 1 never affects this dichotomy.

For the upper bounds, nonclosedness is witnessed by a sequence of printed values converging with a specified fast Cauchy rate to a number different from every printed value. Existence of an irrational limit has the same form with all rationals excluded. Each condition after the sequence quantifier is arithmetical. This proves the claimed classifications.

## 4. Exact ordinal growth under grouped powers

For a closed set $K$, write $K^{(\gamma)}$ for its Cantor–Bendixson derivatives, starting at $K$, retaining just accumulation points at a successor and intersecting earlier derivatives at a limit. Let $\alpha>0$ be any computable ordinal. There is a selector with $K_e=S_e$ such that for every $a\ge1$ the last nonempty derivative of the attainable score vectors at selectors $(e,\ldots,e)$ in $U^{[a]}$ is the singleton zero vector, at stage

$$
\underbrace{\alpha\oplus\cdots\oplus\alpha}_{a\ \mathrm{copies}} .
$$

Here $\oplus$ is natural sum, obtained by adding coefficients of equal powers of $\omega$ in Cantor normal form. For example, $\alpha=\omega+1$ gives $\omega a+a$. The product law for scattered spaces is classical. See [R. Telgársky, *Derivatives of cartesian product and dispersed spaces*](https://doi.org/10.4064/cm-19-1-59-66). We give the direct argument for the particular sets realized in tensor powers.

Choose a computable well-order on a computable subset of the naturals of type $\alpha$. Form the tree of strictly descending sequences, tagging every entry independently by a natural number and coding each tagged entry by a computable pairing bijection. Use Section 3. There is no infinite branch. Give the empty node height $\alpha$, each nonempty node the order type strictly below its last entry, and the isolated extra point 1 height zero. Bits do not alter height.

A node has a neighborhood containing only itself and descendants, by fixing its finite digit prefix and excluding the extra point 1. For every lower height there are children of that height tending to the node, since tags make the next zero run arbitrarily long. Thus the derivative at stage $\gamma$ consists precisely of points of height at least $\gamma$.

For tuples assign the natural sum of the heights. A product of the indicated neighborhoods strictly lowers this sum at every other point. Also, for any $\gamma$ below a tuple's sum one can decrease one height so that the resulting sum is still at least $\gamma$. Indeed compare Cantor normal forms at the largest exponent where the sum and $\gamma$ differ. Select a summand contributing there, reduce its coefficient by one and replace its lower tail by the lower tail of $\gamma$. This decreases the selected height and leaves the new sum at least $\gamma$. Approximate the selected point by children of that height while keeping all other points fixed. Transfinite induction now identifies the derivative at each stage with the tuples of at least that assigned height. At successor stages the neighborhoods give isolation at equality and the approximating tuples give accumulation above equality. Limits follow by intersection. Theorem 1 gives exactly this product as the vector set. Its unique maximum height occurs at the all-root tuple, proving the formula.

**One selector with no computable stabilization stage.** Dovetail all the enumerations of Theorem 1, mapping $S_j$ affinely onto a subset of $[2^{-j-1},3\cdot2^{-j-2}]$ for $j\ge0$ and adjoining zero. The resulting enumerable rational set has a single selector. Each interval is separated from the others and gives a relatively open and closed piece of the closure, so derivatives restrict there at all stages. Since every computable positive ordinal occurs as a last nonempty stage on some piece, the derivative sequence of this one closure cannot stabilize at any computable ordinal.

## 5. The exact maximal stabilization stage

Let $\omega_1^{\mathrm{CK}}$ denote the supremum of the computable ordinals. We prove that every closure $K$ of a computably enumerable rational subset $S$ of the unit interval satisfies

$$
K^{(\omega_1^{\mathrm{CK}})}=K^{(\omega_1^{\mathrm{CK}}+1)}.
$$

Thus the single selector just constructed reaches the largest possible first stabilization stage, exactly $\omega_1^{\mathrm{CK}}$.

Fix a bounded open interval $I$ with rational endpoints in the real line. Build a computable tree whose root is the interval $I$. A step replaces every current leaf interval by two open rational intervals with disjoint closures contained in the parent. At depth $j\ge1$ each new interval must have length at most $2^{-j}$ and must carry a certificate consisting of a stage by which some member of $S$ has been printed in the interval. A node records all steps so far, with each whole level encoded by a natural number. Membership is decidable by finite simulation. An infinite branch gives a Cantor set in $K\cap I$ by intersecting shrinking nested closed intervals along all binary paths. Every limit belongs to $K$ by the certificates. Separation gives injectivity and the diameter bounds give continuity.

If the tree is well-founded, its root rank is a computable ordinal. Indeed, order descendants before ancestors and sibling subtrees by increasing natural-number codes. Well-founded induction gives a well-order of each subtree, as the ordinal sum of the ordered child subtrees followed by the parent. The comparison is computable. Each node's rank, the supremum of its children's ranks plus one taken separately for each child, is at most its position in this order.

By transfinite induction a node has rank at least $\gamma$ whenever each of its current leaf intervals meets $K^{(\gamma)}$. At a successor stage $\beta+1$, every leaf contains two distinct points of $K^{(\beta)}$ since it is open and meets the derivative. Choose small disjoint intervals around them as required. Each contains a printed point at some stage because $K=\overline S$. One simultaneous step therefore gives a child of rank at least $\beta$. The zero and limit cases are immediate.

Consequently every such interval meeting $K^{(\omega_1^{\mathrm{CK}})}$ has an ill-founded tree and contains a Cantor subset of $K$. This subset persists at every derivative stage by perfectness. Every neighborhood of a surviving point thus contains other surviving points. The displayed equality follows.

[Overview and companion proofs](README.md)
