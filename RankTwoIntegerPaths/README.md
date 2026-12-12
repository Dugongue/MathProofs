# A sharp rank threshold for infinite paths with uniform local counts

Consider one rule on integer states $x,y\in\mathbb Z^N$,

$$
 (1,x)^{\mathsf T}M(1,y)=0,
$$

where the augmented states are columns. An input specifies the starting state of a one-sided infinite path. Matrix entries are rational functions over $\mathbb Q$ in logarithms of finitely many primes. At the real place use natural logarithms. At a finite place $p$ use the normalized logarithm with $\log_p p=0$. Reject undefined denominators.

**Theorem.** Under the independence assumptions below, rank over the indicated field gives the following dichotomy.

* For rank at most one, existence is uniformly decidable.
* In rank two, a fixed matrix formula and an affine initial state in a single natural input realize every effectively closed subset of Baire space as the full space of paths, up to uniform computable homeomorphism. Existence is lightface $\Sigma^1_1$-complete. Every finite length is attainable for each input. The integer edge relation is identical at the real place and every prime.
* At every prime the rank-two rule is integral and smooth in one successor coordinate. From **every** initial state modulo $p^a$ there are exactly $p^{a(N-1)h}$ paths of $h$ steps for all $a\ge1$. All lift compatibly. Over $\mathbb Z_p$ the paths from any initial state form a full product of $N-1$ free $p$-adic coordinates per step, compatibly with all reductions.

The rank-two entries are integer polynomials of degree at most two in the logarithms. Integer trajectories use discrete states. For modular trajectories one reduces the coefficients of the scalar equation at the given place. This differs from reducing the integer trajectories themselves.

**Status.** Informal proof. For the real statement use [OpenAI, *Schanuel's conjecture*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). For the finite places use [OpenAI, *The conjectures of Leopoldt and Gross–Kuz'min*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/paper.pdf). We assume these assertions from the December 12 release. The formal-variable versions of both rank statements are unconditional.

## Rank one gives two possible tests

The prime logarithms away from the place are algebraically independent under the respective assumptions. In the real case use unique factorization for rational linear independence and algebraicity of the exponentials. At a finite place the cited theorem gives the prime case explicitly. Thus one works in a rational function field after removing $\log_p p$.

Rank zero allows every path. For rank one factor the matrix at a nonzero pivot. The edge condition becomes $A(x)B(y)=0$ for affine forms. Their zero sets are computable affine integer systems by clearing denominators and comparing coefficients. From a starting state $s$ an infinite path exists precisely if $A(s)=0$ or $B$ has an integral zero. In either case a constant path or a single move to a constant tail works, and otherwise there is no outgoing edge.

## An affine description in each endpoint

Use the integer machine in the [exact branch theorem](https://github.com/Dugongue/MathProofs/blob/a07b71345e4b24747e5fc3d01aaa249871efec6a/ManinLensExactBranchSpaces/ExactBranchSpaces.md), before subdivision. It starts at an affine function of the input with a forced past that can be omitted. Transitions are disjoint affine systems on consecutive configurations. Arbitrarily long finite paths exist because of a separate countdown option which cannot continue forever. A digit choice loads an integer and ticks by $c=4c'+1$ until exiting at zero. Exactly $(4^k-1)/3$ gives digit $k$, and an infinite countdown would force $3c+1=0$. This uniqueness and deterministic verification give the computable homeomorphism with the given effectively closed set.

Prepend a forced first transition from a fresh initial mode. Give each state a copy of the preceding configuration and a vector of outgoing instruction indicators. The start has zero copy and the forced indicator. On each edge require the target copy to equal the current configuration. Also store in the target a copy of the current indicators and require equality across the edge, initializing these copy slots to zero. Require current indicators to sum to one. For each current indicator $a$ with target copy $a'$ impose $a(a'-1)=0$. Multiply each residual of the corresponding instruction by $a$, writing that residual entirely in the target using its copied configuration. Both endpoints of the transition are now available there.

All equations are affine in each endpoint separately. Every indicator vector in an infinite path is forced by the selected pair of configurations, and conversely each original path has a unique decoration. The terminal indicators of a finite path can be assigned arbitrarily. Denote the resulting state dimension by $m>0$.

## One scalar and a free local projection

For successive decorated states $u,v$ add a new target coordinate $w$ and form the rectangular matrix

$$
 P=(1,u)(w,1,v)^{\mathsf T}.
$$

Read the equations above as integer linear conditions on $P$, using its second column and first row for linear terms. Require its first column to vanish and its top entry in the second column to equal one. The first condition sets $w=0$ on exact paths. Compute a particular integral matrix $P_*$ and an integer kernel basis $K_j$ by Smith normal form. A solution exists since even a single legal edge supplies one.

Choose $2m+2$ different primes $\ell_0,\ldots,\ell_{2m+1}$. Set $T_i=\log\ell_i-\log\ell_0$ for $i>0$, using the chosen place. These are algebraically independent at every place under the stated assumptions. When no logarithm is lost they are independent linear forms in independent variables. At $\ell_0$ they are the remaining logarithms. At $\ell_i$ for $i>0$, $T_i$ recovers the negative common term, giving an invertible change of the remaining variables.

Take columns $\alpha=(1,T_1,\ldots,T_m)$ and $\beta=(1,T_{m+1},\ldots,T_{2m+1})$. The map $\Phi(P)=\alpha^{\mathsf T}P\beta$ is injective on integer matrices by comparison of distinct monomials. Use the following rule with $x=(u,w_{\rm old},z_{\rm old})$ and $y=(v,w,z)$, starting the extra coordinates at zero.

$$
 \left(\alpha^{\mathsf T}(1,u)\right)\left(\beta^{\mathsf T}(w,1,v)\right)
 -\Phi(P_*)-\sum_j z_j\Phi(K_j)=0 .
$$

This has augmented rank two. It is a sum of two products, and the two current-state forms are independent because $m>0$. The target forms are independent since only the first contains $w$ and $\Phi(P_*)\ne0$. Integer equality says exactly $P=P_*+\sum_j z_jK_j$. Thus every valid edge has exactly one vector $z$ and $w=0$, and those coordinates are ignored as source on the next edge. This proves the computable homeomorphism and preserves finite feasibility. Infinite existence is analytic because each local check is decidable, and hardness follows from the recursive-tree characterization of analytic sets.

At any finite place all the $T_i$ belong to $p\mathbb Z_p$ by normalization and the logarithm series on principal units, removing the sign at two. Hence $\alpha^{\mathsf T}(1,u)$ is always a unit. For arbitrary successor coordinates $v,z$, the equation now solves uniquely for $w$ by division by this unit. This works at every precision, is continuous over $\mathbb Z_p$ and commutes with reduction. Iteration proves the path counts, lifting and product description. The same equality that determines a unique integer certificate on legal edges thus leaves every other successor coordinate free locally.
