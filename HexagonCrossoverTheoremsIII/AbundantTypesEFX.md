# Strong EFX for abundant types of indivisible goods

**Theorem.** Fix any finite profile of nonnegative real additive valuations for goods of finitely many types. Copies of a type have the same value for each agent. There is an explicit threshold such that a complete strong EFX allocation exists whenever the multiplicity of each type that somebody values is above that threshold. Globally valueless types may have arbitrary multiplicity. The allocation is envy-free between nonproportional valuation groups, and every nonzero agent receives each type they value positively and no valued type outside that support. For rational valuations the allocation as a matrix of counts is computable in time polynomial in the binary input length.

A second sufficient condition uses only one abundant type. If a positive-valued type is cheapest for all agents, a number of its copies depending linearly on the number of agents and on their relative values suffices, for arbitrary multiplicities of all other types.

## Definition and parameters

For \(n\ge1\) agents and \(t\ge1\) types, let \(M_\ell\) be the number of goods of type \(\ell\) and \(v_i\in\mathbb R_{\ge0}^t\) the value vector of agent \(i\). An allocation \((X_i)\) is strong EFX if, for all \(i,j\) and all goods \(a\in X_j\), \(v_i(X_i)\ge v_i(X_j)-v_i(a)\). This includes goods that agent \(i\) values at zero. Let \(I\) consist of the types that have positive value for some agent.

Partition the nonzero agents into groups \(g\) of positive proportional valuations. Let \(s_g\) be the size of group \(g\), \(p_g\) its unit Euclidean direction, and \(S_g=\{\ell:p_{g\ell}>0\}\). If all agents have zero valuation, any allocation works. Otherwise, choose \(c_g\in S_g\) attaining its smallest positive value \(\lambda_g=p_{g,c_g}\), and let
\[
R=\max_g\left\lceil\frac{\sum_{\ell\in S_g\setminus\{c_g\}}p_{g\ell}}{\lambda_g}\right\rceil,
\qquad E=2t+R.
\]
If there are at least two groups, let
\[
\delta_0=\min_{g\ne h}\frac{1-(p_g\cdot p_h)^2}{2}>0.
\]
With one group put \(\delta_0=1\). Set \(C=2(2E+1)/\delta_0\) and \(B=R+4\). For each \(\ell\in I\), write \(N_\ell=\sum_{g\mid\ell\in S_g}s_g\). The sufficient stock condition is
\[
M_\ell\ \ge\ N_\ell(C+B)\qquad(\ell\in I).
\]
In particular, \(n(C+B)\) is a common threshold.

## Allocation with strict margins between groups

For each \(g\) choose a vector \(z_g\in[0,1]^t\), zero outside \(S_g\), with \(\|z_g-p_g\|_\infty\le\delta_0/(4t)\). Dyadic approximations suffice. For \(g\ne h\), nonnegativity and the unit norm give
\[
1-p_g\cdot p_h
=\frac{1-(p_g\cdot p_h)^2}{1+p_g\cdot p_h}\ \ge\ \delta_0.
\]
The approximation changes \(p_g\cdot(z_g-z_h)\) from \(1-p_g\cdot p_h\) by at most \(2t\,\delta_0/(4t)\), so \(p_g\cdot(z_g-z_h)\ge\delta_0/2\).

For \(\ell\in I\) put \(\bar z_\ell=\sum_{h\mid\ell\in S_h}s_h z_{h\ell}/N_\ell\). Define a continuous per-agent bundle center by
\[
b_{g\ell}=
\begin{cases}
M_\ell/N_\ell+C(z_{g\ell}-\bar z_\ell),&\ell\in S_g,\\
0,&\ell\notin S_g .
\end{cases}
\]
Typewise, the weighted perturbations sum to zero and \(\sum_g s_g b_{g\ell}=M_\ell\) on \(I\). Each supported coordinate \(b_{g\ell}\) is at least \(B\), since \(0\le\bar z_\ell\le1\). If \(\ell\in S_g\cap S_h\), then \(b_{g\ell}-b_{h\ell}=C(z_{g\ell}-z_{h\ell})\). If \(\ell\in S_g\setminus S_h\), then \(b_{g\ell}-b_{h\ell}\ge C(z_{g\ell}-z_{h\ell})\), because \(b_{h\ell}=z_{h\ell}=0\) and \(M_\ell/N_\ell\ge C\bar z_\ell\).

Since \(p_g\) ignores all other coordinates, these two cases give
\[
p_g\cdot(b_g-b_h)
\ \ge\ C p_g\cdot(z_g-z_h)
\ \ge\ 2E+1
\qquad(g\ne h).
\]
The margin is available even when the two groups have different supports.

## Integer rounding within one proportional group

For each \(\ell\in I\), round the group totals \(s_g b_{g\ell}\) on its supporting groups, preserving their sum \(M_\ell\) and changing each total by at most one. Take floors and distribute the remaining integer number of copies by adding one to that many supporting groups. This is possible because the remainder is less than the number of supporting groups. Let \(T_{g\ell}\) be the resulting total. Every group still receives only its supported types from \(I\).

Fix a group, omit its subscript, and write \(s\) for its size and \(c\) for its cheapest supported type. Divide every other type among the \(s\) agents with counts differing by at most one. Write \(u_i\) for their resulting utilities evaluated by the common vector \(p\), and \(U=\max_i u_i\). Then \(U-u_i\le \sum_{\ell\in S\setminus\{c\}}p_\ell\le R\lambda\). Give agent \(i\) exactly \(\lceil(U-u_i)/\lambda\rceil\) copies of type \(c\). This needs at most \(sR\) copies, and \(T_c\ge sB\) by the stock condition and rounding. The utilities now lie in \([U,U+\lambda]\). Distribute as many remaining copies as possible in equal batches, then give each of the fewer than \(s\) remaining copies to an agent of currently minimum utility. This keeps the range of utilities at most \(\lambda\).

The intra-group strong EFX inequalities now follow: every item in either bundle has value at least \(\lambda\) to all observers in the group after normalization. Also the deviations from the continuous center are bounded. For \(\ell\ne c\), the actual count differs from the group average \(T_\ell/s\) by at most one, and \(T_\ell/s\) differs from \(b_\ell\) by at most one. Writing \(\bar U'\) and \(\bar u\) for the means of the final and the initial utilities, respectively, the count \(x_{ic}\) satisfies
\[
\lambda\left|x_{ic}-\frac{T_c}{s}\right|
\le |p\cdot x_i-\bar U'|+|u_i-\bar u|
\le (1+R)\lambda.
\]
Thus the cheapest count differs from \(b_c\) by at most \(R+2\), and altogether \(\|x_i-b_g\|_1\le E\). Each supported type has positive count because its center coordinate is at least \(R+4\).

For agents \(i\) and \(j\) in distinct nonzero groups \(g,h\), the two errors change the preference \(p_g\cdot(x_i-x_j)\) by at most \(2E\), since all coordinates of \(p_g\) are at most one. This leaves strict ordinary envy-freeness between the groups. Agents with identically zero valuation may be given empty bundles so far. Globally valueless goods can all be assigned to such an agent if one exists. Otherwise put them in a bundle of minimum normalized utility within any one group. No agent within that group envies this bundle and no agent outside that group envies it. Adding the globally valueless goods preserves all utility comparisons. Their removal is therefore allowed even in the strong EFX inequalities. This completes the allocation.

## Residues, bounded deviations and binary encoding

The construction proves the bounded-deviation assertion for each fixed profile. In the strictly positive case, \(N_\ell=n\) and all counts differ from the common center \((M_\ell/n)_\ell\) by an explicit amount bounded in terms of the valuations and \(t\), regardless of the multiplicities. With zeros, the analogous common center gives each type \(M_\ell/N_\ell\) to its positive-valuing agents only.

One allocation per vector of residues modulo \(N_\ell\), for \(\ell\in I\), covers the whole range above the threshold. For each residue choose the smallest multiplicity of that residue meeting the coordinate bound and apply the construction. To add \(N_\ell\) copies of type \(\ell\), give one to every agent who values \(\ell\). If the comparing agent values \(\ell\), their own value increases by the same amount as or more than the recipient bundle's value. If the comparing agent values it at zero, neither utility changes. Every recipient of a new copy already had that type in their bundle, so the strong EFX inequality for removing a new copy is inherited from the inequality for removing an old copy of the same type. This operation preserves the support property, and it may be repeated independently for any types. Globally valueless goods are assigned as above. For strictly positive profiles the residue moduli all equal \(n\).

For rational inputs, \(\delta_0\) is rational because \((p_g\cdot p_h)^2=(v_g\cdot v_h)^2/(\|v_g\|_2^2\|v_h\|_2^2)\) for any raw group representatives \(v_g,v_h\). Proportionality, support membership, and the ceilings defining \(R\) are computable with rational arithmetic. The rational \(\delta_0>0\) has polynomial bit length, so dyadic approximations to the unit vectors to error \(\delta_0/(4t)\) can be found in polynomial bit time by dyadic bisection using squared comparisons. The centers are then exact rationals. Within each group use the raw rational valuation in place of \(p_g\) to compare utilities and compute the preassignments of cheap goods, preserving all choices because this rescales each comparison. Rounding and bulk assignment of all but the last fewer than \(s_g\) cheap copies use integer and rational operations on polynomial-bit data. The algorithm outputs counts and need not enumerate individual goods.

## Only a common cheapest type needs to be abundant

Suppose one type \(c\) is positively valued by every agent and minimizes each agent's type values. Normalize each value vector by \(v_i(c)\), so \(v_i(c)=1\). Put \(A=\max_i\sum_{\ell\ne c}v_i(\ell)\). It is sufficient that
\[
M_c\ \ge\ (n-1)(\lfloor A\rfloor+1),
\]
with arbitrary multiplicities of the other types.

First partition all non-\(c\) goods into \(n\) bundles whose counts of each type differ by at most one. Assign the bundles to the agents by a permutation maximizing the sum of their normalized utilities. Call \(w_i(j)\) the value to agent \(i\) of the non-\(c\) bundle assigned to \(j\), and define \(d_{ij}=w_i(j)-w_i(i)\). On every directed cycle of distinct agents, the sum of the corresponding \(d_{ij}\) is nonpositive, because the cyclic reassignment of those bundles could only decrease the chosen total. The integer
\[
a_{ij}=\lceil d_{ij}\rceil-1
\]
is strictly below \(d_{ij}\). Consequently every directed cycle in the graph with arc \(j\to i\) of weight \(a_{ij}\), \(i\ne j\), has negative total weight. Using the reverse cycle orientation when needed is permitted because every directed cycle corresponds to a cyclic reassignment.

Choose cheap counts \(x_i\) satisfying \(x_i\ge x_j+a_{ij}\). This makes the difference \(w_i(j)+x_j-w_i(i)-x_i\) at most one, which implies strong EFX because all items have normalized value at least one. To find integer counts, add a new source with zero-weight arcs to every agent and let \(x_i\) be the maximum weight of a path from that source. A negative cycle can be removed to increase weight, so paths suffice and the maxima are finite. Extending a maximizing path by one arc gives the required inequalities after deleting a possible negative cycle. Subtract the smallest \(x_i\) from all counts. For an agent \(j\) with resulting \(x_j=0\), the opposite constraint gives \(x_i\le -a_{ji}\le1+\lfloor A\rfloor\), since \(|d_{ji}|\le A\) by the original near-balanced non-\(c\) counts. Thus the total initial cheap counts meet the stated budget.

Adding the same integer to every \(x_i\) preserves the inequalities. Use this to distribute all but fewer than \(n\) remaining copies. The arcs \(j\to i\) with \(x_i=x_j+a_{ij}\) form an acyclic digraph, since a directed cycle of tight inequalities would have zero total weight. Increase \(x_j\) by one at a vertex with no outgoing tight arc. All potentially affected outgoing inequalities have at least one integer unit of slack, and the incoming ones only improve. Repeating the step distributes the remainder. Weighted assignment, longest-path potentials by bounded relaxation, and these final increments take polynomial time for rational inputs encoded in binary.

## Prior work and scope

Atashbar certifies all valuation profiles at finitely many sizes for three types and poses the bounded-deviation approach in Section 6. The first theorem gives a stock threshold for each fixed valuation profile, with support-aware rounding and unrestricted residues. The second theorem gives a threshold independent of angular separation when one type is cheapest everywhere, and only that type needs to be abundant. [Atashbar, Sections 2 and 6](https://hexagonmath.org/2612.00537v1)

Gorantla, Marwaha and Velusamy prove exact envy-freeness with enough goods in their divisibility regime and prove strong EFX for at most two types at all sizes. The construction here keeps envy-freeness across distinct groups while using strong EFX within repeated groups to handle every residue. Its stock threshold can depend on the valuation profile, including the separation between distinct normalized valuation vectors. The theorem leaves the all-multiplicity three-type problem open. [Gorantla–Marwaha–Velusamy, Theorems 1.2–1.3](https://arxiv.org/abs/2202.05186)
