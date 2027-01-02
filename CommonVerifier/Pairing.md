# One verifier from signed cancellation and ranks of reciprocals

A single verifier whose positive count is both a power of two and a positive Mersenne number must have count one. Thus the common-verifier question is precisely $\mathsf{UP}$. Separate verifiers for the two count restrictions are available for graph isomorphism, ordinary dense tensor isomorphism and special-linear dense tensor isomorphism by [Targets](../IsomorphismAndRestrictedCounts/Targets.md). Here we give two sufficient conditions for using **one** verifier.

* In the signed count selector for each proposed number of actual maps, cancel locally paired words. A rank bound need hold only for the true report. A successful word gives the exact count, with no ambiguity from other reports or choices of cancellation.
* Directly on the actual maps one can instead require a rank bound only for searches strictly **below the least map**. The coordinates used in checking those searches may depend on the entire proposed map. This second result uses no tensor group certificate.

Both give total languages in $\mathsf{UP}$ by including the stated domain in acceptance. Neither assumes that a proposed rank decomposition, list of missing words or maximum-score test can be obtained unambiguously. The rank test itself is deterministic.

## 1. Exact summation from a penalty

Use words $w=w_1\cdots w_m$ with polynomial lengths and explicitly listed polynomial-size alphabets, possibly different at different positions. A matrix product for a rational function on these words means

$$
 F(w)=\alpha A_1(w_1)\cdots A_m(w_m)\beta
$$

with a row and a column at the endpoints, polynomial dimensions and polynomial-bit rational entries. The width is the largest dimension. The zero set describes the words of interest. For example, if a word must satisfy a list of local constraints, take $F$ to count violations. For bounded arity each constraint has a polynomial-size product by remembering the letters at its positions. Sum by direct sums. Any polynomial-time binary word test also admits such a presentation after adjoining the bits of a deterministic Boolean circuit evaluation and counting violated gate, input and final-output requirements. For each successful original word there is exactly one successful extension. Input bits may of course be fixed. Require unique padding throughout.

Define the function
$$
 R(w)=
 \begin{cases}
 1/F(w)& F(w)\ne0,\\
 0& F(w)=0 .
 \end{cases}
$$
For each cut $i$ let $R_i$ be the matrix with rows indexed by length-$i$ prefixes, columns by complementary suffixes and entry $R(uv)$ at $(u,v)$. Rank means rational rank. The matrices themselves can be exponentially large.

**Lemma.** Given $F$ and a positive bound $b$ in unary, one can decide in polynomial time whether all $R_i$ have rank at most $b$. On success one obtains a product for $R$ and can sum any polynomial-size matrix product $W$ over the zero set of $F$. Arbitrary letter restrictions, in particular any fixed subset of specified positions, can be imposed at summation.

We give the proof. The finite Hankel matrix method is related to [Beimel, Bergadano, Bshouty, Kushilevitz and Varricchio, Learning Functions Represented as Multiplicity Automata](https://languagelog.ldc.upenn.edu/myl/ldc/morph/beimel.pdf). The useful feature here is how to obtain a counterexample to any proposed product for the reciprocal without an equivalence oracle.

Pointwise products of represented functions use tensor products of the factors. One can test a product for identical vanishing and produce a nonzero word on failure. At each cut retain a basis of reachable rows, keeping actual prefixes that yield them. Extend the retained rows by all next letters and select a new independent basis. Induction by linearity proves that at the last cut it suffices to test the retained rows against the terminal column. Thus for any candidate product $C$, the identities
$$
 F^2 C=F,\qquad F C^2=C
$$
can be checked on the entire word set. At nonzero $F$ the first forces $C=1/F$. At zero $F$ the second forces $C=0$. A failed identity gives a specific word where $C$ is wrong.

If $F$ vanishes identically take $R=0$. Otherwise start with a word where $F$ is nonzero. For each cut maintain equally many prefixes $P_i$ and suffixes $S_i$ with nonsingular
$$
 M_i=R(P_i S_i).
$$
This denotes the matrix on all concatenations of the two lists. Initially take the corresponding split of the starting word at every cut. Every needed entry is evaluated directly from $F$. At the end cuts the matrix stays of size one.

For a prefix $u$ at cut $i$ put
$$
 a_i(u)=R(u S_i)M_i^{-1},\qquad
 T_i(c)=R(P_{i-1} c S_i)M_i^{-1}\quad(i\ge1).
$$
Thus $a_0=1$ and $a_m(w)M_m=R(w)$. Test the proposed product
$$
 C(w)=T_1(w_1)\cdots T_m(w_m)M_m
$$
by the two identities. If it passes, each cut rank is bounded by the corresponding product dimension, by factoring the matrix there into prefix and suffix products.

Otherwise on the counterexample some transition $u\mapsto uc$ satisfies $a_{i-1}(u)T_i(c)\ne a_i(uc)$. Multiplying by $M_i$ yields some $s\in S_i$ with
$$
 R(ucs)-R(u S_{i-1})M_{i-1}^{-1}R(P_{i-1}cs)\ne0 .
$$
This is exactly the Schur complement obtained by adding row $u$ and column $cs$ at cut $i-1$. Append them there. The matrix remains nonsingular. Exceeding size $b$ at any cut proves failure, and otherwise at most $(m+1)b$ enlargements are possible. No nestedness of the lists at successive cuts was assumed. For an empty word evaluate directly.

All steps have polynomial bit cost. For a product of polynomial length clear denominators separately at each position by multiplying its listed denominators. Each resulting entry of a prefix product is a sum of at most exponentially many integer products of polynomial bit length, still of polynomial bit length. Reciprocating individual values preserves this bound. Determinant bounds give polynomial bit length for the inverses of the sampled matrices. Each new transition is built from fresh evaluations of $F$, so the size bounds do not compound across enlargements. Ordinary exact linear algebra then suffices.

Finally $1-FR$ is the zero-set indicator. In the product for $W(1-FR)$ replace each letter matrix by its sum over allowed letters at that position. Distributivity gives exactly the desired sum. This proves the lemma.

## 2. Pairing within a signed report

Suppose a polynomial-length report $d$ has a signed verification relation $s(x,d,w)\in\{-1,0,1\}$ with
$$
 \sum_w s(x,d,w)=[d=h(x)]
$$
for a single true report $h(x)$, including its canonical encoding. Fix any polynomial-time rule $J(x,d,w)$ proposing a partner or declining. Remove a word only if it has nonzero sign, its proposed partner has the opposite sign in the same report and the partner points back. Each removed pair contributes zero. There is no global promise on $J$. One can also perform polynomially many disjoint rounds when survival to the last round is itself a polynomial-time test. The rule declining everywhere is always available.

For instance the graph selector in [Orders, §2](../TripleCounts/Orders.md) has a leading word and then optional factors of the form $1-U_i$ at higher scores. Given the leading word, try to construct one particular successful higher-row word by a fixed polynomial-time rule. If it verifies, toggle that factor between the empty choice and this particular word, declining when the factor contains another word. All other entries stay fixed. The toggle is an involution on the removed words because it uses only the unchanged leading word. One source of proposals is to adjoin to the leading subgroup an explicitly checked graph automorphism, rebuild its canonical table and minimize the leading map in the larger coset. A strict enlargement at least doubles the order. A fixed list of vertex transpositions can be tried, for example. This cancellation does not require knowing the full group.

Present the residual nonzero words as the zero set of a penalty $F_{x,d}$ by §1, with a designated sign bit giving the weight $W=1$ or $-1$. One may also split the two signs into separate tests. Allow a fixed polynomial-time list of polynomially many presentations and orderings, each implementing this sum. They may depend on $(x,d)$ and can use different partner rules. Fix a polynomial bound $b$.

**Theorem.** Let $D$ be the set of inputs where at least one presentation has all reciprocal cut ranks at most $b$ at the **true report**. For every polynomial-time predicate $B(x,d)$ the language
$$
 \{x\in D:B(x,h(x))=1\}
$$
belongs to $\mathsf{UP}$, with a unique transcript of the true report on $D$.

Indeed guess only the padded report. Try the presentations deterministically in order. At the first passing rank test compute the signed sum and require it to be one. Reject if no rank test passes. Every sum computed is exact, even on a false proposal, so only the true report can pass. Conversely the true one passes precisely on $D$. Apply $B$ last. Other reports need no rank, support-size or cancellation guarantee. Different successful presentations do not give distinct words.

**Actual comparison counts.** By [the report selectors](../TripleCounts/Orders.md) take $h(x)$ to be the actual number of isomorphisms in any of the three comparisons, including zero. The graph argument uses canonical permutation group tables. The tensor application depends on the signed stabilizer-order and unsigned prime records specified there. It covers dense inputs over explicit finite fields, with the characteristic in binary. Factored counts are allowed by the unique sorted factor certificates. The same result applies to the degree of a comparison in the [reciprocal relations](../IsomorphismClassMap/Witnesses.md), since those degrees equal the actual counts.

The theorem handles positivity, vanishing, exact equality and arbitrary polynomial-time functions of a polynomial list of true counts. For a list use a report vector and multiply the individual sign tests on independent words. In fact a deterministic polynomial-time procedure can request such reports **adaptively**, each later comparison, field or determinant test depending on earlier counts. Guess the whole history, require deterministic consistency, and take the product of the selectors along that history. Any wrong history has a first wrong report, making this product sum zero. The truthful history has sum one. Apply §2 to this joint signed test. One may alternatively perform the separate rank tests at each requested report. Either criterion, or their union using a fixed priority for the same guessed history, suffices. No monotonicity of the final predicate is needed.

In particular if the positive inputs of one comparison all meet its true-report bound, the resulting positivity verifier is unambiguous on the entire comparison language. The zero reports need not meet any bound for that implication.

## 3. Isolating the first actual map directly

The following construction does not use signed reports. For any polynomially balanced relation with a deterministic polynomial-time verification test, fix a lexicographic order on equal-length binary witness encodings, with canonical padding. For a proposed valid word $g$ and each position $i$ with $g_i=1$, consider the search for a valid word agreeing with $g$ through $i-1$ and having bit zero at $i$. Call these the earlier searches. They partition all strictly smaller valid words.

For each such search use a fixed polynomial-time menu of penalties with zeros encoding its solutions as in §1. Allow the choice of penalty and ordering of its variables to depend on **all** of $g$, including the suffix after $i$. Require the presentations to describe the search correctly for every valid $g$. This is automatic, for example, for the gate penalties with the stated prefix fixed, in any ordering.

**Theorem.** There is exactly one accepted word if a valid witness exists and, at the least valid witness, each earlier search has at least one presentation with reciprocal cut ranks at most $b$. There are no accepted words otherwise.

Guess a valid $g$. For each earlier search take the first presentation passing §1 and require zero solutions, rejecting if none passes. Any accepted $g$ is necessarily the least one. At the least one the rank condition suffices. In these tests one can even check the simpler product identity $FC=1$ instead of the pair of identities in §1. A counterexample with $F(w)=0$ is then an actual smaller witness and rejects $g$ immediately. Every other counterexample gives the same enlargement as before.

Here the bound applies only to reciprocals of everywhere nonzero penalties at the winning word. It places no requirement on the ranks for the full set of valid witnesses or for the larger alternatives. In particular this applies to the polynomial-time direct tests on permutations and invertible matrices for all three comparisons, checking determinants as appropriate. The unique word gives an actual map. The same result applies to the incident-edge relation at any one vertex in the reciprocal construction, using its polynomial-time adjacency test and a fixed order of neighbors.

If the earlier tests depend only on the specified prefix, a deterministic procedure can try extending the current prefix by zero. Use one whenever that search is proved empty and zero otherwise. Check the final candidate by the theorem. On a qualifying instance this follows the least valid word by induction. The dependence on an unknown suffix in the general theorem is why that direct procedure is not required there.

## 4. A family with exponentially many maps

Take graphs whose vertices come in named color pairs $\{(i,0),(i,1)\}$, and a simple graph on the names of maximum degree two. Along each of its edges place one of the two perfect matchings between the pairs. Take a second graph of this form with the same names and underlying edges. Colors can be removed by attaching three pendant paths of lengths $1,2,i+3$ to each vertex of pair $i$, numbering from one. The original vertices are exactly those of degree at least three. The three path lengths recover each color and the extension on paths is unique.

A possible map is encoded by one flip bit $x_i$ per pair. Write $c_{ij}$ for the exclusive-or of the two matching choices on edge $ij$. The penalty
$$
 F(x)=\sum_{ij}[x_i\mathbin{\oplus}x_j\ne c_{ij}]
$$
uses every map exactly once on its zero set. Read the path and cycle components consecutively, in their natural traversal orders. At every cut at most two edges cross. A prefix row of the reciprocal is determined by the number of earlier violations and the at most two bits at its ends of crossing edges. Thus with $e$ edges all ranks are at most $4(e+1)$. The same bound holds with arbitrary flip bits fixed. Whenever consistent, the number of maps is $2^c$ for $c$ components including isolated names, since one bit per component determines all the others. The rank test therefore handles both answers and exponentially many maps.

Order can change the bound exponentially even on this family. Use $e$ disjoint edges, one endpoint of each first and all remaining endpoints last. At the middle cut $1-FR$ is a permutation matrix of rank $2^e$. The matrix for $F$ has rank at most $2e$ by summing the edge tables. Since entrywise products multiply rank upper bounds by expanding into rank-one summands,
$$
 \operatorname{rank}R_e\ \ge\ (2^e-1)/(2e)\qquad(e>0).
$$
Thus the reciprocal test in one order can certify the exact answer when a prescribed second order would fail every polynomial cap.

For a tensor application take the uncolored graphs through [the concise tensor encoding](../ReciprocalComparison/Bridge.md), over any explicit field. On the constructed pairs the verified flip description gives the true count for determinant-one comparison and the true count times $(q-1)^2$ for ordinary comparison, where the true count here refers to graph maps. Indeed the first translation is bijective and the second adds two independent nonzero scalars. They can be fixed to one for the existence test. More generally any graph family meeting §3 transfers by the same translations on these encodings. A fixed supplied graph pair can be checked against the prescribed construction, or the unique decoding of that reference can be used where applicable.

The signed and direct criteria exhibit common verifiers on the respective domains. They do not establish the required rank bounds for unrestricted graph or tensor comparison, or an unconditional conversion of arbitrary separate power and Mersenne counts into one accepting word.
