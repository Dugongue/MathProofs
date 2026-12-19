# Clearance depth, Davenport layers and obstruction degrees

Status: Informal, for review.

## Summary

This note checks five consequences drawn from four new preprints and arXiv:2612.22767, re-proves the ones that hold, corrects one, and crosses them with earlier notes in this repository. Topics: three-body prediction (Doron-Arad–Mossel), strong-immersion obstruction sets (Nielsen, Hexagon 2612.04075), congruence-constrained optimisation (Bodine–Kerger, Hexagon 2612.04099 and 2612.04119), and multithreshold graph classes (Le, Hexagon 2612.04139).

Main results.

1. **Clearance depth is the only hard parameter.** Three-body prediction at time $t_\ast$ with masses, initial positions, initial speeds and $t_\ast$ of magnitude at most $\mu$, under the promise that every pairwise separation stays $\ge 2^{-s}$, is solvable to additive error $2^{-p}$ in time $\mathrm{poly}(N,p,\mu,2^{s})$. Speeds and distances along the orbit need no promise, and the masses need no lower bound. With $\mu$ polynomial and $s=O(\log N)$ this is polynomial time. The PSPACE-hard fixed-time instances of Doron-Arad–Mossel have $\mu=O(1)$, so on that family the problem is fixed-parameter tractable in $s$. Any hardness reduction into it must use clearance depth $s=\omega(\log N)$ unless $\mathrm P=\mathrm{PSPACE}$, $s\ge(\log N)^{\omega(1)}$ unless $\mathrm{PSPACE}\subseteq\mathrm{QP}$, and $s=\Omega(v)$ for $v$-variable formulas under linear-size QBF-ETH. This reconciles the polynomial-time and EXP statements in ThreeBodyPredictionBetweenPSPACEAndEXP.
2. **Universal candidate lists are Davenport balls.** For modular costs with nonzero weights on the Boolean cube, the unique smallest list that contains an optimum for every labelling in a finite abelian group $G$ and every target is the Hamming ball of radius $D(G)-1$ around the unconstrained minimiser. So the list-size exponent for one cost function is exactly the Davenport constant minus one. For $G=(\mathbb Z/q)^k$ it is $\Theta_q(k)$, which answers the modular case of the question of Bodine–Kerger on the dependence on $k$.
3. **Exact cardinality through one group constraint.** The least order of a finite abelian group in which one label constraint carves out the $k$-th layer of the $n$-cube is exactly $\max(k,n-k)+1$, and only the cyclic group of that order does it. For elementary abelian 2-groups the threshold is about half the Davenport bound. So the exact-count equation of Bodine–Kerger (their Corollary 1.2) cannot be simulated by a label constraint in a group of fixed order.
4. **Obstruction extraction has degree $0'$ or $0''$.** Strong-immersion-closed classes have finite obstruction sets (Nielsen). Computing that set from a decision procedure is exactly $0'$-complete, even for linear-time procedures and sets of size at most one. From a co-c.e. index it is also $0'$-complete. From a c.e. index it is $0''$-complete. The number of vertices in the obstructions is not bounded by any computable function of the size of a linear-time decision procedure.
5. **Multithreshold classes have the degree of their parameter.** For every real $t>1$, $C_t\equiv_T\{q\in\mathbb Q:q<t\}$, and $C_t\in\mathrm{NP}^{\{q<t\}}$ with two oracle queries per branch. Each Turing degree is the degree of countably many classes $C_t$, and those parameters are dense in $(1,\infty)$. The problem with $t$ given as a rational input is in NP.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Clearance-depth bound: time $\mathrm{poly}(N,p,\mu,2^{s})$ | PROVED |
| 1a | Fixed time, polynomial magnitudes, separations $\ge 1/\mathrm{poly}$: polynomial time. Hardness there implies $\mathrm P=\mathrm{PSPACE}$ | PROVED |
| 1b | Near-collision depth law for reductions (three tiers) | PROVED (implications; QBF-ETH labelled) |
| 1c | Reconciliation with the EXP and Taylor-budget theorems | PROVED |
| 1d | Shear-only deflection words: $ab$ is a counter, and run-length-compressed words evaluate exactly in polynomial time | PROVED |
| 1e | No polynomial-time map from formulas to straight-line programs over the paper's two unipotent matrices with product $U^{V(\Phi)}$, unless $\mathrm{PSPACE}\subseteq\mathrm{coRP}$ | PROVED MODULO Lohrey (compressed word problem of linear groups in coRP) and the paper's word lemma |
| 2 | Universal list $=$ Hamming ball of radius $D(G)-1$, unique and minimal | PROVED |
| 2a | $G=\mathbb Z/(n+1)$: the universal list has all $2^n$ sets, while adaptive dynamic programming takes $O(n^2)$ | PROVED |
| 2b | List exponent for $(\mathbb Z/q)^k$: between $k(q-1)$ and $q(1+(k-1)\ln q)-1$ | PROVED MODULO van Emde Boas–Kruyswijk / Meshulam bound |
| 3 | Layer $k$ of the $n$-cube by one label constraint needs $D(G)>\max(k,n-k)$; this is sharp for cyclic groups | PROVED |
| 3a | Least group order $=\max(k,n-k)+1$, attained only by the cyclic group | PROVED |
| 3b | $(\mathbb Z/2)^r$: possible iff $n\le r$, or $n=2k\le r+1$ (for $1\le k\le n-1$); $n\le r$ for $k\in\{0,n\}$ | PROVED |
| 3c | Davenport is necessary but not sufficient in general: $(\mathbb Z/2)^2$, $n=3$, $k=1$ | PROVED (counterexample) |
| 4 | Obstruction extraction from a decision procedure is $0'$-complete, even for list size $\le1$ and linear time | PROVED |
| 4a | From a co-c.e. index: $0'$-complete; from a c.e. index: $0''$-complete | PROVED |
| 4b | Obstruction size is not computably bounded in the procedure size | PROVED |
| 5 | $C_t\equiv_T$ the left cut of $t$; decidable iff $t$ is computable | PROVED MODULO Le, Propositions 5 and 7 and Lemma 3 |
| 5a | $C_t\in\mathrm{NP}^{\mathrm{cut}(t)}$; the problem with rational $t$ as input is in NP | PROVED |
| 5b | Every Turing degree is realised, countably often and densely | PROVED |

P vs NP and P vs PSPACE are open. Nothing below assumes either.

---

## 1. Three-body prediction: clearance depth

Setting (Doron-Arad–Mossel, arXiv:2612.22767): three point masses in $\mathbb R^2$ or $\mathbb R^3$ under Newtonian gravity ($G=1$), rational data of total bit length $N$, a rational time $t_\ast$, and the target $d=\lVert x_1(t_\ast)-x_2(t_\ast)\rVert$. Their Theorem 1 makes $2^{N^{\delta}}$-approximation PSPACE-hard on collision-free instances. Their Lemma lm:physical-instances (Appendix) makes it hard with $t_\ast=10^9$, all separations $<1$ and all speeds $\le 5/64$ on $[0,t_\ast]$. The physical masses there are $a^3(t_\ast'/10^9)^2\widetilde m_i\le 1$, with $m_3/m_1=H^6\ge 2^{|\Phi|}$. The clearance at encounters is $H^{-O(1)}=2^{-O(N)}$.

Write $\mu=\max(2,t_\ast,\max_i m_i,\max_i|x_i(0)|,\max_i|v_i(0)|)$ for the largest magnitude, not bit length.

**Theorem 1 (clearance-depth bound).** Suppose $\min_{i<j}|x_i(t)-x_j(t)|\ge 2^{-s}$ for all $t\in[0,t_\ast]$. Then a rational $y$ with $|y-d|\le 2^{-p}$ is computable in time $\mathrm{poly}(N,p,\mu,2^{s})$.

*Proof.* *A priori bounds.* Every acceleration satisfies $|\ddot x_i|\le\sum_{j\ne i}m_j/|x_i-x_j|^2\le 2\mu 2^{2s}$. Hence $|v_i(t)|\le V:=\mu+2\mu^2 2^{2s}$ and $|x_i(t)|\le R:=\mu+\mu V$ on $[0,t_\ast]$. Energy conservation is not used, so tiny masses do no harm.

*Analyticity.* Write $z=(x,v)$ and $\dot z=F(z)$. Let $\sigma=2^{-s-4}$. For a separation vector $r$ with $|r|\ge 2^{-s}$ and a complex perturbation $|w|\le 2\sigma$, we have $|(r+w)\cdot(r+w)-|r|^2|\le |r|^2/2$. So $(r+w)\,((r+w)\cdot(r+w))^{-3/2}$ is holomorphic with modulus at most $8|r|^{-2}\le 8\cdot 2^{2s}$. On the complex polydisc of radius $2\sigma$ around any point of the true orbit, $F$ is holomorphic and $|F|\le M:=V+2\sigma+48\mu 2^{2s}=\mathrm{poly}(\mu)2^{O(s)}$.

*Steps.* By the Cauchy majorant estimate, from any point within $\sigma$ of the orbit the solution is holomorphic for $|t|<h_0=\sigma/(cM)$ and stays in the $2\sigma$-polydisc. Take $T=\lceil 2t_\ast/h_0\rceil=\mathrm{poly}(\mu)2^{O(s)}$ equal steps. On the $\sigma$-neighbourhood, the order-$k$ Taylor step has error $\le 4\sigma 2^{-k}$, and the step map has derivative norm at most an absolute constant $\Lambda_0$.

*Global error.* If each computed step errs by $\le\varepsilon$, the computed point stays within $2\varepsilon\Lambda_0^{j}$ of $z(jh)$ while this is $\le\sigma$. Take $\varepsilon=2^{-p-s-6}\Lambda_0^{-T}$, that is, $b=O(T+p+s)$ bits and order $k=b+O(1)$.

*Cost.* The Taylor coefficients come from the usual power-series recurrences: products, and $u\mapsto u^{-3/2}$ through $u\,(u^{-3/2})'=-\tfrac32u^{-3/2}u'$. That is $O(k^2)$ operations on $O(b+\log R)$-bit numbers per step, so the total is $T\cdot\mathrm{poly}(k,b)=\mathrm{poly}(N,p,\mu,2^{s})$. Finally $|y-d|\le 2\varepsilon\Lambda_0^T\le 2^{-p}$. ∎

*Equivalent polynomial form.* Put $y_i=x_i-x_3$ ($i=1,2$) and $z_{ij}=1/|x_i-x_j|$. Then $\ddot y_1=-(m_1+m_3)z_{13}^3y_1+m_2\bigl(z_{12}^3(y_2-y_1)-z_{23}^3y_2\bigr)$, similarly for $y_2$, and $\dot z_{ij}=-z_{ij}^3\,(x_i-x_j)\cdot(\dot x_i-\dot x_j)$. This is a polynomial vector field of degree 5, so it is entire. Under the promise, the true orbit lies in a box of side $\mathrm{poly}(\mu)2^{O(s)}$, including $z_{ij}\le 2^s$. On the unit complex neighbourhood of that box, the field and its derivative are bounded by $\mathrm{poly}(\mu)2^{O(s)}$. Picard iteration gives a uniform Taylor radius $\ge 1/(\mathrm{poly}(\mu)2^{O(s)})$. Steps at most half the radius, and at most the inverse Lipschitz constant, multiply errors by at most $e$ per step. The orbit of the extended system from consistent initial data is the physical one. This gives the same bound with entire coefficients, and the integration never sees a singularity.

**Corollary 1a.** If $t_\ast$, the masses, and the initial positions and speeds have magnitude $\le\mathrm{poly}(N)$, and the separations stay $\ge 1/\mathrm{poly}(N)$, then $d$ is computable to additive error $2^{-p}$ in time $\mathrm{poly}(N,p)$. If this promise problem (with any gap version of the paper's approximation) were PSPACE-hard under polynomial-time reductions, then $\mathrm P=\mathrm{PSPACE}$.

The hypothesis is weaker than "bounded speeds and distances along the orbit": those follow from the initial data, $t_\ast$ and the clearance, by the a priori bounds. The paper's fixed-time instances satisfy every bound except the clearance one. So bounded geometry alone does not make the problem tractable; a bound on the inverse separation does.

**Corollary 1b (near-collision depth law).** Let $\Phi\mapsto I_\Phi$ be a polynomial-time reduction from TQBF to prediction on instances with $\mu\le\mathrm{poly}(N)$ (for example the paper's fixed-time family, where $\mu=10^9$), with clearance depth $s=s(N)$ and output read by a rational threshold at multiplicative gap $\ge 2$. Then:
1. if $s=O(\log N)$, then $\mathrm P=\mathrm{PSPACE}$;
2. if $s\le(\log N)^{O(1)}$, then $\mathrm{PSPACE}\subseteq\mathrm{QP}$;
3. under linear-size QBF-ETH (closed QBF with $v$ variables and $O(v)$ clauses needs time $2^{\Omega(v)}$), $s\ge\Omega(v)-O(\log N)$ on formulas with $v$ variables.

*Proof.* Compose with Theorem 1 at $p=O(s)$. The promise gives $d\ge 2^{-s}$, so additive error $2^{-s-2}$ fixes the multiplicative gap. ∎

The paper's construction has $s=\Theta(\log H)$ with $21n<\log_2H$ and $N=O(n^4\log^2n)$, so it is within a polynomial factor of the depth that item 3 forces. Together with RobustThreeBodyPredictionIsPSPACEComplete (robust prediction is PSPACE-complete at clearance $2^{-CN}$ on the same fixed-time family), the bounded-magnitude problem is fixed-parameter tractable in $s$: polynomial at $s=O(\log N)$, time $2^{O(s)}$ in general, and PSPACE-complete in its robust form at $s=CN$.

**1c. Reconciliation with ThreeBodyPredictionBetweenPSPACEAndEXP.** That note proves $2^{O(N+p)}$ time (EXP) under separations $\ge 2^{-p(N)}$ (its Theorem B), and polynomial time under a polynomial Taylor budget $T(I)$ (its Theorem C). The budget is $T\asymp t_\ast M/\sigma$. Theorem B allows $t_\ast\le 2^N$, masses up to $2^N$ and $p$ polynomial, so $T=2^{O(N+p)}$. Corollary 1a restricts $t_\ast$ and the masses to polynomial magnitude and $p$ to $O(\log N)$, so $T=\mathrm{poly}(N)$. Corollary 1a is thus a physically stated special case of the earlier Theorem C(1), and Theorem 1 is the same estimate with the dependence on magnitudes and on $s$ made explicit. There is no conflict. Three things differ: time in binary versus polynomial magnitude, masses up to $2^N$ versus polynomial, and clearance $2^{-\mathrm{poly}}$ versus $1/\mathrm{poly}$. Any one of the three, left unbounded, can make the budget exponential. Only the clearance is unbounded in the paper's fixed-time family.

**1d. Ordered transport for the deflection layer.** The paper's gate layer composes translations along $(1,1)$ with the shears $S_b(a,b)=(a,b+1/a)$ and $S_a(a,b)=(a-1/b,b)$ (as recorded in DeflectionGatesSolvableGateLawAndRobustPSPACECeiling). Explicit traces are checkable by local quadratic equations: $b'=b+1/a$ iff $a(b'-b)=1$ and $a'=a$.

**Proposition 1d.** Put $c=ab$. Then $S_b$ sends $(a,c)\mapsto(a,c+1)$, with $b\mapsto b\,(c+1)/c$. And $S_a$ sends $(b,c)\mapsto(b,c-1)$, with $a\mapsto a\,(c-1)/c$. Hence $S_b^k(a,b)=(a,\,b(c+k)/c)$ and $S_a^k(a,b)=(a(c-k)/c,\,b)$, both telescoped. A shear-only word given as a list of $\ell$ pairs (letter, exponent in binary) can be evaluated exactly in time polynomial in its length, away from $c=0$.

*Proof.* $a(b+1/a)=ab+1$ and $(a-1/b)b=ab-1$. A run multiplies one coordinate by a telescoping product $\prod_{i<k}(c\pm i\pm1)/(c\pm i)=(c\pm k)/c$. Each run adds $O(\log\text{height}(c)+\log k)$ bits, so after $\ell$ runs the heights have polynomially many bits. ∎

So in the shear-only fragment the quantity $ab$ is a counter, and run-length compression is harmless. Ordered transport becomes hard only through the translations, which break the invariant, together with circuit-style compression. For the linearised words there is a three-level answer: explicit words are in L, straight-line-program words are in coRP (Lohrey), and circuit-succinct words are PSPACE-complete (LinearGroupGateDichotomyForThreeBodyDeflections). This gives:

**Corollary 1e.** Let $\Gamma=\langle U,L\rangle\le SL_2(\mathbb Z[1/6])$ be the group of the paper's linearised deflections. Suppose some polynomial-time map sends each closed formula $\Phi$ to a straight-line program over $\{U,L\}^{\pm1}$ that evaluates to $U^{V(\Phi)}$. Then $\mathrm{PSPACE}\subseteq\mathrm{coRP}$.

*Proof.* The compressed word problem of a finitely generated linear group is in coRP (Lohrey, by polynomial identity testing modulo random primes). Deciding whether the program evaluates to $I$ decides $\neg V(\Phi)$. ∎

The paper's exponentially long word is therefore genuinely circuit-indexed, not straight-line compressible, unless that collapse occurs.

## 2. Universal candidate lists are Davenport balls

Setting (Bodine–Kerger, Hexagon 2612.04099): for a submodular $f$ on $n$ elements and a finite abelian group $G$, they build a list of $n^{O(|G|)}$ sets that contains a minimum-value set of label $r$ for every labelling $\lambda:V\to G$ and every attainable $r$. The list depends on $f$ only. The *Davenport constant* $D(G)$ is the least $\ell$ such that every sequence of $\ell$ elements has a nonempty zero-sum subsequence. Equivalently, $D(G)-1$ is the largest length of a zero-sum-free sequence.

**Theorem 2.** Let $c(S)=\sum_{i\in S}w_i$ with all $w_i\ne0$, and let $B=\{i:w_i<0\}$ be the unconstrained minimiser. For every labelling and target, every optimum $S$ satisfies $|S\triangle B|\le D(G)-1$. Every $S$ with $|S\triangle B|\le D(G)-1$ is the unique optimum of some labelling and target. Hence the Hamming ball of radius $D(G)-1$ around $B$ is the unique smallest universal list. Its size is $\sum_{j<D(G)}\binom nj$.

*Proof.* Let $F=S\triangle B$. For $i\in F$ put $\varepsilon_i=\lambda_i$ if $i\in S\setminus B$, and $\varepsilon_i=-\lambda_i$ if $i\in B\setminus S$. For $Z\subseteq F$, the set $S'=S\triangle Z$ has $\lambda(S')=\lambda(S)-\sum_Z\varepsilon_i$ and $c(S')=c(S)-\sum_Z|w_i|$. If $|F|\ge D(G)$, some nonempty $Z$ has $\sum_Z\varepsilon_i=0$. Then $S'$ is feasible and strictly cheaper, a contradiction.

Conversely, let $|S\triangle B|=d\le D(G)-1$ and take a zero-sum-free sequence $g_1,\dots,g_d$. Label the elements of $F=S\triangle B$ so that the $\varepsilon_i$ are the $g_j$. Give every other element label $0$, and set $r=\lambda(S)$. For a feasible $T$, the set $T'=(T\cap F)\cup(B\setminus F)$ is feasible with $c(T')\le c(T)$, and equality holds only if $T=T'$. Write $T'\cap F=(S\triangle Z)\cap F$. Feasibility gives $\sum_Z\varepsilon_i=0$, so $Z=\emptyset$ and $T'=S$. Thus $S$ is the unique optimum, and every universal list contains it. ∎

**Corollary 2a.** For $G=\mathbb Z/(n+1)$ we have $D(G)=n+1$, so the universal list consists of all $2^n$ subsets. Yet once the labels are known, dynamic programming over (prefix, residue) solves the modular problem in $O(n^2)$ operations. This is an exact instance of the "exponential menu versus short adaptive rule" separation of Ganz, Hexagon 2612.03193 (Proposition 9.2 there, for EFX menus).

**Corollary 2b.** For one modular cost function and $G=(\mathbb Z/q)^k$, the least universal list has size $n^{\Theta(D(G)-1)}$, and
$$k(q-1)\le D(G)-1\le q\bigl(1+(k-1)\ln q\bigr)-1 .$$
The lower bound comes from the zero-sum-free sequence of $q-1$ copies of each basis vector. The upper bound is the van Emde Boas–Kruyswijk / Meshulam bound $D(G)\le\exp(G)\bigl(1+\ln(|G|/\exp(G))\bigr)$. So in the modular case the exponent is linear in the number $k$ of congruences, which answers Bodine–Kerger's question on the dependence on $k$ for modular costs. Their question for general submodular $f$, where the list is governed by transversals of positive sets, stays open. Theorem 2 also bounds their depth from below: a list of size $(n+1)^{2h}$ forces $h\ge(D(G)-1)/2-o(1)$. Determining the exact modular list size for $(\mathbb Z/6)^k$ amounts to determining $D((\mathbb Z/6)^k)$, which is open in general.

## 3. Exact cardinality through one label constraint

Setting (Bodine–Kerger, Hexagon 2612.04119): totally unimodular optimisation with one label constraint in a fixed finite abelian group is strongly polynomial (their Theorem 1.1). Separately, an exact linear equation is allowed when it changes by at most $\Delta$ along circuits (their Corollary 1.2).

Take $n$ disjoint 4-cycles. Each has two perfect matchings, and one edge is red, so the two matchings differ by exactly one red edge. The perfect matchings correspond to subsets $S\subseteq[n]$, the cycles where the red matching is used, and the red count is $|S|$. With edge labels in $G$, the label of the matching is $\alpha+\sum_{i\in S}\delta_i$ for arbitrary $\alpha,\delta_i\in G$. A label test $A\subseteq G$ *carves layer $k$* if the accepted matchings are exactly those with $|S|=k$.

**Theorem 3.** If some labelling carves layer $k$ ($0\le k\le n$), then $D(G)>\max(k,n-k)$. For $G=\mathbb Z/m$ the converse holds: $m>\max(k,n-k)$ suffices.

*Proof.* Take an accepted $S$ with $|S|=k$. If $D(G)\le n-k$, some nonempty $Z\subseteq[n]\setminus S$ has $\sum_Z\delta_i=0$. Then $S\cup Z$ has the same label but more red edges. If $D(G)\le k$, some nonempty $Z\subseteq S$ is zero-sum, and $S\setminus Z$ gives a contradiction the same way. For sufficiency, take $\delta_i=1$, $\alpha=0$ and $A=\{k\bmod m\}$. If $|S|\equiv k\pmod m$ with $0\le|S|\le n$, then $|S|=k$, because $k+m>n$ and $k-m<0$. ∎

**Theorem 3a.** The least order of a finite abelian group admitting a labelling that carves layer $k$ is $\max(k,n-k)+1$. The only group of that order that works is the cyclic one.

*Proof.* By Theorem 3, $|G|\ge D(G)\ge\max(k,n-k)+1$, and the cyclic group attains this. If $|G|=\max(k,n-k)+1$ works, then $D(G)=|G|$. Now suppose $g_1,\dots,g_{|G|-1}$ is zero-sum-free. Its partial sums are distinct and nonzero, so they are exactly $G\setminus\{0\}$. Swapping $g_1,g_2$ changes only the first partial sum, so $g_1=g_2$, and by symmetry all $g_i$ are equal to one element $g$. Then $g,2g,\dots,(|G|-1)g$ are distinct and nonzero, so $g$ generates $G$, and $G$ is cyclic. ∎

**Theorem 3b.** Let $G=(\mathbb Z/2)^r$, so $D(G)=r+1$. For $1\le k\le n-1$, layer $k$ can be carved iff $n\le r$, or $n=2k$ and $n\le r+1$. For $k\in\{0,n\}$ it can be carved iff $n\le r$.

*Proof.* In characteristic 2, two sets $S,T$ have equal labels iff $\sum_{S\triangle T}\delta_i=0$. Let $Z\ne\emptyset$ be zero-sum. For a $k$-set $S$, $|S\triangle Z|=k+|Z|-2|S\cap Z|$. If $1\le|Z|\le n-1$ and $1\le k\le n-1$, then as $S$ ranges over $k$-sets, $|S\cap Z|$ takes at least two values: the range runs from $\max(0,k+|Z|-n)$ to $\min(k,|Z|)$, and its length is $\min(k,|Z|)$ or $n-\max(k,|Z|)$, both $\ge1$. So some $S$ has $|S\triangle Z|\ne k$, which is impossible. If $Z=[n]$, then $|S\triangle Z|=n-k$, which is allowed only when $n=2k$. Hence $\delta$ is zero-sum-free, giving $n\le r$, or its only nonempty zero-sum subset is $[n]$ with $n=2k$, and deleting one term gives $n-1\le r$.

Sufficiency: a basis gives distinct labels for all sets. For $n=2k$, the vectors $e_1,\dots,e_{n-1},e_1+\dots+e_{n-1}$ identify only $S$ with $[n]\setminus S$, which has the same size $k$. For $k=0$, carving means exactly zero-sum-freeness, so $n\le r$. ∎

**3c.** Davenport is not sufficient for non-cyclic groups. For $G=(\mathbb Z/2)^2$, $n=3$ and $k=1$, we have $D(G)=3>\max(1,2)$, but Theorem 3b requires $n\le 2$. For $(\mathbb Z/2)^r$ the Davenport condition allows $n$ up to about $2r$, while the truth is about $r$.

*Consequence.* A group label constraint, the mechanism of Bodine–Kerger's Theorem 1.1, carves exact cardinality layers only in groups of order $>n/2$. The degrees of their polynomials are computable functions of $|G|$, so exact matching is not reached through the label route at fixed order. On this family it is reached through their Corollary 1.2 with $\Delta=1$. Groups of polynomial order $\lfloor n/2\rfloor+1$ do suffice, which is the regime of the deterministic $2^{n^{o(1)}}$ algorithm of Goel cited by Bodine–Kerger. Ganz, Hexagon 2612.03193 §12, gives the same moral for red-count targets: minimising and maximising do not settle intermediate counts.

## 4. Strong-immersion obstruction sets: degrees of extraction

Nielsen (Hexagon 2612.04075, Theorem 1.1) proves that finite graphs, with loops and parallel edges allowed, are well-quasi-ordered by strong immersion. His Corollary 1.2 states that every class closed under strong immersion is the class excluding finitely many graphs, with membership in polynomial time. He notes that the proof gives no way to compute the excluded graphs. Strong immersions are injective on vertices, so $H\preceq G$ implies $|V(H)|\le|V(G)|$. Write $\mathrm{Obs}(\mathcal C)$ for the antichain of minimal non-members. It is unique.

**Theorem 4.** The map from a decision procedure for a strong-immersion-closed class to $\mathrm{Obs}(\mathcal C)$ is computable from $0'$. It computes $0'$, already on classes decided in linear time with $|\mathrm{Obs}|\le1$.

*Proof.* Upper bound. Search through finite antichains $L$. The statement "$\mathcal C=\mathrm{Forb}(L)$" is $\Pi^0_1$, because a disagreement is a graph on which a decidable test and a decidable immersion test differ. Ask $0'$. The search stops by Nielsen's theorem, and the antichain it finds is $\mathrm{Obs}(\mathcal C)$ by uniqueness.

Lower bound. For a machine $M$, let $\mathcal C_M=\{G:M\text{ does not halt within }|V(G)|\text{ steps}\}$. This class is downward closed, because immersions do not increase the vertex count. It is decided in linear time in $|V(G)|$. If $M$ never halts, $\mathrm{Obs}=\emptyset$. If $M$ halts at step $t$, then $\mathcal C_M$ is the class of graphs with fewer than $t$ vertices, and $\mathrm{Obs}=\{\overline{K_t}\}$, the edgeless graph on $t$ vertices. Indeed every graph with $\ge t$ vertices strongly immerses $\overline{K_t}$ (an injective vertex map, with no paths to route), and $\overline{K_t}$ is minimal. Whether the output is empty decides halting. ∎

**Theorem 4a.** From a co-c.e. index (an enumeration of the non-members), extraction is $0'$-complete. From a c.e. index (an enumeration of the members), it is $0''$-complete.

*Proof.* Co-c.e.: "$L\cap\mathcal C=\emptyset$" is $\Sigma^0_1$ and "every non-member lies above $L$" is $\Pi^0_1$. Hardness comes from Theorem 4. C.e.: "$L\cap\mathcal C=\emptyset$" is $\Pi^0_1$, and it already excludes everything above $L$ because $\mathcal C$ is downward closed. "Every graph avoiding $L$ is in $\mathcal C$" is $\Pi^0_2$. So $0''$ decides each candidate, and the search stops. Hardness: $\mathcal C_e=\{G:|V(G)|\le|W_e|\}$ is uniformly c.e. and downward closed. Its obstruction set is empty iff $W_e$ is infinite, and is $\{\overline{K_{|W_e|+1}}\}$ otherwise. Infinitude of $W_e$ is $\Pi^0_2$-complete, so the extraction map computes $0''$. ∎

**Corollary 4b.** No computable $f$ satisfies: every strong-immersion-closed class decided by a linear-time procedure of size $\le k$ has obstructions with $\le f(k)$ vertices. Indeed $\mathcal C_M$ has a procedure of size $|M|+O(1)$ and an obstruction with $t$ vertices, where $t$ is the halting time of $M$. This is the quantitative form of Nielsen's remark. The degree of the polynomial in Corollary 1.2 stays bounded in this family, so it is the obstruction size, not the running time, that escapes computable bounds.

The same arguments apply verbatim to minors, weak immersion and induced subgraphs, or to any vertex-injective well-quasi-order. For minors, non-computability of obstruction sets from decision procedures is due to Fellows and Langston. What is new here is the exact degree ($0'$, or $0''$ for c.e. indices) for the strong-immersion order that Nielsen's theorem makes available.

## 5. Multithreshold classes $C_t$: degree equals parameter

Le (Hexagon 2612.04139) proves that $t\mapsto C_t$ is injective on $(1,\infty)$, where $C_t$ is the class of graphs admitting $r:V\to\mathbb R$ with $uv\in E\iff r(u)+r(v)\in[-1,1)\cup[t,\infty)$. The ingredients are strict representations with open bands $L=(-\infty,-1)$, $R=(-1,1)$, $M=(1,t)$, $Y=(t,\infty)$ (Lemma 2); the involution $\varphi(t)=(t+3)/(t-1)$ with $G\in C_t\iff\overline G\in C_{\varphi(t)}$ (Lemma 3); and Toeplitz split graphs $H_{a,b}$, $2\le b\le a-3$, $c=1+2b/a$, with $H_{a,b}\in C_t$ for $t\in(c,c+2/a]$ (Proposition 5) and $H_{a,b}\notin C_t$ for $t\in(1,c]$ (Proposition 7). Let $\mathrm{cut}(t)=\{q\in\mathbb Q:q<t\}$.

**Lemma 5.1.** For each finite graph $G$, the set $T(G)=\{t>1:G\in C_t\}$ is a finite union of open intervals with endpoints in $\mathbb Q\cup\{\infty\}$, computable from $G$.

*Proof.* For each band assignment $\beta$ (edges to $\{R,Y\}$, non-edges to $\{L,M\}$), the set $P_\beta\subseteq\mathbb R^{V}\times(1,\infty)$ of pairs $(r,t)$ that realise $\beta$ is defined by strict linear inequalities in $(r,t)$ jointly ($s<-1$, $-1<s<1$, $1<s<t$, $s>t$, and $t>1$) with integer coefficients. It is an open convex polyhedron. Its projection to the $t$-axis is open and convex, so it is an interval. When $P_\beta\ne\emptyset$, that interval has the same closure as the projection of $\overline{P_\beta}$, a closed rational polyhedron, so its endpoints are rational or infinite (Fourier–Motzkin). By Lemma 2, $T(G)=\bigcup_\beta\pi(P_\beta)$. ∎

**Theorem 5.** For every real $t>1$, $C_t\equiv_T\mathrm{cut}(t)$. In particular $C_t$ is decidable iff $t$ is computable.

*Proof.* $C_t\le_T\mathrm{cut}(t)$: compute $T(G)$ and test $\alpha<t<\beta$ for its intervals. For irrational $t$, $\alpha<t\iff\alpha\in\mathrm{cut}(t)$ and $t<\beta\iff\beta\notin\mathrm{cut}(t)$. For rational $t$ everything is computable.

$\mathrm{cut}(t)\le_T C_t$: let $1<t<3$ be irrational, and fix $a_0$ with $1+4/a_0<t<3-4/a_0$. For $a\ge a_0$, the intervals $(c_b,c_{b+1}]$ ($c_b=1+2b/a$, $2\le b\le a-3$) cover $(1+4/a,3-4/a]$. If $t\in(c_{b_0},c_{b_0+1}]$, then $H_{a,b_0}\in C_t$ by Proposition 5. For $b>b_0$ we have $t\le c_b$, so $H_{a,b}\notin C_t$ by Proposition 7. So $b_0=\max\{b:H_{a,b}\in C_t\}$ is found with $a-4$ queries, and $|t-c_{b_0}|\le 2/a$. So $t$ is computable from $C_t$, and so is $\mathrm{cut}(t)$, since $t$ is irrational. For $t>3$ use Lemma 3: $\varphi$ is a rational Möbius involution, so $\mathrm{cut}(\varphi(t))\equiv_T\mathrm{cut}(t)$, and complementation gives $C_t\equiv_T C_{\varphi(t)}$. The value $t=3$ is rational. ∎

The left-to-right reduction is uniform for irrational $t$. The other needs only the nonuniform constant $a_0$ and the side of $3$.

**Theorem 5a.** $C_t\in\mathrm{NP}^{\mathrm{cut}(t)}$ with two oracle queries per branch. The problem $\{(G,t):t\in\mathbb Q_{>1},\ G\in C_t\}$ is in NP.

*Proof.* Guess $\beta$. Strict feasibility of $P_\beta$ and the endpoints $\inf/\sup$ of $t$ over $\overline{P_\beta}$ are linear programs of polynomial size, solvable in polynomial time, and their optimal values are rationals of polynomial bit length. Then query the oracle at the two endpoints. With $t$ rational and given, check strict feasibility of $P_\beta$ with $t$ substituted. ∎

**Corollary 5b.** Every Turing degree is $\deg(C_t)$ for some $t$. For a set $X$, take $t=2+\sum_{n\in X}4^{-n-1}$. Each degree is attained by exactly countably many $t$, and these are dense in $(1,\infty)$, since $t\mapsto t+q$ preserves the degree of the cut. With Le's injectivity, the $2^{\aleph_0}$ classes split into countable blocks indexed by the degrees.

*Comparison.* HilbertTenthParametersRealizeEveryMonotoneDegreeDiagram realises prescribed diagrams of enumeration degrees by naming parameters in one Diophantine domain. Here the one-parameter family $t\mapsto C_t$ realises the identity diagram: the degree of the class is exactly the degree of its parameter. For $k\ge4$ thresholds (parameter vector $\theta\in\mathbb R^{k-2}$), the proof of Lemma 5.1 gives $C_\theta\le_T\theta$, using only finitely many rational linear relations among $1,\theta_1,\dots,\theta_{k-2}$ as nonuniform data. Whether equality holds is open.

---

## Claims checked and corrected

- *Three-body tractability under a separation promise.* Correct as stated. It is a special case of the Taylor-budget theorem of ThreeBodyPredictionBetweenPSPACEAndEXP, made explicit here (Theorem 1). The bounds on speed and distance along the orbit need not be promised.
- *Universal list equals the Davenport ball, and $\mathbb Z/(n+1)$ forces $2^n$ entries against $O(n^2)$ adaptive.* Correct (Theorem 2, Corollary 2a).
- *Carving layer $k$ needs $D(G)>\max(k,n-k)$, sharp for cyclic groups.* Correct. It is *not* sharp for non-cyclic groups: $(\mathbb Z/2)^2$, $n=3$, $k=1$ (3c). The exact answer for $(\mathbb Z/2)^r$ is Theorem 3b.
- *Obstruction extraction is $0'$-complete, even for polynomial-time membership and lists of size $\le1$.* Correct (Theorem 4). Sharpened to linear time, with the c.e. case at $0''$.
- *Recognising $C_t$ has exactly the degree of the cut of $t$.* Correct (Theorem 5). One step of the lower bound as first phrased used the wrong neighbour. The test "YES on $H_{a,b}$, NO on $H_{a,b-1}$" does not bound $t$ from above. The correct readout is $b_0=\max\{b:H_{a,b}\in C_t\}$, which gives $c_{b_0}<t\le c_{b_0+1}$.

## Open questions

1. Is the bounded-magnitude, clearance-$2^{-s}$ prediction problem PSPACE-hard already at $s=(\log N)^{C}$ for large $C$? By 1b this would put PSPACE in QP, so the realistic question is the least $s$ in terms of the number of formula variables: is $s=O(v)$ achievable?
2. Shear-only words compressed by straight-line programs: the counter $c=ab$ is easy to evaluate, but $a$ is a product over exponentially many counter values. Is threshold comparison in CH, or PosSLP-hard?
3. Exact minimal universal-list size for modular costs over $(\mathbb Z/6)^k$, equivalently $D((\mathbb Z/6)^k)$. For submodular costs, is the list exponent $O_q(k)$?
4. A necessary and sufficient condition for carving layer $k$ in an arbitrary finite abelian group. It lies between "an element of order $>\max(k,n-k)$" (sufficient) and $D(G)>\max(k,n-k)$ (necessary).
5. Is $C_q$ for rational $q$ in P, or NP-complete? For $k\ge4$ thresholds, does $C_\theta\equiv_T\theta$ hold, and is $\theta\mapsto C_\theta$ injective?
6. Is the obstruction-extraction functional for strong immersion of bounded mind-change complexity on any natural subfamily (bounded degree, bounded treewidth)?

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767: Theorem 1, Lemma lm:physical-instances and Corollary cor:physical-scales, the encounter word and its shears.
- M. Nielsen, *Finite graphs are well-quasi-ordered by strong immersion*, Hexagon 2612.04075: Theorem 1.1 and Corollary 1.2.
- J. Bodine and P. Kerger, Hexagon 2612.04099 (universal lists for congruence-constrained submodular minimisation; open question on the dependence on $k$) and Hexagon 2612.04119 (Theorem 1.1, Corollary 1.2; the citation of Goel's deterministic algorithm for label-constrained perfect matching).
- L. V. H. Le, *Pairwise distinctness of the multithreshold graph classes $C_t$*, Hexagon 2612.04139: Lemmas 2–4, Propositions 5 and 7. R. E. Jamison and A. Sprague; G. J. Puleo, for the classes and the questions.
- D. Ganz, *Changing the Domain of a Mathematical Problem*, Hexagon 2612.03193: menu-versus-adaptive separations (§9.3) and red-count exact matching (§12).
- M. Lohrey, the compressed word problem for finitely generated linear groups is in coRP.
- J. E. Olson; P. van Emde Boas and D. Kruyswijk; R. Meshulam: Davenport constants and the bound $D(G)\le\exp(G)(1+\ln(|G|/\exp(G)))$.
- M. R. Fellows and M. A. Langston: non-constructivity of obstruction sets for minor-closed classes. N. Robertson and P. D. Seymour: weak immersion well-quasi-order.
- N. Müller; A. Pouly and D. Graça: Taylor-method complexity of analytic and polynomial ODEs.
- Companion notes in this repository: ThreeBodyPredictionBetweenPSPACEAndEXP, RobustThreeBodyPredictionIsPSPACEComplete, DeflectionGatesSolvableGateLawAndRobustPSPACECeiling, LinearGroupGateDichotomyForThreeBodyDeflections, HilbertTenthParametersRealizeEveryMonotoneDegreeDiagram.
