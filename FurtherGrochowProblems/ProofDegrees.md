# Finite criteria for saturation and gaps in orders of polynomial families

[Grochow and Pitassi, General Question 7.4](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=41) asks about the order of degrees represented in cosets of polynomial ideals and modules. We give necessary and sufficient criteria for saturation, membership in the represented order, leastness and minimality. They work over arbitrary fields, with both p-projections and single-index c-reductions. The saturation criterion uses one uniform bound and finite collections of pairwise separated polynomials. It applies also to arbitrary cosets over finite fields.

There is a structural consequence independent of the field and of the cosets. Call a degree missing when it has no representative in the prescribed sets, and call it saturated when it is represented and all degrees above it are represented. Suppose $d$ is represented and $u\ge d$ is missing. In the interval $[d,u]$ there is an order embedding of the subsets of the positive integers modulo finite differences, with the empty set sent to $d$ and **every other class sent to a missing degree**. In particular, if a represented degree is unsaturated, there are continuum many incomparable missing degrees above it. This holds even with a prescribed missing upper bound. On the other hand, the existence of just one saturated degree implies that every represented degree lies below a saturated degree.

## 1. Conventions

Use [the original reduction conventions](https://arxiv.org/pdf/1404.3820#page=39), in particular [the single oracle index in footnote 8](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=40). Families are nonuniform p-families with polynomially bounded numbers of variables and total degrees, with no size bound on their circuits. A projection assigns variables to variables or field constants. A circuit reduction allows division-free arithmetic circuits with field constants and any number of calls to one source polynomial. Use binary arithmetic gates and count wires as well as gates. This gives the same polynomial bounds since source arities are polynomially bounded at polynomially related indices.

Fix any sets $\mathcal A_m$ of polynomials in polynomially many prescribed variables at each index. A degree is represented if it has a representative $f$ with $f_m\in\mathcal A_m$ at all indices. We assume that some degree is represented. In the ideal setting take $\mathcal A_m=b_m+I_m$, with arbitrary ideals $I_m$. For cosets of polynomial submodules of tuples one can take the scalar encoding $\sum_i Y_i h_i(X)$ of a tuple $(h_i)_i$ of polynomial length, as for Hilbert-like certificates. The results also work directly for tuples of polynomial length, with projections acting by variable substitution and output selection, or circuits having several outputs and access to the source components at one common index. In that convention include length in the polynomial bounds below. For any of these choices the degree comparison uses the chosen convention throughout.

Write $P^{[n]}$ to associate a polynomial with its index. For integers $n,a\ge2$ set
$$
B_a(n)=\{m\ge2:n^{1/a}\le m\le n^a\}.
$$
Write
$$
P^{[n]}\ \preceq_a\ Q^{[m]}
$$
when $m\in B_a(n)$ and $P$ is a projection of $Q$, or in the circuit setting is obtained from $Q$ with size at most $n^a$. We suppress the indices when indicated by subscripts. Thus $f\le g$ means that for some $a$ and all large $n$ there is an $m$ with $f_n\preceq_a g_m$. Under mutual reducibility the families have the same degree.

Two successive reductions of bound $a$ compose with bound $a^4$. The index bound needs only $a^2$. In the circuit case replace each oracle call by its circuit, with size at most the product of the two sizes plus the first size, bounded by $n^a(1+n^{a^2})$. For tuples one can retain the required output from a copy of a circuit. A fixed number of steps at any fixed bounds thus still gives a uniform polynomial bound.

Interleaving $f$ and $g$ at even and odd indices gives their least upper bound $f\oplus g$ in the degree order. Both families reduce to it, and each reduction from an interleaved family to a common upper bound uses the appropriate reduction according to parity. Consequently if $s$ is saturated and $d$ is any represented degree, $s\oplus d$ is represented and saturated. If there is no saturated degree, no represented degree can lie below one.

## 2. A finite test

Fix a representative $f_m\in\mathcal A_m$. We use two versions of the test.

* For saturation there is no upper restriction.
* For an interval fix a p-family $u\ge f$ and an integer $b\ge2$. In this version require each additional polynomial $P_n$ below to satisfy $P_n\preceq_b u_t$ for some $t$.

Choose $a\ge2$ with $\deg f_m\le m^a$ and $f_m^{[m]}\preceq_a f_m^{[m]}$ for every $m\ge2$ (allowing for the input wires of an identity oracle call), and let $A=a^4$. Choose $N\ge2$. The test must hold for **all** the following finite data.

1. Choose a finite set $W$ of indices at least $N$. Request $f_i^{[i]}$ for $i\in W$.
2. Choose a finite set $S$ of indices at least $N$, with one polynomial $P_n^{[n]}$ of degree and arity at most $n$ for each $n\in S$. The interval version has the additional restriction just given. Require
$$
P_n\not\preceq_A f_t\quad\text{for every }t,\qquad
P_n\not\preceq_A P_j\quad(n,j\in S,\ n\ne j).
\tag{1}
$$
Request each $P_n^{[n]}$. If $W$ and $S$ overlap, keep their requests distinct.

Let $D$ be this labeled set of requests. Write $i(R)$ for the index of a request $R$. Only the finite set
$$
M=\bigcup_{R\in D} B_a(i(R))
$$
of indices is used. For each $m\in M$ consider the polynomials $H^{[m]}$ satisfying
$$
H\in\mathcal A_m,\qquad \deg H\le m^a,\qquad
H\preceq_a f_t\text{ for some }t
\quad\text{or}\quad H\preceq_a P_j\text{ for some }j\in S,
\tag{2}
$$
where the last alternative concerns only the source and both membership and degree are always required. For direct tuples also require length at most $m^a$, increasing $a$ to accommodate $f$. One always has the option $H=f_m$.

Introduce a commuting indeterminate $z_R$ for each request. Form a squarefree polynomial $L_m$ over the **integers** by including the monomial $\prod_{R\in T}z_R$ once for every subset $T\subseteq D$ for which a single admissible $H^{[m]}$ satisfies $R\preceq_a H^{[m]}$ for every $R\in T$. In particular $1$ is included. The test is
$$
\left[\prod_{R\in D}z_R\right]\prod_{m\in M}L_m>0 .
\tag{3}
$$

This is a finite condition on single polynomials. For instance over a finite field there are only finitely many polynomials of the indicated arities and degrees, and finitely many bounded circuits. Over an infinite field each local monomial condition for an ideal coset is a finite feasibility condition on coefficients. Membership in the coset at bounded degree cuts out an affine subspace or the empty set. For fixed circuit shapes the reductions amount to polynomial identities in finitely many scalar parameters. We require no effective input presentation of the cosets.

Each $L_m$ has total degree at most one in the entire group of variables for $S$. Indeed, if $H$ serves $P_n$, composition and (1) force its source in (2) to be $P_n$ itself. Thus $H$ and $P_n$ reduce to one another locally and $H$ cannot serve any other request from $S$. For scalar projections this means that $H$ is a renaming on the essential variables of $P_n$, since losing or identifying any of them would reduce their number irreversibly. Condition (3) assigns distinct indices to the requests from $S$ while allowing the same polynomials to cover requests from $W$. This last provision preserves the original family when some of its entries are replaced.

**Theorem 1.**

* The degree of $f$ is saturated if and only if there exist $a,N$ passing (3) without an upper restriction.
* Every degree in $[f,u]$ is represented if and only if for each $b\ge2$ there exist $a,N$ passing (3) in the interval version.

In both statements the test replaces quantification over infinite families of higher degrees by finite collections as in (1). There is no requirement that the polynomials chosen for different finite tests be compatible.

### The matching case

In the circuit setting, if $f$ has polynomial-size circuits, the $W$ requests may all be discarded by increasing $a$. Each can be produced at its own index regardless of $H$, simply by ignoring the oracle. Thus the entire unrestricted saturation criterion becomes the counting inequality
$$
\left|\bigcup_{n\in S}\left\{m\,\mid\,\exists H\in\mathcal A_m,\ \deg H\le m^a,\quad
 P_n\preceq_a H^{[m]},\ H^{[m]}\preceq_a P_n\right\}\right|\ \ge |S|
\tag{4}
$$
for all $S$ obeying (1) and the size and index bounds. Indeed (3) implies (4), and all subsets of $S$ are also tested, so Hall's marriage theorem gives the assignments for (3). Enlarging $a$ only weakens the test, since the separation requirements strengthen and admissibility expands. For ideals take $f=0$. In particular **all c-degrees are represented in a family of ideals if and only if (4) holds for some uniform $a,N$**.

## 3. From finite tests to a representative

We use the quasi-kernel theorem of Chvátal and Lovász, *Every digraph has a semi-kernel* (1974), in the direction of paths **into** the independent set. See also the [statement and reference in the literature on quasi-kernels](https://arxiv.org/pdf/2207.12157#page=1). Here is the short argument. Every finite directed graph has an independent set reached from every vertex by a directed path of length at most two, allowing length zero. Delete a vertex $v$ and all its in-neighbors and apply induction to the remainder. If $v$ has an arc into the resulting set, all deleted vertices can reach the set in at most two steps. Otherwise add $v$ to the set, preserving independence and covering all deleted vertices. This extends to countable locally finite graphs. Take solutions on successively larger initial induced subgraphs and pass to a subsequence eventually constant at each fixed vertex. Each independence constraint and each two-step reachability constraint involves only finitely many vertices and hence survives.

Let $g\ge f$, also $g\le u$ in the interval case. Put $g_j$ at the distinct indices $n=j^c$ for sufficiently large $j$, with $c$ a fixed positive integer large enough to make its degree and arity at most $n$. Denote these polynomials at their new indices by $P_n$. In the interval case the reduction to $u$ now has some fixed bound $b$, since the reindexing is polynomial in both directions. Take the $a,N$ supplied by the test, and keep only indices at least $N$.

Discard every $P_n$ with $P_n\preceq_A f_t$ for some $t$. On the remaining indices draw an arc $n\to j$ for distinct indices whenever $P_n\preceq_A P_j$. This graph is locally finite by the index bounds. Select a quasi-kernel $Q$. Every finite subset of $Q$ satisfies (1), and every original request reduces in a bounded number of steps either to $f$ or to a member of $Q$.

We now choose $h_m\in\mathcal A_m$ of degree at most $m^a$ simultaneously, such that each $h_m$ for $m\ge2$ is obtained with bound $a$ from $f$ or a member of $Q$, and all requests from $Q$ and all $f_i$ with $i\ge N$ are covered with bound $a$. At a fixed $m$ there are only finitely many requests at indices in $B_a(m)$. Classify possible admissible choices by the subset of these requests each can serve, allowing all of $Q$ as sources. There are finitely many such subsets, even over an infinite field. Choose one witness per attainable subset. Only its service to these requests matters, and its reduction to an allowed source is already guaranteed.

Every finite set of coverage requirements is feasible by (3), using the corresponding finite subsets of $Q$ and of the indices of $f$. In fact a positive coefficient gives a partition of the requests among indices and a witness at each used index. Extend unused positions by $f_m$ and replace each choice by its fixed witness of the same type. Taking choices for longer and longer initial request lists and again passing to a coordinatewise eventually constant subsequence yields simultaneous coverage, since each request can use only finitely many indices. Use $f_1$ at index one.

It follows that $h\le g$, since its sources lie in $f$ or in the padded copy of $g$. Conversely $f\le h$ and every selected request reduces to $h$. The discarded and unselected requests consequently reduce to $h$ by a bounded number of compositions. This proves $g\le h$ and sufficiency.

## 4. Failed tests and the order of missing degrees

Suppose no uniform $a,N$ work, fixing one failing $b$ in the interval case. Choose increasing integers $a_k\to\infty$ large enough for the degree and identity bounds on $f$. At step $k$ choose a finite failing test $(W_k,S_k)$ of bound $a_k$, starting sufficiently far out that the sets
$$
U_k=\bigcup_{i\in W_k\cup S_k} B_{a_k^4}(i)
$$
lie strictly one after another, with their minima tending to infinity. This is possible by first taking $N$ sufficiently large, since each earlier set is finite. Each $S_k$ is nonempty. Otherwise taking $H=f_m$ at every index would pass the test. The polynomials at the indices of $S_k$ will be denoted $P_n$.

For a subset $J$ of the positive integers let $G^J$ have $f_n$ at index $2n$. At $2n+1$ put $P_n$ if $n\in S_k$ with $k\in J$, and $f_n$ otherwise. Choose an arbitrary initial entry. All these are p-families above $f$, and in the interval case are below $u$ by the common bound $b$ and $f\le u$. We have
$$
G^J\le G^{J'}\quad\Longleftrightarrow\quad J\setminus J'\text{ is finite}.
\tag{5}
$$
For the forward implication suppose infinitely many $k$ are in the difference. For each sufficiently large such $k$ choose $n\in S_k$. Any fixed polynomial bound for a reduction from $G^J$ to $G^{J'}$, after undoing the even and odd indexing, gives a reduction from $P_n^{[n]}$ with bound $a_k^4$ for large $k$. Its source cannot lie in the other sets $S_\ell$ by disjointness of $U_\ell,U_k$. Nor can it lie in $f$ by (1), and the entire $k$-th group is absent from the proposed source. This is impossible. Conversely if the difference is finite, use the same position for a retained $P_n$ and the even copy for any required $f_n$.

For infinite $J$ suppose a representative $h$ is equivalent to $G^J$. Fix both reductions. For every sufficiently large $k\in J$, the reduction from $G^J$ to $h$ serves each $W_k$ and $S_k$ request via some $h_m$ with bound $a_k$, after undoing the even and odd indexing. For every $m$ in the set $M$ of this test, $h_m$ has degree at most $m^{a_k}$ and reduces back with bound $a_k$ to some $f_t$ or some $P_j$. Indeed the chosen reductions have fixed polynomial bounds, and all these indices tend uniformly to infinity since $M\subseteq U_k$. If the source is a $P_j$, its index belongs to $U_k$ by the two successive index bounds from a request index through $m$ to $j$. Thus $j\in S_k$ and (2) holds. Using $h_m$ as the witnesses and assigning each request once proves (3), a contradiction.

For finite $J$ we have $G^J\equiv f$. Therefore failure gives missing degrees and proves necessity in Theorem 1. If an interval $[f,u]$ contains any missing degree, sufficiency shows that the interval test must fail for some $b$. The construction and (5) give the asserted embedding inside that interval. In particular a continuum antichain is obtained by coding the successive finite prefixes of each infinite binary string as a set of positive integers. Distinct strings give infinite sets with finite intersection. The same argument applies to failure of the unrestricted test.

## 5. Membership, leastness and minimality

Here are criteria for the rest of the represented order. They use the same local comparisons, without any separation condition on the requests.

**Membership.** Let $g$ be any p-family. Its degree is represented if and only if there are integers $a\ge2$ and $N_1\ge N_0\ge2$ satisfying the following two requirements.

1. At every $m\ge N_0$ there is an $H\in\mathcal A_m$ of degree at most $m^a$ with $H^{[m]}\preceq_a g_t$ for some $t$.
2. For every finite list of distinct indices $i\ge N_1$, take the requests $g_i^{[i]}$. Form (3) using only indices $m\ge N_0$ and the options of part 1. The coefficient is positive.

In necessity one must ensure that the source indices for the requests are at least the cutoff. To see this without imposing monotonicity on an index map, first take $N_0$ beyond which the degree and both reduction bounds hold. Let $N_1\ge N_0$ be large enough that requests at $i\ge N_1$ use only indices $m\ge N_0$. Taking the terms of the given representative as witnesses proves both requirements. Sufficiency follows exactly by the finite-type subsequence argument of §3, filling the finitely many omitted positions with arbitrary members. Consequently for any given saturated degree $s$, the represented part of its lower section consists exactly of the degrees $g\le s$ passing this test.

**Leastness and minimality.** Fix a representative $f$. Take $d\ge2$ large enough to bound its degree and the size of its identity reductions by $m^d$ at all $m\ge2$. For each $a\ge d$ consider one of two sets of choices
$$
\begin{aligned}
\mathcal C_m(a)&=\{H\in\mathcal A_m\,\mid\,\deg H\le m^a\},\\
\mathcal C_m^f(a)&=\{H\in\mathcal C_m(a):H^{[m]}\preceq_a f_t\text{ for some }t\}.
\end{aligned}
$$
For direct tuples include the same bounds on length in these and the membership conditions. Both sets contain $f_m$. The following test with $\mathcal C_m(a)$ characterizes a **least** represented degree, and with $\mathcal C_m^f(a)$ it characterizes a **minimal** represented degree.

For each $a\ge d$ there are $b,N\ge2$ such that for every $n\ge N$ some $m\in B_b(n)$ satisfies
$$
f_n^{[n]}\preceq_b H^{[m]}\qquad\text{for every }H\text{ in the chosen set at }m .
\tag{6}
$$

Indeed any representative $h$ in the comparison, unrestricted or below $f$ respectively, eventually uses allowed choices for one fixed $a$. Thus (6) gives $f\le h$. Conversely, if the test fails for a fixed $a$, choose increasing $b$ and a failing $n$ for each $b$ so far out that the intervals $B_b(n)$ are pairwise disjoint and tend to infinity. At each position in this interval choose an allowed $H$ which cannot supply this $f_n$ with bound $b$. Fill all remaining positions with $f$. This is a representative $h$, with $h\le f$ in the second version, yet $f\not\le h$ since every fixed bound eventually fails. This proves (6).

For finite fields these tests can also be used without starting with a candidate representative. For example, existence of a saturated degree is equivalent to existence of fixed $a,N$ for which **every finite collection** of the saturation requirements admits simultaneous choices of the finitely many involved $f_m\in\mathcal A_m$ with $\deg f_m\le m^a$. Impose also the identity reduction bound of §2 and a nonemptiness requirement for each coordinate $m\ge2$. In enumerating these requirements treat (1) as a hypothesis for (3), since (1) itself depends on the choices of $f$. Each depends on only finitely many positions by the index bounds. The finite coefficient sets at each position allow the same diagonal subsequence argument as in §3. At index one choose any member. For leastness or minimality fix $d$ and a schedule $(b(a),N(a))_{a\ge d}$ and use the same simultaneous finite feasibility criterion on (6). The schedule must be fixed before taking the finite collections.

These are order criteria for given sets of polynomials. They do not impose a uniform complexity bound on deciding the tests, and the c-reduction proofs use the condition that each reducing circuit queries only one source index. With different oracle indices allowed within the same circuit, the distinctness argument after (3) would require a different analysis.

## 6. Examples and consequences for the question

The criteria above can be combined with explicit examples. We include three for projections, following [the earlier certificate examples](../SymmetryAndCounting/CertificateDegrees.md).

* In $K[x,y]$ take the coset $x+(y)$ at every index. It has a least projection degree, represented by $x$, since setting $y=0$ recovers it from every member. This is a proper coset with no constants and many different members.
* In $K[x]$ take $x+(x(x-1))$. Each family constantly equal to $x^j$, for a fixed positive integer $j$, represents a minimal degree. Every projection still in the coset must be the same monomial since the only alternative is a constant, incompatible with the values at zero and one. This proves minimality even under reindexing, and these minimal degrees are pairwise incomparable.
* Neither example has any saturated degree. Every member has bounded arity, while any represented family can be interleaved with the polynomials $x_1+\cdots+x_n$. The join cannot project from a family of bounded arity. In contrast the full rings on $n$ variables represent every degree by polynomial padding and filling unused positions with zero, so every degree is saturated. For unbounded-arity proper cosets see also [the vanishing-point criterion](../DesignsMatchingsAndMultiplicities/ProofSystems.md), including the case of IPS.

For single-index c-reductions, the coset $x+(y)$ in $K[x,y,z_1,\ldots,z_n]$ represents all degrees. Insert a polynomially padded copy of a desired family $g$ at the corresponding indices as $x+y g_j(z)$, filling other indices by $x$. Setting $x=0,y=1$ recovers the desired entries, and the reverse reduction has one oracle call or none. For proper cosets with no saturated c-degree and, in characteristic zero, continuum many incomparable minimal c-degrees, see the [three-equation construction](../DeflationAndProofComplexity/OracleDegrees.md). The interval conclusion of §4 applies above each such minimum.
