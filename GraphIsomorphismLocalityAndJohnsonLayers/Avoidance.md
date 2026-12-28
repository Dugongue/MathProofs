# A lower bound on the rank needed to fill cycles of paired frames

We give an exponential lower bound for the ordinary flag transfer in Xuda Ye's graph isomorphism preprint [1, Proposition 51.8]. Even with no decorations, a system with $r$ permutation columns and no tensor slots can have a first homology class present at rank $R$ that survives through rank $(R-r)q^{r-1}$. The example uses a quotient of two tensor spaces. A relation among tensors supported on small subspaces becomes a cycle in the quotient, and the connecting homomorphism detects its survival.

The same tensor relation gives lower bounds for the degree estimates in [1, Proposition 46.10 and Lemma 51.6]. These statements concern the general hypotheses of the cited results. We do not assert that the coefficient systems constructed here arise from graph inputs.

## 1. The homology statement

Let $E=\mathbb F_q$, let $V$ be an $n$-dimensional $E$-space, and let $V^*$ denote its dual. A paired frame $X=(X^+,X^-)$ consists of subspaces of $V,V^*$ in perfect duality under evaluation. Its rank is their common dimension. The order is inclusion on both sides. Write $\mathcal P_b$ for the poset of frames of rank at most $b$, including the zero frame.

All tensor products are over $E$. Fix a positive integer $t$. For $a\ge1$ put

$$
M_a(X)=\sum_{\substack{C\le X^+\\ \dim C\le a}} C^{\otimes t}
\ \subseteq\ V^{\otimes t},
\qquad
I(X)=M_r(X)/M_1(X).
$$

Use the inclusion maps for the $M_a$ and the induced maps for $I$. Transport is by $\mathrm{SL}(V)$, acting contragrediently on the second list of a frame.

For a covariant system $F$ the chain group in degree $j$ is the direct sum of $F(X_0)$ over strict flags $X_0<\cdots<X_j$. The boundary is the alternating sum of deletions, transporting the coefficient along $X_0<X_1$ when deleting $X_0$. In particular $H_0(\mathcal P_b,F)$ identifies each local element with its image along every allowed inclusion. Write $[v]_X$ for the resulting class of $v\in F(X)$.

**Theorem 1.** Take $R>r\ge2$ and set

$$
Q=q^r,\qquad
D=(R-r)(Q-Q/q)+Q/q,\qquad t=D-1,
$$

$$
L=1+\left\lfloor\frac{t-1}{q-1}\right\rfloor,\qquad
k=\left\lceil q^r(1+rR\ln q)\right\rceil.
$$

If $L\ge R$ and $n\ge\max\{L,R+k\}$, the map

$$
H_1(\mathcal P_R,I)\ \longrightarrow\ H_1(\mathcal P_L,I)
$$

is nonzero. In particular a sufficient cutoff for vanishing must exceed $L\ge (R-r)q^{r-1}$. Over $\mathbb F_2$ the displayed formula gives $L=(R-r+1)2^{r-1}-1$.

**Comparison with the hypotheses of [1].** Take the identity cover of $\mathrm{SL}(V)$, zero base and zero rounds in Definitions 48.1–48.2. The only terminal is the special linear group on the complementary space $(X^-)^\perp$, extended by the identity on $X^+$. In the stable range this group is perfect. Larger frames give smaller terminals, so the order is precisely the one above. One can take $n$ arbitrarily large to supply all the exterior dimensions required in [1].

At $X$ the terminal fixes every coefficient. As a module for $\mathrm{SL}(X^+)$, $M_r(X)$ is a quotient of copies of the permutation module on $(X^+)^r$. For each word $i_1,\ldots,i_t$ in $1,\ldots,r$, map the basis letter $(v_1,\ldots,v_r)$ of one copy to $v_{i_1}\otimes\cdots\otimes v_{i_t}$. These images span by expanding tensors in bases of the spaces $C$. This also gives a quotient over the prime field by adding copies for a basis of $E$ over that field. Thus $M_r$ and $I$ have type $(r,0)$ in Definition 44.12. For $X\le Y$ the complementary special linear group in $Y$ fixes the entire arriving image from $X$. In Definition 51.1 one may therefore take

$$
\rho=r,\qquad d=d_1=0,\qquad b_0=2.
$$

In particular the growth in Theorem 1 occurs even when both degree parameters vanish.

## 2. Avoiding one direction in a tensor presentation

Let $W$ have dimension $R$ and fix $0\ne e\in W$. Let $\mathcal C$ consist of the subspaces of $W$ of dimension at most $r$ missing $e$.

**Lemma 2.** For $1\le t<D$ one has

$$
e^{\otimes t}\in\sum_{C\in\mathcal C} C^{\otimes t}.
$$

For $t\ge k$ this containment fails.

**Proof of the containment.** Otherwise a linear functional on $W^{\otimes t}$ annihilates the displayed sum and takes value one at $e^{\otimes t}$. In coordinates with $e$ the first basis vector it gives a homogeneous polynomial $P(x)$ of degree $t$ by evaluation on $x^{\otimes t}$. Its restriction to each $C$ vanishes as a polynomial, since the functional kills every tensor on $C$. Thus it vanishes on the scalar extension of $C$ to $K=\mathbb F_Q$.

Write $m=R-1$. Expanding any $x\in K^R$ in a fixed $E$-basis of $K$ gives $r$ coefficient vectors in $W$. For $x=(0,z)$ they lie in the first coordinate hyperplane. For $x=(1,z)$ with $1=\sum_j c_j z_j$ and $c_j\in E$, they lie in the hyperplane $x_0=\sum_j c_j x_j$. In either case their span belongs to $\mathcal C$. Consequently

$$
P(0,z)=0\quad(z\in K^m),
\qquad
P(1,z)\ne0\ \Longrightarrow\ 1\notin\langle z_1,\ldots,z_m\rangle_E.
$$

Reduce $P(1,z)$ modulo $z_j^Q-z_j$ in each variable to a polynomial $F$ of individual degrees below $Q$. Such representatives are unique by the univariate root bound applied successively. The entire term $P(0,z)$ reduces to zero, so $\deg F\le t-1$. Also $F(0)=1$.

Choose a point of nonzero value for which the coordinates span an $E$-space $H\le K$ of largest possible dimension $s$. Then $s\le r-1$. Reorder the coordinates, writing $z=(u,v)$, so the first $s$ coordinates $u_*$ of this point are a basis of $H$. The nonzero polynomial $F(u_*,v)$ is supported on $H^{m-s}$ as a function on $K^{m-s}$. Indeed any coordinate outside $H$ would increase the dimension.

For each remaining variable $v_j$ and each $a\in K\setminus H$, the restriction at $v_j=a$ is identically zero by uniqueness of reduced representatives. The distinct factors $v_j-a$ therefore divide $F(u_*,v)$ jointly. Its degree is at least $(m-s)(Q-q^s)$. Choose a monomial $v^\alpha$ of at least that degree whose coefficient $A(u)$ in $F$ is nonzero at $u_*$.

Whenever $c\cdot u=1$ for a nonzero $c\in E^s$, the whole polynomial in $v$ vanishes by the support condition and reducedness. Thus $A$ vanishes on each such affine hyperplane over $K$. If $\deg A<q^s-1$, substitution for one variable gives a polynomial of degree below $Q$ vanishing on every point of the remaining grid. It is identically zero, so all $q^s-1$ distinct linear polynomials $c\cdot u-1$ divide $A$. This contradicts the degree bound. For $s=0$ the conclusion $\deg A\ge0$ holds directly.

It follows that

$$
t\ge (m-s)(Q-q^s)+q^s\ge (R-r)(Q-Q/q)+Q/q.
$$

The second inequality follows since $(m-s)Q-(m-s-1)q^s$ decreases for $0\le s\le r-1<m$. This is the required contradiction.

**Proof of the upper bound.** In the affine space of forms $f$ with $f(e)=1$, a uniform form vanishes on any fixed $r$-space missing $e$ with probability $q^{-r}$. There are at most $q^{rR}$ such spaces by listing bases. For $k$ independent choices the probability of missing at least one space is at most

$$
q^{rR}(1-q^{-r})^k\le q^{rR}\exp(-kq^{-r})<1.
$$

Every smaller subspace missing $e$ extends to such an $r$-space by extending a basis together with $e$. Fix forms $f_1,\ldots,f_k$ hitting them all. The functional $f_1\otimes\cdots\otimes f_k$ separates $e^{\otimes k}$ from the indicated sum. Repeating any one factor gives all larger degrees. This is the elementary probabilistic construction of an affine blocking set in dimension $R-1$ for codimension $r$ flats. See [2] for the general blocking problem. $\square$

## 3. Proof of Theorem 1

Choose a rank $R$ frame $X$ with $X^+=W$, and extend each of the forms $f_i$ from Lemma 2 by zero on $(X^-)^\perp$. Choose independent vectors $b_1,\ldots,b_k$ in that complement. The maps

$$
g_i=1+b_i f_i
$$

are commuting determinant-one shears because every $f_i(b_j)$ is zero. Each fixes $X^-$ pointwise in the dual action. Use the group algebra operator

$$
B=\prod_{i=1}^k(g_i-1).
$$

Consider the class $z=B[e^{\otimes t}]_X$ in $H_0(\mathcal P_R,M_1)$. Its image in $H_0(\mathcal P_R,M_r)$ is zero. To see this, use the presentation in Lemma 2 inside $X$. Each term in $C^{\otimes t}$ comes from a subframe $U\le X$ with $U^+=C$. For the dual side choose lifts of a basis of $C^*$ inside $X^-$. Some $f_i$ kills $C$, so $g_i$ fixes $U$ and the term there. Its class in degree zero is therefore killed by $B$. Summing proves the assertion.

To detect $z$ after passage to $\mathcal P_L$, consider any $Y$ of rank $1\le s\le L$. The subspaces $\ell^{\otimes t}$ for lines $\ell\le Y^+$ form a direct sum. Indeed, choose coordinates with a prescribed line first. The homogeneous polynomial

$$
x_1^{\,t-(s-1)(q-1)}
\prod_{j=2}^s (x_1^{q-1}-x_j^{q-1})
$$

has positive initial exponent. It is nonzero on the nonzero vectors of this line and vanishes on every other line of $Y^+$. Each monomial is obtained by evaluating a tensor functional on a pure power. This separates each line summand. The assertion is vacuous in rank zero.

The resulting decompositions of $M_1(Y)$ agree under inclusion and give a map

$$
H_0(\mathcal P_L,M_1)\longrightarrow
\bigoplus_{\substack{\ell\le V\\ \dim\ell=1}}\ell^{\otimes t}.
$$

The expansion of $z$ has one term with coefficient $\pm1$ for each vector

$$
e+\sum_{i\in J} b_i,\qquad J\subseteq\{1,\ldots,k\}.
$$

Their lines are distinct because their projections on $W$ all equal $e$ and the $b_i$ are independent. Thus $z$ survives at rank $L$.

The short exact sequence $0\to M_1\to M_r\to I\to0$ gives a short exact sequence of chain complexes at each cutoff. The connecting map from $H_1(\mathcal P_R,I)$ to $H_0(\mathcal P_R,M_1)$ therefore has $z$ in its image. Naturality shows that any preimage survives at rank $L$. This proves the theorem. $\square$

## 4. Degree of the generated classes

We record the corresponding statements for the two intermediate estimates in [1]. Here a module has pure degree at most $d$ if each simple constituent after extending the prime field to its algebraic closure is a subquotient of a tensor product of at most $d$ natural or dual slots, allowing Frobenius twists. This is the pure case of [1, Definition 44.12].

**Lemma 3.** If $\dim V\ge2t$, the module generated by $e^{\otimes t}$ under $\mathrm{SL}(V)$ has pure degree at least $t$.

**Proof.** Choose $t$ disjoint coordinate planes. On plane $i$ take a nonidentity determinant-one map $h_i$ of order prime to the characteristic and extend by the identity elsewhere. Use minus the identity in odd characteristic and the matrix with rows $(0,1),(1,1)$ in characteristic two. Choose a vector $a_i$ there with $(h_i-1)a_i\ne0$, and write $u=\sum_i a_i$. The orbit of $e$ contains $u$.

Select a functional $\phi_i$ supported on plane $i$ with $\phi_i((h_i-1)a_i)=1$. Expanding the product gives

$$
(\phi_1\otimes\cdots\otimes\phi_t)
\left(\prod_{i=1}^t(h_i-1)\,u^{\otimes t}\right)
=\prod_{i=1}^t\phi_i((h_i-1)a_i)=1.
$$

For a map of order $m_i$ put $p_i=1-m_i^{-1}\sum_{j=0}^{m_i-1}h_i^j$ in the group algebra. These are commuting idempotents. Their product kills every tensor with fewer than $t$ slots, since in the decomposition into plane and complement summands at least one plane is unused. The same argument applies to duals and twists. The product kills subquotients and, by idempotence, every extension of modules it kills. Since $h_i-1=(h_i-1)p_i$, the displayed nonvanishing excludes pure degree below $t$. $\square$

**The avoidance estimate.** In [1, Proposition 46.10] take the identity cover, both modules equal to $M_r(V)$, the identity comparison map and the empty initial mark. Here $M_r(V)$ denotes the same tensor sum on the full primal space. Use a paired support frame with primal space $W$. For any new primal line other than $Ee$, the term at $Ee$ avoids it. The same term avoids every dual line because its dual list is empty. For $Ee$ itself use Lemma 2. Every term at $C$ is fixed by the pointwise stabilizer of $C$, so its individual degree is zero. Lemma 3 forces degree at least $D-1$ for the resulting orbit span, even with arbitrarily large ambient dimension.

**The generated system in [1, Lemma 51.6].** To separate the two rank parameters, take initial generation rank $r$ and entering rank $R\ge2r+2$. Use $M_r$ itself as the coefficient system of Definition 51.1. In Definition 51.2 the sum $G(Y)$ from frames of rank at most $r$ is the whole $M_r(Y)$, since every $C$ in the defining sum admits a paired completion inside $Y$ with primal space exactly $C$. The initial threshold is $2r+2$.

At a rank $R$ frame $X$ the degree-zero cohomology with empty first mark is the kernel of the projections from $G(X)$ to the last-label quotients for all nonempty signed marks $T$. The quotient for $T$ kills contributions from every generating frame not containing $T$. If $T$ has a primal line, apply the avoidance presentation above for that line and complete each supporting subspace without changing its primal space. If $T$ has only a dual line or a larger dual list, choose one of its lines and a dual mate of $e$ outside that line. Such a mate exists because $\dim X^+\ge2$. The associated rank-one frame contributes $e^{\otimes t}$ and misses $T$.

Thus $e^{\otimes t}$ belongs to this degree-zero cohomology. Its images at larger frames remain the same nonzero tensor under inclusion. At a sufficiently large receiving frame the subsystem generated through rank $R$ consequently contains its entire special linear orbit span. Lemma 3 applies again. In particular the loss in degree can be exponential in the number of permutation columns even on classes generated at the specified entering rank.

Theorem 1 gives a lower bound on the cutoff itself. It leaves open how much the successive increases of rank in the general transfer proof can be combined, and whether the more restricted systems from graph comparison admit smaller cutoffs.

## References

1. Xuda Ye, [*A Faster Deterministic Algorithm for Graph Isomorphism*](https://hexagonmath.org/pdf/2612.07827v1), Hexagon 2612.07827v1 (2026), Definitions 44.12, 45.1, 48.1–48.2 and 51.1–51.2, Proposition 46.10, Lemma 51.6 and Proposition 51.8.
2. Anurag Bishnoi, Jozefien D'haeseleer, Dion Gijswijt and Aditya Potukuchi, [*Blocking sets, minimal codes and trifferent codes*](https://arxiv.org/abs/2301.09457v3), arXiv 2301.09457v3 (2024).
