# An exact equilibrium test for three reversible Markov chains

For each computably enumerable $K\subseteq\mathbb N$, there exist three fixed **symmetric, strictly positive, invertible rational stochastic matrices** of size $m$ and a rational quadratic probability path $p(t)$, $0\le t\le1$, with the following property. Start at $p(1/(n+1))$. At any finite word the first probability is at least $1/m$, and

$$n\in K\quad\Longleftrightarrow\quad\text{some nonempty word gives first probability exactly }1/m.$$

All matrices and all inputs have entries at least $1/(2m)$. Total variation distance to the uniform law therefore contracts by at least a factor two per step. The target concerns one probability. Invertibility precludes hitting the entire uniform law from a nonuniform start.

The main difficulty in passing from [positive channels](../TensorMethodsR10/Geometry.md) to reversible letters is that traversing a simulated edge backwards applies its transpose, not generally its inverse.

## A group test closed under transpose

Use the finite presentation $\pi:F\to Q$ and four affine links $w_i(n)$ of the [affine construction](../TensorMethodsR8/Geometry.md). Thus $\pi(w_1w_2w_3w_4)=1$ exactly for $n\in K$, and the words are $a^n b,a^{-n}c,a^n b^{-1},a^{-n}c^{-1}$ in order. Enlarge the free alphabet by a disjoint primed copy of every letter. For each original relator add the word in reverse order with each letter primed, retaining exponents. The new quotient is a free product of the original and the mirrored presentation, and retracts onto the original by killing the primed letters. Write $\theta$ for the order-reversing involution that exchanges primed and unprimed letters. It descends to the enlarged quotient.

Here is a faithful integral representation with $\rho(\theta u)=\rho(u)^\top$. Let $A,B=A^\top$ be the two free shears with off-diagonal entry two, as in [Sanov's theorem](https://shpilrain.ccny.cuny.edu/2x2matrices.pdf#page=1). For $h$ original letters choose $M>h$. Use $A^M$ for $a$, and $B^i A B^{-i}$ for the others, $1\le i<h$. Use the transposes for primed letters.

To check freeness, draw an oriented $A$-cycle and a $B$-cycle of length $M$ sharing only their root. Add an $A$-loop at vertex $i$ of the $B$-cycle and a $B$-loop at vertex $-i$ of the $A$-cycle for $1\le i<h$. The graph admits at most one outgoing edge of each signed label at every vertex, allowing traversal in reverse. Therefore a reduced path has a reduced label word. Take a spanning tree by opening the $B$-cycle just before the root and the $A$-cycle just after it. The free loops from the omitted edges and added loops give precisely the listed family, up to choice of cycle orientation. This proves faithfulness. The image excludes $-I$.

Use the same tuple action as before,

$$X_i\mapsto \rho(u_{i-1})X_i\rho(u_i)^{-1},\qquad
\pi(u_0)=\pi(u_4),$$

now in the enlarged presentation. It still has a finite list of generators and inverses, by the diagonal and relator construction at the endpoints. Starting at $X_i=\rho(w_i(n))$, the identity tuple remains reachable exactly for $n\in K$ by telescoping. The entries are affine because $\rho(a)=A^M$. In the standard matrix-entry basis, transposing an action replaces every $u_j$ by $\theta u_j$. This is allowed since endpoint equality survives $\theta$.

## Three symmetric letters

List the actions as $G_1,\ldots,G_\ell$, including inverses. Use $2\ell$ copies of the tuple space, with just one initially occupied. Along a path through these copies, color successive edges alternately one and two. Each color swaps the endpoints of its disjoint edges by identity transport, fixing unmatched copies. A third letter exchanges copies $2i-1,2i$ by $G_i$ forward and $G_i^\top$ backward. These three integer matrices $S_j$ are symmetric and invertible. Any listed action is accessible using the path. Conversely every word preserves a single occupied block and performs an allowed action there.

Let $x(n)=x_0+n x_1$ be the starting vector. Define the integer positive semidefinite matrix $D$ by the quadratic form summing $b^2+c^2+(a-e)^2$ over every matrix $\begin{pmatrix}a&b\\c&e\end{pmatrix}$ in every block. The value vanishes exactly at a hit since a scalar determinant-one matrix in the free image is $I$. Thus the linear functional $v=\operatorname{vec}(D)$ on the tensor square of the state is nonnegative there, with zeros precisely at hits.

## A single stochastic coordinate

The lifted letters $S_j\otimes S_j$ remain symmetric and invertible. Append dummy coordinates carrying the identity action and initial value zero. Extend $v$ by enough ones to make its squared Euclidean norm a perfect square $b_0^2$. A rational orthogonal reflection $O$ takes $v/b_0$ to $e_1$ (use the identity if they already agree). Conjugate the padded letters by $O$ to get $L_j$, of common dimension $h'$. The transformed first coordinate now reads the quadratic test divided by $b_0$.

Set $m=2h'$, let $H$ have columns $e_{2i-1}-e_{2i}$, and put $J=\mathbf1\mathbf1^\top/m$, $P=HH^\top/2$. Define

$$B_j=J+\epsilon\left(HL_jH^\top/2+I-J-P\right).$$

Choose a positive rational $\epsilon$ so small that every perturbation entry has absolute value at most $1/(2m)$. The matrices are symmetric with row sums one. On constants they act as identity, on the columns of $H$ by $\epsilon L_j$, and on the remaining orthogonal complement by $\epsilon I$. Hence all are invertible.

Let $y(t)=tx_0+(1-t)x_1$ and

$$p(t)=\mathbf1/m+\eta H O\,\operatorname{pad}(y(t)\otimes y(t)).$$

Choose rational $\eta>0$ small enough to ensure the entry bound on the entire interval, for instance using the sum of absolute coefficients of each quadratic. After word $w$ of length $s$ at $t=1/(n+1)$, the first probability minus $1/m$ equals

$$\frac{\eta\epsilon^s}{b_0(n+1)^2}\,(S_w x(n))^\top D(S_w x(n)).$$

This proves the equivalence. For contraction, each $B_j$ is half $J$ plus half another stochastic matrix. The common stationary distribution is uniform, so every individual step obeys detailed balance. Products need not be symmetric.

**Context.** [Rote's fixed probabilistic automata results](https://drops.dagstuhl.de/storage/00lipics/lipics-vol345-mfcs2025/LIPIcs.MFCS.2025.86/LIPIcs.MFCS.2025.86.pdf) concern related cutpoint problems with positive doubly stochastic matrices. The additional structure here is symmetry of every letter, invertibility, and an exact one-sided equilibrium test. A targeted search did not establish priority.
