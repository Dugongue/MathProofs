# How many balances does a repeated choice need?

Suppose a request can be answered in several ways. A cheap answer in one account can be expensive in another. If requests arrive in arbitrary order, which ones can share the same finite set of balances?

Here is a complete answer to an inverse question. Write $f(S)$ for the least number of balances needed when the allowed requests are the members of $S$. On a finite ground set, **exactly** the positive integer functions satisfying

$$
 f(\varnothing)=1,\qquad S\subseteq T\Longrightarrow f(S)\le f(T),
 \qquad f(S\cup T)\le f(S)f(T)
$$

occur as finite profiles. Two nonnegative integer costs suffice. All requests can have the same budget and the same convex hull of costs, so *every linear price can give identical information*. The whole function can even occur on one fixed smooth hypersurface over $\mathbf Q$, with the costs given by the number of rational curves in a chain and their total degree.

For instance, fix $k\ge 2$. There can be arbitrarily many requests such that every nonempty proper sublist needs exactly $k$ balances, while the whole list needs any specified integer from $k$ through $k^2$. Take the ground set to have at least two members. Even knowing the exact answer for every proper sublist leaves this entire range possible. Apply the displayed characterization directly.

The arguments are informal except for the [Lean proof of the counting lemma](../ReserveLemma/Sparse.lean). Sections 1–4 prove the characterization and describe **all** minimum sets in the construction. Section 5 interprets the result in two-variable commutative algebra. Section 6 gives a phase application. The companion proofs give additional conclusions.

| Problem | Consequence |
|---|---|
| [Exact complexity](Complexity.md) | With circuit menus and a binary threshold, the two-account test is NEXP-complete even with a common price function and individual periods two. |
| [Syndrome decoding and rank-one equations](Costs.md) | The NEXP lower bound holds even when witnesses attaining scalar minima are easy to produce. The coding construction keeps positive rate and relative distance with bounded check and column weights. |
| [Rational chains](Curves.md) | One fixed anchor on one smooth hypersurface realizes any finite two-cost menu up to translation and upward closure, over every field extension. |
| [Compressed elliptic marks](SuccinctCurves.md) | NEXP-hardness transfers when the terminal points are specified by integer multiples on a fixed elliptic curve. Two lists with the same prices and individual periods require $2^d$ and $4^d$ balances. |
| [Tensor determinants](Tensor.md) | In a family of concise tensors, the exact word length at which prescribed pairing identities recover a lost sign is $(r+1)/2$ under the stated dimension conditions. The sign changes the reserve size from one to two. |

## 1. Finite reserves

Request $x$ has budget $b_x\in\mathbf N^d$ and a nonempty menu $A_x\subseteq\mathbf N^d$. A **reserve** for $S$ is a nonempty finite $R\subseteq\mathbf Z^d$ satisfying

$$
 \forall r\in R,\ \forall x\in S,\ \exists a\in A_x,\ \exists r'\in R,\qquad
 a+r'\le b_x+r
$$

coordinatewise. One can discard surplus. A common translation makes every balance nonnegative. Let $\rho(S)$ be the minimum cardinality or infinity if none exists. Only the upward closures $A_x+\mathbf N^d$ matter. For finite values the three laws above are necessary. Monotonicity and the empty case are immediate. For a union use the set of sums of two reserves, updating one summand that handles the current request. If a sum has several representations choose any of them afresh.

**Operational meaning.** This equals the least number of internal states of a deterministic responder that, with some fixed initial credit, keeps all running costs within credit plus cumulative budgets for every request stream. It sees the request and its internal state, without a separate balance oracle. One direction follows by telescoping. Conversely discard unreachable states of such a responder. On each transition write the weight $a-b_x$. No directed cycle can have positive sum in any coordinate, since the adversary could repeat it. At each state take the coordinatewise maxima of total weights of paths starting there, allowing the empty path. These maxima are finite by cycle removal, and prepending one transition gives exactly the reserve inequalities. Identical vectors can be merged by keeping the choices of one representative.

For a single request the answer is the shortest nonempty list of answers whose average fits the budget. Following a repeated request gives a cycle of length at most the reserve size. Conversely use successive partial sums of budget minus cost before each step of a feasible list, discarding the total surplus at the return. Thus finite menus have finite profiles exactly when every budget dominates a point of its own convex hull, by rational feasibility and the union law. The convex test alone says little about the size.

**Relation to earlier results.** The online problem is a special case of [multi-energy games](https://arxiv.org/abs/1209.3234). [Chatterjee, Randour and Raskin](https://arxiv.org/abs/1201.5073) already give tight exponential memory bounds in a general game setting. The sum construction also belongs to the general setting of [catalysis in ordered monoids](https://www.cambridge.org/core/journals/mathematical-structures-in-computer-science/article/resource-convertibility-and-ordered-commutative-monoids/C0D57AE7683BAA911F3F270ABD82A4E9). The specific question here asks for all exact minima under restriction to subfamilies and the shapes forced by equality. The results below are offered as a contribution to that question, without a claim of historical priority.

## 2. A local counting principle

There are finitely many coordinates $i$. Each has a directed graph with shortest directed cycle length $p_i\ge 2$. The graphs may be infinite. A step of type $i$ advances along one arc in that coordinate and preserves every other coordinate. Allow states to carry further data, and even forbid some steps. For a finite nonempty state set $R$, write $D(r)$ for the types admitting a step from $r$ into $R$.

**Lemma.** Some $r\in R$ satisfies

$$
 \prod_{i\in D(r)}p_i\le |R|.
$$

**Proof.** Induct on the coordinates, starting with the empty product. Look at the values of one coordinate $i$ occurring in $R$. If one value has no outgoing arc to these values, restrict to its fibre. Type $i$ is unavailable there. Otherwise the occurring values contain a directed cycle by following outgoing arcs, so there are at least $p_i$ values. Restrict to a smallest fibre, of size at most $|R|/p_i$, and allow the extra factor $p_i$. In either case all steps in the remaining coordinates from the selected fibre into $R$ stay within the fibre. Induction gives the result. $\square$

The Lean statement `Reserve.sparse_state` returns a superset of the available types with the same bound. Its hypothesis on arcs is the finite subset condition used in this proof. In a binary cube this argument is related to [Simon's minimum degree lemma](https://eccc.weizmann.ac.il/report/2014/077/revision/2/download/). Directed fibres can have a terminal value even when many values occur. Counting them all without the terminal case would fail.

## 3. Cover formula and rigidity

Fix a finite list of sets $C_i$ of requests, covering the ground set. Start with the full Cartesian product of the graphs in Section 2. For request $x$ one may take any one step of a type with $x\in C_i$. Here we require a finite nonempty set closed under some response to each request from every state. There is no discarding in this graph formulation.

**Theorem.** The minimum size for $S$ is

$$
 \tau(S)=\min_{J\,\mid\, S\subseteq \bigcup_{i\in J}C_i}\ \prod_{i\in J}p_i.
$$

Every minimum set is a Cartesian product of shortest cycles on a minimizing cover and fixed values elsewhere. Conversely every such product works.

At each state the available types cover $S$, so the lemma proves the lower bound. The product construction proves the upper bound. To see rigidity, induct on the number of coordinates. A singleton is immediate. In a larger optimum choose a varying coordinate $i$ and let $T$ be its projection. A terminal value in $T$ would yield a smaller solution by restriction, hence $|T|\ge p_i$. In every fibre the requests in $S\setminus C_i$ must be handled in the remaining coordinates. Let $u$ denote their minimum product there. Then

$$
 \tau(S)=|R|\ge |T|u\ge p_i u\ge\tau(S).
$$

The last inequality adds $i$ to a cover. Thus $T$ is exactly one shortest cycle, with no other arcs inside it since a chord would shorten it. Every fibre is optimal for the smaller problem, hence a product by induction. Its varying coordinates cannot cover all of $S$, since their product is $u<\tau(S)$. Some request therefore forces **every** point of that fibre to use $i$. After forgetting $i$ the fibre is contained in the next fibre around the cycle. Going all the way around forces equality of all fibres, proving rigidity. $\square$

In particular state-dependent changes of cover never improve this optimum. For directed graphs on $\mathbf Z$ with increments $+1$ and $1-p_i$, all steps add one modulo $p_i$. The shortest cycles have exactly $p_i$ points, consecutive integers since a cycle of that length has exactly one long return. Thus here the minimum sets are boxes, even among arbitrary finite subsets of the lattice.

## 4. Two accounts and a common price function

Here is how to preserve the cover formula and every optimal shape using just two accounts. This part also explains why a search for short cycles suffices even when balances are unbounded.

Let there be $m$ types indexed from zero. Take $N=\prod_i p_i$, $P=\max(\{2\}\cup\{p_i\})$, and $B=4NP+1$. Write

$$
 \pi(z)=\sum_{i=0}^{m-1} z_i B^i,\quad
 M=P B^m,\quad L=NM+1,\quad K=N+1.
$$

For request $x$ offer the scalar increments $B^i,(1-p_i)B^i$ for each $i$ with $x\in C_i$. Also offer the same two extra increments $L,-KL$ to every request. An increment $t$ is implemented by cost $(H-t,H+t)$ at budget $(H,H)$ where $H=KL$. Thus all costs are nonnegative, homogeneous of total degree $2H$, and all menus have the same segment as convex hull.

A reserve reduces to a set of scalar balances with moves $s\mapsto s+t$. Indeed keep just the states of smallest coordinate sum. Every response there must preserve the sum and attain equality in each account. The first coordinate now determines the state. Conversely lift a scalar balance to $(s,-s)$ and translate. In an optimum every state is on that minimum layer.

For the upper bound project an optimal lattice box from Section 3 by $\pi$. For the lower bound consider a **minimum** scalar reserve. Its size is at most $N$. Select one successful move per request at every point. The resulting directed graph is strongly connected since any sink component would itself work. For the empty family a single point suffices.

Each edge lies on a simple directed cycle of length at most $N$. The extra increments cannot participate. The other increments have absolute value at most $M$, so the sum of the extra increments on such a cycle must be a multiple of $L$ of absolute value strictly below $L$. It must vanish, and a nonempty cancellation requires at least $K+1$ terms.

Now lift every remaining edge label to its vector increment from Section 3. A simple cycle has vector sum with each coordinate of absolute value at most $NP<B$ and with projection zero. Reduction modulo $B$ and division successively force every coordinate to vanish. By decomposition the same is true of every closed walk. Assign the origin to a base state and sum vector increments along paths to the other states. A common return path proves independence of the chosen paths. The lift is injective since its projection gives the original scalar differences. It respects every selected move.

Consequently the scalar minimum is exactly $\tau(S)$. Every minimum scalar set is a translate of the projection of an optimal box. Distinct minimizing covers give distinct sets up to translation, since translating to minimum zero and inspecting the base-$B$ digits recovers precisely the varying coordinates. This construction uses polynomial bit length in the explicitly supplied set system and binary periods.

**Proof of the inverse characterization.** Given the function $f$ in the introduction, first remove requests of singleton value one. They have no effect on any value, by monotonicity and the union inequality. For each nonempty subset $C$ of the remaining requests take one type of period $f(C)$ covering $C$. Covering $S$ by itself gives $\tau(S)\le f(S)$, and every cover costs at least $f(S)$ by the two inequalities. Use the preceding scalar construction and allow the removed requests increment zero and the two common extra increments. They impose no condition. This handles even the constant function one. The construction can be exponential in the number of requests, since its input here is the entire table. $\square$

**A small example.** Use types $U,V,W$ of periods $2,3,5$. Three requests respectively permit $UV,VW,UW$, meaning either type in the pair. The cheapest cover of all three is $U,V$ with product six. Even a policy that repeatedly changes its choice needs six states. In the scalar construction the unique optimum up to translation is $\{0,1,B,B+1,2B,2B+1\}$ where $B$ is the numerical base.

**Transport to the other problems.** The entire table survives a common translation of costs and budgets, even after replacing each menu by any collection with the same upward closure. Thus [the fixed hypersurface](Curves.md) realizes it by length and degree, with the same common budget for all requests and equal optima for every nonnegative linear price. A lookup circuit for the menus in this section, repeating an allowed choice on unused indices, also gives the entire table for [minimum-weight decoding and rank-one constraints](Costs.md). In that proof use $v=-t$, padding the binary places uniformly across requests. The constant account offsets there are independent of the request. No efficiency in the number of subsets is needed for this assertion.

## 5. A two-variable algebraic form

Over any field take $I_x=(X^{a_1}Y^{a_2}:a\in A_x)$ and $m=X^HY^H$ for the menus just constructed. Then the same arbitrary table is

$$
 f(S)=\min\{\mu(J): 0\ne J\text{ a monomial ideal in }k[X,Y],
 \quad mJ\subseteq I_x J\text{ for all }x\in S\},
$$

where $\mu$ counts minimal generators. All $I_x$ are generated in the same degree and have identical integral closure. To see the latter assertion directly, each intermediate generating exponent is a rational convex combination of the two common endpoints. Some positive power of the corresponding monomial belongs to the same power of the endpoint ideal, giving a monic integral equation. The inclusions between the endpoint ideal, $I_x$ and its integral closure give equality of closures by idempotence. This is the familiar [Newton polyhedron criterion](https://www.math.purdue.edu/~iswanso/book/SwansonHuneke.pdf).

In fact divisibility of $m X^{r_1}Y^{r_2}$ by a generator of $I_x J$ is exactly the reserve inequality on exponents. Conversely translate a reserve to nonnegative exponents and take the ideal it generates. Removing redundant generators can only decrease the count. This proves the formula in both directions. The minimal monomials also give the ordinary minimum number of ideal generators by reducing modulo $(X,Y)J$.

For the nontrivial requests in the construction the optimal ideals, up to common monomial factors, are precisely

$$
 \prod_{i\in J_0} (X^{B^i},Y^{B^i})^{p_i-1}
$$

as $J_0$ ranges over the minimum product covers. Indeed the exponents in the first coordinate are exactly the projected boxes, and the second coordinate completes their common total. Translation to make both coordinate minima zero removes the common monomial factor. Free requests leave the answer unchanged. This classifies the optimizing monomial ideals as well as their generator counts. No claim is made for arbitrary nonmonomial auxiliary ideals.

## 6. Phases from mutually unbiased bases

One can realize the directed cycle problem using a single scalar phase. This example uses *distinct odd primes* $p_i$ for the periods. It realizes the cover formula with those weights. The arbitrary integer table in Section 4 uses more general periods.

In dimension $p$ put $\omega=\exp(2\pi\mathrm i/p)$ and use the coordinate basis, the Fourier vectors $f_j(t)=p^{-1/2}\omega^{jt}$ and the vectors $g_b(t)=p^{-1/2}\omega^{t^2+bt}$, with indices in $\mathbf F_p$. These are three mutually unbiased bases. Orthogonality is immediate within each basis. Complete the square in the cross overlap and use

$$
 \left|\sum_t\omega^{t^2}\right|^2=\sum_{u,v}\omega^{uv}=p,
$$

by the invertible substitution $u=t-s,v=t+s$. Use the phase of the cyclic product of inner products for the rays $(e_0,f_0,g_b)$, taking inner products linear in the second slot. This is invariant under individual changes of vector phases. Dividing by the value at $b=0$ gives $\omega^{-b^2/4}$. For background on the products see [Triplets of mutually unbiased bases](https://link.springer.com/article/10.1007/s10801-026-01506-x).

Take tensor products of the three bases over the primes. They remain mutually unbiased and the cyclic products multiply. Allow one change from the reference triple per request, setting $b=2$ in any one permitted factor. The update multiplies the accumulated phase by $\omega_i^{-1}$. All the individual pairwise overlap magnitudes are identical throughout. Yet the minimum number of accumulated phase values closed under a response to every request in $S$ is **exactly** $\tau(S)$.

Indeed restrict to one coset of the group generated by the permitted phases, which is closed under every allowed change. The product of the individual cyclic groups embeds into the unit circle by multiplication, since their orders are pairwise coprime. In those coordinates each change advances one directed cycle. Section 3 applies, and every optimal phase set is a rotation of the group generated by a minimizing cover. This concerns the recorded relative phases of the triples and makes no assertion about increasing the number of bases.
