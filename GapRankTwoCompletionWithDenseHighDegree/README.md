# A constant gap for rank-two completion and a positive density of high-degree entries

A partial matrix prescribes entries on a set of positions. Its loss at a real matrix of rank at most two is the number of prescribed positions at which equality fails. All other positions are unrestricted. Degree below means field degree over $\mathbb Q$, taken to be infinite for transcendental entries.

**Theorem.** There are constants $\epsilon,\delta>0$ with the following properties for square partial matrices of side $N$ with $O(N)$ prescriptions in $\{-1,0,1\}$.

1. Distinguishing loss zero from minimum loss at least an $\epsilon$ fraction of all prescriptions is $\exists\mathbb R$-hard.
2. For every positive integer $k$ there is a perfectly completable instance for which **every** rank-at-most-two matrix missing at most an $\epsilon$ fraction of the prescriptions has at least $\delta N^2$ entries of degree greater than $N^k$. These entries are counted across the entire matrix, including the free positions.

This is a written reduction using Jack Stade's [PCP theorem and solution complexity theorem](https://arxiv.org/abs/2605.23517), specifically the statements in the December 7 version of the DeepMind-hosted formalization of v1, [gap hardness](https://github.com/google-deepmind/formal-papers-2026/blob/74af66e0efa81b88015ad1a417c9749fe05e2636/arxiv/2605.23517/Papers/arxiv_2605_23517/ETRCqHardness.lean#L1230-L1233) and [solution complexity](https://github.com/google-deepmind/formal-papers-2026/blob/74af66e0efa81b88015ad1a417c9749fe05e2636/arxiv/2605.23517/Papers/arxiv_2605_23517/AlgebraicAndApprox.lean#L461-L470). No Lean run of this reduction is claimed. The construction adapts the [projective-line method for exact completion](https://github.com/Dugongue/MathProofs/tree/main/RankTwoRationalMatrixCompletionIsUndecidable). The error model counts failed exact equalities, with no claim for a numerical tolerance.

## An exact transfer of the loss

Stade's instances have variables in $[1/2,2]$ and a list of tests $x=1$, $xy=1$ or $x+y=z$. We associate one block to each test. A global row represents each variable used, and three global rows represent a frame $I,Z,O$. All columns and all remaining rows are private to a block. Each block uses a bounded number of entries. Even repeated tests use fresh blocks.

A matrix of rank at most two has the form $M_{ij}=\det(u_i,v_j)$ with plane vectors for rows and columns. Consider a block where every prescription holds. Nonzero vectors give projective points. A zero entry ties its two endpoints to the same point. Give every point used in the block a local row and local column representative tied by a zero. For a global point tie its global row to its local column by a further zero. Force all representative rows, including the global rows used, and all representative columns to be nonzero by a prescribed $1$ against a fresh private leaf for each. This enforcement is repeated within each block. No shared entry can disable the frame across several blocks.

The remaining tests are even cycles on fresh copies of the named points. Each row copy is tied to its local column representative and each column copy to its local row representative. All cycle prescriptions are nonzero. For fixed projective points with unequal neighbors, solvability by scaling the copies is equivalent to equality of the alternating product ratio of their row-column determinants and the alternating product ratio of the prescribed entries. Indeed solve for successive scales around the cycle, starting with one arbitrary nonzero scale. The closing equation is exactly that ratio. Every cycle uses separate copies, so there is no additional scale condition. Leaf variables can be chosen last.

Write a cycle in alternating row and column order and take the ratio of odd to even edges. Two four-cycles $(O,I,O,Z)$ and $(Z,I,Z,O)$, each of ratio one, force pairwise distinct frame points. Normalize them to $\infty,0,1$ in that order. Use representatives $(a,1)$ at affine points and $(1,0)$ at infinity. For every nonframe point $x$ require affinity by the cycle $(x,I,O,I)$ of ratio one. The following operations all use only signs, by setting one odd edge to the desired ratio and all others to one.

* The cycle $(a,I,b,c)$ of ratio $-1$ says $b=2c-a$ with $a\ne c$. Call this reflection $R_c(a)$.
* The cycle $(a,Z,I,v,b,Z,O,I)$ of ratio one says $v=b(1-a)$ with $a,b\ne0$. Its determinant ratio is $ab/(b-v)$.

A total addition $z=x+y$ is realized by choosing $s$, forming $s_2=R_s(0)$, imposing $s_2=R_c(y)$ to obtain the midpoint $c$, then imposing $z=R_c(R_s(x))$. The forbidden $s$ are among $0,y/2,x,x+y/2$. This gives subtraction by solving an addition for one input. Consequently $xy$ for $x\ne1,y\ne0$ follows from the second cycle with $a=1-x,b=y$. A total product uses
$$
xy=(x+u)(y+v)-(x+u)v-u(y+v)+uv
$$
where $u\notin\{1,1-x\}$ and $v\notin\{0,-y\}$. All four products meet the side conditions. Fresh choices in each addition complete the construction, even on repeated input variables.

For each variable $x$ of the test impose $2x-1=a^2$ and $2-x=b^2$ with local auxiliaries. Compute the residual of the test by the total operations, giving it its own named point. Prescribe **one final zero** between its representative row and the local column of $Z$. This is the only check requiring the residual to vanish.

Given a box assignment, every other prescription can be satisfied and this final one fails exactly on the false tests. Conversely, call a block good when all its prescriptions hold. If one block is good, the global frame is valid and a common projective normalization decodes every variable used in any good block. Their values satisfy the box bounds and all good tests. Assign one to unused or undecoded variables. If no block is good any box assignment suffices. The number of false tests in the decoded assignment is at most the number of failed entries, because the blocks have disjoint prescriptions. This proves equality of the two minimum losses.

For $m\ge1$ tests the construction, padded with empty rows or columns to a square, uses at most $Cm$ prescriptions and has $m\le N\le Cm$ for an absolute integer $C$. The first assertion follows from Stade's gap $c_1<1$ on the satisfied fraction by taking $\epsilon<(1-c_1)/C$.

## From one difficult variable to quadratically many difficult entries

Let $c_2<1$ be the constant in Stade's solution complexity theorem and $\eta=1-c_2$. For any chosen exponent $K$ the theorem supplies a satisfiable instance on $n\ge2$ variables for which any box assignment satisfying at least $c_2$ of the tests has some coordinate of degree greater than $n^K$.

We may arrange $m\le C_0 n^3$ tests with a constant $C_0$ independent of $K$, at the expense of replacing the threshold by $1-\eta/2$. Indeed there are at most $3n^3$ distinct ordered test types. Replace the empirical frequencies by multiples of $1/m$ using downward rounding and distributing the remaining units among fractional remainders, with $m=\lceil 12 n^3/\eta\rceil$. The total absolute change is at most $\eta/4$, and no new test type occurs. Thus satisfiability persists and the stated implication holds.

Choose $K$ large enough that $n^K\ge (C C_0 n^3)^{8k}$ for every $n\ge2$. Decrease $\epsilon$ as necessary to ensure $C\epsilon\le\eta/8$. For a candidate matrix with the stated loss there are at least $(1-\eta/8)m$ good blocks. Mark a decoded variable high when its degree exceeds $n^K$. At least $\eta m/4$ good blocks must contain a high variable. Otherwise resetting all high variables to one loses fewer than $\eta m/4$ further tests. The remaining satisfied fraction exceeds $1-\eta/2$ while every coordinate has degree at most $n^K$, a contradiction.

In each such block select four **private** representative rows for $I,Z,O$ and one high variable. In each good block select the two private representative columns of $I,Z$. These columns are independent. For every pair of choices, the $4$-by-$2$ submatrix records the four projective rows after a common invertible linear map, since evaluation against two independent columns is invertible. Their normalized fourth coordinate is a rational function over $\mathbb Q$ of the eight entries, by the cross ratio with the three distinct frame rows. If all eight entries had degree at most $N^k$, the compositum of their fields would have degree at most $N^{8k}\le n^K$, impossible. At least one entry in this rectangle has degree greater than $N^k$.

These rectangles are disjoint because the selected rows and columns are private, even when their blocks correspond to the same test. There are at least $(\eta/4)(1-\eta/8)m^2$ rectangles. This proves the second assertion with $\delta=(\eta/4)(1-\eta/8)/C^2$.
