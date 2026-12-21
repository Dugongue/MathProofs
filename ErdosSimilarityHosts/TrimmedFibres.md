# A large set closed under simultaneous realization of sparse lists

Here the retained bases and the required images belong to the **same** set. We allow countably many independently chosen multipliers. The set is Borel and need not be compact. A compact set could never satisfy the all-base assertion for both signs, as its largest point shows.

**Theorem.** Fix $\epsilon>0$, a Hausdorff gauge $g$ with $g(r)/r\to\infty$ at zero, and a countable collection $\mathcal U$ of arbitrary sequences of nonzero real numbers tending to zero. There is a compact $E\subset[0,1]$ of measure greater than $1-\epsilon$ with a Borel subset $E_*$ of full measure in $E$ having the following properties.

1. For each prescribed sequence the exceptional scales in $E$ are Lebesgue null, even null for a common gauge $f$ with $f(r)/r\to\infty$. For each fixed nonzero scale its admissible translations in $E$ are Lebesgue null.
2. Given **any** sequence of bases $x_j\in E_*$ and choices $u^{(j)}\in\mathcal U$, there are $\delta_j>0$ tending to zero such that for every real sequence $(c_j)$ with $\sup_j |c_j|/\delta_j<\infty$ and every $\eta>0$, the set
$$
 \{0<t<\eta:x_j+t c_j u^{(j)}_i\in E_*
             \text{ for all }i,j\}
$$
has Hausdorff dimension one and infinite Hausdorff $g$-measure.
3. For any fixed compact set from a suitable increasing exhaustion of a full-measure subset of $E_*$, the bounds $\delta_j$ can be chosen uniformly over all bases from that compact set, once the sequence choices are fixed.

In particular every finite list of coefficients is permitted without any exceptional tuples. At a single base $x\in E_*$ and for any one prescribed sequence $u$, one common $t$ works for all the products $c_j u_i$ with the stated upper envelope. No lower bounds on the nonzero coefficients are imposed.

We strengthen [the finite coefficient argument](AllCoefficients.md) using the gates and the two fine deletions of [the cross-section construction](../ErdosSimilarityFibres/CrossSections.md). Those proofs give the basic nullity tests and probability estimate used below. The additional point is to ensure that every displaced point eventually passes the **base** tests as well. We protect a growing finite list of those points at each stage. In the periodic coordinate selected by rank separation they inherit the original margin up to a bounded additive error in units of the stripe width. In earlier and later coordinates we obtain fresh margins by interval estimates.

## 1. Data and order of choices

Adjoin a single auxiliary null sequence if the family is empty and enumerate the family, using repetitions if necessary. At stage $h\ge2$ use the first $h$ sequences in the nullity tests. Retain scales for lists of length at most $h$ drawn from these sequences, with coefficients $|c_l|\le h$. In each sequence test all the indices. In addition, among the first $h$ indices of each list member designate as **watched** the displacements with
$$
 1/h\le |v|\le h,\qquad v=c_l u_i^{(l)} .
$$
There are at most $h^2$ such positions. Watch them even if they lie below the gate cutoff. Every fixed nonzero displacement in a fixed member of an eventually included list is watched from some point onward.

Write $b_-,d_-$ for the preceding starting and final depths, initially zero. Choose $p=p_h$ sufficiently small for all the requirements below, including
$$
 p<10^{-6}h^{-6},\qquad
 \sum_h 6p_h<\epsilon .
$$
Use the same coarse gate $V$ as in the finite coefficient proof, with its closed $\gamma$-neighborhood of measure at most $6p$. If a base is outside that neighborhood, all displacements $v$ of magnitude less than $\gamma/2$ miss $V$ at all $0\le t\le1$. Keep the remaining displacements, also keeping the watched ones. Since the sequences tend to zero, the retained indices belong to fixed finite sets at this stage, by $|c_l|\le h$. The retained velocities have a positive lower bound $\min(\gamma/2,1/h)$ and a finite upper bound. Let $N$ bound the total number retained, including watches. There are finitely many possible choices of retained index sets. Use all of them when forming the families of linear forms in the rank argument. No lower bound on the coefficients themselves is needed.

## 2. Keeping the gates and previous endpoints away from the watched positions

At this stage we consider $t=2^{-d}u$, $1\le u\le2$, $1\le d\le b$, with $b$ the new starting depth. We impose the extra watched requirements only for $d\le b_-$. This suffices after the initial stage of any fixed band.

On each depth-$d_-$ interval the watched trajectories
$$
 y(u)=x_l+2^{-d}uv
$$
have absolute speeds between $2^{-b_-}/h$ and $h$. Hence the preimage of a periodic set of circle length $a$ has length at most $(h+2)h2^{b_-}a$, by counting wraps. Before making the gate choose $p$ so small that the union for all watched trajectories of preimages of its enlarged gate costs less than $2^{-d_-}/8$. This uses only its measure bound. The analogous exceptional set for the $2^{-b/2}$ neighborhoods of the finitely many earlier deletion endpoints, including 0 and 1, costs less than $2^{-d_-}/8$ by taking $b$ sufficiently large. These latter neighborhoods can be used periodically as well.

The number of interval components in these exclusions is bounded independently of $b$, once the gate is fixed, by the finite endpoint counts and speed bound. Discard whole depth-$b$ subintervals touching them. For $b$ large, at least half the length of each preceding depth-$d_-$ interval remains. If there are no watched requirements, no subintervals are discarded here.

## 3. Periodic separation with extra constraints

Set $a=p/4$, $D=a^N$. Use the same triangular bump
$$
 \Phi(z)=\prod_{i=1}^N (1-\|z_i\|/a)_+
$$
on the torus, padding the velocity vector by zeros. Here $\|\cdot\|$ denotes distance to the nearest integer. Its Fourier coefficients are nonnegative with sum one and constant term $D$. Retain finitely many, including zero, omitting total weight below $D/16$. Form the finite family of linear forms $k\cdot v$ in the at most $h$ coefficients, as in the finite coefficient proof.

On every depth-$b$ interval $J$ retained above we will obtain at least $D|J|/8$ at which

* all displacements in a common safe coordinate have $\|Q_j2^{-d}uv\|<p/4$,
* for watched positions, if $d\le b_-$, every other coordinate satisfies $\|Q_l y(u)\|>4hp$.

Here and below select from $h+1$ increasingly large integer frequencies. The index $j$ may depend on the coefficient tuple and retained indices.

We spell out why all required bounds can be imposed in order. Suppose $Q_1,\ldots,Q_{j-1}$ have been chosen. For any tuple, let $W_{j-1}$ be the part of $J$ satisfying all watch constraints so far, namely the stripe margins $4hp$ for indices less than $j$. It has at most $C_{j-1}$ interval components for a finite bound uniform over the tuples, using the preceding frequencies and the velocity bounds. Allow $C_0=1$. The same bound, increased if needed, holds upon additionally requiring $\|Q_i 2^{-d}uv\|<p/4$ for all retained velocities at any **one** earlier frequency $i$. These bounds use only the preceding choices.

At the new frequency, for a union $W$ of at most $C_{j-1}$ intervals of the types just described, the length lost by enforcing the stripe margins on all watched positions is at most
$$
 8h^3p\,|W|+2h^3 2^b C_{j-1}/Q_j .
$$
Indeed integrate the periodic condition on each interval, using speed at least $2^{-b}/h$ and bounding the two incomplete periods. Take $Q_j$ so large that for $|W|\ge D|J|/8$ this costs at most $|W|/(10(h+1))$. In particular every $W_{j-1}$ has length at least $9|J|/10$ by induction.

Choose $\beta_j$ before $Q_j$ so large that $C_{j-1}2^{2b}/\beta_j<D/16$. In the rank separation argument replace the common forbidden band by $[1/16,\beta_j]$ at step $j$. This is valid because a bound on $|Q_j L(c)|$ from below is incompatible with $L$ in the span of later witnesses if all later $\beta_l/Q_l$ are sufficiently small. More explicitly, use the finite linear-combination bound $C\ge1$ there and impose $\beta_l/Q_l<1/(16 C Q_{l-1})$ at every $l>1$. Thus some safe $j$ exists for each tuple. We may impose at every step all further lower bounds needed for the exclusion of almost every scale in [AllCoefficients](AllCoefficients.md).

For the selected $j$, integrate $\Phi(Q_j 2^{-d}uv)$ over $W_{j-1}$, dividing by $|J|$. The constant term contributes at least $9D/10$, small retained frequencies have nonnegative real parts and the large ones contribute in absolute value at most $C_{j-1}2^{2b}/\beta_j$ in total by interval integration. The omitted part costs at most $D/16$. Hence the part satisfying the safe-coordinate test has length at least $D|J|/2$. Intersect it successively with the watch constraints for $l>j$. The component bounds included the safe-coordinate condition, and the same loss estimates apply, leaving more than $D|J|/8$. This proves both requirements.

## 4. Fine grid and typical points

For the random fine deletion use the bounded differences argument from [CrossSections](../ErdosSimilarityFibres/CrossSections.md) on the preceding sets of length at least $D|J|/8$. Take representatives of the nonempty boxes of mesh $\Delta/100$ in the bases and retained velocities, separately for each $J,d$, list of sequences, retained and watched index sets and whether watches are required. Restrict to tuples for which $J$ is retained. All the preceding tests apply at the representative. The lower speed bound and finite upper bound give the same $O(\Delta)$ change estimate for each marked cell. There are polynomially many boxes for this fixed stage, and the failure bound is exponentially small in $1/\Delta$. One can therefore impose simultaneously the fixed-dilation nullity test of the original construction and retain at least
$$
 D(1-p)^{9N}|J|/32
$$
of successful length, requiring distance greater than $3\Delta$ from marked cells at the representative. For sufficiently small $\Delta$ the original tuple retains margin $2\Delta$, safe-coordinate tolerance $p/2$ and all other required stripe margins $3hp$. Here one uses the representative's safe index, regardless of the original tuple's choice. Gate and endpoint exclusion for the watched positions holds on the entire $J$ for the original tuple independently of this transfer.

Choose the final depth sufficiently large for every final cell meeting these successful points to preserve distances greater than $\Delta$, safe-coordinate tolerance $3p/4$ and all other required stripe margins $2hp$. Thus one can use
$$
 \sigma_h=D(1-p)^{9N}/64
$$
as the descendant fraction from each preceding interval, including the factor $1/2$ for gate and endpoint exclusions. It is known before choosing $b$, so the gauge bound and the endpoint budget for $b$ in the finite coefficient proof can be imposed at the same time.

Form $E$ as in that proof, using the gate, the periodic deletion requiring *all* $h+1$ stripes and the random fine deletion at each stage. Its two nullity properties are unchanged. Define $E_*$ by retaining the points of $E$ which are never deletion endpoints or 0 or 1, which are eventually outside the enlarged gates and endpoint neighborhoods of Section 2, and for which
$$
 \frac{1}{p_h}\min_{1\le l\le h+1}\|Q_{h,l} x\|\longrightarrow\infty.
$$
Here $Q_{h,l}$ denotes the $l$th frequency at stage $h$. These Borel tests keep full measure by summability, since even the sets where the displayed ratio is at most $h$ have summable measures.

If a base has ratio greater than $2$ and is outside the enlarged gate, all displacements in the retained construction avoid the current deletions, since for each retained point one stripe is missed and the fine grid is avoided. The other terms cannot enter the gate. At each watched position the displayed ratio is at least the smaller of $2h$ and the base ratio minus $3/4$, by the two stripe margin bounds. This proves divergence at each position watched from some stage on, assuming divergence at its own base. These positions also eventually avoid the enlarged gates and endpoint neighborhoods. The countable set of exact endpoint coincidences for the output points can be removed in the scale variable, as every nonconstant linear trajectory has at most one preimage of each endpoint. The zero displacements simply preserve their base.

## 5. Countably many lists

For the proposed sequence of bases and sequence choices choose strictly increasing integers $H_j\ge j$ at least as large as the enumeration index of $u^{(j)}$. Require that from stage $H_j$ onward the base $x_j$ passes the enlarged gate and endpoint tests and has ratio greater than $2$. Let $D_j>0$ be its distance to the earlier deletions and to the endpoints 0 and 1, taking the minimum over the finitely many earlier stages. This is positive by the exact endpoint exclusion. Set
$$
 \delta_j=\frac{\min(1,D_j)}{4j(1+\sup_i |u_i^{(j)}|)}.
$$
If $|c_j|\le C\delta_j$ for a finite $C$, then for every $j\ge C$ and $0\le t\le1$ all its displacements stay within $D_j/4$ of its base. They cause no restriction before $H_j$. The finitely many indices $j<C$ may have arbitrary coefficients.

Start the construction in a sufficiently late band $t=2^{-b_H}u$, $1\le u\le2$, with $H$ larger than all $H_j$ for $j<C$ and large enough to include their coefficients. At stage $h\ge H$ activate exactly the lists with $H_j\le h$, at most $h$ in number. All their coefficients have magnitude at most $h$. The inactive lists are safe automatically as just proved. At the starting stage all active lists also avoid the earlier deletions and stay in $[0,1]$ because their bases clear the previous endpoints by the starting neighborhood radius $2^{-b_H/2}$, whereas their actual displacements are bounded by a fixed multiple of $2^{-b_H}$, uniformly in $H$. This uses the uniform bound on the velocities for $j\ge C$. The same interval containment holds for lists activated later by the bound involving $D_j$.

Every fixed nonzero position is watched eventually, and from the second stage of this band the watch conditions apply because $d=b_H\le b_-$. The successful continuations thus have the required membership in $E_*$ after discarding the countable scale exception of Section 4.

For clarity about the gauge estimate, choose uniformly among the retained starting cells inside each previous interval, then uniformly among their successful final descendants. At the initial stage all starting cells are available. For a binary prefix of length $l$ between $b_h$ and $b_{h+1}$ its probability is bounded by
$$
 2\cdot 2^{-l}\prod_{s=H}^h \sigma_s^{-1}.
$$
Indeed each completed stage costs at most the reciprocal fraction in the bound for a final cell, using the count of all possible completions for an intermediate prefix. Between a final depth and the next starting depth a factor of two suffices since at least half the starting cells are kept. As in [CrossSections](../ErdosSimilarityFibres/CrossSections.md) the bound imposed on $g(r)/r$ before each starting depth gives interval mass $o(g(r))$ in the fixed band, hence infinite $g$-measure even after the countable exclusion. Use $\min(g(r),r\log(1/r))$ near zero to obtain dimension one. The starting stage can be arbitrarily late.

Finally the increasing Borel sets of bases passing all the required tests for activation from stage $H$ onward exhaust $E_*$. Choose compact subsets with losses tending to zero and take finite successive unions. On each resulting compact set the activation threshold can be common, and the distances from any finite collection of earlier deletion endpoints have a positive minimum. This gives the indicated uniformity of the coefficient bounds. $\square$
