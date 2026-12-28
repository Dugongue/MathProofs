# Negation lower bounds for graph and uniform hypergraph CLIQUE

## 1. The tradeoff

Let $r\ge2$ be fixed and $1\le k\le n$. Write $N=\binom nr$ and let $\mathrm{CLIQUE}^{(r)}_{n,k}$ be the Boolean function on these $N$ bits asking if some $k$ vertices contain all their $r$-edges. Circuits use binary AND and OR and unary NOT, with free constants, arbitrary fan-out and unrestricted depth. Size counts all operation gates, including negations. Logs are to base two.

**Theorem 1.** Fix $0<\delta<1/3$. Write $u=\min(n,2(n-k))$. If a circuit of size $s$ with $b$ NOT gates computes $\mathrm{CLIQUE}^{(r)}_{n,k}$, then
$$
 \log(s+2)\ \ge\ c_{r,\delta}\min\{k,u^\delta,u^r/2^b\}
$$
for a positive constant $c_{r,\delta}$. In particular, if $k=\omega(\log n)$ and $k\le n/2$, then every circuit of size at most $n^a$ needs
$$
 b\ \ge\ \log N-\log\log N-O_{r,a}(1)
$$
for all sufficiently large $n$. This includes ordinary half-clique. For that problem the bound reads $2\log n-\log\log n-O_a(1)$.

The external input for Theorem 1 is the sparse perfect matching theorem in [Claude, *Monotone circuits for perfect matching need size $2^{\Omega(n)}$*, Anthropic note 000153, Theorem 1.1](https://raw.githubusercontent.com/anthropics/crypto-notes/main/notes/000153-matching-monotone-exponential/matching-monotone-exponential.pdf). We use its stated conclusion that for each large $L$ some fixed bipartite graph with $L$ vertices on each side and maximum degree at most three has a perfect matching predicate on its edge subsets requiring $2^{\Omega(L)}$ monotone gates. Input gates in that bound cost at most $3L$, so excluding them does not affect the conclusion. We do not independently establish this external theorem. Sections 2–4 give a parameterized transfer, and Section 5 gives a weaker consequence independent of that input.

The key is a monotone projection from a single clique test to an OR of $\Omega_r(N/L)$ disjoint sparse matching tests. Each test uses $O(L)$ input bits. An induced matching of **pairs** suffices even for $r$-edges. The remaining $r-2$ coordinates store independent parts of the address of the test. The construction works on all Boolean assignments to the projected bits. No symmetry condition on circuit gates or orbit promise is used.

## 2. Disjunction and an induced matching construction

**Lemma 2 (Cruz).** If a circuit with $s$ binary gates and at most $b$ NOT gates computes the OR of at least $2^b$ disjoint copies of a function $f$ with $f(0)=0$, then $f$ has a monotone circuit with at most $s+b$ binary gates.

**Proof.** This slightly weakened count follows by the first-negation argument of [Darío Gabriel Cruz, *A single-output reduction for circuits with few negations*, Lemma 1](https://eccc.weizmann.ac.il/report/2026/361/). Set surplus copies to zero. With no negations retain just one copy. Otherwise split the copies into equal halves $X,Y$ and write $F(X),F(Y)$ for their ORs. The input $g(X,Y)$ of the first NOT gate in topological order is monotone. If $g(0,y)=1$ for some $y$ with $F(y)=0$, fix $Y=y$. Then $g(X,y)=1$ always, and replacing the NOT by zero leaves a circuit for $F(X)$. Otherwise $g(0,Y)\le F(Y)$. Set $X=0$, replace the NOT by one and OR the resulting output with $g(0,Y)$. This computes $F(Y)$ because the replacement is correct whenever $g(0,Y)=0$ and the added term gives the correct answer otherwise. The subcircuit for $g$ is shared. Either way we have removed one NOT at a cost of at most one binary gate. Induction proves the assertion.

**Lemma 3 (colored induced matchings).** Fix $\epsilon>0$, let $L=2^t$, $d=\lceil(2+\epsilon)t\rceil$ and $P=2^d$. For all sufficiently large $t$ there is a bipartite graph on $P$ vertices per side with at least $P^2/2$ edges partitioned into induced matchings of size $L$. Each side has a fixed coloring by $L$ colors. Every matching uses every color exactly once on each side. The colors at opposite ends of an edge need not coincide.

**Proof.** Use two copies of $V=\mathbb F_2^d$. The allowed differences $w=x+y$ will have weights in
$$
 [d/2-\sqrt d,\ d/2+\sqrt d].
$$
At least three quarters of the vectors are in this interval by Chebyshev's inequality. Choose a linear map $\lambda:V\to\mathbb F_2^t$ such that for at least $P/2$ vectors $w$ in the interval its restriction to the coordinate subspace on $S=\operatorname{supp} w$ is onto. Indeed a uniformly random matrix fails on a fixed such $S$ with probability at most $2^{t-|S|}$ by a union bound over nonzero row combinations, which tends uniformly to zero. Fix such a map, use it to color both sides, and retain all the good differences. Join $x,y$ precisely for retained $x+y$.

For each retained $w$ choose a subspace $U_w\subseteq\mathbb F_2^S$ of dimension $t$ on which $\lambda$ is bijective and whose nonzero words have weight greater than $2\sqrt d$. To see existence, choose $t$ independent uniform random samples in $\mathbb F_2^S$. Their images are a basis with probability $\prod_{i=1}^t(1-2^{-i})$ bounded below by a positive constant. Here independence refers to sampling with replacement. A nontrivial specified linear combination is uniform, and the union bound for any such combination having weight at most $2\sqrt d$ is at most
$$
 2^{t-|S|}\sum_{j\le2\sqrt d}\binom{|S|}{j}
 \ \le\ 2^{t-|S|+O(\sqrt d\log d)}=o(1).
$$
Thus both properties can hold at once.

Partition edges of difference $w$ by the cosets $C$ of $U_w$ on the left. A part consists of $(x,x+w)$ for $x\in C$ and has the required color property. For $x\ne x'$ in $C$, the difference between $x$ and $x'+w$ has weight
$$
 |w|-|x+x'|<d/2-\sqrt d,
$$
since $x+x'$ is supported inside $S$. Thus the entire bipartite graph has no off-diagonal edges between the two sides of this matching. This proves inducedness and the lemma.

## 3. A projection at essentially full input density

Let $H$ be any bipartite graph of maximum degree three on two sets of $L$ vertices. Identify its left vertices with the $L$ colors in Lemma 3. Write $f_H$ for the perfect matching predicate on its edge subsets.

**Proposition 4.** For the stated $\delta$, sufficiently large $L=2^t\le n^\delta$, and
$$
 2L+r-1\ \le\ k\ \le\ n/2,
$$
the OR of at least $c_r N/L$ disjoint copies of $f_H$ is a monotone projection of $\mathrm{CLIQUE}^{(r)}_{n,k}$.

**Proof.** Choose $\epsilon>0$ with $\delta(3+2\epsilon)<1$. Then $P^2/L=O(L^{3+2\epsilon})=o(n)$. Fix the graph of Lemma 3, with matching set $\mathcal M$ of size between $P^2/(2L)$ and $P^2/L$. Choose $A=\lfloor n/(16rP)\rfloor$ and $B=\lfloor n/(16r)\rfloor$. Take the following vertices.

* A left vertex is $(i,x,e)$ with $i\in[A]$, left label $x\in V$, and $e$ an edge of $H$ incident to the color $\lambda(x)$ on the left.
* A right vertex is $(j,y)$ with $j\in[A]$ and right label $y\in V$.
* Each of $r-2$ additional parts has $B$ vertices. For $r=2$ the list is empty.
* One final part has a selector vertex for each $M\in\mathcal M$.

The total number of vertices is at most $4AP+(r-2)B+P^2/L\le n/2$ for large $n$. Our target clique here has size $K=2L+r-1$.

Specify incompatible pairs as follows. Two left vertices must have the same $i$, different colors and edges $e$ ending at different right vertices of $H$. Two right vertices must have the same $j$ and different colors. In each additional part and the selector part no two vertices can be taken. A selector $M$ is compatible only with left and right labels occurring on the corresponding sides of $M$. All remaining pairs are compatible.

Allocate an independent copy of $f_H$ to each address
$$
 (i,j,\mathbf z,M)\in[A]^2\times[B]^{r-2}\times\mathcal M .
$$
Set every $r$-edge containing an incompatible pair to zero. Among the others, consider those consisting of a left vertex $(i,x,e)$, a right vertex $(j,y)$ and one vertex of each of the $r-2$ additional parts, giving the tuple $\mathbf z$. If $(x,y)$ is an edge in Lemma 3, set the hyperedge to the bit for $e$ in the copy at $(i,j,\mathbf z,M')$, where $M'$ is the unique matching containing this edge. Set all remaining $r$-edges to one. The selector is absent from every variable hyperedge, and the matching address is determined by the two labels alone.

Since $K\ge r$, a $K$-clique respects every pair exclusion. Its size forces $L$ vertices of each main side, one selector, and one vertex of each additional part. The two sides must have exactly the endpoint labels of the selected matching, once each, with one common $i$ and one common $j$. The chosen edges $e$ form a perfect matching of $H$ by the left-side color and endpoint conditions. Inducedness guarantees that the only queried pairs inside these sets of labels are the $L$ edges of the chosen matching in Lemma 3. Therefore all selected edges $e$ must be present in a single copy of the input. Conversely a perfect matching in any one copy specifies the choices at all left labels, and all tests hold for those choices and the rest of that address. This proves the equivalence.

There are $A^2 B^{r-2}|\mathcal M|=\Omega_r(n^r/L)$ addresses. Pad by $k-K$ universally joined vertices and enough isolated vertices to reach $n$. Concretely an $r$-edge meeting an isolate is absent, an edge among the original vertices keeps its label, and every remaining edge is present. Since $K\ge r$, reaching size $k$ is equivalent to reaching size $K$ originally. This proves the first assertion. For a small budget $n-k$, the same construction with that budget in place of $n$ works when $L\le(n-k)^\delta$ and $K\le k$.

## 4. Upper thresholds and proof of Theorem 1

Put $T=\min\{k,u^\delta,u^r/2^b\}$. When $T$ is bounded the inequality follows by decreasing the constant. Otherwise take $L$ the largest power of two below a sufficiently small constant multiple of $T$. For $k\le n/2$ apply Proposition 4 directly. For $k>n/2$, the half-clique problem on $u=2(n-k)$ vertices projects to the given problem by adjoining $n-u$ universally joined vertices. Indeed a set of size $k$ must take at least $k-(n-u)=u/2$ original vertices, and any such clique extends. The hypotheses of Proposition 4 for threshold $u/2$ then hold. In both cases the number of addresses is at least $2^b$ by our choice of constant.

Take $H$ from the external matching theorem. Projection does not increase size or negation count. Lemma 2 gives a monotone circuit of at most $s+b\le2s$ binary gates for $f_H$, so $\log(s+2)=\Omega(L)=\Omega(T)$. This proves the size tradeoff. When $k=\omega(\log n)$ and $u=n$, the first two terms in the minimum both exceed any fixed multiple of $\log n$ eventually. Hence $n^r/2^b=O_{r,a}(\log n)$ under the polynomial size hypothesis, proving the second claim by fixing, for example, $\delta=1/4$. For $k>n/2$ with $n-k=\Omega(n)$ the same asymptotic conclusion holds with an additive constant depending also on that proportion.

**Why the upper threshold matters.** When $p=n-k$ is small, at most $\binom{p+r}{r}$ disjoint nonconstant monotone tests vanishing on zero can be ORed by any such monotone projection. For each index $i$ take the input with just that block all ones and choose a witnessing clique. Write $B_i$ for its complement and take an $r$-edge $A_i$ in the clique labeled by a bit of block $i$. Some such edge is needed since the all-zero input fails. We have $A_i\cap B_i=\varnothing$, while $A_i\cap B_j\ne\varnothing$ when $i\ne j$ because that edge is absent on the $j$th input. In a random ordering the events that every member of $A_i$ precedes every member of $B_i$ are pairwise disjoint by the two cross intersections. Each has probability $1/\binom{p+r}r$. This is the Bollobás set-pairs argument.

There is a further elementary limitation when the projection uses copies of one $m$-variable test depending essentially on every input. At most $N/m$ copies fit since every essential variable must appear on an edge. To force a contradiction to size $n^a$ by monotone hardness of the individual test, it needs $m=\Omega_a(\log n)$ by its monotone DNF of size $O(m2^m)$. Thus this disjunction method with ordinary variable projections and Lemma 2 alone cannot force more than $\log N-\log\log N+O_a(1)$ negations. The conclusion concerns the method. No matching polynomial-size circuit upper bound for CLIQUE follows.

## 5. Independent fallback and general verifiers

**Using an earlier matching bound.** One can replace the external input to Theorem 1 by [Anup Rao, *Monotone circuit lower bounds from spread matchings*, TR26-129](https://eccc.weizmann.ac.il/report/2026/129/). The resulting bound is
$$
 \log(s+2)=\Omega_{r,\delta}\big(\min\{k,u^\delta,u^r/2^b\}^{1/4}\big).
$$
In particular half-clique then requires $\log N-4\log\log N-O_{r,a}(1)$ negations at polynomial size.

Indeed Rao gives a monotone lower bound $2^{\Omega(\sqrt h)}$ for perfect matching on the complete bipartite graph with $h$ vertices per side. Replace every vertex by a path on $2h-1$ points, assigning its incident edges bijectively to the odd positions, with the original edge joining the assigned ports at its ends. Give the odd positions the bipartite color of the original vertex. In every perfect matching exactly one port of each path is matched externally, by the one-vertex imbalance and the absence of external edges at even positions. Conversely deleting any one odd port leaves two even paths. Thus the original predicate projects to perfect matching on a graph of maximum degree three with $h(2h-1)$ vertices per side by setting all path edges to one. Choose $h$ maximal with $h(2h-1)\le L$, and pad to $L$ per side by disjoint edges also set to one. This gives the required $2^{\Omega(L^{1/4})}$ monotone lower bound and proves the fallback by the same projection.

**Verifier extension.** More generally, take any monotone function $f$ of $L$ bits and a Boolean circuit verifier of size $S$ for the assertion $f(a)=1$ on a guessed string $a$, with any additional existential witnesses. On input $x$ this amounts to guessing $a\le x$ and verifying acceptance. The same projection realizes the OR of $\Omega_r(N/L)$ disjoint copies of $f$ whenever $L\le n^\delta$, $S+L=o(n)$ and $C(S+L+r)\le k\le n/2$ for a sufficiently large absolute $C$. Count all input and witness wires in $S$ and use fan-in two.

Round the number of colors up to the next power of two, padding with ignored bits. A constant factor in the bound on $L$ preserves $P^2/L=o(n)$ by the strict choice of $\epsilon$. For bounded $L$ one can pad to a fixed sufficiently large power of two. Replace each left vertex's choice of edge $e$ by a guessed bit $a_{\lambda(x')}$ for its label $x'\in V$. Keep the left color and index constraints, dropping the condition about distinct right endpoints of $H$. Query the bit of the matched copy indexed by the left color if the guess is one, using constant one if the guess is zero. Add a part of two truth values for each verifier variable including gate outputs. Add a part of satisfying local patterns per gate and require the final output true. By pair incompatibilities enforce agreement of the local patterns with their variable parts, and of each chosen left bit with its variable. There are $O(S+L)$ new vertices. Increase the target by the number of new parts so that one vertex is required in each. Every full clique now gives an accepting verification and every valid witness supplies such a clique. As before all pair exclusions are implemented through the $r$-edges. This proves the extension. In particular the storage of the verifier is shared across all addresses.

## 6. Comparison and limits

[Gülce Kardeş, Theorem 4.2](https://arxiv.org/abs/2612.00464) proves a negation lower bound with leading term $\log n$ for ordinary half-clique using recursive majority. The disjunction reduction here is due to Cruz. The idea of using induced matchings to store many tests in CLIQUE is also present in [*Near-Optimal Negation Bounds for CLIQUE*](https://mkanat.github.io/axioms/complexity/#near-optimal-negation-bounds-for-clique), a manuscript directed by Max Kanat-Alexander. Lemma 3 uses a Hamming window and linear subspaces, and Proposition 4 combines a color constraint, a sparse matching test and extra address vertices. The hypergraph version requires no higher-order induced matching lemma. We make no general priority claim.

Fischer's bound allows $\lceil\log(N+1)\rceil$ NOT gates with polynomial overhead, and [Kardeş, Theorem 5.2](https://arxiv.org/abs/2612.00464) gives an arbitrary fixed additive saving for monotone functions in P/poly. Our bound leaves a growing gap to that regime. It is a lower bound for circuits with limited negations, independent of the rank assumptions used on graph orbits. It does not prove that unrestricted CLIQUE circuits have superpolynomial size or settle P versus NP.
