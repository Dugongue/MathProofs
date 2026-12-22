# Arbitrary auxiliary tensors in integral diagonal extraction

We study the weighted tetrahedron of [Tomov, section 7](https://hexagonmath.org/pdf/2612.06018v1) alongside weighted graph tensors. The integral restriction questions of [Ganz](https://hexagonmath.org/pdf/2612.03148v1) motivate allowing an arbitrary nonzero tensor to be returned unchanged. The main device is the support of the matrices of **least positive rank** in a contraction space. It survives even when no contraction of the auxiliary tensor has rank one.

All tensors have three ordered slots over finite free integral lattices. Products group matching slots, and $\succeq$ means restriction by three integral linear maps. Write $\Delta_r$ for the unit diagonal of length $r$.

## Two kinds of factors

In the zero-sum lattice on the vertices of a finite graph put $a_{ij}=u_i-u_j$ for $i<j$, with $u_i$ the coordinate vectors. Use a separate middle basis vector $m_e$ for each edge. Our factors are

$$
 W=\sum_e w_e a_e\otimes m_e\otimes b_e,\qquad M_e=a_e b_e^t,
$$

with nonzero integral weights, and one of the following choices.

* For a connected simple triangle-free graph on at least two vertices take $b_e=a_e$.
* For the tetrahedron take the complete graph on four vertices and put $b_{ij}=\operatorname{sgn}(i,j,k,l)a_{kl}$ for the complementary pair $k<l$.

Both outer ranks are the number of vertices minus one. For graph factors put $h_e=|w_e|$. For tetrahedra put

$$
 h_e=\gcd\left(|w_e|,\operatorname{lcm}_{f\ne e}|w_f|\right).
$$

Use a fixed finite nonempty set of primes containing all weight primes. Write $v(t)$ for the vector of their valuations on a nonzero integer and $P^x=\prod_p p^{x_p}$. Set $c_e=v(h_e)$. A first cut is the set of edges crossing a nontrivial vertex partition into two parts. Third cuts are the same for graph factors and the images of first cuts under edge complementation for tetrahedra.

For each factor $i$ and nonnegative price vector $\lambda$ define

$$
 f_i^j(\lambda)=\max_{C\text{ a slot }j\text{ cut}}\min_{e\in C}\lambda\cdot c_{i,e},
 \qquad f_i=\max(f_i^1,f_i^3).
$$

Consider any finite family satisfying the following compatibility condition. At each price there is a single slot $j\in\{1,3\}$ with $f_i=f_i^j$ at that price for every factor. This holds for any family of graph factors together with copies of one weighted tetrahedron and any tetrahedra having equal weights on opposite edges. Indeed in the latter case complementation preserves costs.

## Theorem 1. Replacement of arbitrary catalysts

For multiplicities $n_i\ge0$ put $X=\bigotimes_i W_i^{\otimes n_i}$ and let $r$ be the product of its outer ranks, counting one outer rank per factor occurrence. For a positive integer $m$ the following are equivalent.

1. Some nonzero integral tensor $C$ satisfies $X\otimes C\succeq m\Delta_r\otimes C$.
2. Every nonnegative price satisfies
   $$
   \lambda\cdot v(m)\ge\sum_i n_i f_i(\lambda).
   $$
3. One can take $C$ to be a finite diagonal with positive integral entries.

### Minimal contraction lemma

Work first over the rationals. The middle contraction space of a tensor consists of its matrices obtained by applying linear functionals to the middle slot. Suppose the smallest positive matrix rank in the space of $C$ is $s$. The smallest positive rank for $W\otimes C$ is also $s$, and every matrix of that rank has the form $M_e\otimes N$ for a rank-$s$ contraction of $C$.

Indeed use vertex coordinates on both outside slots. Each vertex block belongs to the contraction space of $C$, so any nonzero block has rank at least $s$. Equality is attained by a product. For a matrix of total rank $s$ factor it as $UV^t$ with inner dimension $s$, using vertex blocks $U_i,V_j$. Each nonzero $U_i$ participates in a nonzero block by full column rank of $V$, hence has column rank $s$. The same holds for each active $V_j$. Thus every pair of active indices gives a nonzero block. Both block sums $\sum U_i,\sum V_j$ vanish by the zero-sum conditions and full column ranks. Each active set has at least two indices.

For a tetrahedron diagonal blocks vanish, so the active sets are disjoint complementary pairs. For a graph factor the block array is symmetric under exchanging the vertex indices, so the active sets agree and form a clique. Triangle-freeness forces a pair. The zero sums now give precisely the asserted form, absorbing signs into $N$. Iteration gives the same result with a word of edges $I$ and matrix $M_I=\bigotimes M_e$ for any product.

There is an integral refinement. If $M_I\otimes N$ is an integral middle contraction, then $N$ belongs to $h_I$ times the lattice of integral contractions of $C$, where $h_I$ is the product of the chosen contents. For graph factors the off-diagonal entry at the edge isolates its coefficient. For tetrahedra the sole relation on the matrices is $\sum_e M_e=0$ up to scalar. Indeed each off-diagonal entry compares, with opposite signs, the two edges from its row vertex avoiding its column vertex. Equality of these incident coefficients propagates to all edges. Thus any difference of coefficient coordinates is well-defined. For each prime separately choose $f\ne e$ with valuation of $w_f$ at least that of $h_e$. The coefficient difference at $e,f$ takes value one on $M_e$ and sends all weighted generators to multiples of the prime part of $h_e$. Tensor these tests over the word and combine divisibilities in a basis of the free contraction lattice. This proves the refinement. Conversely $h_e M_e$ is attainable for each factor. In the tetrahedron case choose a common shift divisible by all other weights and congruent to $-h_e$ modulo $|w_e|$, possible by the gcd formula.

### Necessity

Replace the outer lattices of $C$ by the intersections of their rational supports with the lattices. These are direct summands by primitivity. Inclusion and projection preserve the restriction, and the two outer maps are now rational isomorphisms since the target has full outer supports of the same dimensions as the source. Iteration with the returned tensor gives, for every $t\ge1$,

$$
 X^{\otimes t}\otimes C\succeq m^t\Delta_{r^t}\otimes C.
$$

Choose finitely many integral middle contractions $N_l$ of $C$ of rank $s$ whose column and row spaces together span the respective sums $U,V$ of those spaces over all rational rank-$s$ contractions. This is possible by finite dimension and clearing denominators. Pull back the output matrices $m^t E_{aa}\otimes N_l$ for all diagonal positions $a$ and these fixed $l$, using the middle map and undoing the two outer isomorphisms. Each input matrix has rank $s$ and is an integral contraction, hence has the form in the lemma. Its column space lies in the first outer product space tensored with $U$. The sum of these column spaces has dimension $r^t\dim U$ by invertibility and the output description, so fills that space. The analogous conclusion holds for rows and $V$.

Fix a price and the compatible slot, choosing an attaining cut at each occurrence. On that side take the product of functionals summing coordinates over one shore of each corresponding vertex partition. This nonzero functional kills every edge word that misses a prescribed cut. The spanning conclusion forces at least one pulled-back matrix with a word meeting all cuts. Its $h_I$ divides every output entry of the corresponding matrix by the integral refinement and integrality of both outer maps. Fix a nonzero entry $z_l$ in each $N_l$. It follows that

$$
 t\sum_i n_i f_i(\lambda)\le \lambda\cdot v(h_I)
 \le t\lambda\cdot v(m)+\max_l\lambda\cdot v(z_l).
$$

Letting $t$ grow proves condition 2.

### Sufficiency

For each price the edges of cost at most $f_i(\lambda)$ meet all cuts on both sides. In a graph they therefore contain a spanning tree. On four vertices they contain a spanning path, since a connected graph with no spanning path must be a star and its opposite edges then isolate a vertex. The opposite of a spanning path is again a spanning path. Tree differences give integral bases of zero-sum lattices by summing along paths. Thus choosing such trees or paths independently gives a product basis on both sides. By the integral refinement and its converse this extracts the diagonal of word contents $h_I$ for the selected words. Call any such tree or path selection an action. Condition 2 guarantees that for each price some action has all increments $d_I=v(h_I)-v(m)$ of nonpositive price.

We give the boundedness argument in detail. For finitely many actions with this price property, there is a bounded region $R$ in the nonnegative orthant containing zero such that at every $x\in R$ some action keeps $(x+d_I)_+$ in $R$ for every one of its words. Here positive part acts coordinatewise. Form the Minkowski sum $Z$ of segments $[-d,d]$ for all nonzero increments and their coordinate sign changes, with unit coordinate segments $[-u_j,u_j]$ included. The polyhedron $K=Z-\mathbb R_{\ge0}^s$, now using $s$ for the number of primes, is closed under positive part since $x\le z\in Z$ implies $x_+\le |z|\in Z$. Its facet normals pointing outward are nonnegative.

At any vertex take the sum of incident facet normals as price. Its maximum is unique at the vertex, which lies in $Z$ since subtracting any nonzero orthant vector cannot give a vertex. Thus no nonzero generator is orthogonal to this price. Choose an action with nonpositive prices. For each nonzero chosen increment $d$ the maximizing segment endpoint is $-d$. Every incident facet normal also maximizes at that vertex, hence favors the same endpoint weakly by additivity of maxima over Minkowski sums. Consequently all chosen increments have nonpositive pairing with each incident normal.

Fix a slack threshold larger than zero and all pairings of facet normals with increments. In a sufficiently large positive dilation of $K$, the facets with slack below that threshold at any given point meet at a vertex. Indeed for each family with empty common face the sum of slacks on $K$ attains a positive minimum by linear programming, and dilation multiplies this minimum. There are finitely many families and each nonempty face contains a vertex since there are no lines. The action at that vertex respects all close facets, while the others have sufficient slack. Intersecting the dilation with the nonnegative orthant gives the required bounded $R$ by closure under positive part.

Use the integral points of $R$ as states. At each state $x$ choose the guaranteed action with its $r$ arrows to $y=(x+d_I)_+$. Equal probabilities on these arrows give a rational transition matrix with a rational stationary distribution. Cesàro averages have a stationary limit point, and the feasible distributions form a nonempty rational polytope having a rational vertex. Clear denominators to obtain multiplicities $N_x$, giving exactly $rN_y$ incoming arrows at $y$ when each outgoing list at $x$ is used $N_x$ times. Take $N_x$ copies of $P^x$ in a diagonal. Each corresponding input block extracts slots $P^x h_I$ dividing $mP^y$ by the update. Scale and permute the slots using the incoming counts. This gives condition 3 and finishes the proof. $\square$

## Theorem 2. One catalyst for every power and every target

For a fixed compatible family there is a **single** nonempty diagonal $D$ that works simultaneously for all multiplicities and all positive targets satisfying Theorem 1. Moreover a fixed positive integer $H$ suffices for the uncatalyzed restriction $X\succeq Hm\Delta_r$ throughout that region.

**Proof.** The vectors $(n,x)$ satisfying the price bounds with $x$ in place of $v(m)$ form a rational polyhedral cone in the nonnegative orthant. Indeed all cost comparisons partition price space into finitely many rational polyhedral cones on each of which every $f_i$ is linear. Testing their finitely many generating rays suffices. The integral points of the resulting cone form a finitely generated additive monoid. To see this take integral ray generators and subtract the integer parts of coefficients in a nonnegative representation. The integral remainders are in a bounded set.

For each monoid generator take the diagonal supplied by Theorem 1 at multiplier $P^x$. Their tensor product works for every generator by leaving unused factors unchanged. Composition with the same returned diagonal handles arbitrary sums, and any extra prime factors of $m$ may be introduced by scaling. For the uniform bound use the explicit construction for each monoid generator. Starting at state zero and following its action at each successive copy gives a tree of words whose cumulative cost after $t$ copies is at most $tx$ plus the terminal state, by the positive-part update. The leaves give integral bases on both sides by induction, since after the first basis change every summand has its own integral suffix basis. A fixed multiplier $P^b$ with $b$ dominating every state therefore covers every repetition count for that generator. Multiplying these fixed multipliers over generators yields the asserted uniform $H$. $\square$

## Theorem 3. Unbounded minimum auxiliary rank

Let $p,q$ be distinct primes and $k\ge2$. On a four-cycle let $W$ have two unit edges and two other edges weighted $p^k,q^k$. Set $m=pq^{k-1}$. Among all nonzero integral tensors $C$ satisfying

$$
 W\otimes C\succeq m\Delta_3\otimes C
$$

the minimum middle flattening rank over the rationals is exactly $k$.

**Proof.** A diagonal with entries $p^i q^{k-1-i}$ for $0\le i<k$ suffices. Use both unit edges and, at state zero, the $p^k$ edge, otherwise the $q^k$ edge. Each triple is a tree. The two unit slots stay at their original state after scaling by $m$. The remaining slot is exactly $m$ times the entry at state $i-1$ modulo $k$. This gives the upper bound.

For the converse fix the integral restriction, reducing outer supports as before. For each diagonal output position $a$ use the following rule. On the rational contraction space of $C$ take the linear map sending $N$ to the pullback of $mE_{aa}\otimes N$ by the inverse outer isomorphisms. For each minimal positive rank $N$ it has the form $M_e\otimes N'$ of the same minimal rank on the second factor. The graph matrices $M_e$ are independent by off-diagonal coordinates. Therefore the next letter $e$ is uniquely determined, and the operation $N\mapsto N'/h_e$ for that letter is linear on its branch, given by the corresponding coefficient projection divided by $h_e$. It preserves integral contractions by the refinement above.


Two rational minimal contractions have the same type if every finite sequence of output positions gives the same sequence of edge letters under these rules. There are at most as many types as the middle flattening rank. Indeed any finite list of representatives of distinct types is linearly independent. In a shortest dependence among such representatives take two whose letters differ after some sequence of positions. Follow that sequence up to the first step at which the letters of the list are not unanimous. Until then the dependence persists with the same coefficients, since each update is linear and injective on the span when the letter is common. At the splitting step the independent $M_e$ separate the dependence into shorter dependences, contradicting independence of every proper sublist before that step.

Thus we have a finite directed graph on types, with one transition per position, labeled by its edge. Successor types are well-defined by the definition using all finite sequences. There are arbitrarily long paths using only nonunit letters. Indeed iterate the restriction as in Theorem 1, at every stage using the given maps on one factor and the auxiliary tensor. Pulling back diagonal positions in reverse order applies exactly the successive letter rules up to nonzero scalars. The spanning argument with the cut given by the two nonunit edges forces an all-nonunit word at every length. These two edges form a cut since deleting them splits the cycle into two components.

Take a simple directed cycle of nonunit transitions of length $l$, and let $b$ of its edges have weight $p^k$. Start with an integral minimal contraction of its first type and repeat the indicated positions indefinitely. Such a representative exists by clearing denominators, which preserves type. At each step the identity between input and output matrices has the form

$$
 m E_{aa}\otimes N=A(h_e M_e\otimes N_{\rm next})B^t
$$

with integral outer maps $A,B$. Hence for each prime the minimum valuation of nonzero entries of $N_{\rm next}$ is at most that for $N$ plus the valuation of $m$ minus that of $h_e$. These minima remain nonnegative through arbitrary repetitions. The two primes therefore give $kb\le l$ and $k(l-b)\le(k-1)l$, forcing $kb=l$. Thus the cycle uses at least $k$ different types. The dimension bound proves the claim. $\square$
