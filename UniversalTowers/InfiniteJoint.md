# Order polytopes of common residual refinements

Fix a prime $p$ and a positive integer $d$. Write $P$ for the nonempty subsets of $[d]$, ordered by inclusion. Choose $d$ residual normal chains $N_{r,j}$ of $p$-power index in a finitely presented residually $p$ group $G$. At $S\in P$ evaluate a fixed matrix over $\mathbb F_p[G]$ on the regular module of
$$
Q_{S,j}=G/\bigcap_{r\in S}N_{r,j}.
$$
Use dimension divided by $|Q_{S,j}|$ throughout. The limiting kernel dimension as a function of $S$ is the nullity profile.

**Theorem.** The closure of nullity profiles, allowing the group, matrix and chains to vary, is exactly the cone of nonnegative decreasing functions on $P$ (weak inequalities). Every strictly positive function strictly decreasing on strict inclusions is attained exactly. More generally one may prescribe an arbitrary zero set closed under taking supersets, with strict inequalities on comparable positive entries.

With one linear observation of the solutions, every decreasing function $P\to[0,1]$ is attained exactly, including all ties. Here the group, equations and observation can be fixed in advance for $p,d$. Only the chains vary. The measured dimension is the dimension of the image of the solution space under the observation. This is a separate assertion from the theorem on ordinary kernels.

The geometry is the order polytope of the opposite poset, in the terminology of [Stanley, Two poset polytopes](https://math.mit.edu/~rstan/pubs/pubfiles/66.pdf). For example, normalized kernel limits $0.9,0.9,0.1$ on the two singleton chains and their intersection are possible. They cannot be the two marginal probabilities and the probability of their joint event. Thus [the probability construction](../ResidualSpectra/Laws.md) captures a proper subfamily even among profiles with values in the unit interval.

## Preparations

Every ordinary profile is nonnegative and decreasing. A surjection of finite $p$-groups factors into central steps of order $p$. For each step the solution space upstairs has dimension at most $p$ times the dimension of its fixed space under the kernel acting by translations commuting with the equations. Indeed the generator minus identity has $p$-th power zero. Fixed solutions identify with solutions downstairs. Dividing by group orders proves monotonicity, also giving existence of every limit. This is the fixed-space observation used in [the positive-characteristic counterexample](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails).

Two profiles can be added by direct sum and multiplied by using the system
$$
(A\otimes I)x=0,\qquad (I\otimes B)x=0.
$$
Use a direct product of the groups with product chains for each $r$. Intersections commute with these products. The regular module of the product is the tensor product, and the two kernels intersect in the tensor product of the original kernels by choosing complements. A matrix on a single factor has unchanged normalized nullity by regular restriction. These operations preserve finite presentability and residuality. For projected solution spaces use the tensor product of the observation maps on the product of kernels. Under direct sum use block observations to add dimensions.

Use a single matrix with $f$ columns and two nested towers giving limits zero and $A>0$ from the cited counterexample. The smaller subgroups give zero. This is available on a finitely generated free group by taking the positive chain and its intersections with the auxiliary chain there and restricting scalars. Write $\alpha=A/f\in(0,1]$. For any nonempty $C\subseteq[d]$ assign the positive chain to indices in $C$ and the zero chain to all others. At $S$ the resulting limit is $A$ exactly when $S\subseteq C$, and zero otherwise.

## Approximating arbitrary lower sets

Let $D\subseteq P$ be a nonempty lower set with maximal members $C_1,\ldots,C_m$. Use $q$ independent group factors for each $C_i$, assigning the chains just described. Take the **tensor product of the matrices** rather than the stacked kernel system. It has $F=f^{qm}$ columns. Ranks of tensor products multiply. Hence its profile divided by $F$ is
$$
g_{D,q}(S)=1-(1-\alpha)^{q h_D(S)},\qquad h_D(S)=\#\{i:S\subseteq C_i\},
$$
interpreting the zeroth power as one. In particular $g_{D,q}$ vanishes off $D$ and tends uniformly to the indicator of $D$. The division by $F$ here is only a convenient expression for the profile. We realize the required real coefficients below.

Fix the lower set $J$ on which a desired profile $v$ is positive. If it is empty take an identity matrix. On $J$ assume strict decrease on strict inclusions. Indicators of nonempty lower subsets of $J$ generate the cone of decreasing nonnegative functions there, by summing the successive differences of levels times the indicators of superlevel sets. The vector $v$ lies in its interior because all defining inequalities are strict. It is therefore a positive linear combination of **all** these indicators. First subtract a sufficiently small positive multiple of their sum, decompose the remainder, then add back the subtracted vector. The principal lower sets give a basis by triangularity along a linear extension. For sufficiently large $q$, replace all indicators with $g_{D,q}$ and adjust the coefficients of the principal lower sets to compensate the error. Indeed the latter basis matrices converge to an invertible matrix, so the correction tends to zero and preserves positivity. All vectors still vanish outside $J$. We obtain exactly
$$
v=\sum_D \lambda_D F_D g_{D,q},\qquad \lambda_D>0.
$$
Each $\lambda_D$ is available as a constant profile using identical chains for every index and sufficiently many copies of the [zero-based interval](ZeroBase.md) on a finitely presented group, using [the finite presentation construction](Lamp.md). Multiplying by the stacked system and adding completes the proof. Every nonnegative decreasing function is a limit of strictly positive strictly decreasing ones by adding $\varepsilon(d+1-|S|)$ and sending $\varepsilon$ to zero. The closed cone assertion follows.

## All ties with one observation

Start with the nested binary example, taking enough copies for the positive value to be at least one. Extend the towers simultaneously by [the generic row theorem](ZeroBase.md), preserving nesting. Use one of its free rows as an observation of the original kernel, with values in a single copy of the regular module. On the larger-subgroup tower the normalized image dimension tends to one, since subtracting the nullity after adding the row from the original nullity gives $A'-(A'-1)_+=1$ in the limit for positive value $A'\ge1$. On the smaller-subgroup tower it tends to zero. The original equations retain their nullities by restriction of the regular representation. The resulting groups are finitely presented.

For each maximal member of a lower set $D$ form the corresponding observed system on its own group factor as above. Add the outputs in a **single common copy** of the regular module, keeping the unknowns separate. If $S\in D$, at least one output has limiting normalized dimension one, so the sum has limit one. Otherwise the sum is bounded by finitely many dimensions each tending to zero. This realizes the exact indicator. By decomposing levels as before, any decreasing function into the unit interval is a sum of these indicators with coefficients in $[0,1]$. Use all nonempty lower sets, assigning zero to unused ones. Supply an independent zero-based interval factor per coefficient with identical chains across indices. Take the stacked product with its identity observation and then block direct sums. This proves uniformity in the target. Adding output variables and equations defining them makes the single linear observation an ordinary coordinate projection.
