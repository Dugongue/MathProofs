# Graphs encoded by exact tensor catalysts over the rationals

## 1. Results

For a nonzero finite-dimensional commutative unital algebra $A$ write $M_A\in A^*\otimes A^*\otimes A$ for multiplication. A restriction applies three linear maps, one per factor. Group corresponding factors in products. An exact catalyst is a nonzero rational tensor $C$ with

$$
 M_B^{\otimes l}\otimes C\ \longrightarrow\ M_D^{\otimes l}\otimes C
 \qquad(l\ge1).
$$

Its mode ranks are the three flattening ranks. We classify catalysts up to invertible linear changes of the three spaces after trimming unused dimensions. Call two such tensors isomorphic. Write $\tau$ for the minimum number of vertices meeting every edge of a finite hypergraph on $n$ vertices. Assume at least one edge, each of size at least two.

**Theorem 1.** One can construct finite étale rational algebras $B,D$ of the same dimension with the following properties.

* Their multiplication tensors are isomorphic over $\mathbb R$ and every $\mathbb Q_p$. On integral bases of maximal orders they are isomorphic modulo every integer, compatibly in the modulus.
* At **every** positive power in either direction every catalyst has all three mode ranks divisible by $2^\tau$. The simultaneous minimum is $(2^\tau,2^\tau,2^\tau)$. Also $2^\tau$ is the least degree of a number field over which the two algebras become isomorphic.
* The optimal catalysts correspond bijectively to the binary linear subspaces $H\subseteq\mathbb F_2^n$ of dimension $n-\tau$ whose projection onto every edge is nonsurjective. Each optimal catalyst is isomorphic to multiplication in a specific multiquadratic field.
* All three assertions about catalysts, including their classification at the minimum, hold if instead one catalyst must work separately on each edge or on a grouped tensor product of the edge pairs, with arbitrary positive exponents.

**Theorem 2.** For ordinary graphs the algebras have dimension $6|E|$ and field factors of degree at most four. Even under the local isomorphism promises above, deciding existence with a binary upper bound on the mode ranks is NP-hard, as is deciding existence of an isomorphism over an extension of bounded binary degree. Counting isomorphism classes attaining the simultaneous minimum is #P-hard under polynomial-time oracle reductions even on instances supplied with the correct optimum. The reductions output explicit integral tensors of polynomial bit size. No NP upper bound is asserted for general tensor input.

The idea is to use the same quadratic field for all occurrences of a vertex. The price of a common auxiliary space measures how these choices overlap. For example, a matching of $s$ edges needs mode ranks at least $2^s$ for common use although each edge requires only two. Below, the direct product of algebras, hence direct sum of multiplication tensors, already forces the full common cost in dimension $6s$.

## 2. The field labels and the local promise

Pick distinct primes $p_v\equiv1\bmod 8$ so all pairs of vertices in any one edge have mutually square primes modulo each other. In a sequential construction impose $p_v\equiv 1\bmod p_u$ for the earlier neighbors $u$ in the graph joining vertices that occur together. Quadratic reciprocity gives the reverse condition. Dirichlet's theorem suffices here. We give polynomial bounds for the reductions in Section 6.

The splitting field $L=\mathbb Q(\sqrt{p_v}:v\in V)$ has Galois group $G=\mathbb F_2^n$ acting by independent sign changes. Indeed distinct primes are independent modulo squares. Equivalently, in an induction, a new square root in the preceding field would be an eigenvector for every sign change, hence a scalar multiple of one square-root monomial by the simultaneous eigenbasis, contrary to prime valuations.

For an edge $e$ let $G_e=\mathbb F_2^e$ and let $L_e$ use just its primes. At every place the image of the local Galois action in $G_e$ has order at most two. At infinity and at 2 all the labels are squares. At a label prime all other labels in this edge are squares by Hensel lifting. At any other odd prime the units have just two square classes, by reduction and Hensel lifting. Thus even if the images on several different edges together are large, each edge sees a proper subgroup.

## 3. Encoding an edge

For an ordinary edge $uv$ use
$$
 B_{uv}=L_{uv}\times\mathbb Q\times\mathbb Q,\qquad
 D_{uv}=\mathbb Q(\sqrt{p_u})\times\mathbb Q(\sqrt{p_v})
             \times\mathbb Q(\sqrt{p_up_v}).
$$
Their sets of geometric embeddings are respectively the regular four-element set plus two fixed points and the union of the three coset sets of order-two subgroups. The difference of their fixed-point counts at a subgroup of $G_{uv}$ is two on the full group and zero everywhere else. This is the classical Klein-four relation, see [Bartel and Dokchitser](https://arxiv.org/abs/1103.2047).

For a larger edge construct the same sign pattern of fixed-point differences. Let $P=G_e$. Recursively define integers $m_U$ for subgroups $U\le P$ by $m_P=1$ and $m_U=-\sum_{W>U}m_W$ for proper $U$. Form the signed union
$$
 \sum_{U\le P}|U|m_U[P/U].
$$
Take its positive and negative parts as actual finite sets $\Omega_e,\Psi_e$ with action. At $J\le P$ its fixed-point difference is $|P|\sum_{U\ge J}m_U$, positive at $P$ and zero elsewhere. The sets have equal cardinality by testing the identity subgroup. Each orbit $P/U$ represents the field $L_e^U$ and disjoint union represents the direct product of fields. This defines $B_e,D_e$ by the [finite étale correspondence](https://stacks.math.columbia.edu/tag/03QR).

For any subgroup of these abelian groups, equality of fixed-point counts at it and all its subgroups is equivalent to isomorphism of the two restricted sets. Indeed at subgroup $J$ the count is the sum of orbit sizes over stabilizers containing $J$. Descend in order of subgroup size to recover the number of orbits of each stabilizer. In particular $\Omega_e,\Psi_e$ are isomorphic on every proper subgroup. Also $\Omega_e$ has a global fixed point and $\Psi_e$ has none, by construction.

Take $B=\prod_e B_e$, $D=\prod_e D_e$. Their embedding sets $\Omega,\Psi$ are disjoint unions. For $H\le G$ write $H_e$ for its projection. At $H$ all fixed-point differences have the same weak sign, so
$$
 |\Omega^H|=|\Psi^H|\quad\Longleftrightarrow\quad
 H_e\ne G_e\text{ for every }e
 \quad\Longleftrightarrow\quad
 \Omega|_H\simeq\Psi|_H.                                      \tag{1}
$$
The middle property is inherited by subgroups. For the grouped product the disjoint unions are replaced by Cartesian products of the individual embedding sets, with repetitions. Equality still holds precisely under (1), since on a failed edge the right-hand product has zero fixed points and the left-hand product always has some.

Section 2 and (1) give the local algebra isomorphisms. These preserve integral elements, hence identify the two completed maximal orders at each prime, by the [local decomposition for number fields](https://math.mit.edu/classes/18.785/2018fa/LectureNotes11.pdf#page=8) and its integral version obtained by the Chinese remainder theorem and completion. Choose one isomorphism at each prime, reduce at prime powers and combine by the Chinese remainder theorem. This gives compatible integral isomorphisms at every modulus, also after any base change to a finite commutative ring.

For any number field $K$ in a fixed algebraic closure, let $H$ be the image of its absolute Galois group on $L$. Then $L^H=L\cap K$. By the same correspondence $B,D$ become isomorphic over $K$ exactly under (1). If $H$ satisfies (1), choose $\dim H$ coordinate functions forming a basis of $H^*$. Their indices contain no complete edge. Thus $\dim H\le n-\tau$. Conversely the coordinate span on the complement of any minimum cover satisfies (1) with dimension $n-\tau$. This proves the least-degree assertion since $[L^H : \mathbb Q]=2^{n-\dim H}$ divides $[K : \mathbb Q]$.


## 4. Why arbitrary catalysts obey the same obstruction

Here we give the needed centroid argument in full. Its underlying ingredients are direct decomposition and scalar extension. Related definitions appear in [Huang, Lu, Ye and Zhang](https://arxiv.org/abs/2110.07915).

Trim each tensor to its mode supports, the images of the complementary flattenings. The resulting tensor is called concise. Restriction is unchanged by allowing inclusions and projections. Mode ranks multiply under grouped products, by the flattening formula for a tensor product. Both multiplication tensors are concise with all three ranks equal to their algebra dimension, by the unit. Between equal mode ranks a restriction of concise tensors is an isomorphism, since every mode map must surject. These statements hold after scalar extension as well.

Let $T$ be concise. Its centroid consists of triples of endomorphisms on the three supports acting identically on $T$. This is a commutative unital algebra. Indeed for members $D,F$ and distinct $i,j,k$, with subscripts denoting mode actions,
$$
 D_i F_i T=D_i F_j T=F_j D_i T=F_j D_k T
 =D_k F_j T=D_k F_i T=F_i D_k T=F_i D_i T.
$$
The action in a fixed mode is injective by conciseness. Thus the operators commute in that mode and $D_i F_i T=F_j D_j T=D_j F_j T$ gives closure. The algebra is defined by linear equations, so it commutes with scalar extension. Isomorphisms act on it by conjugation.

Over $\overline{\mathbb Q}$ split the identity into primitive idempotents in this finite commutative algebra, one for each local factor. Write $\Theta(T)$ for that finite set. Each idempotent splits all three mode spaces. Only the threefold terms of matching indices can occur in $T$, as different idempotents acting in two modes annihilate $T$ by moving them to the same mode. Every summand is nonzero and concise on its indicated supports. Conversely the centroid of a direct sum of concise tensors on separate mode spaces is the product of their centroids. Indeed an off-diagonal block acting in mode one produces a term in which modes two and three have one identical index distinct from the first. The action in mode two has no such term, so conciseness of the relevant summand kills that block. Use the same argument for all modes.

Over the closure $M_B$ is diagonal on $\Omega$, with Galois permuting the summands according to the embeddings. Hence the set of primitive idempotents for $M_B^{\otimes l}\otimes C$ is $\Omega^l\times\Theta(C)$, where the power is Cartesian, and similarly on the other side. A rational isomorphism induces an equivariant bijection. Let $U$ be the stabilizer of a member of $\Theta(C)$ in the absolute Galois group. It is open, and write $H$ for its image on $L$. Counting fixed points of $U$ gives
$$
 |\Omega^H|^l\,|\Theta(C)^U|=|\Psi^H|^l\,|\Theta(C)^U|.
$$
Cancel the positive second factor. By (1), $H$ satisfies the projection tests. This argument works unchanged on the grouped product and edge by edge for separate uses.

The field $K$ fixed by $U$ contains $L^H$. The size of this orbit is $[K : \mathbb Q]$ and is divisible by $2^\tau$. Its members have identical support dimensions in each mode by Galois conjugacy. Summing over orbits proves all three divisibilities.

Conversely if $H$ passes (1), take $K=L^H$. The algebra isomorphism over $K$ viewed over $\mathbb Q$ identifies $B\otimes K$ with $D\otimes K$ and induces the desired isomorphism of multiplication tensors with catalyst $M_K$. It works on each edge separately and at all positive powers by reusing the catalyst. The maximum dimension $n-\tau$ therefore attains the asserted lower bound.

If all three ranks attain that bound there is exactly one orbit of primitive idempotents, its size is $2^\tau$, each constituent has three one-dimensional supports and $K=L^H$. To see the resulting rational tensor explicitly, take a nonzero vector on each of those three lines for one idempotent, choosing them over $K$. This is possible since the idempotent is fixed by $U$ and its projected spaces are defined over $K$. Normalize one vector to absorb the nonzero scalar coefficient of the summand. Taking all conjugates gives three bases permuted as the embeddings of $K$, with the tensor the sum of the corresponding diagonal terms. The identical description holds for $M_K$ on its two dual bases and its output basis after splitting. Matching those bases is Galois equivariant, so defines a rational isomorphism. Distinct optimal $H$ give nonisomorphic tensors because their primitive-idempotent sets have distinct stabilizers in the abelian group $G$. This proves Theorem 1.

## 5. Counting the minimum catalysts for graphs

For ordinary graphs there is a direct enumeration. For any $H$ satisfying (1), call $S$ the vertices whose coordinate functions on $H$ are nonzero. On each edge within $S$ the two functions are linearly dependent, hence equal over $\mathbb F_2$. They are constant on each connected component of the induced graph. Consequently
$$
 \dim H\le \#\operatorname{components}(G_{\rm graph}[S])\le\alpha,
 \qquad \alpha=n-\tau .
$$
The second inequality follows by choosing one representative per component. Equality at both steps forces $H$ to be exactly the space of vectors supported on $S$ and constant on these components. Conversely this space works for every $S$ with $\alpha$ components. There is one optimal isomorphism class per such subset.

For a graph $J$ on $m$ vertices let $J^+$ attach one private leaf to every vertex. Its independence number is $m$ by the matching bound and the set of new leaves. For the support $S$ to induce $m$ components it must meet every private pair, and no two original vertices in $S$ can be adjacent. Conversely those two conditions suffice. If the selected originals are an independent set $I$, each of their leaves is optional while every other leaf is required. Thus
$$
 \#\text{optimal classes for }J^+
 = P_J(2),\qquad P_J(x)=\sum_{I\ {\rm independent}}x^{|I|}.
 \tag{2}
$$
The optimal rank $2^m$ is already known.


## 6. Polynomial construction and hardness

Suppose vertices are ordered in a constant number of independent layers, each vertex having a bounded number of neighbors in earlier layers. A graph of maximum degree three has four such layers by greedy coloring. Attaching arbitrarily many private leaves to these vertices requires one additional layer with one earlier neighbor per new vertex.

To achieve the local promise with polynomially sized **prime values**, use the least-prime theorem of Linnik, stated for example by [Xylouris, p. 1](https://www.impan.pl/shop/en/publication/transaction/download/product/83078). Choose a prime $R$ between $n+1$ and $2(n+1)$ by trial division and Bertrand's postulate. Label each vertex by its own residue in $\{1,\ldots,n\}$ modulo $R$. At that vertex search for the least prime in this residue that is also 1 modulo 8 and 1 modulo each earlier neighbor prime. For this construction take $n\ge2$. The moduli are pairwise coprime since no selected prime is $R$ or 2 and the vertex residues ensure distinctness. The reduced progression has modulus bounded by $8R$ times a bounded number of earlier prime values multiplied together. Linnik's bound by a fixed power times an absolute constant and induction through the constant number of layers prove a polynomial bound. Trial division therefore suffices for deterministic polynomial time, even though the exponent may be large.

For each quadratic field of radicand $d$ in an edge take the integral basis $1,(1+\sqrt d)/2$, using $d\equiv1\bmod4$ squarefree. In the biquadratic field take the products of the two individual bases. Indeed the product order has discriminant $p_u^2p_v^2$, by the tensor trace matrix. At a label prime the other quadratic order splits integrally into two copies of $\mathbb Z_p$ by the imposed local square condition and its unit discriminant. Thus the resulting order there is two copies of the completed quadratic maximal order. No other prime can divide the index by the discriminant. The product order is maximal. Multiplication is explicit via $b^2=b+(d-1)/4$ for $b=(1+\sqrt d)/2$. Consequently the two full integral multiplication tensors can be written in polynomial time including zero entries.

Apply this to [minimum vertex cover in cubic graphs, Alimonti and Kann](https://www.cs.yale.edu/homes/aspnes/pinewiki/attachments/MarkovChains/alimanti-mis-cubic.pdf). Threshold $k$ becomes the binary integer $2^k$, taking $0\le k\le n$. Theorem 1 proves both decision reductions. Even an estimate of the positive optimum rank within a polynomial multiplicative factor in the input bit length, on either side, would suffice to solve minimum vertex cover in polynomial time. Use $n$ disjoint copies of the input with independent labels. The consecutive possible optima $2^{nk}$ are separated by a factor $2^n$, exceeding the square of the approximation factor for all large $n$. Nearest on a logarithmic scale is implemented by comparing the square of the estimate with the products of consecutive candidates for a rational output. Finitely many small sizes can be solved by enumeration.

For counting, start with a graph $F$ of maximum degree three on $a\ge1$ vertices. Counting independent sets here is #P-complete by [Greenhill, Theorem 4.2](https://web.maths.unsw.edu.au/~csg/papers/ind-sets.pdf). Make $J$ by attaching $b=2a+1$ private leaves to each vertex of $F$, then make $J^+$. This costs only two further layers. For each independent set of $j$ original vertices, the $b(a-j)$ leaves at unselected vertices of $F$ contribute a factor $3^{b(a-j)}$ at activity two. Writing $i_j$ for the number of such independent sets of size $j$, (2) gives
$$
 P_J(2)=\sum_{j=0}^a 2^j i_j (3^b)^{a-j}.
$$
Since $2^j i_j\le 3^a<3^b$, these are the digits in base $3^b$. Read all $i_j$ from one exact answer by polynomial-time integer arithmetic, then sum them. The optimum given to the oracle is $2^{a(1+b)}$. This finishes Theorem 2.

## 7. Scope and tests

The graph construction converts a local descent question to a global optimization question and provides a return map. From an optimal subspace, select independent coordinate functions and take the complement of their indices to obtain a minimum cover. From a minimum cover, adjoining the corresponding square roots gives an optimal field. Recovering that subspace efficiently from an arbitrary large tensor is a separate computational task. One obstruction to efficient recovery is the exponential size of an optimal tensor in this explicit representation.

The arithmetic motivation includes [Eto's account of local and global tensor measurements](https://hexagonmath.org/pdf/2612.01637v1). For another setting of exact catalyst return see [Diao on stabilizer states and cancellation](https://hexagonmath.org/2612.01744v1). Here every pair already splits to equal diagonal tensors over the algebraic closure. Local isomorphism discards the simultaneous action on different square roots. Our proof uses no conjectural analytic estimates, no assertion from either recent preprint and no assumption on the asymptotic tensor spectrum. These statements concern exact restriction over $\mathbb Q$, with binary rank bounds and rational catalysts. They give no hardness claim for an algebraically closed base or unary budgets.

[Check.py](Check.py) verifies the finite subspace and counting formulas on small instances, the signed edge relations through size four, and an explicit set of pairwise compatible prime labels. It also tests the digit reduction. These tests supplement the proofs and do not establish the complexity lower bounds.


## 8. When optimization is easy but counting stays hard

With the hypergraph presentation given, a rank budget $D_0\ge1$ asks for a hitting set of size $\le k=\lfloor\log_2 D_0\rfloor$. For edges of size at most $r$, branch on one vertex in an uncovered edge and delete all edges it meets. This solves the problem in $O(r^k)$ times polynomial overhead and produces the square-root generators for a field catalyst in the positive case. Short descriptions matter here because the multiplication tensor of that field can be large.

For **bipartite** graph presentations the optimum itself is computable in polynomial time and certified by a matching and an equally large vertex cover. To recall the proof, obtain a maximum matching by repeatedly augmenting along paths joining unmatched vertices. Optimality follows by taking the symmetric difference with a putative larger matching, which would have an augmenting path. Take the vertices reachable from unmatched left vertices by paths traversing unmatched edges from left to right and matched edges from right to left. The unreached left vertices and reached right vertices form a cover. Indeed both ends of each matched edge have the same reachability, and every unmatched edge out of a reached left vertex reaches its right endpoint. The cover selects exactly one endpoint of each matched edge and no unmatched vertex, since no augmenting path exists. No smaller cover can meet the matching.

Yet the counting hardness in Theorem 2 holds even for these bipartite presentations with this matching certificate. Start with the same hard graph $F$ on $a$ vertices as in Section 6. Construct a bipartite graph $F'$ with the $a$ originals on one side and $a+1$ fresh vertices **per edge** on the other, each joined to the two ends of that edge. Omit the original edges. For a selected subset $S$ of the originals, the possible extensions to independent sets are counted by
$$
 2^{(a+1)e(V(F)\setminus S)},
$$
where $e(U)$ counts edges of $F$ induced on $U$. Modulo $2^{a+1}$ the total counts exactly the choices with independent complement, since there are at most $2^a$ such choices. Thus the exact number of independent sets of $F'$ recovers the original answer. Use $F'$ as the input to the digit construction in Section 6 with its own vertex count. Both leaf steps preserve bipartiteness. Four layers suffice for the prime construction with at most two earlier neighbors per vertex. The final private edges give a perfect matching and the vertices before the last leaf step give an equally large cover. Hence even that supplied certificate of global optimality does not remove the counting obstruction unless all #P counts are polynomial-time computable.
