# Parity of lattice points in integral simplices and order polytopes

Write $\mathcal L$ for the language of binary integer systems $Ax\le b$ whose real feasible region is bounded and contains an odd number of lattice points. Dimensions are part of the input. We use explicit matrices and polynomial-time many-one reductions.

**Theorem.** $\mathcal L$ is $\oplus\mathsf P$-complete. Each of the following restrictions already suffices for hardness.

1. Full-dimensional simplices $x\ge 0,\ w\cdot x\le B$ with positive integer weights, each dividing $B$. Thus every vertex is integral and every column has just two nonzeros.
2. Full-dimensional order polytopes with a totally unimodular inequality matrix, at most two nonzeros per row and at most three per column.

For totally unimodular matrices with at most **two** nonzeros per column the problem is in $\mathsf P$, without a row bound. In particular,

$$
\mathcal L\in\mathsf{UP}\quad\Longleftrightarrow\quad
\mathsf{UP}=\oplus\mathsf P.
$$

These hardness statements give reductions into the indicated families. They require no promise about recognizing an arbitrary presentation of the same polytope.

## Membership and source of the reductions

Khachiyan's polynomial-time theorem for rational linear programming suffices to reject infeasibility or unboundedness, by optimizing both signs of every coordinate after the feasibility test. Handle dimension zero directly. For a nonempty bounded region in dimension $N>0$, each coordinate extremum occurs at a vertex. There are $N$ independent tight rows there, even for a lower-dimensional polytope. Cramer's rule bounds every coordinate in absolute value by $N!M^N$ for $M$ the largest absolute input entry or 1, whichever is larger. Guess one fixed-width offset encoding per coordinate, reject out-of-range strings, and check the inequalities. There is exactly one accepting string per lattice point.

For hardness start with a polynomial-time predicate on fixed-length witnesses. Its accepting witness count represents an arbitrary parity computation, using canonical padding of terminated branches. Unroll the predicate into a Boolean circuit over two-input AND and unary NOT gates with constants. Assign a variable to each wire value, forbid the inconsistent rows of each gate table by clauses and force the output true. Input bits unused by the circuit are still variables. Every accepting witness extends uniquely to a satisfying assignment of this CNF of width at most three. We may add a forced variable to ensure a nonempty instance.

## Integral simplices

### An equation with no unintended multiplicities

Give every variable a group of two items, one per truth value. Give each clause a group of three filler items, of values $0,1,2$. Let $G$ be the number of groups. In base $3G+1$ use a leading digit, a digit for each group and a digit for each clause. Every item has leading digit 1, group digit 1 for its own group and 0 for all others. A truth-value item has in each clause digit the number of occurrences it makes true there. A filler contributes its value only in its own clause digit.

Let $a$ list the resulting integers. The target $b$ has leading digit $G$, every group digit 1 and every clause digit 3. In $a\cdot x=b$ with $x$ nonnegative integral, the leading place limits the number of items with multiplicities to $G$. No lower digit can carry, since its sum is at most $3G$. Hence each group supplies one item. A clause with $r$ true occurrences has exactly one permitted filler if $1\le r\le3$ and none if $r=0$. This is a bijection.

### Absorbing the slack modulo two

Choose the least $k$ with $2^k>b$. Append weights $2^j$ for $0\le j<k$ to $a$, giving $w$. The new coordinates and the implicit unit slack in $w\cdot x\le b$ contribute the following factor in $\mathbb F_2[[z]]$.

$$
(1-z)^{-1}\prod_{j=0}^{k-1}(1-z^{2^j})^{-1}
=(1-z^{2^k})^{-1}.
$$

This follows by repeatedly squaring in characteristic two. Its constant coefficient is one, and every coefficient of positive degree at most $b$ vanishes. The inequality therefore has the desired parity.

### Making every intercept integral

Set

$$
h=b+1,\qquad C=h(h+1)\prod_i w_i,\qquad S=1+b+\sum_i w_i,
$$

$$
L=\left\lceil\frac{S+h^2}{C}\right\rceil,\qquad R=LC-S,\qquad
v=R\bmod h,\qquad u=\frac{R-(h+1)v}{h}.
$$

Here $0\le v<h$. The integer $u$ is nonnegative because $R\ge h^2>(h+1)(h-1)$. Choose the least $K$ with $2^K>\max(L,u,v)$ and put $D=2^K C$. Append to $w$ one weight for each set bit of the following three numbers.

| Number | Weight for a set bit in position $j$ |
| --- | --- |
| $2^K-L$ | $2^j C$ |
| $u$ | $2^j h$ |
| $v$ | $2^j(h+1)$ |

All added weights exceed $b$, divide $D$ and sum to $(2^K-L)C+R=D-S$. Call the full list $W_1,\ldots,W_N$ and put $W_0=1$ for the slack. Then

$$
\sum_{i=0}^N W_i=D-b,\qquad W_i\mid D.
$$

Choose $t=2^r-1$ with $r$ least such that $t\ge N$. Output the closed simplex

$$
x_i\ge 0\quad(1\le i\le N),\qquad \sum_{i=1}^N W_i x_i\le tD.
$$

Its vertices are the origin and the integral axis intercepts. To prove the count, include the slack and write $m_i=D/W_i$ and $x_i=m_iq_i+s_i$ with $0\le s_i<m_i$. A contributing residue vector has $\sum_i W_i s_i=jD$ for $0\le j\le N$. The number of quotient vectors is

$$
\binom{t-j+N}{N}.
$$

For $j<N$ this is even. Indeed, the coefficient of $z^N$ in $(1+z^{2^r})(1+z)^{N-j-1}$ is zero since $N<2^r$. For $j=N$ the coefficient is one modulo two, by $(1+z)^{2^r-1}=1+z+\cdots+z^{2^r-1}$ in characteristic two.

Exactly the residues with $j=N$ survive. The substitution $y_i=m_i-s_i$ bijects them with positive integer solutions of $\sum_i W_i y_i=D$, since positivity implies $y_i\le m_i$. Subtracting one from every coordinate leaves right-hand side $b$. All appended padding coordinates now vanish, and the slack gives precisely the inequality for $w$. All digit strings, products and lists above have polynomial bit length or polynomial cardinality as appropriate. This proves the first reduction.

## The column bound for totally unimodular systems

A totally unimodular matrix has every square minor in $\{0,1,-1\}$. In particular its entries are in that set. First suppose each column has at most two nonzeros. On a nonempty bounded input every column has both signs, since otherwise one direction of a coordinate axis is a recession direction. Each column therefore describes a directed edge between two rows, with opposite signs at its ends. The underlying multigraph is a forest. A cycle, including a pair of parallel edges, would give a nonzero vector in the kernel by traversing the cycle with signs.

Let $C$ now be a component of this forest, let $r_C$ be its number of rows and let $B_C=\sum_{i\in C} b_i$. A nonnegative integral slack vector $s=b-Ax$ has sum $B_C$ in $C$. Conversely every such vector has exactly one integral preimage on the component. A leaf row determines its only incident edge variable integrally. Subtract its contribution at the neighbor and continue. The last row holds by the sum condition, which also treats an isolated row.

Thus a negative sum gives zero, and otherwise the exact count is

$$
\prod_C \binom{B_C+r_C-1}{r_C-1}.
$$

A factor is odd exactly when every set bit of its lower argument is set in its upper argument, by factoring $(1+z)^a$ into $1+z^{2^j}$ over the set bits of $a$ in characteristic two. Feasibility and boundedness can be checked as above. All tests are polynomial in the binary input length.

## Three nonzeros per column suffice for hardness

Use the same CNF as before. For each variable put adjacent vertices $T,F$ and a private vertex adjacent to both. For every clause add a vertex adjacent to its satisfying literal vertices. All private and clause vertices together are independent. Fix the chosen subset of literal vertices in an independent set. Every unblocked auxiliary vertex gives a free binary choice. Modulo two the only contributions have every auxiliary vertex blocked, which means exactly one choice per variable and every clause satisfied. Each such choice contributes once.

Replace each graph edge by a path of length four with fresh internal vertices. The resulting graph is bipartite, with all original vertices on one side. For fixed endpoint bits, the independent-set extension count on a path of length $\ell$ is the corresponding entry of

$$
T^\ell,\qquad T=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
$$

Over $\mathbb F_2$ we have $T^3=I$, so this replacement preserves parity. No vertex is isolated for the nonempty clauses produced above. An empty clause can be handled separately by outputting the interval $[0,1]$.

Orient all edges from the left side to the right side. On binary labels the constraint $x_u\le x_v$ for $u\to v$ encodes an independent set by selecting left labels 1 and right labels 0. For each vertex of degree $d$ create $d$ copies, each retaining one incident edge. Join the copies in sequence by directed paths of length two with fresh middle vertices. The graph remains acyclic since the only edges between different sequences go from left to right. A monotone binary path has transfer matrix

$$
U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad U^2=I\quad\text{over }\mathbb F_2.
$$

After summing out middle labels, consecutive copies are therefore equal in every surviving contribution. The resulting parity is unchanged.

Use the real inequalities $x_u\le x_v$ on these arcs, lower bounds 0 at sources and upper bounds 1 at sinks. Every coordinate lies in $[0,1]$ by following paths in the acyclic graph, so the lattice points are exactly the binary labelings. A strictly increasing assignment in $(0,1)$ along a topological ordering proves full dimension. Each internal copy has three incident arcs and no bound. An end copy has at most two incident arcs and at most one bound. A lone copy has one incident arc and one bound. Middle vertices have two incident arcs. The matrix has the asserted sparsity and is totally unimodular. In a square submatrix expand on a row with at most one nonzero if possible. Otherwise each row has opposite signs and the all-ones vector is in the kernel.

This proves the second reduction. Since $\mathsf{UP}\subseteq\oplus\mathsf P$ and unambiguous verification is preserved under deterministic many-one reductions, the claimed equivalence follows. Neither direction proves the class equality.
