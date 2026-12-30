# Optimal subgroup scores and one-query unambiguous recovery

Three questions have different answers. How many ordered values must a strictly increasing subgroup score have? How many decisions suffice before guessing an optimal witness? What happens if the oracle question can depend on that guess?

For subgroups of the symmetric group we attain the minimum possible score range in deterministic polynomial time. It gives $\log_2 n+O(1)$ preliminary decisions to recover the full automorphism group of an $n$-vertex graph unambiguously. With a question after guessing, **one graph isomorphism query, required to answer no, suffices even for an adaptive sequence of graph isomorphism calls**. In particular, unambiguous certificates for graph nonisomorphism would suffice for both directions. None of these statements supplies such certificates unconditionally.

Use the conventions of [Unique maxima, tournament winners and total path counts](../IsomorphismOrdersAndOrbitCharacters/Classes.md). Graphs are finite, simple and explicitly encoded with ordered vertex sets. GI and GNI denote the isomorphism and nonisomorphism languages. A partial FUP transducer has one accepting path on its domain and none outside. A total one has exactly one accepting path on every input. All paths have polynomial time bounds, and all nondeterministically supplied data use unique encodings and padding.

## 1. A minimum-range subgroup score

Write $\ell(G)$ for the maximum number of strict inclusions in a subgroup chain from $1$ to a finite group $G$. Put $b(n)$ equal to the number of ones in the binary expansion of $n$. By [Cameron, Solomon and Turull, *Chains of subgroups in symmetric groups*](https://doi.org/10.1016/0021-8693(89)90256-1),

$$
\lambda_n=\ell(S_n)=\left\lfloor\frac{3n-1}{2}\right\rfloor-b(n)\qquad(n\ge1).
$$

**Theorem 1.** There exists an integer-valued isomorphism invariant $\rho$ of finite groups with the following properties.

* It is additive across normal subgroups and strictly increases under every proper subgroup inclusion.
* Given permutation generators for $H\le S_n$, one can compute $\rho(H)$ deterministically in polynomial time.
* One has $\ell(H)\le \rho(H)\le \min\{\lambda_n,\Omega(|H|)\}$, where $\Omega$ counts prime factors with multiplicity. In particular $\rho(S_n)=\lambda_n$.

Thus $\lambda_n+1$ is the exact minimum number of values for a strictly increasing score on the whole subgroup lattice of $S_n$, including among polynomial-time scores. This optimality concerns scores with strict inclusion monotonicity. It gives no lower bound on general oracle algorithms.

**Proof.** For $N\triangleleft G$,

$$
\ell(G)=\ell(N)+\ell(G/N).
$$

Concatenating a chain in $N$ with lifted groups from a chain in the quotient gives the lower bound. At every strict step in a chain in $G$, either the intersection with $N$ or the image in $G/N$ strictly increases, since the product of their orders is the subgroup order. This proves the reverse bound. Also $\ell(G)\le\Omega(|G|)$, by factoring the successive indices.

For a simple group $S$ define

$$
c(S)=
\begin{cases}
\ell(S) & |S|\le24!\ \text{or }S\cong A_d,\ d\ge5,\\
\Omega(|S|) & \text{otherwise}.
\end{cases}
$$

Define $\rho(G)$ by summing $c$ over the composition factors with multiplicity. Jordan–Hölder gives independence of the series and additivity. This proves $\ell(G)\le\rho(G)\le\Omega(|G|)$ and equality with $\ell$ on symmetric and alternating groups, including small degrees. For $d\ge5$ use $\ell(A_d)=\lambda_d-1$.

For computability use [Kantor and Luks, *Computing in quotient groups*, P10 and P12](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) on permutation groups, obtaining composition factors in permutation representations and identifying simple types. The orders divide $n!$, so trial division through $n$ suffices for $\Omega$. For the bounded simple groups the definition by longest chain is effective at absolute constant cost once their finite tables are known. For example, list the group by generator closure and maximize over chains of subsets closed under group operations. This is a uniform polynomial-time assertion with a large absolute constant.

We prove $\rho(K)<\rho(G)$ for $K<G$ by induction on $|G|$. If $1<N\triangleleft G$ with $N<G$, apply induction in $N$ and $G/N$ to $K\cap N$ and $KN/N$. At least one inclusion is strict. Additivity gives the result. For simple $G$ of bounded order, all subgroups also have bounded order and ordinary length is strictly increasing. For a simple group using the second line of the definition use

$$
\rho(K)\le\Omega(|K|)<\Omega(|G|).
$$

It remains to treat $G=A_d$ with $d>24$ in its natural action.

* If $K$ is intransitive, it lies in $W=S_a\times S_{d-a}$ for some $0<a<d$. If transitive and imprimitive it lies in $W=S_a\wr S_c$ in its block action, where $ac=d$ and $a,c\ge2$. Both groups have $\rho(W)=\ell(W)$ by additivity and the symmetric group case. Each contains an odd permutation and $J=W\cap A_d$ is proper in $A_d$, since $A_d$ is doubly transitive. Thus $\rho(J)=\rho(W)-1=\ell(J)$. Induction in $J$ gives $\rho(K)\le\rho(J)<\ell(A_d)$.
* If $K$ is primitive, it cannot contain $A_d$. By [Maróti, *On the orders of primitive groups*, Corollary 1.2](https://www.renyi.hu/~maroti/primitive.pdf), $|K|<2^d$ for $d>24$. Therefore $\rho(K)\le\log_2|K|<d\le\ell(A_d)$. The last inequality follows from the displayed length formula and $b(d)\le1+\log_2 d$.

This proves monotonicity, hence the asserted upper bound by $\rho(S_n)$. A chain of length $\lambda_n$ forces at least $\lambda_n+1$ distinct values, finishing the proof. $\square$

### How to use the score

Let a permutation group given by generators on $n$ points act in polynomial time on the objects being compared. A certificate for equality of orbits consists of a canonical table for a subgroup $H$ fixing the source and a transporter $g$ least in its coset $gH$. The table stores for each successive point stabilizer the lexicographically first permutation achieving each possible next image, and blanks otherwise. These entries generate by undoing one image at a time. Check the generators and recompute the table and the coset minimum using the group they generate. The orbit and point-stabilizer procedures are detailed in [Section 5 of the counting chapter](../IsomorphismOrdersAndOrbitCharacters/Classes.md). The ambient permutation representation, its element tests and the action must be effective.

The full source stabilizer wins uniquely under $\rho$ whenever a transporter exists. There are no certificates on inequivalent pairs. The score for a self-comparison determines its canonical table **unambiguously** by guessing a valid table of precisely that score. The argument also works for a coset intersection whose homogeneous solution group acts on $n$ points.

Two simpler scores also work. The sum of the sizes of successive point orbits increases because inclusion enlarges every orbit weakly and the product, the order, strictly. The score $\lfloor\log_2 |H|\rfloor$ increases because a proper subgroup loses a factor of at least two. Their general upper bounds grow as $n^2$ and $n\log n$, respectively. For matrix groups without a supplied efficient permutation representation one would need a separate certificate method. Strict monotonicity of an order statistic alone does not verify a subgroup or a coset representative.

## 2. Exactly which answers suffice for recovery?

In an $M$ presentation an efficiently checked set of valid words has scores in $0,\ldots,s(n)$ for polynomial $s$. The language $L$ is nonemptiness, and the top word is unique when present. Write $M_k$ when there are at most $k$ prescribed score levels numbered from zero. Let $h$ be the top score, set to $-1$ on negatives. Use the languages

$$
D=\{(x,t):h(x)\ge t\},\quad
E=\{(x,t):x\in L,\ h(x)=t\},\quad
B=\{(x,t):x\in L,\ h(x)\le t\}
$$

for nonnegative thresholds. We may reject invalid encodings directly.

**Theorem 2.** For this fixed presentation the following are equivalent.

1. The predicate that a proposed word is the positive winner belongs to UP.
2. $E$ belongs to UP.
3. $B$ belongs to UP.
4. The partial top score on $L$ belongs to FUP.
5. The partial top word on $L$ belongs to FUP.

The total optimum with a distinguished absent value belongs to total FUP exactly when $D\in\mathrm{coUP}$. This is also equivalent to any of items 1–5 together with $L\in\mathrm{coUP}$.

**Proof.** To pass from item 1 to 2, guess the winner and test its score. From 2 to 3 guess its exact score at most $t$. From 3 to 1 test validity and certify $B$ at the proposed word's score. These guesses are forced on successful paths. Guessing the score in item 2 or testing the output in item 4 gives their equivalence. The exact score allows one final unique guess of a valid word at that score, and a word supplies its own score.

A total top score allows both threshold answers to be certified. Conversely, to certify absence use the complement test for $D$ at zero. To certify a proposed winner use that test at one above its score. These disjoint choices yield one accepting computation on every input. $\square$

There is a useful quantifier distinction. For **every** $M$ presentation to admit item 1 is equivalent to $M=\mathsf{UP}=\mathrm{coUP}$. Indeed the hypothesis yields $M\subseteq\mathsf{UP}$ by guessing the winner. Putting a UP test above a permanent dummy in a two-level total presentation makes winning by that dummy the complement of the UP language. Conversely $D$ itself lies in $M$, by keeping only witnesses clearing the threshold. Apply Theorem 2.

For any **fixed** $k\ge2$, the analogous universal assertion for $M_k$ is equivalent just to $\mathsf{UP}=\mathrm{coUP}$. Necessity again uses the dummy. For sufficiency, test the highest possible row for nonemptiness in UP, since it contains at most one word. On its certified absence proceed to the next row. More formally, the event that the first $i$ rows from the top are empty is in UP by induction. Its conjunction with validity of a guessed word in the next row is unambiguous even after projecting out that word. By complement closure and conjunction one can therefore certify absence through the next row. A constant number of stages gives a fixed polynomial bound. This induction does not assert a uniform polynomial bound when $k$ grows.

### Before guessing versus after guessing

Since $D\in M$, deterministic binary search over $s(n)+2$ possible outcomes takes at most $\lceil\log_2(s(n)+2)\rceil$ queries to one $M$ language. The remaining guess is unambiguous on the recovered score. For the subgroup certificate this gives at most $\lceil\log_2(\lambda_n+2)\rceil$ preliminary queries, or $\lceil\log_2(\lambda_n+1)\rceil$ on a self-comparison. For a list, give each comparison a zero-score dummy and shift its ordinary scores up by one. Sum the scores. The unique best tuple resolves the entire list using at most

$$
\left\lceil\log_2\left(1+\sum_i(\lambda_{n_i}+1)\right)\right\rceil
$$

preliminary queries. The threshold language for these tuples is again in $M$. These preliminary queries are to a score threshold language in NP. We do not assume a reduction of that threshold language to GI.

If the query may depend on the nondeterministic guess, one query suffices. Guess a word or the absent case and test the appropriate negative threshold answer from Theorem 2. The deterministic stage and the unambiguous stage occur in different orders in these two bounds.

**Graph consequence.** For each of the three subgroup scores above, $\mathrm{GI}\in\mathsf{UP}\cap\mathrm{coUP}$ is equivalent to each item of Theorem 2 for the graph presentation, to $D\in\mathrm{coUP}$, and to total FUP computation of the score on self-comparisons. Indeed any partial recovery applies to $(X,X)$ and recovers the full group there. Its exact order allows both graph decisions by comparing the order on a disjoint union of connected graphs with the product of their orders, as in [Theorem 6 of the counting chapter](../IsomorphismOrdersAndOrbitCharacters/Classes.md). In reverse, two-sided unambiguous graph decisions give the exact canonical table by individualization. A total FUP upper estimate $a\le u<2a$ for $a=|\operatorname{Aut}(X)|$ suffices as well. Among subgroups of the automorphism group precisely the whole group satisfies $2|H|>u$. Even a deterministic estimator in this argument yields unambiguous recovery, with no claim that the final guess is deterministic.

## 3. One final query for an adaptive computation

**Theorem 3.** A polynomial-time oracle machine with access to a fixed language in $M$ can be simulated by a polynomial-time nondeterministic machine making at most one final query to a fixed language in $M$. Every accepting path of the original has exactly one accepting simulated path with the same output, and there are no others. Only a **negative** answer is used for acceptance. For a GI oracle the one final question can itself be GI.

**Proof for $M$.** Follow the original machine's choices and guess its oracle answers as they arise. On a claimed yes, guess a valid witness and record as a possible error the existence of a strictly higher witness. On a claimed no, record the existence of any valid witness. If the simulated machine accepts, ask whether any recorded error occurs and accept only if none does. These error tests are thresholds. Their polynomial-size disjunction is in $M$ by taking as certificate an index and a corresponding valid threshold witness, ranking by index first and score second. The true transcript and the winning yes witnesses are forced on every accepting path.

**Graph implementation.** For a yes answer guess the **least** isomorphism between the two ordered graphs. Test it directly. The possible error is the existence of a lexicographically smaller isomorphism. For every first position of disagreement and every smaller available image, prescribe that image and all earlier images, and test existence by colored GI. For a no answer the possible error is the original GI question. Colors with equal names on the two sides enforce prescribed images. Colors can be removed at the end by attaching $(n+1)c$ leaves to each vertex of positive color number $c$ on graphs of equal order $n$, using consecutive joint color numbers. Original vertices have degree at least two, and their degree intervals are disjoint by color.

Here is the required disjunction construction, also useful below. For colored graphs $A,C$ let $P(A,C)$ be a connected ordered pair encoding. Give the two inputs disjoint side tags on their colors and join a new vertex of a fresh color to every old vertex. Thus two such encodings are isomorphic just when their corresponding entries are. For equations $A\cong B$ and $C\cong D$ use

$$
P(A,C)\sqcup P(B,D)\ \cong\ P(A,D)\sqcup P(B,C).
$$

Matching the connected components directly requires $C\cong D$ and matching them crosswise requires $A\cong B$. Conversely each condition realizes its matching. A conjunction uses $P(A,C)\cong P(B,D)$. Combine disjunctions in a balanced tree, using the same tags for all occurrences of a given input position in one construction. A depth-$d$ binary formula uses at most a constant factor per level in size, hence polynomial size when $d=O(\log n)$. The empty disjunction is a fixed false equation, and unequal orders or malformed graph queries can first be replaced by constants. This proves Theorem 3. $\square$

The oracle has its actual answers throughout. The simulated machine need not be unambiguous on arbitrary replacement oracles.

**Consequences.**

* Every function in $\mathsf{FP}^{\mathrm{GI}}$ has a total unambiguous simulation with one final GI query. Every $\#\mathsf P^{\mathrm{GI}}$ count has a single-query simulation preserving its exact value.
* $\mathrm{GNI}\in\mathsf{UP}$ alone implies $\mathrm{GI}\in\mathsf{UP}\cap\mathrm{coUP}$, total unambiguous recovery of every $\mathsf{FP}^{\mathrm{GI}}$ function, and $\#\mathsf P^{\mathrm{GI}}=\#\mathsf P$. Substitute the unambiguous negative certificate at the last step. Conversely the counting equality implies $\mathrm{GNI}\in\mathsf{UP}$ by applying it to the characteristic function.
* More generally suppose GNI has at most $a(m)$ accepting paths on each input of length $m$, with at least one on every positive instance and none on negatives. Each original accepting path in Theorem 3 then produces between one and $\max_{m\le p(n)}a(m)$ accepting paths for a fixed polynomial $p$, using a final query even for the empty list. The loss occurs **once** regardless of the number of simulated queries. In particular $\mathrm{GNI}\in\mathsf{FewP}$ implies $\mathsf P^{\mathrm{GI}}\subseteq\mathsf{FewP}\cap\mathrm{coFewP}$. The same implication holds with $M$ replacing FewP throughout, since the unique successful transcript for a deterministic computation can be scored by the last certificate alone.
* Testing whether a supplied canonical subgroup table is the full automorphism table many-one reduces to GNI. Reject malformed tables or generators moving the graph. For each stabilizer row and each missing image ask GI with the indicated fixed prefix and that image. Absence of all these errors forces equality of orders by the orbit product. Combine the errors as above. A reverse test is immediate **when both component tables are supplied**. For connected graphs the direct product of their full groups is the full group of the disjoint union precisely on inequivalent inputs. This reverse test does not give a general many-one reduction without the tables.

## 4. One residue of one group order

Let $\mathcal D$ denote deterministic polynomial time with $O(\log n)$ adaptive queries **to GI itself**. For a prime $p$ write $\nu_p$ for its exponent in a positive integer. This is a different statistic from the bit length of an integer.

**Theorem 4.** Fix any prime $p$, integer $m\ge2$ and residue $r$ modulo $m$. The language

$$
\{X : \nu_p(|\operatorname{Aut}(X)|)\equiv r\pmod m\}
$$

is many-one complete for $\mathcal D$, even restricted to connected graphs of diameter two. The same holds with $\Omega$ in place of $\nu_p$. Every reduction below can arrange residue $r$ on positive instances and $r-1$ otherwise.

**Membership.** A polynomial list of GI queries can be tested for at least $j$ positive answers with a single GI query. Use the polynomial-time constructible logarithmic-depth monotone majority circuits from the AKS sorting network, as described in [Kozachinskiy and Podolskii, *Multiparty Karchmer–Wigderson Games and Threshold Circuits*](https://doi.org/10.4230/LIPIcs.CCC.2020.24). Pad by constants for any threshold, unfold the bounded-fan-in logarithmic-depth circuit at its output, and apply the pair constructions of Section 3. The formula and graph size bounds are polynomial. Hence binary search counts the positive answers with $O(\log n)$ GI queries for lists of polynomial length.

Write the group order as the product of the orbit sizes $a_i$ along the successive point stabilizers. Each $a_i$ counts positive answers to at most $n$ individualized GI tests. Thus each $[a_i\ge j]$ can itself be represented by a GI test. For $f=\nu_p$ or $\Omega$ the desired residue is

$$
f(|\operatorname{Aut}(X)|)\equiv
\sum_i\sum_{j=2}^n [a_i\ge j]\big(f(j)-f(j-1)\big)\pmod m .
$$

Replace each coefficient by its least nonnegative residue and repeat the corresponding test that many times. Count positives as above and reduce modulo $m$. All integer factorizations here concern integers at most $n$. The two levels of threshold constructions still have polynomial total size.

**Hardness.** Expand a logarithmic-query computation into its polynomial-size decision tree. For each accepting leaf multiply its positive query bits and the complements $1-y$ of its negative query bits. Summing over accepting leaves gives the decision bit exactly. Expand products, with at most $2^{O(\log n)}$ monomials per leaf. Each monomial is a conjunction of GI queries and becomes one GI test by Section 3. Coefficients may be reduced modulo $m$ and implemented by repetition. The empty product is a true test.

It remains to add a single GI test $X\cong Y$ to a group-order residue. For unequal sizes and small orders decide directly and use fixed true or false pairs. Otherwise assume common order $n\ge4$. For each tag $t$ let $F_t(X)$ be obtained by adding an apex joined to every vertex of $X$ and to the first vertex of a new path on $t$ vertices. Take every tag larger than every input order and larger than $p+2$. The apex is the only vertex of degree $n+1$ and is recovered as the unique maximum-degree vertex. On deleting it the path is the largest component, and its distinguished endpoint rules out reversal. Consequently this connected operation preserves the full automorphism group and the tag and underlying graph are recoverable. Use fresh tags across tests and auxiliary copies, except where equal tags are specified.

Take $p-1$ copies of $F_t(X)$ and one of $F_t(Y)$. With $a,b$ the individual input orders of automorphism groups, this component collection has order

$$
a^{p-1} b (p-1)!\ p^{[X\cong Y]} .
$$

For $f=\nu_p$, the factorial contributes zero. For $f=\Omega$ use this same construction with $p=2$, so the factorial is one. Add separately tagged copies of $X$ and $Y$ until both exponents of $a,b$ are multiples of $m$. These extra copies all have distinct tags. Now the residue is precisely the test bit. Take the disjoint union over tests. There are no cross-test automorphisms because tags are disjoint.

For any desired additive constant one may insert that many fresh true tests modulo $m$. In particular add $r-1$ modulo $m$. Insert a further $m$ true tests to ensure multiple components with edges, then complement the whole graph. The order is unchanged and the graph is connected of diameter two, since vertices from distinct former components are adjacent and two in one component share a neighbor in another. This completes the proof. $\square$

**Corollary.** For each fixed statistic and residue in Theorem 4, membership of that residue language in UP alone, or in coUP alone, is equivalent to $\mathrm{GI}\in\mathsf{UP}\cap\mathrm{coUP}$. Indeed $\mathcal D$ contains GI and GNI, and is closed under complement. Conversely every deterministic GI-oracle computation can be simulated using unique certificates for both answers under the latter hypothesis. The analogous equivalence with deterministic polynomial time also holds.

In particular, one may replace the entire order or its logarithm by the parity of the exponent of two. In the binary case the correction for each test simply uses one separately tagged copy of each input alongside the common-tag pair. This result concerns the valuation, not the parity of the group order itself.

## 5. A relativized hierarchy with adaptive randomized access

**Theorem 5.** There is a single recursive oracle $A$ with the following property for every fixed $k\ge1$. Some unary language in $M_{k+1}^A$ cannot be decided by a bounded-error probabilistic polynomial-time machine with direct access to $A$, adaptive access to any fixed language in $M_k^A$ and adaptive access to any fixed language in $\mathsf{FewP}^A$, even with both kinds of auxiliary access simultaneously. In particular $M_2^A$ need not lie in $\mathsf{FewP}^A$, and the entire finite score hierarchy is strict relative to this oracle.

**Proof.** Reserve disjoint blocks indexed by $(k,n)$, each with rows $0,\ldots,k$ and $N=2^n$ columns. For example use addresses $1^k0\,1^n0\,1^i0\,y$ with $0\le i\le k$ and $|y|=n$. A legal block is empty or has exactly one mark in its highest occupied row, with arbitrary lower rows. The language for fixed $k$ asks on $1^n$ whether the block is nonempty, rejecting other inputs. Guess a marked position and give it its row score.

We give a sensitivity bound for a fresh block, initially empty. All other oracle bits are held fixed. Fix one auxiliary input. Its verifier has at most $t$ probes on any one path, increasing $t$ to at least one. A candidate $M_k$ verifier is valid if whenever there are accepting words the highest occupied score has exactly one word. For a candidate FewP machine validity means at most $u$ accepting paths. Its answer in either model is nonemptiness. We can replace out-of-range or malformed score records by rejection. Assume the corresponding validity condition holds for **every legal setting of the block**.

If the answer at empty is yes, at most $t$ singleton placements in row zero can change it. Indeed one accepting path suffices to preserve yes. If the answer at empty is no, we claim the following bounds on the number of row-zero singleton placements changing it to yes, for $N$ sufficiently large compared to the displayed polynomials.

* For FewP the bound is $(u+1)(2t+1)$.
* For $M_k$ the bound is $(kt+1)(2t+1)$.

For each changing singleton choose one accepting path, including its deterministic verification transcript. It must read the new mark. Connect two positions when either path probes the other position. On any induced set of size $a$ there are at most $at$ edges, so greedy removal of a minimum-degree vertex and its neighbors finds an independent set of size at least $a/(2t+1)$. Marking its positions simultaneously preserves all these paths, and they remain distinct because each reads its own position and no other chosen position. A later mark outside their probes also preserves them.

For FewP take $u+1$ independent positions if the bound fails. Put an additional mark in row one outside their probes. This is legal and violates the bound on accepting paths.

For $M_k$ use the following argument, which controls even paths that might appear only after several marks have been placed. Maintain a provisional block with higher rows still empty, and an integer $j$. Initially the block is empty and $j=-1$. Later $j$ is the **highest** occupied verifier score and at least two words have that score. Freeze the probes on two such words. Provisional blocks need not be legal.

In the next row, starting with row zero, suppose more than $(kt+1)(2t+1)$ singleton choices away from frozen probes produce a word of score strictly above $j$. This holds initially if the claimed sensitivity bound fails. In all later rounds it holds because a singleton in the new highest row makes the block legal, and the two preserved words at score $j$ force a higher one. At most $2kt$ positions are excluded by all frozen probes, and take $N>2kt+(kt+1)(2t+1)$.

Each such higher word reads the new mark, since no word of its score existed on the provisional block. Choose $a=kt+1$ independent positions as above. On any nonempty subset of these positions, at least one word above $j$ survives. For the $a$ binary membership variables let $c_i$ count words at verifier score $i$. Each count has a real polynomial representation of degree at most $t$ on this cube. Indeed, for a fixed word expand the deterministic query tree into products of the literals specifying each path, then sum the appropriate products over words.

If every nonempty subset had a unique highest word, the polynomial

$$
1-\prod_{i>j}(1-c_i)
$$

over the remaining score levels would be exactly OR on these $a$ bits. Its degree is at most $kt<a$. But multilinear reduction does not increase degree, and the unique multilinear representation of OR is $1-\prod_{i=1}^a(1-z_i)$, of degree $a$. Uniqueness follows by evaluating successively on subsets in increasing cardinality. Hence a nonempty subset has a tied highest score strictly above $j$. Use precisely that subset to make the new provisional block and repeat. After at most $k$ such increases the top possible score is tied. A singleton in the next row, at latest row $k$, away from frozen probes now gives a legal contradiction. This proves the sensitivity bound.

**Diagonalization.** Enumerate all fixed $k$, clocked outer machines, clocked auxiliary verifiers and polynomial path bounds for the FewP verifier. Finite lists of verifiers of either kind can be combined by tagging the queried input. At a stage choose $n$ beyond all previously frozen lengths, large enough for the polynomial bounds below. Take all still unset bits to be zero. The outer machine on $1^n$ has at most $q$ queries and each auxiliary input queried on any computation has a common polynomial upper bound on length. Thus $t,u,q$ can all be bounded by fixed polynomials in $n$ for this stage.

If any possible auxiliary query of the allowed lengths violates validity on some legal setting of this block, fix such a setting. This disqualifies the claimed auxiliary representation. Otherwise compare the empty block with a uniformly chosen row-zero singleton. For each fixing of the outer random coins follow the transcript on empty. A first changed answer must occur at one of its at most $q$ queries. Each direct probe is sensitive to at most one position and the auxiliary bounds show that the probability of a changed transcript is at most

$$
\frac{q}{N}\max\{1,t,(u+1)(2t+1),(kt+1)(2t+1)\}<1/3
$$

for sufficiently large $n$. Average over the coins. If acceptance at empty is greater than $1/3$, leave it empty. Otherwise some singleton gives acceptance strictly below $2/3$. Use that singleton. This defeats the proposed decision algorithm.

Freeze all lengths through the longest block address and all possible outer and inner query lengths, using the polynomial clocks. All stage choices are finite and may be made by exhaustive search in fixed order. Frozen lengths increase without bound, giving a recursive oracle. The argument separates abstract score classes and does not separate ordinary GI from UP. $\square$

## 6. Counting and tournament qualifications

For any two polynomial-time nondeterministic machines, a polynomial-time injection of the minus leaves into the plus leaves with a polynomial-time recognizable image makes their difference a #P count. Accept just the plus leaves outside that image. Conversely for any #P count, duplicate precisely the accepting leaves. Embedding the original leaves into the first copies has an efficient inverse on its image. Thus the version requiring both directions of the leaf matching gives exactly the same class. In particular a characteristic function has this representation exactly for UP, and polynomially bounded nonnegative differences with positivity as membership give FewP.

Arbitrary differences give GapP by [Bakali et al., Proposition 4](https://arxiv.org/pdf/2306.11614). For any signed machine one can duplicate accepting leaves on one side and rejecting leaves on the other. Both totals include the same baseline, the actual number of original leaves, which cancels. Requiring a full binary tree of fixed depth for an arbitrary signed gap would be erroneous, since at positive depth that difference is always even. No identification of a particular matching with the winning word follows just from the existence of some matching.

For $M$, if $c_i$ counts the valid words at row $i$, the product formula of Section 5 over all rows gives the characteristic function as a GapP count. This puts the language in SPP and hence in $\mathsf C_{=}\mathsf P\cap\mathrm{co}\mathsf C_{=}\mathsf P$ by testing the count and its difference from one. The standard power-of-two witness condition EP uses a separate unsigned argument. The recurrence, positive truth-table closure of $M$, and the sorted-list proof of $\mathsf{FewP}\subseteq M$ are given in [Section 2 of the counting chapter](../IsomorphismOrdersAndOrbitCharacters/Classes.md). Closure under disjunction here gives no separation from ordinary UP.

Under the [Gilboa–Goldberg–Koutsoupias–Nisan definitions](https://arxiv.org/pdf/2510.19084), polynomial Condorcet winner uses a polynomial list of circuit voters and polynomial tournament winner permits weak tournaments. A polynomial-time preorder need not come with an efficiently computed numerical rank. If the only extra condition is that valid candidates are absent on negatives and a polynomial-time total order selects the winner on positives, the resulting language class is precisely NP. Lexicographically order the witnesses of any NP verifier. For the standard single-voter problem, rank valid words above two tied default candidates and break valid ties by binary word value. This too handles every NP language, with polynomial bit length. For $M$ no such tie-breaking on valid words is needed, so polynomially bounded numerical scores suffice. All these constructions work with oracle gates. Thus the hierarchy separation applies already to the restricted single-voter instances from the score construction.
