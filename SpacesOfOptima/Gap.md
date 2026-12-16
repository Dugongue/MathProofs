# A robust factor-two barrier and universal ensemble polytopes

Fix $1<\gamma<2$. For each of the following problems it is NP-hard to distinguish minimum length $L$ from minimum length at least $\gamma L$, even given a rational feasible representation with at most $2L$ terms.

* Decompose a real rational bipartite density matrix into complex pure product states. The matrix is supported on the symmetric subspace and unchanged by either partial transpose.
* Express a real rational mixed-unitary channel as a mixture of arbitrary complex unitary conjugations. Equivalently decompose the normalized Choi state into maximally entangled pure states.
* Write a real rational quartic as a positive sum of fourth powers of real linear forms.

The no case survives inverse-polynomial perturbation in the maximum absolute entry of the density matrix, normalized Choi matrix or trace-normalized symmetric coefficient tensor. In particular the first two conclusions hold in trace distance at a suitable inverse-polynomial scale. The constant two is the limit of this reduction and is attained as an approximation guarantee on its outputs simply by using the supplied representation.

A second result describes the range of the construction. **Every nonempty rational polytope is affinely isomorphic to the full space of representing probability measures of each of the two quantum objects for suitable rational instances.** The atoms are finite, even allowing all complex decompositions. For positive quartics the corresponding statement concerns coefficient measures after choosing one representative per ray.

## From unit-sum constraints to moment data

Start with real variables in $[0,1]$ and constraints that lists of literals sum to one, where a literal is $x$ or $1-x$. Repetitions count. Assume a feasible point is supplied. Repeat constraints if needed so every variable occurs at least twice. We may also append dummy positions to variables without imposing any further constraint.

For each variable with $k$ positions, including dummies, make a cycle of length $2k$. Assign the $k$ edges in one alternating matching bijectively to the positions and do the same with the other matching. Each edge gives a set $e$ containing its two endpoints. For each genuine position append the label of its constraint to the edge on the matching where that literal is true. The first matching corresponds to variable value one. The resulting sets meet each of the two cycle parts once and the constraint part at most once. Denote the universe of these labels by $V$.

Define the fractional cover polytope by $t_e\ge0$ and $\sum_{e\ni i}t_e=1$ for $i\in V$. The cycle equations force the values on each cycle to alternate between $x$ and $1-x$. The other equations are exactly the original constraints. This gives an affine isomorphism. The total $\sum_e t_e$ is constant by summing the equations in one cycle part.

Enlarge each $e$ to a four-set $B_e$ using private labels. With one common extra label $p$, take the graph that is the union of complete graphs on $S_e=B_e\cup\{p\}$. A clique containing a private label lies in its $S_e$, and the other cliques have size at most four by tripartiteness of the original incidences. Hence the size-five cliques are exactly the $S_e$.

For every clique $D$ avoiding $p$, including the empty one, pair it with $D^+=D\cup\{p\}$. Put $u_D=\sum_{e:D\subseteq B_e}t_e$. Use the following unnormalized masses.

* Give both members zero mass if $D$ is empty, is a singleton from $V$, or is contained in no $B_e$.
* Otherwise give $(D,D^+)$ masses $(1-u_D,u_D)$ for even $|D|$ and $(u_D,1-u_D)$ for odd $|D|$.

The latter pairs are called active. Their number $L$ equals the total mass. The bounds $0\le u_D\le1$ for them follow from any original vertex equation in $D$ or the private label condition. Denote this mass vector by $m(t)$, and fix a supplied cover $t^0$.

The nonnegative vectors having the same containment moments $\sum_{C\supseteq A}m_C$ for $|A|\le4$ as $m(t^0)$ are precisely these masses. Indeed each $S_e$ defines a kernel vector with signs $(-1)^{5-|C|}$ on its subcliques, zero elsewhere. These vectors form a basis by the private top coordinates and the triangular matrix of tests on cliques of size at most four. Differences of our masses are the combinations with coefficients $t_e-t_e^0$, including at the exceptional pairs by the fixed sums. Conversely, read $t_e$ from the mass at $S_e$. The signed expansion forces the masses at $\{i\},\{i,p\}$ for each $i\in V$ to be $\sum_{e\ni i}t_e-1$ and its negative. Nonnegativity enforces all equations. In particular the support size is at least $L$ and equals $L$ precisely for integral covers, since $D=B_e$ detects every fractional entry.

## Three realizations

For each clique let $x=(1,\mathbf1_C)$ and $v=x\otimes x$. Put $R=\sum_C m_C(t^0) vv^*$ and $T=\operatorname{Tr}R$, so $L\le T\le36L$. Use the state $R/T$ and the quartic $\sum_C m_C(t^0)(x^tz)^4/T$. All containment moments through degree four occur as tensor entries up to the common factor. Equality of quartics determines equality of symmetric coefficient tensors by the multinomial formula.

Each product vector in a positive decomposition belongs to the range of $R$, by testing kernel vectors. Viewed as a matrix it is symmetric, satisfies $M_{ii}=M_{0i}$ on graph labels and vanishes on nonedges. A nonzero symmetric rank-one matrix is proportional to $xx^t$ even over the complex numbers. The diagonal constraints force $x_0\ne0$ and upon normalization $x_i^2=x_i$. The nonedges force a clique. A probability weight $w_C$ on the normalized product ray corresponds to mass $Tw_C/\|v\|^2$. The same range argument applies after flattening a positive fourth power. The two maps preserve support and give affine isomorphisms. The stated symmetries follow term by term.

For the channel write $s_i=1-2\mathbf1_C(i)$ and $a=3/5,b=4/5$. Form the direct sum $U_C$ of a scalar one, a block for each label and one for each unordered pair $i<j$ respectively,

$$
\begin{pmatrix}a&bs_i\\bs_i&-a\end{pmatrix},\qquad
\begin{pmatrix}a&bs_i\\bs_j&-as_is_j\end{pmatrix}.
$$

These are orthogonal matrices. Mix their conjugations with weights $m_C(t^0)/L$. In dimension $d$, the normalized Choi matrix is the average of $\operatorname{vec}(U_C)\operatorname{vec}(U_C)^*/d$.

Any representing unitary lies in the span of the displayed matrices by the range argument. Normalize the scalar block to one by phase. Its remaining blocks obey the same linear pattern with parameters $s_i,y_{ij}$ in place of signs and products. Unitarity forces $|s_i|=1$ and $s_i=\overline{s_i}$ by the norms and orthogonality of the first block rows. Pair-block orthogonality forces $y_{ij}=s_i s_j$. The linear relations $1-s_i-s_j+y_{ij}=0$ on nonedges force clique support. Thus every representing unitary is a listed clique matrix up to phase. Entries span the functions $1,s_i,s_i s_j$, so their pairwise products span exactly the containment tests through degree four. The Choi equality is equivalent to the prescribed moments, with masses equal to $L$ times the probabilities. Range and nonnegativity arguments also apply almost everywhere to arbitrary probability measures, by using a finite kernel basis.

## Universal polytopes

A bounded rational polytope can be placed in a unit cube by an invertible affine rescaling on the ambient coordinates. Bounds of polynomial bit length follow from the vertex determinant formula after clearing denominators, including for lower-dimensional polytopes by using independent tight inequalities at vertices. Write each inequality as a nonnegative integer linear combination of literals bounded by a nonnegative integer, by moving negative coefficients into complements and adjusting the constant. Remove tautologies. Divide both sides by a common power of two large enough to bound both sides by one.

Every such dyadic sum is computed with unique auxiliary variables. Halving $z=x/2$ uses $(z,z,1-x)$ with sum one. Addition $z=x+y$ uses $(x,y,1-z)$, and partial sums stay in the unit interval. Binary expansion of each coefficient and a pinned one implement all constants and products by dyadic scalars with polynomially many positions. A comparison $x\le y$ uses $(x,1-y,h)$ with unique slack $h$. Add $(x,1-x)$ where necessary. A point polytope may use a single pinned variable. These affine lifts have unique affine inverses by projection. A rational feasible point gives the required reference cover, and all three realizations now follow. The graph and all matrices have polynomial size because every clique has at most five labels.

## Concentrating length on the original variables

We use [Guruswami and Sinop, Theorem 2.7](https://eccc.weizmann.ac.il/report/2010/111/download/#page=5). For every fixed sufficiently small $\mu>0$ it is NP-hard to distinguish a two-colourable four-uniform hypergraph from one with no independent set of size at least $\mu n$ on $n$ vertices (adjust $\mu$ slightly for integer rounding). This follows by taking the density error smaller than $\mu^4$.

For each hyperedge require at least one true and at least one false vertex. For each of these two lists of four literals $\ell_i$, use unit-sum selectors $w_i$ and the four constraints $(w_i,1-\ell_i,h_i)$ of sum one. Thus $w_i\le\ell_i$. Integral solutions exist exactly for proper colourings, and values $1/2$ on original variables and $1/4$ on selectors and slacks give a universal fractional solution. Duplicate the constraints. To give each original vertex exactly $K$ cycle positions, pad with dummy positions, each using two ordinary edges with no constraint label. Take $K\ge2$ above the maximum actual occurrence count, large enough that the total number of genuine and auxiliary positions is at most $\eta K n$ for any chosen fixed $\eta>0$. Choose $\mu,\eta$ sufficiently small that

$$
1+\frac{(1-2\mu)(1-\eta)}{1+\eta}>\gamma.
$$

More precisely take $K$ large enough that every original vertex has at least $(1-\eta)K$ dummy positions. This is polynomial and possible by increasing $K$.

Each dummy edge has exactly thirteen active pairs associated to it. Among the sixteen subsets of its four-set remove the empty one and its two original singletons. The others either contain a private label or are the original endpoint pair, unique because each cycle has length at least four. Hence they all have $u_D=t_e$ and belong only to this edge. Every other edge contributes at most thirteen pairs, so $L\le26(1+\eta)Kn$.

In the no case the integrally true and integrally false original variables each form an independent set. Therefore at least $(1-2\mu)n$ variables are fractional. Each of their dummy positions costs twenty-six extra atoms beyond the one per active pair. This proves the gap for exact representations. In the yes case choose one true selector in each list, obtaining length $L$.

## Stability against arbitrary nearby ensembles

Here are explicit tolerances. Let $N$ be 1000 plus the sum of the numbers of cliques, graph labels, cycle edges, positions, constraints, $L$, and both matrix side dimensions (including the full Choi matrix). This is polynomial in the construction size. We show that the same no-case length bound holds for every positive representation within $N^{-100}$ entrywise of the normalized target. The argument rounds only to approximate moments and never assumes that nearby moment data can be projected onto the exact polytope.

### Rounding atoms to the finite dictionary

Write each positive representation as a sum of outer products of unit vectors with nonnegative weights. For the quartic absorb fourth powers of norms into the weights and flatten. For the channel use normalized vectorizations. Trace comparison gives total weight at most two. All defining linear equalities on the vectors used below vanish on every target atom. For the product vectors take symmetry, the diagonal equations and nonedge zeroes. For unitary vectors take the block-pattern equations with the scalar entry in place of the constant, including off-block zeros, and the nonedge equations. Specifically extract each $s_i$ by dividing the upper right entry of the first block for $i$ by $b$ and each $y_{ij}$ by dividing the lower right entry of its pair block by $-a$. Require every entry to agree with the formal pattern using these extractions and the scalar entry. There are at most $N^2$ equations, each with sum of absolute coefficients at most 20.

For a defining linear functional $h$, testing the perturbed matrix against $h$ on both sides bounds the weighted mean of $|h|^2$ by $400N^{-100}$. Discard atoms with any violation exceeding $N^{-35}$. The discarded weight is at most $400N^{-28}$. Put $\tau=N^{-34}$. Surviving product matrices obey their equations to within $\tau$ and surviving unitaries do also after undoing the vectorization normalization, since $\sqrt d\le N$.

For a product matrix $M=uv^t$ with unit factors, take an entry of magnitude at least $1/N$. By symmetry and the rank-one minors, $|M_{ii}M_{jj}|=|M_{ij}M_{ji}|\ge1/(2N^2)$ for its two indices. Some diagonal entry therefore has magnitude at least $1/(2N)$. The diagonal and symmetry equations and $M_{00}M_{ii}=M_{0i}M_{i0}$ give $|M_{00}|\ge1/(10N)$, also immediate if the large entry is at zero. Put $x_i=M_{i0}/M_{00}$, $y_i=M_{0i}/M_{00}$. Then $|x_i-y_i|\le10N\tau$, $|x_i|\le10N$, and $|x_i y_i-y_i|\le10N\tau$. These imply $|x_i^2-x_i|\le N^3\tau$. Since one of $|x_i|,|1-x_i|$ is at least $1/2$, rounding to a bit costs at most $2N^3\tau$. Both factors round to the same bits, which form a clique by the nonedge equations. The matrix $xy^t$ differs from the binary outer product by at most $N^5\tau$ in Euclidean entry norm by summing the entrywise errors. Both have norm at least one by the pivot. Normalizing them gives unit vectors at distance at most $2N^5\tau$ up to phase.

For a surviving unitary, let $c$ be the scalar entry. Its absolute value differs from one by at most $N\tau^2$ by the off-block bounds and row norm. Rotate the phase so $c$ is positive, and replace $c$ by one in the pattern. The resulting block matrix differs from the unitary by at most $2N\tau$ in Euclidean entry norm. Its row norm squares and row inner products thus differ from the ideal values by at most $10N\tau$. The first blocks imply
$\big||s_i|^2-1\big|\le 20N\tau$ and $|s_i-\overline{s_i}|\le 30N\tau$.
Hence each $s_i$ lies within $100N\tau$ of a real sign. Pair blocks give $|s_j-\overline{s_i}y_{ij}|\le30N\tau$, using the conjugated row inner product. As $|y_{ij}|\le2$, this places each $y_{ij}$ within $400N\tau$ of the corresponding sign product. The nonedge equations still hold after rounding since the exact sign residual is either zero or four and the total error is less than one. Replacing the pattern by its clique matrix therefore changes the normalized vectorization by at most $N^4\tau$ in norm.

The rounded sum of outer products now differs from the target entrywise by at most $N^{-25}$, since the change per unit projector is at most twice the vector error and the removed mass is bounded above. Rounding and merging equal atoms never increase support.

### Approximate containment moments

Read masses from the rounded weights using the original factors $T/\|v\|^2$ or $L$. In the product and quartic cases all unnormalized moments differ from their targets by at most $36L N^{-25}$. For the channel, each bit is $(1-s_i)/2$. Expanding up to four such factors gives coefficients with absolute sum at most one. Each resulting sign monomial is the product of two monomials of degree at most two, each read from a matrix entry by multiplication by a number of magnitude at most two. Thus the moment error is at most $4dL N^{-25}$. In either case all errors are at most $N^{-21}$.

Take $t_e$ to be the rounded mass at $S_e$. Subtract from the mass change relative to the target the signed kernel vectors weighted by $t_e-t_e^0$. The residual has no top coordinates. On cliques of size at most four, inversion of containment sums uses coefficients $(-1)^{|B|-|A|}$ for supersets $B$ of $A$, by inclusion-exclusion. Consequently each residual mass has absolute value at most $N^{-20}$. Set $\xi=N^{-20}$. As in the exact proof, the opposite singleton-pair masses enforce
$|\sum_{e\ni i}t_e-1|\le\xi$.
Every active pair has total mass within $2\xi$ of one and thus still contributes at least one atom. For every dummy edge its thirteen mass pairs agree with $(t_e,1-t_e)$ in one order or the other to within $\xi$.

### Forcing the extra atoms

On each cycle take the value of one first-matching edge as the variable value $x$. The successive cycle equations imply that each edge agrees with $x$ or $1-x$ according to its matching to within $N\xi$. The original selector sums and each inequality $w_i\le\ell_i$ thus hold to within $10N\xi$, since the slack edge is nonnegative. No hyperedge can have all four variable values at most $1/10$, because its positive selector sum would then be at most $4(1/10+10N\xi)<1-10N\xi$. The complementary test similarly forbids all four values at least $9/10$.

In the no case at least $(1-2\mu)n$ variables therefore have values strictly between these cutoffs. Both masses in every dummy pair of these variables are positive, giving the same length lower bound as before rounding. This proves the stability assertion for complex quantum ensembles and real positive fourth powers, including arbitrary changes of the candidate atom directions.
