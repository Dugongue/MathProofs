# Three copied coordinates suffice for arbitrary stationary singularities

Each species is a tuple of letters, with one finite alphabet per coordinate. At rate $a_i(c)$ a recipient meeting catalyst $c$ copies coordinate $i$ of $c$, leaving the catalyst intact. Rates depend only on the coordinate and the catalyst. Use deterministic bimolecular mass action on the unit simplex. All rates below are rational in $[1,1+\epsilon]$ for any prescribed rational $\epsilon>0$. By strictness we mean that for each fixed tuple of other catalyst letters the rates at different own letters are pairwise distinct.

The game-theoretic background is Ruchira Datta, [Universality of Nash equilibria](https://arxiv.org/abs/math/0301001). We study the scheme of stationary equations of the actual chemical vector field, including its infinitesimal structure, and the dynamics in correlated populations. Schemes and their local rings below are over $\mathbb Q$ unless otherwise indicated. Positive points refer to real probabilities.

## 1. Complete trajectories and equations with multiplicity

Write $Z$ for the joint distribution, $p_i$ for its marginals, $u_i(b)=\sum_{c_i=b}a_i(c)Z_c$, and $s_i=\sum_b u_i(b)$. Write $Z_{-i}$ for the marginal deleting coordinate $i$. Tensor products are placed in their original order. Then

$$
\dot Z=\sum_i (u_i\otimes Z_{-i}-s_i Z),\qquad
\dot p_i=u_i-s_i p_i .
$$

**Theorem A.** Every complete trajectory is a product distribution. On products the system realizes multiplayer replicator dynamics with payoff tables $a_i$. All matrix flattening ranks are constant at finite times. Near any positive stationary point the stationary scheme is exactly the product embedding of the scheme cut out by the players' expected pure payoff differences. The full Jacobian there is equivalent by invertible row and column operations to the Jacobian of these differences plus an identity block.

**Proof.** Along any solution let $T_i$ solve the matrix equation with generator $u_i\mathbf1^T-s_i I$ acting on the left and initial condition $I$. These invertible stochastic matrices act independently on the tensor by uniqueness for the time-dependent linear equation with coefficients frozen along the solution. This proves rank preservation. The difference of any two columns of $T_i$ decays by $\exp(-\int s_i)$. Applying the tensor product to each initial atom and comparing each resulting factor with $T_i p_i(0)$ by telescoping gives

$$
\left\| Z(t)-\bigotimes_i p_i(t)\right\|_1\le 2k e^{-t}
$$

for $k$ coordinates. Moving the initial time to the infinite past gives the complete-trajectory assertion. Products remain products and substitution gives the replicator equations.

For the scheme statement, use the marginal equations and all joint marginal equations on subsets $S$. The latter have the same form with summation restricted to $i\in S$ and $Z$ replaced by $Z_S$ in the recipient terms. Modulo the marginal equations $u_i=s_i p_i$. Inductively the equation on $S$ thus gives

$$
\left(\sum_{i\in S}s_i\right)\left(\bigotimes_{i\in S}p_i-Z_S\right)=0 .
$$

The scalar factors are units locally. This proves ideal containment even with nilpotents. Conversely product equations and marginal stationarity imply the entire vector field vanishes. At a product with all probabilities units, the marginal equations are equivalent to vanishing of all payoff differences against a reference letter, by dividing by own probabilities and subtracting.

More explicitly, take independent coordinates on each marginal by omitting its reference letter. For each $|S|\ge2$ adjoin the entries of $Z_S-\bigotimes_{i\in S}p_i$ on nonreference letters. These are polynomial coordinates by inclusion-exclusion. In their velocities the marginal derivatives cancel, leaving a triangular system with diagonal blocks $-(\sum_{i\in S}s_i)I$ and only smaller correlation subsets feeding each block. At products the derivative from the marginal coordinates into this subsystem vanishes. On products the marginal field equals the differences multiplied in each block by $\operatorname{diag}(q)-qq^T$, with $q$ the nonreference probabilities. Its determinant is the product of all probabilities. This proves the Jacobian assertion also over parameter rings where the indicated factors are inverted. $\square$

## 2. A sharp threshold and simultaneous determinantal equations

**Theorem B.** Every affine scheme given by rational arithmetic circuits with a specified rational point occurs, up to a product with affine space, locally at a strictly positive rational stationary point of a strict three-coordinate copying system. The realization identifies Zariski open neighborhoods and retains nonreduced structures. The number of species is polynomial in circuit size. All rates can be distinct across different pairs $(i,c)$. With at most two coordinates every positive stationary point is smooth.

**Proof.** Introduce a variable per circuit gate with its defining equation, giving an isomorphic quadratic scheme. Add a variable $w_1$ with equation $w_1=0$. By adding free variables or zero equations arrange a square system $f(w)=0$ of size $N$. This uses no evaluation of the gates except to specify the marked point $w^0$. Use $N+1$ letters per coordinate. Decode nonreference probabilities $p_i$ as

$$
w^{(i)}=w^0+\lambda_i(p_i-b)
$$

with $b$ the nonreference part of the uniform distribution and distinct positive rational scales. For the three players prescribe the respective vectors of expected payoff differences

$$
w^{(2)}-w^{(3)},\qquad w^{(1)}-w^{(3)},\qquad
\widetilde f(w^{(1)},w^{(2)}).
$$

Split each quadratic monomial across the two arguments, putting linear terms in the first. The three expressions are separately affine in the opponents, so their values on pure profiles give exactly the required tables with reference payoff zero. The first two equations eliminate the copies and leave precisely $f$. The marked point is uniform.

At each pure opponent tuple the first two vectors are nonzero because the vectors from the uniform center to distinct simplex vertices are never positive multiples, and the scales differ. The third contains the guard $w_1^{(1)}$, nonzero there. In each block multiply by a constant invertible rational matrix making all entries nonzero and pairwise distinct at every pure tuple. The excluded conditions form finitely many proper hyperplanes together with the determinant hypersurface, so enumeration terminates. Add a separate common baseline for each player and opponent tuple to avoid all remaining coincidences. A common positive affine rescaling gives the required rates. These changes preserve the stationary ideals on products. Theorem A completes the realization. With two coordinates the differences are affine linear, so the same local description is smooth whenever nonempty. One coordinate is immediate. $\square$

**Theorem C.** Given any finite list of polynomial matrices $M_j(t)$, there is a single strict three-coordinate system as in B with a polynomially parametrized stationary family, positive near $t=0$, on which the full Jacobian is equivalent to

$$
I_a\oplus \bigoplus_j M_j(t)\oplus 0
$$

with rectangular zero padding. The same construction works with independent parameter lists. All shifted determinantal ideals agree, including after arbitrary base change on the open parameter domain.

**Proof.** Before gate expansion take equations $M_j(t)v_j=0$ with separate column variables $v_j$. Mark the origin. The section $v_j=0$ extends through gate evaluation polynomially. The Jacobian of the initial equations there has zero parameter columns and the indicated blocks. Gate equations each eliminate one variable with derivative one, so elementary elimination realizes the chain rule and adds identity pivots. The guard and the two copy constraints in B add further identity pivots. Apply A on the open where probabilities and subset sums of rates are invertible. This open contains the origin. For $r>0$ the ideal of $(a+r)$-minors is the ideal of $r$-minors of the combined matrix by expansion and by adjoining the identity minor. All the operations commute with base change. $\square$

## 3. Undecidable attraction over every positive stationary parameter

**Theorem D.** Fix the three-coordinate system of B. There is a computable sequence of five-coordinate systems on fixed alphabets with the following property. For every positive stationary base product $P$, restrict to the full polytope of joint distributions whose first three coordinates have joint distribution $P$. In each such polytope consider the target

$$
E_P=\{P\otimes x\otimes y:x_*y_*=0\}
$$

where the last two alphabets have marked letters. Attraction, minimal attraction and Lyapunov stability of this target are simultaneously equivalent to empty-input halting of the index, for **every** such $P$ at once. The equivalence persists if the polytope is intersected with any collection of upper bounds at least one on matrix flattening ranks. The base dynamics is unchanged, and the catalyst rates for the last two coordinates may depend nontrivially on the first three.

**Proof.** Use the fixed-action reduction in [Fixed preferences, F2](../FixedReplicator/README.md), which relies on [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1) and [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92). Let $A,B$ be its payoff tables shifted separately to be nonnegative. Keep the original rates for the first three coordinates, ignoring the last two. Choose any nonconstant rational function on the finite base alphabet with values $1\le h(c)\le2$, meaning a table of rational numbers. For catalyst $(c,i,j)$ use last rates

$$
1+\delta h(c)A_{ij},\qquad 1+\delta h(c)B_{ij}
$$

with sufficiently small positive rational $\delta$. The marginal equation on the base is autonomous. Hence each stated polytope is forward invariant, as are its rank restrictions by A. Complete trajectories there are exactly the products with base $P$ and the two-player trajectories at constant speed $\delta\sum_c P_c h(c)>0$.

For clarity, in a compact metric semiflow a compact invariant set attracts uniformly on a neighborhood if there is a compact neighborhood containing no negative semi-orbit ending outside the set. Indeed if uniform attraction fails on every shrinking neighborhood, one needs to handle the possibility that different neighborhoods have different error tolerances. First prove stability. Otherwise there are points approaching the set that exit a fixed closed distance tube inside that compact neighborhood. First hitting times of the tube boundary tend to infinity by continuity. Taking a diagonal limit of their histories at negative integer times and filling the intervals by forward evolution yields a forbidden past. Stability now supplies a neighborhood whose entire future lies inside the compact neighborhood. If convergence there is not uniform, the same limit at arbitrarily late times bounded away from the set gives a forbidden past. Conversely uniform attraction forces each such past inside an attracting neighborhood to end in the set.

On halting inputs choose a small closed tube about $E_P$ whose intersection with the product locus is inside the attracting neighborhood given by the game reduction. Every full past in this tube extends forward and thus consists of products by A. The criterion gives uniform attraction and stability. Any smaller compact invariant attractor in the target would restrict to one on the product locus, contradicting game minimality. On nonhalting inputs the exterior backward orbit of the game approaches the target and remains rank one in every flattening, witnessing instability under every stated restriction. $\square$

The stability assertion concerns the specified invariant polytopes. It does not require asymptotic stability of a single point in a positive-dimensional stationary base.

