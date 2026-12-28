# A unique highest score, powers of two and isomorphism

## 1. A question about Graph Automorphism

Borchert, Hemaspaandra and Rothe asked whether Graph Automorphism belongs to ListP. See [Restrictive Acceptance Suffices for Equivalence Problems, Section 4, Definition 4.1 and the last paragraph](https://arxiv.org/pdf/cs/9907041#page=11). We give an affirmative argument through the stronger power-of-two condition. We do not claim chronological priority. The argument uses a different witness scheme from counting the graph's nonidentity automorphisms.

Here GA means the **language** of graphs with a nonidentity automorphism, and GI the **language** of isomorphic pairs. We use neither symbol for a Turing closure.

**Theorem 1.** Both GA and GI belong to $\mathsf{EP}$ and hence to $\mathsf{ListP}$. More generally the argument works for nonemptiness of uniformly polynomial-time testable permutation cosets as specified in Section 3.

We use the following conventions.

* A polynomial-time verifier has polynomially many witness bits, including any required padding. A given witness is counted once. Unused bits must be fixed, for example to zero.
* In $\mathsf{EP}$ there are no witnesses for a no instance. Every yes instance has a power of two as its count, including possibly one. In $\mathsf{ListP}$ one supplies a polynomial-time computable list of polynomially many possible positive counts per input. A polynomial witness bound gives the list for EP.
* Write $\mathcal M$ for languages with a polynomial-time verifier assigning accepted witnesses polynomially bounded nonnegative integer scores in polynomial time. Every yes instance has a unique witness of highest score. Absence of witnesses means no. There may be exponentially many accepting witnesses below the maximum. The **value** of a score must be polynomially bounded. A polynomial bound only on bit length would allow lexicographic ranking of arbitrary NP witnesses and give all of NP.

The symbol $\mathcal M$ is local notation. The verifier need not certify optimality. For comparison, [Borchert, Hemaspaandra and Rothe](https://arxiv.org/abs/cs/9907041) already prove $\mathsf{FewP}\subseteq\mathsf{EP}$ by restricted acceptance. A direct inclusion $\mathsf{FewP}\subseteq\mathcal M$ uses nonempty strictly sorted lists of distinct accepting witnesses, scored by list length. The only largest list is the full one.

## 2. Turning the last nonempty row into a power of two

**Lemma 2.** $\mathcal M\subseteq\mathsf{EP}$. In fact there is a uniform witness scheme whose positive count identifies the optimum score.

Let scores range from $0$ to $s$ and each score row have $m$ witness bits. The dimensions $s,m$ are known polynomial bounds depending on the input length. Write $c_i$ for the number of accepted witnesses with score $i$. Put $F_{-1}=0$ on a zero-bit domain of size one and let $t_{-1}=0$. Recursively set
$$
 t_i=t_{i-1}+m+1,\qquad
 F_i=F_{i-1}+c_i(2^{t_{i-1}}-F_{i-1}).
$$
Here $F_i$ is a genuine unsigned count on $t_i$ bits, even when the uniqueness hypothesis is false.

Use one bit, a new $m$-bit word $w$, and an old $t_{i-1}$-bit word $z$. At stage $-1$ always reject. At stage $i$ use the following rule.

* On bit zero require $w=0^m$ and accept exactly when the old predicate accepts $z$.
* On bit one require $w$ to be a valid score-$i$ witness and accept exactly when the old predicate rejects $z$.

The test evaluates a deterministic predicate on a **given** old word. Each step uses only one recursive evaluation. Thus time and witness length are polynomial. The two disjoint cases give the recurrence exactly.

If every row is empty the final count is zero. If $h$ is the highest occupied row then $c_h=1$ and the final value is independent of all lower rows,
$$
 F_s=F_h=2^{t_{h-1}}=2^{h(m+1)} .
$$
All higher rows preserve this value, including in the case $h=0$. This proves the lemma. $\square$

A variant gives powers of every integer $b\ge2$. Use a domain of $b^{t_i}$ words, with each digit encoded uniquely in binary, and implement the two cases by two distinguished first digits. Use only the binary digits of the new $m$ positions to encode the score witness in the second case. In both cases require validity of the whole old digit string **before** testing or complementing its predicate. Then the new value at the highest row is $b^{t_{h-1}}$. The base may be supplied in binary, with polynomial cost in its bit length and the original instance length. In particular the choice $b=q+1$ for any binary modulus $q\ge2$ gives a positive count congruent to one modulo $q$, with no accepting paths on negative instances.

**Closure under combining instances.** The class $\mathcal M$ admits polynomially many uniform OR and AND operations on polynomial-length instances of a fixed member. For OR give priority to the first successful input, then maximize its score, encoding the two keys with a polynomial multiplier. For AND require a tuple of accepted witnesses and sum their scores. The optimal tuple is unique. Empty families can be handled separately. These closure properties concern this sufficient condition for EP. They do not settle union closure for EP itself.

## 3. Applications to permutations

### Graph Automorphism

The stabilizer observation comes from the disjunctive unique-satisfiability reduction of [Köbler, Schöning and Torán, Theorem 3.4](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/gi-low.pdf#page=11). Here it gives the score needed for Lemma 2.

Use a nonidentity automorphism $\pi$ of a graph on $[n]$ as a witness. Write $i$ for its first moved point and $j=\pi(i)$. Maximize $i$ and then minimize $j$, using score $(n+1)i+n-j$. At the largest possible $i$ the subgroup fixing $1,\ldots,i$ pointwise is trivial, since any nonidentity element there would move its first point later. Two automorphisms realizing the same optimal pair agree on the first $i$ points, so their quotient in the appropriate order lies in that trivial subgroup. They are equal. This proves $\mathrm{GA}\in\mathcal M$.

Lemma 2 now proves the GA assertion of Theorem 1. The final accepting paths are strings for the recursive predicate. Their number records only the best pair. Thus the argument does not require enumerating possible graph automorphism group orders.

### Nonempty permutation cosets

Let $d$ be polynomially bounded in the instance length. Suppose each input $x$ specifies by uniform polynomial-time membership a subgroup $H_x\le S_d$ and a set $X_x$ either empty or a left coset $gH_x$. These properties hold for all inputs, with a fixed convention on malformed ones. For promises the same argument gives only the corresponding promise conclusion. We need no generators of $H_x$ in the input.

For the permutation group algorithms we use [Arvind and Kurur, Theorems 9 and 10 and Corollary 12](https://doi.org/10.1016/j.ic.2006.02.002). From a generating set one can compute point stabilizers, orbits, representatives and the least element of a prescribed coset in polynomial time. The order is obtained as a product of orbit sizes along the point stabilizer chain.

Use the following canonical encoding of any $K\le S_d$. At level $i$ take the subgroup fixing all smaller points, and for each possible image of $i$ list the least permutation realizing it in that subgroup, in increasing order of images. These are coset minima for the next stabilizer. The list, with standard delimiters and no extra data, is a generating set by successive coset decomposition. It has at most $d^2$ entries. To check a proposed encoding, generate the subgroup of its entries, recompute the entire encoding and require equality.

A witness consists of this canonical code for $K\le H_x$, checked by membership of all generators, and a permutation $u\in X_x$ required to be the least element of $uK$. Score the witness by
$$
 \left\lfloor\log_2 |K|\right\rfloor .
$$
The bit length of the order suffices. Every proper subgroup of $H_x$ has order at most $|H_x|/2$, hence strictly smaller score. When $X_x$ is nonempty the top witness must use $K=H_x$. There is exactly one code, and $u$ has to be the least element of $X_x$. When $X_x$ is empty no witness passes. Thus the language belongs to $\mathcal M$.

For GI take $H_x$ to be the source automorphism group and $X_x$ the set of isomorphisms to the target. This proves Theorem 1. $\square$

**Membership in $X_x$ alone suffices.** First require $u\in X_x$. Then $H_x=u^{-1}X_x$, so for each generator $g$ one tests $ug\in X_x$. This works even when the subgroup is completely implicit. The empty case has no passing $u$. It is essential that every nonempty set under consideration be a coset.

This includes intersection nonemptiness for polynomially many given permutation cosets. Each intersection containing $u$ is $u$ times the intersection of the underlying subgroups. It includes graph comparison by even permutations as well. More generally the same reasoning works whenever each subgroup has a unique polynomially checkable code with verifiable generators, polynomial-time order computation and a polynomially checkable unique representative for a specified coset. The size parameter must bound the code length and logarithm of ambient order polynomially. The permutation proof alone gives no such general algorithms for succinct matrix groups.

## 4. Where cancellation enters

Here and in the companion notes $\mathcal D$ consists of languages with two #P counts that **both vanish** on a no instance and differ by one, positive count minus negative count, on a yes instance. This gives $\mathcal D\subseteq\mathsf{NP}\cap\mathsf{SPP}$. Let $\mathcal E$ consist of languages with an NP verifier whose language of extendible witness prefixes is in SPP. The [prefix argument](circuits.md) shows
$$
 \mathcal M\subseteq\mathcal B\subseteq\mathcal E\subseteq\mathcal D ,
$$
where $\mathcal B$ uses a nonnegative path count that selects the correct bit whenever only one child has an accepting extension. In particular the EP argument is accompanied by an SPP argument, independently of any general relation between those classes.

**A transfer from tensor comparison.** The finite-field tensor proof in [Exact signed counting for tensor isomorphism over finite fields, Sections 4 and 9 and Corollary 10.1](https://hexagonmath.org/pdf/2612.09926v1#page=29) has a stronger support property than its signed total alone states. Specifically, using that proof's Theorem 1.1 hypotheses and construction, the same tensor languages, including the simultaneous determinant constraints there, belong to $\mathcal D$.

Keep the signed calculation **before** the modular replacement of negative terms. Use the expansion without constant term in the proof of Corollary 10.1. Every term requires an outer decoration checked either by membership in the comparison set $X$ or by nonemptiness of a translate intersection with $X$. Enforce these tests separately with the unique transcripts of that proof. For empty $X$ neither kind of decoration can pass, even on a false guess in some inner signed calculation. Thus both sign counts are zero. For nonempty $X$ the signed sum is one by the cited calculation. Polynomial-bit coefficients are implemented by uniquely encoded indices in their absolute ranges. This deduction relies on the tensor proof, including its section tests. It is not an independent validation of those tests or a deduction from the modular output alone. A signed test with value zero may itself admit witnesses of both signs.

The current comparison is therefore between reaching $\mathcal D$ with signed witnesses and reaching $\mathcal M$ with one best witness. The implication $\mathcal D\subseteq\mathcal M$ would promote every such signed proof to an EP inclusion. The oracle results below obstruct a fully relativizing proof of this implication.

## 5. Two obstructions to improving the witness descriptions

Let $\mathcal A$ denote the [affine class](algebra.md), in which the entire set of accepting binary strings is empty or an affine flat over $\mathbb F_2$. Let $\mathcal I_2$ denote the [two-row class](counting.md), in which two #P counts are zero together on no inputs, and on yes inputs at least one is exactly one. The other may be arbitrary. In particular $\mathcal I_2\subseteq\mathcal D$ by the signed expression $a+b-ab$.

**Theorem 3.** There is an oracle $O$ relative to which
$$
 \mathcal M^O\not\subseteq \mathsf P^{O,\mathcal A^O},
 \qquad
 \mathcal I_2^O\not\subseteq \mathsf P^{O,\mathcal E^O}.
$$
Here a polynomial-time algorithm has direct access to $O$ and adaptive access to a fixed language of the indicated class. In fact the two exclusions hold with bounded-error randomized outer algorithms. The second exclusion also holds with $\mathcal D^O$ in place of $\mathcal I_2^O$ on the left.

The results concern languages. All promises on the contents of oracle blocks below are enforced in constructing the single oracle. They do not grant the inner machine permission to give an invalid representation on some inputs of the final oracle.

### Common argument

At a fresh length use two tagged rows of $N=2^n$ bits. The unary input $1^n$ asks whether there is any mark. Other oracle bits are held fixed at the stage. Enumerate clocked candidates for the outer algorithm and the inner representation, including the SPP machine when appropriate. In each diagonalization we may assume the inner representation is correct on every legal placement in the block for the relevant queries. If not, fix one witnessing a failure, including any needed prefix query. This defeats the representation. Otherwise prove that an outer query on the empty block changes on very few singleton placements in the first row.

Choose a polynomial $t=t(n)\ge1$ large enough to bound the time and query lengths of all relevant computations, including the signed prefix tests and the affine counts described below. Include every prefix of every relevant query across all choices of outer random coins. Use a fixed polynomial witness length for each query, padding shorter words by terminal zeros, which preserves affineness even when the original length depends on oracle answers. A polynomial-time signed count on fixed input restricts to an integer polynomial of degree at most its time in any fresh set of oracle bits. For each possible computation transcript multiply the literals specifying its oracle answers and attach its sign. Summing gives the polynomial. The OR of $r$ free bits has degree exactly $r$ on the Boolean cube by the unique multilinear form $1-\prod_i(1-X_i)$.

We also use the following thinning argument. Suppose there are $r$ distinct singleton placements making some existential test accept, with one chosen witness per placement, and other bits fixed. Join two positions if either chosen computation probes the other. The graph has at most $rt$ edges, with the same bound per vertex on average up to the factor two on every induced subgraph. Repeatedly choose a vertex of degree at most $2t$ and discard it and its neighbors. This gives an independent set of size at least $r/(2t+1)$. On any nonempty subset of that set, a selected singleton's chosen computation still accepts. If the empty placement rejects and the existential test has a signed characteristic count of degree at most $t$ on this whole smaller cube, we conclude
$$
 r\le t(2t+1).
$$

### A higher score defeats affine queries

Allow the second row to be empty or a singleton. When empty, the first row has at most one mark. When a singleton, the first row is arbitrary. Guess a mark and give a higher score to the second row. This puts the unary language in $\mathcal M^O$.

Fix an inner affine query. If accepted on empty, one witness persists under all but at most $t$ first-row singleton placements. Now suppose it rejects on empty. We claim its verifier still has empty or affine accepting set for **every** first row with the second row empty, including illegal first rows. Indeed, failure of this property over the binary field is witnessed by three accepted words whose sum is rejected. Such four computations miss a common position of the second row since $N>4t$. Marking it makes the placement legal and preserves the failure. Conversely a nonempty set closed under ternary sums is affine, by translating by any element.

Thus the signed affine-chain formula of the [affine note](algebra.md) gives the exact characteristic on the entire first-row cube. Recall that it guesses strictly increasing chains of nonempty subflats, testing an affine basis of each, with signs alternating by chain length. Toggling the full solution flat cancels all except the singleton chain consisting of that flat. The resulting degree is at most $t$ by the choice of clocks. Thinning now gives at most $t(2t+1)$ singleton changes.

### Two rows defeat signed prefix queries

For the second diagonalization allow the empty block and every placement with at least one row a singleton. This gives a language of $\mathcal I_2^O$. For a fixed inner query, acceptance on the empty block again persists on all but at most $t$ first-row singleton placements. Suppose it rejects on empty.

For a fixed prefix $z$ of this query's verifier, write $U_z$ for the set of first-row positions for which that sole mark makes $z$ live. Define $V_z$ similarly on the second row. We have
$$
 |U_z|>2t(2t+1)\quad\Longrightarrow\quad |V_z|\ge N-2t.
$$
Indeed choose one extending witness for each singleton in $U_z$. If more than $2t$ second-row positions are outside $V_z$, some such position $y$ is probed by fewer than half the chosen witnesses, by averaging. Mark $y$. With the second row fixed this way all first-row placements are legal. The prefix is dead on the empty first row and live at more than $t(2t+1)$ first-row singletons. Its signed characteristic polynomial exists on that entire cube, contradicting thinning.

The same implication holds with the rows exchanged. Consequently if $|U_z|>2t(2t+1)$ then both sets have size at least $N-2t$ for sufficiently large $n$. Use fixed polynomial witness length, padding with zeros if needed. The prefix predicate for a padded representation is obtained by checking syntax and querying the corresponding original prefix. If the length computation itself uses the oracle, first bound it by its clock, and implement this conversion within the enlarged clocks.

If the root exceeded the threshold, some child would be live on at least $(N-2t)/2$ first-row singleton placements. This still exceeds the threshold. Continue down to a full witness. That one fixed word cannot accept on more than $t$ first-row singleton placements, because it rejects on empty and its deterministic verification there probes at most $t$ first-row positions. This contradiction bounds the root changes by $2t(2t+1)$.

### Completing the diagonalization

Fix outer random coins and follow the transcript with no marks. Each inner query differs on at most $2t(2t+1)$ first-row singleton placements. A direct query differs on at most one. Thus with polynomially many queries the probability of any change under a uniform first-row singleton is $o(1)$, by considering only the first change. Average also over the coins. Correctness with error at most $1/3$ on all legal inputs would require an acceptance probability difference of at least $1/3$ between empty and a uniform singleton. Fix a failing legal placement. Freeze every oracle length through the relevant clocks and block length, taking subsequent blocks beyond all previously frozen lengths. Unused blocks stay empty. Interleaving the two enumerations with distinct tags proves the theorem. $\square$

In particular the gap between a score and arbitrary row order is substantive in this model. A pair of rows with a unique witness in the **highest** occupied row already belongs to $\mathcal M$. Allowing either row to be the singleton suffices for the second separation. The oracle arguments make no unconditional strictness assertion about unrelativized classes.
