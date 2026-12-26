# Prescribed endpoints for partial orders in random circuit degrees

A representation by noisy observations can preserve every existing finite meet while keeping all missing meets absent. Making the top observation recover the **entire** random language poses a further problem. Rounding masses by duplicating letters is incompatible with a discrete top partition. We use different product sizes on the heavy and light letters, with a single point removed to balance the counts.

## 1. Statements

Take degrees of binary languages under nonuniform oracle circuits, with separate circuits for each length $m$. For some fixed positive integer $k$ count all nodes, inputs and wires against $(m+2)^k$. Use constants, negation, binary AND and OR, and oracle gates with ordered query wires. Take arbitrary depth, or depth at most $k\lceil\log_2(m+2)\rceil$ with at most $k$ oracle gates on each path. The third model allows unbounded AND, OR and majority at depth at most $k$. Each gate costs one in depth. These are the polynomial-size, bounded-round NC¹ and TC⁰ orders. Use mutual reduction for equality, tagged union for joins. Languages may be undecidable.

Fix a language $B$ and take $R$ with independent fair bits. Write $R_S$ for restriction to lengths in $S$, zero elsewhere.

**Theorem 1.** Almost surely, simultaneously for every $S\subseteq T$ with $T\setminus S$ infinite, every nontrivial bounded poset of cardinality at most $\aleph_1$ embeds with both prescribed endpoints in
$$
[B\oplus R_S,\ B\oplus R_T].
$$
The same representatives work in all three models. Every existing nonempty finite join and meet is preserved in the full order. Every nonempty finite family lacking a meet still lacks one and has no countable cofinal family of common lower bounds, even relative to the interval.

**Theorem 2.** All these intervals almost surely have the same decidable existential and universal theories with both constants, order, equality, binary join and, in every positive arity, the graph of the partial meet and the predicate for existence of a meet.

We use the finite construction in *Preserving both the values and the absence of meets in circuit degrees*, the binary cardinality observation of *One random language and all its intervals of length restrictions*, and entropy and transcript techniques of *When do noisy observations have a greatest common circuit degree?* The last paper's criterion for polynomial-size alphabets does not apply directly. Here there will be exponentially many letters.

## 2. Preparing a finite experiment

Take a finite bounded poset $P$ with distinct endpoints, with a list of true nonempty meet equations. For each nonempty subset take the smallest upset containing it and closed under the listed meets. These upsets are points in the lattice $K$ of nonempty closed upsets ordered by reverse inclusion. They all contain the top of $P$, so they are closed under intersection. The name for $x$ is $\uparrow x$. Joins of names that exist in $P$ are preserved, and the meet of a set of names is the closed upset just described.

Recall the finite experiments of the first cited paper. They provide a set $V$, a nonempty heavy subset $H$, and equivalences $E_p$ for $p\in K$, with the following properties. Write $L=V\setminus H$.

1. The map from $K$ to partitions, finer higher, preserves joins by intersection and meets by connectivity. It can be nonfaithful on an individual experiment.
2. For every set of names with principal meet $p$ in $K$, connectivity using their equivalences on $H$ alone is $E_p$ restricted to $H$.
3. For each nonprincipal meet of names, in some experiment that connectivity is strictly smaller. For every failed order comparison between names, some experiment has a heavy pair witnessing it.

Indeed the construction splits each nonprincipal upset into two consecutive copies in a second lattice, and puts that lattice above $K$ so that joining with the upper layer's bottom takes the lower copy of each split element. In a [finite partition representation](https://dml.cz/handle/10338.dmlcz/105785) one takes a bottom class as $V$ and a class of the upper layer's bottom inside it as $H$. Restriction before taking connectivity sees the higher copy of a nonprincipal result, while restriction afterwards sees the lower copy. All-heavy experiments give order witnesses. Restricting the original lattice of upsets to the interval ending at the named top omits only the empty upset and leaves these conclusions unchanged.

The least partition is constant. Quotient $V$ by the top equivalence and take the image of $H$. All equivalences contain the one collapsed, so both full and heavy paths lift by choosing representatives, including heavy representatives throughout a heavy path. Thus the top is discrete without losing any witnesses.

Take also a faithful representation of $K$ with constant bottom and discrete top on a set $A$ of size $a=2^b\ge2$. In fact such representations exist in all sufficiently large sizes by the binary cardinality argument of the second cited paper. Briefly, from an endpoint-preserving representation on $m$ points take a power of size $M=m^d$. Removing one word containing every symbol at least three times preserves both operations. For a pair of nondiscrete equivalences, at the removed word make a change in a different coordinate for each equivalence, and use the two changes together to bypass the word. Comparisons can be witnessed away from the hole by fixing another coordinate. Gluing copies of the sizes $M,M-1$ at one point now supplies all sufficiently large sizes since $M-1,M-2$ are coprime. In this gluing, equivalence across copies requires equivalence to the junction on both sides, preserving intersections and connectivity. The initial endpoint-preserving representation follows by taking the product of the bottom classes after quotienting by the top equivalence.

Thus we may arrange
$$
|H|=|L|=2^h
$$
for any sufficiently large $h$. Glue a representation of the requisite size at a heavy point with all new points heavy, and another there with all new points light. The junction is the only passage between copies, so properties 1–3 persist. For example a heavy-only path through an all-light attachment cannot add connections, since an equivalence between two old points is unchanged. We use finitely many consecutive choices of $h$ per experiment, covering all residues modulo $b$.

## 3. Exact coding with a sparse set of light points

At raw length $n\in T\setminus S$ choose $m$ the largest power of two at most $n/4$. Set $N=2^n/m$. Split the whole raw table lexicographically into $N$ independent words of $m$ bits. Choose the variant with $h\equiv m\bmod b$ and put
$$
r=(m-h)/b,\qquad U=A^r\setminus\{w\}.
$$
Take two distinct words $w,t_0$ each containing every symbol at least $\lfloor r/a\rfloor$ times, by cycling through the alphabet in two different cyclic orders of starting positions. Use lengths so late that $a,|V|\le\log_2 n$ and $\lfloor r/a\rfloor\ge3$. In particular $\lfloor r/a\rfloor$ grows faster than $\log n$ uniformly, since $m>n/8$.

Use the uniform alphabet
$$
Z=(H\times U)\ \cup\ (L\times\{t_0\}).
$$
Its cardinality is $2^h(a^r-1)+2^h=2^m$. The first $h$ bits give an index. If the remaining word is $w$, use that index in $L$ with word $t_0$. Otherwise use it in $H$ with the supplied word.

Write $F_p$ for the equivalence on $A$. A label on $Z$ gives the $E_p$-class and the $r$ individual $F_p$-classes. Joins are preserved exactly by intersection on this common subset. Bottom is constant and the entire raw word can be recovered from top. For definiteness the observation oracle at length $3n$ takes an address in an $n$-bit field and a label bit index in a $2n$-bit field, returning zero on invalid arguments. Use class representatives in fixed-width fields using at most $2n$ bits in total at late lengths. Other lengths and inactive levels are constant. Adjoin the common base $B\oplus R_S$. Decoding the addresses, taking labels and recovering raw bits from the top use parallel comparisons, shifts and table lookups. At every raw length in $T\setminus S$ except finitely many we will run an experiment. This gives both endpoints exactly in degree.

At this level take a nonempty list of names $x_i$ with meet $p$ in $K$, suppressing bars on names. Full connectivity refines the product label for $p$ restricted to $Z$. Within one such label the set of points is
$$
(H'\times W')\ \cup\ (L'\times\{t_0\})
$$
where $H'$ is the heavy part of one $E_p$-class, $W'$ is a product of $F_p$-classes with $w$ removed if present, and $L'$ is the light part of the same $E_p$-class if the word product contains $t_0$, empty otherwise.

On $W'$ one may change a single coordinate at a time along the equivalences $F_{x_i}$. Paths of length at most $ra$ suffice before puncturing. If the path hits $w$, the neighbors of $w$ in this one-coordinate graph can all be connected after deletion by paths of length at most four. For changes at distinct coordinates use their simultaneous change. For changes at the same coordinate use an auxiliary change at another position, possible by repetition in $w$ of the changed symbol. Thus the punctured diameter is at most $ra+4$, including the singleton case.

If $p$ is principal, $H'$ is connected using the observer edges inside the heavy part. Thus the heavy product is connected when nonempty. Any light points attach at $t_0$ by full connectivity on the first coordinate, or form one connected class there if there is no heavy part. This proves equality of connectivity and the product label in the principal case. For any $p$, including nonprincipal, equality holds on classes whose word product contains $t_0$. Move each heavy word to $t_0$ first, then use full connectivity on $V$. All diameters asserted here are polynomial in $n$.

## 4. Why principal meets survive in the ambient order

On each nonempty principal-result class $C$ above, with uniform measure, we claim
$$
\operatorname{Var}_C g\ \le\ \mathrm{poly}(n)\sum_i
\mathbb E_C\operatorname{Var}(g\mid\text{label of }x_i).
\tag{1}
$$
Use graph edges changing only one coordinate, including the first, within some observer equivalence. The sum of squared differences over these edges divided by $|C|$ is at most a polynomial times the right-hand sum. Indeed the degree is at most $|V|+ra$, and we may subtract the same observer fibre mean at both endpoints and bound by twice the two squared deviations.

Before puncturing, variance on the heavy rectangle is at most a polynomial times the normalized sum of squared edge differences by tensorization of variance. Each factor has size at most $\log_2 n$ and is connected. On a factor use a simple path for each pair and Cauchy–Schwarz. Tensorization follows by revealing independent coordinates successively and bounding the variance of each martingale increment by the average conditional variance in that coordinate.

For each first coordinate fill in the missing value by copying a fixed neighboring word of $w$ in the same product. If $w$ is in the product and has no such neighbor, the entire word product is a singleton and the punctured heavy part is empty. Otherwise use the same neighbor for every first coordinate when filling a hole. Each restored edge in a word direction costs at most four times the sum on a detour of length at most four. Each restored first-coordinate edge is a copy of an existing one. Only polynomially many edges are restored. This bounds the unnormalized sum of squared deviations on the punctured rectangle, by minimizing over constants, by a polynomial times its edge sum.

If there is a heavy rectangle, compare every light value to one heavy value at $t_0$ along paths there and then to the heavy mean. The number of light points and path lengths are polynomial. The chosen heavy deviation is bounded in square by the entire heavy squared deviation sum. With only light points use the finite factor bound directly. This proves (1).

For clarity we recall the entropy step. For a law $\nu$ on $C$ set $g=\sqrt{|C|\nu}$, let $D$ be its relative entropy from uniform and $D_i$ the same after projecting both laws to the observer. Then
$$
 D-D_i\ge\mathbb E_C\operatorname{Var}(g\mid x_i),\qquad
 D\le 2(2+\log |C|)\operatorname{Var}_C g.
$$
The first follows on each fibre by $z\log(z/a)-z+a\ge(\sqrt z-\sqrt a)^2$ for $z=g^2$ and $a$ its fibre mean, with the zero case by continuity. The second follows by Taylor expansion of $s^2\log s^2-s^2+1$ at one using $s\le\sqrt{|C|}$ and $\mathbb E_C g^2=1$. Thus for $j$ observers we have $\sum_i D_i\le(j-\delta)D$ with inverse polynomial $\delta>0$. For independent coordinates the same inequality holds with the smallest $\delta$, by the entropy chain rule conditioning on full past, and convexity on forgetting all but the observed past.

In particular for arbitrary functions on the respective sides the chance that they all agree and their common output has first-side marginal mass below $2^{-t}$ is at most $2^{-t\delta/j^2}$. Condition on agreement at one value. Its probability is at most the product of the marginal probabilities raised to $1/(j-\delta)$ by the entropy inequality. Factor out the excess above exponent $1/j$ on the first marginal and sum by Hölder. This works for entire output tables.

Consider now any sequence of these experiments with a fixed list of observers and a prescribed observer whose equivalence realizes their principal meet at all sufficiently late levels. Fix the cutoff and circuit budget. For input length $u$, put $s=(u+2)^k$. Fix the circuits, the accessible experiments and mask prefixes through $s$, and condition on base data, initial levels, and the prescribed meet labels at all remaining accessible addresses. There are at most $2^{q(u)}$ descriptions for a fixed polynomial $q$, because at each level only the small equivalence tables on $V,A$, coding data and masks are needed. With masks fixed the active raw lengths are independent of the base data. The remaining letters are independent uniform in their classes. The preceding estimate applies with $\delta^{-1}\le Q(u)$ for a polynomial $Q$. Taking $t=j^2 Q(u)(q(u)+2u+4)$ and summing over descriptions gives summable error. Consequently almost surely every sufficiently late agreement has first-side conditional mass at least $2^{-t}$, simultaneously over all choices by intersecting over integer bounds.

Here is why this implies reduction to the prescribed meet. If one input has success probability below $2/3$ for that agreed table, reveal the actual letters at every fresh address queried by the first circuit on that input, in evaluation order. Some successful transcript increases the conditional probability of the entire table by a factor at least $3/2$, by averaging. Pin its at most $s$ letters. Unseen letters keep their product law, so after at most $t/\log_2(3/2)$ steps every input succeeds with probability at least $2/3$. These pins and the data for finitely many exceptional levels fit polynomial advice.

For each unpinned address one can sample in its conditional class from a uniform rank. Use the rectangle and light list in Section 3. Compute the size of the unpunctured word box by multiplying the coordinate class sizes, subtract one if necessary, and count the allowable light entries separately. A rank in the heavy portion gives a first coordinate and a word rank by division. Skip the hole by adding one at or above its unpunctured lexicographic rank, then extract all digits in parallel using suffix products and integer division. Empty portions are bypassed. The classes themselves are obtained by small tables from the meet labels.

As in the transcript proof cited above, take a prime between $2^{10s}$ and $2^{10s+1}$ and evaluate a uniform polynomial of degree below $s$ at distinct level-address codes below $2^{3s}$. At each address convert the residue to a rank by multiplying by the class size and dividing by the prime with rounding down. At most $s$ adaptively queried addresses have independent uniform residues upon first exposure by interpolation. The total variation error is bounded by $s2^s/2^{10s}$. A majority of $O(u+1)$ independent trials can thus be fixed to succeed on every input by exponential tails and a union bound. All operations, including polynomial evaluation by parallel powers and summation, are available in polynomial-size [TC⁰](https://doi.org/10.1016/S0022-0000(02)00025-9) and hence in NC¹. Each oracle substitution needs one layer of parallel bit queries to the meet or forwards a base query. The bounded-round hypothesis keeps total logarithmic depth in that model. Finite exceptions can be hardwired. Conversely each observer directly supplies the meet labels. This proves the positive assertion.

## 5. Why the missing meets cannot reappear

Consider levels witnessing a nonprincipal meet $p$ as in property 3. Fix two heavy points $v_1,v_2$ connected on $V$ but disconnected within $H$. Put $f=1$ on the heavy component of $v_1$ and zero elsewhere, ignoring word coordinates. Every observer can read $f$ except possibly on light points. In fact the heavy points in any of its first-coordinate classes are in a single component.

Split the $N$ addresses into consecutive blocks of at most $2^m$ addresses, all but possibly the last of size $2^m$. The expected number of light points per block is at most $|L|$. Almost surely simultaneously for every allowed experiment every sufficiently late block has at most polynomially many. For a count $J$, $\mathbb E 2^J\le\exp(|L|)$, and there are at most exponentially many blocks and at most $2^{\mathrm{poly}(n)}$ descriptions. Markov with a sufficiently large polynomial threshold gives summability. Hence for any choice of one block or none per level, the language of $f$ on those blocks and zero elsewhere reduces to each observer, even in the two restricted models. Use $n$-bit padded addresses, hardwiring block endpoints and the exceptional entries.

Take $C$ to be the product label class of $(v_1,t_0)$ for $p$. It also contains $(v_2,t_0)$. By Section 3 it is connected with polynomial diameter. Since $p$ is strictly below top, $F_p$ is nondiscrete by faithfulness. Thus with $W'$ as in Section 3
$$
|C|\ge |W'|\ge 2^{\lfloor r/a\rfloor}-1 .
$$
Under its uniform law both values of $f$ have mass at least $1/|V|$ since each specified heavy point occurs with every word in $W'$. Here the denominator $|V|$ suffices since $|C|\le |V|\,|W'|$.

For fixed polynomial budgets consider circuits computing a common language $D$ from every observer, and attempted reductions of the individual block languages to $D$ at length $n$. Only the prefix of $D$ through polynomial length can be used. Its observer circuits, all accessible mask and observation data, and the two witnessing points can be described in $q(n)$ bits for a fixed polynomial $q$. Increase $q$ to cover one attempted block circuit too. This bounds descriptions, not the size of the output tables.

Fix that prefix description. Condition on all other raw lengths and at the tested level on positions in $C$ and letters outside $C$. With probability at least $1-\exp(-N|C|/(8\cdot2^m))$ there are at least $N|C|/(2\cdot2^m)$ positions in $C$ by the binomial tail bound. On the remaining independent letters in $C$ we have the Section 4 entropy estimate with $\delta^{-1}\le 2^m\,\mathrm{poly}(n)$. Indeed the path bound for the variance on a connected graph of polynomial diameter costs at most its size times a polynomial under uniform measure. Each edge difference squared is bounded by twice the sum of the two squared deviations from a common observer fibre mean, and a simple path uses each vertex at most twice as endpoint of its edges. Apply this to each pair and average. The entropy conversion loses only a further polynomial.

Apply agreement to the entire prefix. Except with conditional probability $2^{-q(n)-2n-4}$, agreement places the prefix in a list of size at most $2^{2^m Q(n)}$ for some fixed polynomial $Q$, by retaining the outputs of sufficiently large first marginal. For any prefix in that list, one attempted circuit per block determines a prediction at every address. On the indicated lower bound for the number of positions in $C$, a union bound gives probability of complete success at most
$$
2^{2^m Q(n)+\lceil N/2^m\rceil(q(n)+1)}
\exp\left(-\frac{N|C|}{2\cdot 2^m |V|}\right).
$$
This and the binomial error are eventually at most $2^{-q(n)-2n-4}$ since $|C|/|V|$ grows faster than any polynomial and $N/2^{2m}$ grows exponentially in $n$. After averaging and summing over prefix descriptions, the errors are summable. No conditioning on a mask selected after the experiment is used. We fixed its relevant bits before each probability estimate.

Intersect over budgets and observer counts. Whenever witnesses occur infinitely often, almost surely every countable list of common languages is defeated by one block language. Schedule each listed language with each reduction budget at a fresh sufficiently late witnessing level, using its actual prefix circuits. Some block cannot be predicted through that prefix at that budget. Choose it. The resulting language is common by the exception bound and reduces to no listed language. Joining with the lower endpoint preserves escape within the interval.

## 6. Assembly

For a failed comparison $x\not\le y$ the heavy witnesses in property 3 with each of the $|U|$ possible words give disjoint pairs identified by $y$ and separated by $x$. A fixed first-coordinate bit of the $x$ label distinguishes the two points for all words. Hiding that distinction at every address, as in the earlier poset construction, bounds the chance of recovering the whole bit table from $y$ by $(1-|U|/2^m)^N$. The exponent is sufficient for the same union bound over polynomial descriptions since $|U|/2^m\ge 1/(2|H|)$. This proves simultaneous order reflection whenever such experiments recur.

For a bounded poset as in Theorem 1 use finite induced relational diagrams with both endpoints included, recording order, the graphs of all existing finite nonempty joins and meets, and predicates for missing meets inherited from the original order. As in *Preserving both the values and the absence of meets in circuit degrees*, take stage $i$ to contain witnesses to the first $i$ true existential sentences with quantifier-free matrices in this countable language. Assign each element a sequence of stage representatives so every fixed finite diagram holds eventually. Indeed enumerate elements in type at most $\omega_1$, maintaining eventual satisfaction of all true existential formulas on old parameters. At each step there are only countably many new requirements, every finite initial segment feasible eventually by existentially binding the new parameter. At stage $i$ satisfy the longest feasible initial segment of length at most $i$. Limits work by finiteness of tuples.

Inherited existing operations remain correct where recorded. An inherited missing meet has nonprincipal closure in the finite diagram with its recorded equations. For any original lower bound the trace of its principal upset is closed. Thus a principal closure would be generated by an actual greatest lower bound in the original order.

Run every experiment of each stage once on sufficiently late successive active lengths. Between stages fill any waiting lengths by repeating an experiment of the preceding stage with its representatives. Each stage ends after finitely many active lengths since the difference of masks is infinite. Omit only finitely many initial active lengths. Join coding, Section 4, Section 5 and order reflection give Theorem 1. Every countable intersection used in the probability estimates was over integer bounds. The finite description bounds are independent of the poset because only the relevant equivalences on small sets are recorded per level.

For Theorem 2 repeat the finite test of the earlier poset paper including both distinct endpoints in the table. Name all terms in an existential matrix. Guess the presence and value or absence of every tested meet, adding at most one name per occurrence. Enumerate identifications and bounded orders on these names, checking joins, all claimed meet equations in the order, and nonprincipal closure for every guessed absence using just the claimed equations. Test the matrix. Actual witnesses pass by the trace argument. A passing table is realized by cycling its finite experiments at all sufficiently late active lengths. Relative meets agree with full meets since any common lower bound can be joined with the lower endpoint. Negation handles universal sentences. $\square$
