# The directed travelling salesman polytope inside every large cyclic tournament

For odd $N=2d+1$, orient the residues modulo $N$ by
$$
u\to v\quad\Longleftrightarrow\quad v-u\pmod N\in\{1,\ldots,d\}.
$$
Call this tournament $C_N$. Translations act transitively. Its minimum outdegree is $d$, so the length $2d$ singled out by Brukhman [1] means exactly a Hamiltonian path. Put
$$
P_N(x)=\sum_{H}\prod_{e\in H}x_e,\qquad Q_N=\operatorname{conv}\{\mathbf1_H:H\text{ a Hamiltonian path in }C_N\}.
$$
The path order is recovered from its arcs. Thus $Q_N$ is the Newton polytope over every field. Only the threshold motivates the construction. No general directed path theorem is needed.

## The fixed host theorem

For every $n\ge2$ and odd $N\ge4n-1$, the directed Hamiltonian cycle polynomial on $n$ labelled vertices is a projection of $P_N$ by distinct variables and constants zero and one. Its directed tour polytope is a coordinate face of $Q_N$ up to appending constant coordinates. Both statements hold with any prescribed subset of allowable tour arcs, assuming a tour exists for the face statement.

**Proof.** In increasing residue order use a block of inputs $I_i=i$, a middle interval $[n,N-n-1]$, and a block of outputs $O_i=N-n+i$, for $0\le i<n$. Every $O_i$ points to every $I_j$, since the forward distance is $n+j-i\in[1,2n-1]$.

Make $n$ chains. From $I_i$ visit the middle vertices congruent to $i$ modulo $n$ in increasing order, then $O_i$. Steps before the last have length $n$. For the last step let $m_i$ be the final middle vertex of that chain. The last $n$ middle vertices represent all residues, hence
$$
N-2n\le m_i\le N-n-1,\qquad 1\le O_i-m_i\le 2n-1\le d.
$$
The chains partition the host. Cut the first link of chain zero, $I_0\to n$. Keep the other chain links at weight one. Keep $O_i\to I_j$ with weight $y_{ij}$ precisely when $ij$ is an allowed tour arc, excluding loops. Give every other arc weight zero.

A surviving Hamiltonian path must start at $n$ and end at $I_0$, by zero indegree and zero outdegree respectively. Every remaining chain link is forced. Reading the transitions gives a tour rooted at zero, and opening any tour at the cut gives its unique lift. This bijection works over arbitrary commutative semirings. Minimizing the sum of the deleted coordinates exposes exactly the surviving paths at value zero whenever a tour exists. On that face only the transition coordinates vary, proving the geometric assertion. $\square$

The bound $4n-1$ is optimal for this specific layout requiring all $n^2$ output-to-input arcs. Indeed, among $n$ distinct outputs sharing an input, their forward distances to that input are distinct integers in $[1,d]$. Unwrap the outputs in the preceding semicircle. Their span is at least $n-1$, leaving at most $d-(n-1)$ common successors, since the first and last forward neighborhoods overlap in just that many positions or fewer. Thus $d\ge2n-1$. This makes no claim of optimality for other reductions.

## Polyhedral consequences

**The extension complexity of $Q_N$ is $2^{\Theta(N)}$.** Here extension complexity counts inequalities in a linear extended formulation, allowing equations for free. Take $n=\lfloor(N+1)/4\rfloor$. Adding the exposing equation and projecting the tour coordinates by $y_{ij}+y_{ji}$ gives the symmetric travelling salesman polytope for $n\ge3$. Its exponential lower bound follows from Rothvoß [2]. For the other direction use a unit flow in the acyclic graph of states $(S,v)$ with $v\in S\subseteq V$. Start at any singleton, append an unvisited outneighbor, and terminate at the full set. Each state transition records the corresponding host arc. Project by summing flows with equal arc labels. Every unit flow decomposes into source-to-sink paths by repeatedly subtracting the minimum flow on a positive path. The projection is therefore exactly $Q_N$, using $O(N^2 2^N)$ nonnegativity inequalities.

This includes an optimization statement with positive costs. For any $0/1$ tour cost array, give each retained transition cost one plus its tour cost, each chain link cost one and every deleted arc cost $n+2$. On the complete tour instance a lifted tour costs at most $N-1+n$. Any path using a deleted arc costs at least $N-1+n+1$. Hence minimizing in this fixed cyclic host recovers the tour optimum after subtracting $N-1$.

## A robust obstruction for positive computation

**Even bounded multiplicative error on two-level inputs requires exponentially many monotone gates.** Fix any finite $K_N\ge1$. Suppose a polynomial $F$ computed by a fan-in-two addition and multiplication circuit with nonnegative real constants satisfies
$$
K_N^{-1} P_N(x)\le F(x)\le K_N P_N(x)
$$
whenever each input independently takes the value $1$ or $t$, for every real $t>0$. Then the circuit has $2^{\Omega(N)}$ gates. The same hypothesis for a permanent of an $m\times m$ matrix of nonnegative affine forms forces $m=2^{\Omega(N)}$.

**Proof.** For any subset $S$ of arcs, scale its variables by $t$ and leave the others at one. Positivity and comparison as $t\to\infty$ imply that the maximum total exponent on $S$ is the same for both polynomials. Taking all arcs and also using $t\to0$ forces every monomial of $F$ to have degree $N-1$. Singleton sets force multilinearity. For $|S|=N-1$ the maximum equals $N-1$ exactly when $S$ itself is a monomial support. Consequently $F$ and $P_N$ have identical support, regardless of the allowed factor.

Here is an explicit extended formulation for the Newton polytope of a monotone circuit. Discard zero gates by simplification. Inject mass one at the output, proceeding toward the inputs. At addition gates split incoming mass arbitrarily into two nonnegative parts. At multiplication gates send the entire incoming mass to each operand. Sum contributions at shared gates and project to the masses arriving at variable inputs, grouped by variable. Constants contribute nothing. This uses at most two inequalities per addition gate.

To see exactness, expand a monomial by choosing one child of every occurrence of an addition and both children at a product. Its occurrence counts give feasible masses. Conversely any feasible masses specify random choices at each addition occurrence in proportion to the two outgoing masses, with arbitrary choices for zero mass. Induction down the circuit shows that expected occurrence counts equal the prescribed masses. The projected point is therefore an average of monomial exponent vectors. This proves the circuit bound.

For the permanent use a bipartite graph of rows and columns with parallel edges for the nonzero terms in each entry. Label each edge by the unit vector of its variable, or zero for a constant. The nonnegative edge weights with all vertex sums one form the convex hull of perfect matchings. Indeed the positive support satisfies Hall's condition by summing the weights at any subset of rows. Subtract the minimum weight on a supported perfect matching and renormalize the remainder until exhausted. The sum of weighted labels projects this polytope onto the Newton polytope of the permanent by positivity. There are at most $m^2(1+N(N-1)/2)$ inequalities, giving the asserted bound. This is the Newton polytope obstruction of Grochow [3] applied after the support argument. $\square$

The unrestricted range of $t$ matters. The proof offers no fixed-box approximation bound.

## Algebraic consequences

The fixed cyclic family is VNP-complete under polynomial projections over every field by the directed Hamiltonian cycle theorem [4]. For membership sum over Boolean $N\times N$ position-by-vertex matrices $B$. Multiply the transition product
$$
\prod_{k=1}^{N-1}\sum_{u\to v} B_{ku} B_{k+1,v} x_{uv}
$$
by the product over rows and columns of the indicator $\sum_i b_i\prod_{j\ne i}(1-b_j)$ for exactly one selected entry. The resulting summand has polynomial degree and circuit size and counts each path once.

More generally every arithmetic circuit lower bound for the directed tour polynomial transfers at $n=\lfloor(N+1)/4\rfloor$ under the same field and gate conventions allowing constants. This includes border size in the coefficient-space closure model, because a fixed substitution is a linear map of coefficient spaces and carries the closure into the closure of its image. The exponential bound proved above specifically concerns monotone computation.

## Sources

1. Jake Brukhman, [An elementary proof of Thomassé’s directed path conjecture](https://arxiv.org/abs/2612.09406), 2026. Motivation and threshold.
2. Thomas Rothvoß, [The matching polytope has exponential extension complexity](https://arxiv.org/abs/1311.2369). See the consequence for the symmetric travelling salesman polytope.
3. Joshua A. Grochow, [Monotone Projection Lower Bounds from Extended Formulation Lower Bounds](https://arxiv.org/abs/1510.08417).
4. Leslie G. Valiant, *Completeness Classes in Algebra*, STOC 1979. For a recent statement of the field scope see [Testing Equivalence to the Hamiltonian Cycle Polynomial](https://arxiv.org/abs/2606.26653).
