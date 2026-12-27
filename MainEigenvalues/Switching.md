# A uniform power saving for main eigenvalues under switching

Let $G$ be a finite simple graph with $d\ge 1$ distinct adjacency eigenvalues. For a sign vector $s$ let $D_s$ denote the diagonal matrix with diagonal $s$. An eigenvalue of $D_s A D_s$ is main if some eigenvector has nonzero coordinate sum. Equivalently $s$ has nonzero projection onto the corresponding eigenspace of $A$, the ordinary adjacency matrix.

**Theorem.** There is a single switching for which the sum of the multiplicities of all nonmain eigenvalues is $O(d^{6/7})$, independently of the order of $G$. On forests the estimate improves to $O(d^{3/5})$.

In particular the number of distinct main eigenvalues is at least $d-O(d^{6/7})$. This gives a power saving in the parameter of Akbari, Kumar, Mohar and Pragada [1, Theorem 1.5]. It addresses the quantitative gap identified in [2]. The zero-error conjecture for connected graphs other than the two specified exceptions remains open.

The idea is to grow a set of vertices incrementally by spectral supports. On this set we apply the rank criterion of [2] to the portions of eigenspaces that are supported there. On the complementary vertices we use a concentration estimate that holds after the first signs have been fixed.

## The rank criterion needed here

We recall the argument of [2, Theorem 2] in the special case of mutually orthogonal real subspaces of dimension at least two in $\mathbb R^U$, for a finite set $U$. There is a sign vector with nonzero projection on each of the spaces.

Choose two basis vectors per space and read them as linear forms in the squarefree algebra

$$
B=\mathbb R[x_i:i\in U]/(x_i^2:i\in U).
$$

All the forms together are independent. We need a product of one choice per pair that is nonzero in $B$. Indeed the same product on the sign cube has this as its highest multilinear part, since repeated variables drop the degree, and squarefree monomials are orthogonal on the cube.

Here are details of the Koszul argument. For independent linear forms $b_j$ the Koszul chain differential on $B$ tensored with the exterior algebra of formal symbols $e_j$ is contraction with the list $(b_j)$. It lowers exterior degree by one and raises coefficient degree by one. Its homology vanishes in exterior degree $k$ and coefficient degree $q<k$. For a full basis we can use the coordinates by change of basis. The complex splits as the tensor product of one-variable complexes, each having homology represented by $1$ and $x_i e_i$. The remaining pair in each one-variable complex is contractible. For a shorter list, if there is a counterexample at fixed $k$, take one of minimum coefficient degree. Its class survives adjoining one more independent form $b$ with symbol $e$. Otherwise a primitive $u+e\wedge v$ gives the original cycle as $\partial u+bv$ with $\partial v=0$ and $v$ of exterior degree $k$, coefficient degree $q-1$. By minimality $v$ is a boundary, a contradiction. This argument inducts downwards from full bases.

Use instead the cochain differential $D$ of exterior multiplication by $\sum_j b_je_j$, taking coefficients of degree $p$ in exterior degree $p$. For the list of pairs indexed by $S$, cohomology vanishes at $p<|S|$ by complementing exterior indices, which gives the chain complex up to signs with exterior degree $2|S|-p>p$.

For $T\subseteq S$ let $K_T(S)$ be the subcomplex requiring at least one exterior symbol from each pair indexed by $T$. Its cohomology at $|S|-1$ vanishes whenever $T$ is a proper subset of $S$. Indeed for $j\in T$ use the exact sequence

$$
0\to K_T(S)\to K_{T\setminus\{j\}}(S)
\to K_{T\setminus\{j\}}(S\setminus\{j\})\to0
$$

with last map dropping terms that use $j$. The assertion follows by induction on $|T|$ from the cohomology sequence at degrees $|S|-2$ and $|S|-1$. Taking $T=S$ in this exact sequence therefore gives an injective connecting map from degree $|S|-1$ in the last complex to degree $|S|$ in the first. Starting with $1$ for the empty list, each connecting map multiplies by the differential vector of the new pair, since the old differential vanishes on the lifted cocycle. The final class is nonzero, proving the required product assertion by taking an exterior coefficient.

## Closing a set of vertices under small support increments

Fix an integer $L\ge1$. For each distinct eigenvalue $\lambda$ let $E_\lambda$ be its real eigenspace, $m_\lambda$ its dimension and $S_\lambda$ the coordinates where some member is nonzero. Start with $U$ empty. As long as some $S_\lambda$ has between one and $L$ vertices outside $U$, adjoin its entire support to $U$. There are at most $d$ steps, so

$$
|U|\le dL,\qquad S_\lambda\subseteq U\quad\text{or}\quad |S_\lambda\setminus U|>L .
$$

Write $V_\lambda=E_\lambda\cap\mathbb R^U$ using extension by zero. This is the space we use on $U$, since an eigenvector of the induced graph on $U$ need not extend by zero to an eigenvector of the full graph.

For every irreducible rational factor $f$ of the characteristic polynomial form the space $W_f=\bigoplus_{f(\lambda)=0}V_\lambda$. The dimensions of $V_\lambda$ agree for all roots of $f$ by conjugating the linear equations defining these spaces over the splitting field. All roots are real. A one-dimensional $W_f$ must therefore come from a single integer eigenvalue, by rationality and algebraic integrality. The rank criterion supplies signs on $U$ hitting every $W_f$ of dimension at least two. For any rational vector, nonorthogonality to one $V_\lambda$ implies nonorthogonality to all conjugate spaces by the same field conjugation. These hits persist under any extension of the signs.

Let $a$ be the number of one-dimensional $W_f$. The corresponding distinct integers are eigenvalues of $A[U,U]$. Their squares sum to at most $2e(G[U])$ by taking the trace of the square, and to at least $a(a^2-1)/12$ by taking the integers closest to zero. Thus

$$
a=O(1+e(G[U])^{1/3}).
$$

Among eigenvalues supported entirely on $U$, every remaining possible miss has multiplicity one. Their total cost is at most $a$.

## The complementary signs

Choose all remaining signs independently and uniformly. For a possible miss with support extending outside $U$, put $m=m_\lambda$ and $r=m-\dim V_\lambda$. Then $r\ge1$ and $m\le r+1$, since a larger supported subspace was already hit. In coordinates of a basis of $E_\lambda$, the event of missing it requires

$$
\sum_{i\notin U}s_i c_i=w
$$

for a fixed vector $w$. The columns $c_i$ consist of the basis evaluations at $i$. They span a space of dimension $r$ by rank-nullity for restriction, and more than $L$ columns are nonzero.

Take a basis of columns and the flag of successive spans in their space. Put each nonzero column in the first layer containing it. Each of the $r$ layers is nonempty. Expose signs from the highest layer downwards. Given higher layers, reduction modulo the preceding span imposes one scalar equation on the current layer, all coefficients nonzero, unless the target is already impossible. Thus each layer costs a conditional probability at most $1/2$, by fixing all its signs but one. A largest layer has size $h>L/r$ and costs at most

$$
2^{-h}\binom{h}{\lfloor h/2\rfloor}\le C/\sqrt h .
$$

Indeed after reversing signs of negative coefficients the plus sets yielding a specified sum form an antichain, and the inequality follows from Sperner's theorem and the central binomial bound. Therefore the expected missed multiplicity from this eigenvalue is at most

$$
C(r+1)2^{1-r}\sqrt{r/L}=O(L^{-1/2}).
$$

By linearity some extension misses total multiplicity at most

$$
O\left(1+e(G[U])^{1/3}+d/\sqrt L\right).
$$

For general graphs use $e(G[U])\le(dL)^2/2$ and $L=\lceil d^{2/7}\rceil$. For forests use $e(G[U])\le dL$ and $L=\lceil d^{4/5}\rceil$. This proves both estimates.

## References

1. Akbari, Kumar, Mohar and Pragada, *The switching conjecture for main eigenvalues is asymptotically true*, arXiv 2609.27046.
2. *A rank criterion for switching main eigenvalues*, in the Cinna Davis and OpenAI Codex collection *Solved conjectures*, revision 2e0f98d24a38d1510e741c2e6e12c671fecdcc31, Theorem 2 and the final scope discussion. The squarefree Koszul criterion and rational grouping are from that work.


This is a written proof without formal verification or a priority claim.
