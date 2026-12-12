# Universal diagonal rank on graphs of maximum degree five and girth eight

For a simple graph $G$, let $X_r(G)$ be the affine scheme over $\mathbb Z$ cut out by the size-$(r+1)$ minors of $A_G+\operatorname{diag} x$. The [universality theorem](../TensorMethodsR11/Arithmetic.md) imposes no degree restriction. Here is a transformation taking any simple graph to one of maximum degree five and girth at least eight.

**Theorem.** Construct $H$ and $b\ge0$ in linear size in the vertices and edges of $G$. Over any field the minimum diagonal rank increases by exactly $2b$. If all diagonal ranks on $G$ are at least $r$ over every field, then

$$
X_{r+2b}(H)\ \simeq\ X_r(G)\times\mathbb A^b_{\mathbb Z}.
$$

Consequently integer diagonal rank feasibility is computably enumerable complete and real feasibility is complete for the existential theory of the reals even under these graph restrictions. Every affine scheme of finite type over $\mathbb Z$ is realized up to the displayed affine factor. Over $\mathbb F_q$ the solution count is multiplied by $q^b$, so the counting reduction permits exact division and is not parsimonious.

## Construction

For each vertex $v$ take $m_v$ copies, cyclically indexed starting at zero. Choose the smallest power of two at least $\max(8,2\deg v)$. Place one endpoint of each original edge on a distinct even copy at its vertex. These edges form a matching. For each $v$ take two cycles on its copies, given by steps 1 and 3 modulo $m_v$. Each visits every copy, and their edge sets are disjoint. For every cycle edge add a fresh degree-two vertex adjacent to its two endpoints, omitting the direct cycle edge. Call it a check. Set $b=\sum_v(m_v-1)$.

Every copy has four check neighbors and at most one original neighbor. The graphs of the two cycles before subdivision are simple and bipartite by parity, so subdivision gives girth at least eight. A simple cycle using original edges projects to a closed trail in the original simple graph. It uses at least three original edges, and each internal passage between distinct even copies requires at least four edges. This proves the girth bound.

## Exact cost of a nonzero check

Let $x_v$ be the sum of diagonal entries on copies of $v$. Write $q_e$ for the check diagonals. Over a field, eliminate every check with $q_e\ne0$. Each costs one pivot and subtracts $q_e^{-1}\ell_e\ell_e^\top$ from the copy matrix, where $\ell_e=e_i+e_j$ for the incident copies. Remaining checks enforce the linear equations $z_i+z_j=0$ in the restricted bilinear form. If the remaining incidence columns have rank $s$, elimination of their paired pivots costs $2s$ and leaves the form restricted to their common annihilator. This follows by reducing the incidence matrix to an identity block and zeros.

The annihilator contains the vectors $z_i=(-1)^i t_v$ on each copy group. On this subspace every check correction vanishes and the form is precisely $A_G+\operatorname{diag}x$. Thus its rank is a lower bound for that of the restricted form.

At one copy group suppose $a,c$ checks on the first and second cycles respectively have nonzero diagonal. Each cycle alone retains incidence rank $m_v-1-\max(0,a-1)$ or $m_v-1-\max(0,c-1)$, since deleting a positive number of edges leaves a forest. The alternating signs turn incidence into ordinary oriented incidence over any field. Together the two cycles therefore contribute at least

$$
2(m_v-1)+a+c-2\min(\max(0,a-1),\max(0,c-1))
$$

pivots including the eliminated checks. The last correction to $2(m_v-1)$ is strictly positive whenever $a+c>0$. Summing proves

$$
\operatorname{rank}(A_H+\operatorname{diag})\ge
2b+\operatorname{rank}(A_G+\operatorname{diag}x)
+\mathbf 1_{\exists e : \,q_e\ne0}.
$$

With all checks zero the common annihilator consists exactly of the alternating vectors. Equality follows, and every choice of sums is available. This already proves the minimum-rank statement and the equivalence over integral domains using fraction-field rank.

## No infinitesimal check directions

Let a diagonal over a commutative ring $R$ satisfy the size-$(r+2b+1)$ minors. Put $I=(q_e)_e$. Reduction modulo each maximal ideal gives rank exactly $r+2b$, forcing $I$ into the Jacobson radical. Localize at a maximal ideal. A size-$(r+2b)$ minor is then invertible. Block elimination and the vanishing larger minors reduce the matrix by invertible operations to identity plus a zero block. In particular every kernel vector modulo $I$ lifts to a kernel vector over this local ring.

Each check $e$ lies on two cycles meeting in that edge alone. Take its own cycle and the cycle consisting of $e$ and a path between its endpoints in the other cycle. Both have even length. Alternating signs on their check coordinates, with zeros elsewhere, give two vectors in the kernel modulo $I$. Lift the second to an exact kernel vector. Pair it against the first unmodified vector using the completed symmetric matrix. The result is zero, and modulo $I^2$ it equals $\pm q_e$, since acting on the first vector gives only its signed check diagonals and the two supports share just $e$. Hence $I=I^2$ locally. The ideal is finitely generated, so [Nakayama's lemma](https://stacks.math.columbia.edu/tag/00DV) gives $I=0$ at every maximal ideal and therefore globally.

With check diagonals zero the incidence reduction uses integral basis changes. A spanning tree in each group provides a unit minor by deleting one row. The paired pivot block is invertible over every ring and the remaining form is the original matrix on the alternating variables together with zero rows and columns. Thus the only equations are the original minors on the sums $x_v$. Choosing all but one copy diagonal freely in each group gives exactly the stated affine factor.

## Checks and scope

An exhaustive check inspects the 65,535 nonempty defect sets for eight copies. A triangle expanded with eight copies per vertex has degree bound five and girth eight. Over the fields of sizes 2, 3 and 5 the test enumerates all 160 triples of original diagonal entries, verifies the rank shift of 42 and verifies strictness after activating one check. [Graph minimum rank and zero forcing](https://www.sciencedirect.com/science/article/pii/S0024379507004624) are related settings. The transfer here keeps the original edge weights fixed at one and controls nilpotent diagonal directions. Priority is unverified.
