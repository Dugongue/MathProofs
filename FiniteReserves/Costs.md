# A universal quantifier in two cost coordinates

Suppose every demand can be met exactly on average by alternating two answers. Even if we are given all the convex hulls of the answer sets, deciding whether a reserve of a specified size suffices is $\Pi_2^P$-hard. This holds with just two nonnegative integer costs in binary. It also holds with small unary costs if the number of coordinates may grow.

The proof gives an inverse theorem. Certain demands force every smallest reserve to be a particular set, up to translation. An extra demand then tests a quantified predicate on that set. We realize the answers by minimum-weight binary syndrome decoding and by rank-one matrices. All proofs here are informal. The [general complexity theorem](Complexity.md) uses these constructions to obtain NEXP-completeness.

## An inverse theorem for the reserve

Use paired coordinates with costs $a=(B+v,B-v)$ and budget $b=(B,B)$, where $v$ ranges over a prescribed set of integer vectors and $B$ dominates their absolute values. Call $v$ a move. A reserve is a nonempty finite set of integral states such that from each state $r$, for every demand, some answer and successor $r'$ satisfy $a+r'\le b+r$ coordinatewise.

For minimum size it suffices to use states $p$ with transitions $p\mapsto p-v$. Indeed, restrict a reserve to states minimizing the sum of all coordinates. Every successful transition there must preserve this sum and hence be an equality in every coordinate. Keeping only the first half of each state gives the asserted rule. Conversely lift $p$ to $(p,-p)$ and translate to make all coordinates nonnegative. In particular every lower bound below applies to reserves allowing slack.

**Digit lemma.** Give $d\ge1$ demands, each with two opposite moves. In either row of the table the minimum size is $2^d$, and in the reduced coordinates every reserve of this size is a translate of $P$.

| Move pairs, $0\le i<d$ | $P$ |
|---|---|
| $\pm e_i$ in $\mathbb Z^d$ | $\{0,1\}^d$ |
| $\pm 3^i$ in $\mathbb Z$ | $\{\sum_i t_i3^i:t_i\in\{0,1\}\}$ |

Both displayed sets work by toggling a digit. For the first row, project away coordinate zero. Each nonempty fibre has at least two points by the zeroth demand. The projection satisfies the remaining demands. Induction, starting with a singleton for zero demands, proves the bound. At equality the projection is a translated cube and each fibre is a consecutive pair. On every edge of the projected cube the corresponding demand has only one possible direction, so the two endpoint fibres coincide by inclusion both ways. Connectivity finishes the proof.

For the second row, split by residue modulo three. There are at least two classes by the unit demand. Within each class subtract its residue and divide by three. The remaining demands give the inductive bound for each class. At equality there are just two classes. Orient them so the second residue is the first plus one modulo three. Every point in the first must move by $+1$ and every point in the second by $-1$. Hence the second class is the translate of the first by one. The assertion follows by induction.

## Encoding a quantified circuit

Take a Boolean circuit $C(s,y)$ where $s$ consists of $d-1$ signs and $y$ is an arbitrary string of witness bits. We reduce the question

$$
  \forall s\in\{-1,1\}^{d-1}\quad\exists y\quad C(s,y)=1.
$$

Use either row of the digit lemma and write $w_i=e_i$ or $3^i$ accordingly. Add one demand. Its optional moves are

$$
 \pm\left(w_{d-1}+\sum_{i<d-1}s_iw_i\right)
 \quad\text{whenever } C(s,y)=1 \text{ for some }y.
$$

In the vector case always allow the fallback moves $2\{-1,1\}^d$. In the scalar case always allow $\pm3^d$. Use $B$ identically two in the first case and $3^d$ in the second. The descriptions have polynomial size via circuits that output moves from choices of signs, a fallback bit and witness bits. Failed optional choices may simply return a fallback move.

**Theorem.** The minimum reserve has size $2^d$ precisely when the quantified circuit is true. In every case its size lies between $2^d$ and $2^{d+1}$.

Indeed, a reserve at the lower bound reduces to a translate of $P$. No fallback joins points of $P$. Differences in $P$ have digits in $\{-1,0,1\}$, uniquely even in the scalar case, by reducing modulo three and iterating. Thus from $\sum t_iw_i$ the only possible optional move has digits $2t_i-1$ and leads to the complementary vertex. On the half with $t_{d-1}=1$, availability tests exactly the displayed formula, one universal choice at each vertex. Opposite moves handle the other half. For the upper bound, take the union of $P$ and its translate by any fallback move, using the extra demand to switch between them.

This proves $\Pi_2^P$-hardness under polynomial-time many-one reductions by the quantified Boolean circuit characterization of that class. On this particular format with the circuit supplied, the test is also in $\Pi_2^P$. All single-demand periods are exactly two because zero is absent and opposite choices are available. Every convex hull is explicit and independent of $C$. The optional moves are strictly inside the fallback hull in move space. Even a witness attaining a minimum for any supplied linear price is easy to return.

**Exponential gap.** For an ordinary SAT circuit $D(y)$ retain the $d$ basic demands. Add another $d$ demands indexed by $i$. Always allow $\pm 3^{d+i}$ and additionally allow $\pm3^i$ if the witness satisfies $D$. When satisfiable the answer is exactly $2^d$. Otherwise the second row of the lemma with $2d$ digits gives exactly $4^d$. Again the hulls are independent of satisfiability. For the unary version use $\pm 2e_i$ as the permanent alternatives and $\pm e_i$ as the conditional ones. In the unsatisfiable case each nonempty coordinate fibre needs at least four points. With at most three, the least point would force its translates by one and two, leaving the middle point without a distance-two neighbour. Projection and induction now give $4^d$, attained on $\{0,1,2,3\}^d$.

Exponential memory in general energy games is classical, see [Chatterjee, Randour and Raskin](https://arxiv.org/abs/1201.5073). The distinguishing feature here is the classification at equality and the resulting test by interior moves. The hardness statements use succinctly specified answers. They do not assert hardness for fully enumerated move lists.

## Minimum-weight decoding with a fixed partition

We give the transfer in detail since knowing the minimum weight of each syndrome leaves the quantified question intact.

**Realization theorem.** Let a Boolean circuit take a demand string $x$ and free bits $z$ and output the positive and negative parts of an integer move $v$ in binary or unary. There is a binary parity-check matrix $H$ with bounded row and column weights, a fixed partition of its coordinates with positive integer weights, budgets independent of $x$, and syndromes $h(x)$ such that the following hold.

* The minimum-weight solutions of $Hu=h(x)$ are in bijection with all strings $z$. Their common Hamming weight is given by the construction and independent of $x$.
* Summing the weights of the selected coordinates within each part and subtracting the corresponding budgets returns exactly $(v,-v)$. For unary outputs every weight can be one.
* The length is linear in the circuit description including input and output wires. One can arrange both rate and relative minimum distance of $\ker H$ bounded below by positive constants. The construction takes polynomial time.

Here a selected coordinate means a position where $u$ equals one. Only the difference of cost and budget occurs in the transition inequality. Thus this transfer preserves minimum size exactly.

**Proof.** Use gates of fan-in at most two and split large fan-out by binary trees of copy gates. Include dedicated output wires. Give each wire a variable $u_j$ with a complementary variable $1-u_j$, using an affine parity check. Fix the demand wires by single-coordinate checks. All of these pairs contribute one unit of Hamming weight each regardless of the assignment.

For each gate list the forbidden local bit tuples on its inputs and output. For each forbidden tuple $f$ of length $k\le3$, with actual local tuple $t$, include one fresh coordinate for each nonzero $\alpha\in\mathbb F_2^k$, forced by a parity check to be

$$
 1+\alpha\cdot(t+f)\pmod2.
$$

At $t=f$ the contribution to weight is $2^k-1$. Otherwise the nonzero linear functional is balanced on the full space, so the contribution is $2^{k-1}-1$. These strict penalties force every gate at a minimum because every input extends to a valid computation. The minimum is the number of wire pairs plus the sum of the lower contributions over forbidden tuples. Every auxiliary bit is forced. Each wire occurs in boundedly many local checks.

For each move coordinate write $v_i=\sum_j c_j(p_j-n_j)$ using matching places for its two parts. Here $c_j$ are place values, all one for unary. Put the bits $p_j,1-n_j$ in the first part of this pair of accounts and $1-p_j,n_j$ in the second, each weighted by $c_j$. With budgets $\sum_j c_j$ on each side this gives the required differences. The remaining coordinates carry constant total Hamming weight on minimum words. Add them with unit weight to any one part and increase its budget by that constant.

**Protecting distance and rate.** Let $m$ count the wire variables before complementation, and let $n\le m$ count demand wires. Take an explicit asymptotically good binary code of length $N=O(m)$ and dimension $K\ge2m$ with bounded row and column weights in its parity checks. A construction is recalled below. Choose $K$ information positions by elimination. Identify the first $m$ with the wire variables by equality checks. Pin the other $K-m$ to zero. Adjoin all $N$ code positions in complementary pairs with their own checks. This adds exactly $N$ to every feasible weight, counted in the constant part. Each wire assignment has a unique extension.

The new matrix still has bounded check and column weights. In its kernel the $m-n$ non-demand wire values are free, since the gate checks only define the penalty coordinates. If $n$ is large, first add $m$ dummy gate outputs from constant gates, so the new free fraction is at least one half. These gates have unique minimizing outputs. Any nonzero kernel word must change some wire and hence changes a positive fraction of the protecting code. The total length is $O(m)$, which proves both bounds.

For completeness use the edge construction of [Sipser and Spielman](https://doi.org/10.1109/18.556667). Start with the eight-regular graphs on $L=\mathbb Z_t^2$ of [Hoory, Linial and Wigderson, Theorem 8.2](https://www.math.ias.edu/~avi/PUBLICATIONS/MYPAPERS/HLW06/hlw06.pdf). Their normalized second eigenvalue is at most $5\sqrt2/8$. Make the walk lazy by adding eight loops per vertex, counted as eight identity transitions. A large constant power gives a symmetric transition matrix $M$ of norm at most $\epsilon<1/200$ on constants' orthogonal complement. Take the bipartite multigraph on two copies of $L$ with biadjacency $DM$, where $D$ is the constant number of walk choices.

Put a bit on each edge. At each vertex impose a fixed binary linear code of length $D$, dimension at least $3D/4$ and distance at least $\delta D$ for $\delta=1/100$. Such a code exists for sufficiently large power. For a random matrix of $D/4$ parity checks the expected number of nonzero kernel vectors of weight below $\delta D$ is at most
$2^{-D/4}(1+\delta)^D\delta^{-\delta D}<1$ by the binomial theorem. The local code can be fixed by finite search.

There are $N=D|L|$ bits and at most $N/2$ checks. For a nonzero word let $a,b$ be the fractions of vertices incident to a nonzero bit on the two sides. The fraction of edges between those sets is at least $\delta\max(a,b)$ and at most $ab+\epsilon\sqrt{ab}$ by subtracting means in the indicator vectors and applying the norm bound. Thus $\min(a,b)\ge\delta-\epsilon$, giving relative weight at least $\delta(\delta-\epsilon)$. Choosing the least $t\ge 2$ with $Dt^2\ge4m$ gives the promised size and dimension. The constants in this existence proof are very large.

The circuits above can include a demand selector and use a common list of free inputs, ignoring unused bits. Thus the hardness and gap hold for different syndromes of **one matrix per instance**, with a common partition, known minimum weights and even an easily produced minimum word for each syndrome. The question concerns the joint use of available minimizers across successive demands.

## Sparse rank-one realization

Over any field take one index for each circuit wire and an anchor $0$. Seek a square rank-one matrix $A$ with $A_{00}=1$. Impose

$$
 A_{i0}=A_{0i}=A_{ii}
$$

for each wire. The anchor forces $A_{ij}=A_{i0}A_{0j}$, so each $A_{i0}$ is a bit. Use AND and NOT gates. For AND set $A_{k0}=A_{ij}$, and for NOT set $A_{k0}+A_{i0}=1$. Pin constants and the demand bits in the first column. These affine constraints use at most two entries per equation. Each free input extends uniquely to a matrix, and conversely. Reading output bits as the integers zero and one, the same weighted complementary-bit construction gives the same moves. This realizes both reserve results for sparse linear constraints on rank-one matrices, with no optimization over matrix rank.
