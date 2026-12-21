# A common finite reserve represents all monotone tests on a cost alphabet

## 1. Representation

A request supplies an integer budget. A responder offers a permitted collection of actions. A challenger chooses one of them. Its cost is paid and a new request can arrive. If several operations must be executed together, their combination is one action, charged at its full cost.

Fix $d\ge1$ and a finite alphabet $V\subseteq[0,M]^d\cap\mathbb N^d$ of costs, including zero in the convention for natural numbers. A request is a budget $u\in\mathbb N^d$ and an upward family $\mathcal W\subseteq2^V$ of successful sets. More precisely a set succeeds if it contains an allowed offer. Every allowed offer is nonempty. Actions of equal cost can be grouped by making all of them available at that cost. The responder chooses a valid suboffer before the challenger moves. Vacuous obligations may be dropped.

A reserve is a finite nonempty set $K$ of nonnegative integer vectors. It works for a request if for every $k\in K$,

$$
 A_K(u,k)=\{v\in V: \exists k'\in K,\ v+k'\le u+k\}\in\mathcal W. \tag{1}
$$

Vector inequalities are coordinatewise. Unused credit may be discarded. The return condition is membership in the same menu, not restoration of the identical vector. Choosing an offer and successors gives a finite strategy for a finite request list. We also allow arbitrary collections of requests without inferring effective access to them.

**Theorem 1 (one reserve for an alphabet).** There is a single computable $K_V$ depending only on $V$, independent of tests, budgets, parameters, number of requests and their order, with the following property. For any collection of requests these are equivalent.

1. For every request and every $p\in\mathbb R_{\ge0}^d$ the price sublevel $L_p(u)=\{v\in V:p\cdot v\le p\cdot u\}$ belongs to $\mathcal W$.
2. $K_V$ works simultaneously for the collection.
3. Some finite reserve works for the collection.
4. From some finite initial credit a strategy never goes into debt, even allowing unrestricted memory and accumulation.
5. For each horizon $n$ one can survive every play of length $n$ with initial credit of norm $o(n)$ as $n\to\infty$, allowing the strategy to depend on the horizon.

If offers exist but the price test fails, one repeated request and one price force linear initial credit. With $m=|V|$, the universal reserve fits in $[0,H]^d$, where

$$
 H=M\sum_{b=1}^{\min(d+1,m)}(b-1){m\choose b}.
$$

It can be chosen as an antichain with at most $(H+1)^{d-1}$ states. The bound is polynomial in the number of distinct costs and their maximum magnitude at fixed dimension.

## 2. Proof

A blocker is a set $B\subseteq V$ meeting every member of $\mathcal W$. A set wins exactly when it meets every blocker. Indeed the complement of any losing set is a blocker by upward closure. If no offer wins, the empty blocker witnesses failure.

Write $P(B)=\operatorname{conv}(B)+\mathbb R^d_{\ge0}$ and $P(\varnothing)=\varnothing$. Meeting $B$ at every price is equivalent to $u\in P(B)$. A strict separating linear functional taking a lower value at $u$ than throughout the nonempty closed polyhedron $P(B)$ must be nonnegative on the recession orthant. Thus condition 1 is precisely

$$
 u\in\bigcap_{B\text{ blocker}}P(B). \tag{2}
$$

For each nonempty $C\subseteq V$ of size $b\le d+1$ take the menu $K_C$ of coordinatewise minimal integer points in

$$
 Q_C=(b-1)\operatorname{conv}(C)+\mathbb R^d_{\ge0}.
$$

For $b=1$ this is the orthant. Every integer point of $Q_C$ dominates a minimal one by descent. Minimal points have coordinates at most $(b-1)M$, since an integer point above the scaled hull dominates the coordinatewise ceiling of a hull point.

If $u\in P(C)$ and $k_C\in K_C$, their sum dominates a real nonnegative combination of members of $C$ with coefficient sum $b$. Some coefficient is at least one. Remove that member $v$. The integer remainder $u+k_C-v$ belongs to $Q_C$ and dominates some $k'_C\in K_C$.

Form the Minkowski sum of all the $K_C$, with empty sum $\{0\}$. Fix any decomposition of a state of this sum. Given a request satisfying (2) and any blocker $B$, Carathéodory's theorem gives $C\subseteq B$ of size at most $d+1$ with $u\in P(C)$. Update just its summand. Thus at least one action in $B$ is affordable with return. This holds for every blocker at the same starting state. The affordable set wins. Although the proof considers different blockers, the resulting strategy simply chooses a valid offer inside this set and records one successor for each offered action.

Retain only minimal elements of the sum. From a retained starting state replace any successor by a dominated retained state. This proves 1 implies 2 including the coordinate bound. Distinct minimal states have distinct projections on the first $d-1$ coordinates, proving the cardinality bound.

The implications from 2 through 5 are immediate. If 1 fails, repeat the failed request. Either there is no legal offer or every winning offer contains a member with $p\cdot(v-u)>0$. Among all such members the least positive excess $\delta$ is positive by finiteness. The challenger forces initial price at least $n\delta$ over $n$ rounds. This contradicts 5. $\square$

## 3. A representation by one-dimensional filtrations

Let $L$ be a join semilattice with bottom $0$. A finite presentation $X$ consists of capabilities $x_i\in L$ with costs $u_i$. Its value at stock $s$ is the join over $u_i\le s$. One can freely combine the licensed capabilities in this interpretation. For $p\ge0$ define

$$
 X_p(t)=\bigvee_{p\cdot u_i\le t}x_i,\qquad t\ge0.
$$

Translation by a reserve, written $XK$, repeats each generator at costs $u_i+k$ for all $k\in K$. Compare presentations pointwise in stock. There is no change of the coefficient semilattice.

**Theorem 2 (stable comparison).** For any presentations $X,Y$ the following are equivalent.

* $XK\le YK$ for some reserve.
* $X_p(t)\le Y_p(t)$ for every nonnegative price and threshold.
* $XK_V\le YK_V$ for the reserve of Theorem 1 built solely from the target costs.

The same reserve works for every source, every assignment of coefficients to these costs, every coefficient semilattice and all comparisons passing the second test. Multiple observation labels can be tested together.

**Proof.** Drop zero source terms. For each remaining source generator demand the target actions whose joined capability dominates $x_i$, with budget $u_i$. Condition (1) for these requests is exactly comparison at the generating stocks of $XK$. All other stocks follow by monotonicity. Condition 1 of Theorem 1 is the filtration test at each source generator's own price. Comparisons at all other thresholds follow by taking joins. For multiple labels use the union of target cost alphabets and ignore irrelevant actions. $\square$

Thus the family of price filtrations is a faithful order representation after quotient by mutual stable comparison. In particular it is transitive. If $L$ has a multiplication distributing over finite joins and annihilating zero, products of presentations multiply coefficients and add costs. Their price filtration is

$$
 (XY)_p(t)=\bigvee_{a+b\le t}X_p(a)Y_p(b)
$$

for nonnegative $a,b$. Only finitely many jumps are needed. This follows by expanding both sides. The representation preserves alternatives by pointwise join and consumptive products by this convolution. Consequently stable comparison survives every context built using these two operations and fixed presentations. Conversely the identity context detects failure. A nonnegative integral linear change $D$ of resource coordinates replaces $p$ by $D^\mathsf T p$.

**A boundary of the theorem.** On two resources consider a single cost $(1,1)$ and the alternatives $(2,0),(0,2)$, all carrying the same nonzero Boolean capability. The first is stably dominated by the alternatives. Conjoin both sides with the requirement $(1,1)$ by coordinatewise maximum, reusing stock. Now the left still costs $(1,1)$ while the right costs $(2,1)$ or $(1,2)$. Price $(1,1)$ disproves comparison. A calculus that replaces consumptive products by arbitrary sharing loses the stated congruence.

## 4. Equations, specialization and observations with memory

Take $L$ to be the ideals of a commutative ring $R$ with unit, with sum and product. In $R[z_1,\ldots,z_d]$ write $I=(f_i z^{u_i})$, $J=(g_j z^{v_j})$. A **stock-only** multiplier $K$ is generated by a nonempty finite list of pure monomials with coefficient one. By coefficient comparison in each multidegree, Theorem 2 gives

$$
 \exists K\quad IK\subseteq JK
 \quad\Longleftrightarrow\quad
 f_i\in (g_j:p\cdot v_j\le p\cdot u_i)
 \quad\text{for every index }i\text{ and }p\ge0,
$$

where the indices $i$ range over source generators and prices are nonnegative vectors. Equivalently in every commutative $R$-algebra, vanishing of the indicated target coefficients implies vanishing of $f_i$. Necessity of ideal membership for this implication follows by taking the quotient by the indicated target ideal. The same multiplier works after all base changes. A substitution between coefficient rings may be made before applying the result.

This gives an exact test for finite lists of polynomial observations with stock labels, for instance second differences measured by four synchronized evaluations. If coefficients are over $\mathbb Q[a]$, $(a)$ and $(a^2)$ at cost zero have identical field-valued vanishing tests but are separated by $a\mapsto\epsilon$ in $\mathbb Q[\epsilon]/(\epsilon^2)$. No stock-only multiplier repairs the failed containment. Nor is ordinary integral dependence sufficient. At zero cost take $I=(xy)$ and $J=(x^2,y^2)$ in $\mathbb Q[x,y]$. The square of $xy$ belongs to $J^2$, but $xy\notin J$.

**Why single coefficients cannot be priced separately.** Give target generators $x,y$ the costs $(2,0),(0,2)$ and ask for $x+y$ at $(1,1)$. The sum of the two target ideals contains the request. The convex hull of the two costs contains its budget. But at price $(1,0)$ only $y$ is cheap enough. The quotient by $(y)$ detects failure. In contrast use two copies of $x$ at these costs and ask for $x$. A reserve of $(1,0)$ and $(0,1)$ alternates between them and succeeds. Scalar price tests must remember the *joint* observation at each sublevel.

## 5. Removal and a finite decision procedure

For a fixed request, call $L_p(u)$ its cheap set. Suppose actions have individual identities even when costs coincide. Pull back cheap sets to identities. Disabling actions restricts the original family of offers, keeping the specification fixed. A deletion destroys stable feasibility precisely when it contains $B\cap L_p(u)$ for some blocker $B$ of an original request and some price $p$. Indeed the surviving cheap set fails exactly when disjoint from a blocker. Retain the inclusion-minimal intersections across requests. This gives **all** minimal deletions, including the empty deletion for an initially infeasible list. The reserve never needs to be redesigned for a surviving subalphabet.

If each action has several alternative required permission sets, destroying that action means hitting every one of them. To destroy all actions in a critical intersection, hit the union of their lists of required sets, then minimize across intersections. For a fixed predicate, taking away tests as well as implementations is a different problem addressed in [Recovery](Recovery.md).

For finite data one can enumerate cheap sets without enumerating reserves. A prescribed cheap set requires weak inequalities on its members and strict reverse inequalities on its complement. If the complement is nonempty scale any witness so the strict margins are at least one. If it is empty take price zero. Rational linear programming gives rational witnesses of polynomial bit length. All comparisons, costs and deletions are therefore effective when the finite success tests are decidable. The next [complexity theorem](Complexity.md) quantifies the difficulty even with linear observations.

## Background

The one-offer and single-capability cases are related to Newton polyhedra of monomial ideals, as in [Huneke and Swanson, §1.4](https://www.math.purdue.edu/~iswanso/book/SwansonHuneke.pdf). For general catalysts in ordered monoids see [Fritz](https://arxiv.org/abs/1504.03661). Finite lists can be represented as repeated vector games. Compare [Velner et al.](https://arxiv.org/abs/1209.3234) on multi-energy games and [Le Roux, Pauly and Raskin](https://arxiv.org/abs/1609.07048) on Minkowski games. The proof here gives a particular simultaneous integer reserve for all tests on the alphabet, a coefficient-sensitive order representation and the deletion formula. It does not assert that the general connection between vector games and separation is new.
