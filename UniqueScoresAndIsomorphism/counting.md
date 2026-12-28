# Lists of isolating verifiers and signed counts supported on yes instances

Can an ambiguous verifier be replaced by a short list if just **one** member needs a unique accepting witness? Can a signed proof of membership use cancellation only on yes instances? These questions give two intermediate conditions between deterministic and nondeterministic polynomial time. We use local notation and make no claim of historical priority.

The ordinary inclusions are unconditional. The strict separations below hold relative to a single constructed oracle. They obstruct arguments that work unchanged with arbitrary oracles. They do not prove ordinary separations.

## 1. Definitions and inclusions

A $\#\mathsf P$ count is the number of strings of a prescribed polynomially bounded length accepted by a deterministic polynomial-time verifier. All padding is canonical. Equivalently we count accepting nondeterministic paths. A $\mathsf{GapP}$ function is a difference of two such counts. A language belongs to $\mathsf{SPP}$ when its characteristic function is in $\mathsf{GapP}$. See [Fenner, Fortnow and Kurtz, *Gap-definable counting classes*](https://www.sciencedirect.com/science/article/pii/S0022000005800248).

Let $k=k(n)$ be a positive polynomially bounded integer computable in polynomial time from $1^n$. A language $L$ is in $\mathcal I_k$ if a single uniform verifier with an extra index $1\le i\le k(|x|)$ has counts $c_i(x)$ satisfying

$$
\begin{aligned}
 x\notin L &\Longrightarrow c_i(x)=0\quad\text{for every }i,\\
 x\in L &\Longrightarrow c_i(x)=1\quad\text{for some }i.
\end{aligned}
$$

On a yes instance the other counts can be arbitrary. The index with a unique witness need not be recognizable. Write $\mathcal I_{\rm poly}$ for the union over such functions $k$, allowing empty rows to pad a list. For fixed $k$ the same notation $\mathcal I_k$ denotes the constant bound.

A language is in $\mathcal D$ if there are two $\#\mathsf P$ counts $a,b$ such that

$$
\begin{aligned}
 x\notin L &\Longrightarrow a(x)=b(x)=0,\\
 x\in L &\Longrightarrow a(x)-b(x)=1.
\end{aligned}
$$

Thus every path contributing with either sign witnesses a yes instance. In $\mathsf{NP}\cap\mathsf{SPP}$ one is given an NP test and a signed test, potentially unrelated.

**Proposition 1.** We have

$$
\mathsf P\subseteq\mathsf{UP}=\mathcal I_1\subseteq\mathcal I_2\subseteq\cdots
\subseteq\mathcal I_{\rm poly}\subseteq\mathcal D
\subseteq\mathsf{NP}\cap\mathsf{SPP}\subseteq\mathsf{NP}.
$$

Also $\mathsf{FewP}\subseteq\mathcal I_{\rm poly}$. If a language has a verifier with at most $k(n)$ witnesses per input, it lies in $\mathcal I_k$.

**Proof.** A deterministic test needs at most one accepting path, and $\mathsf{UP}$ means a single verifier has that property. Padding gives the inclusions among lists. For a verifier with at most $k$ witnesses, let row $i$ accept strictly lexicographically increasing lists of $i$ distinct accepting witnesses. If there are $h>0$ witnesses, row $h$ has count one. This applies to $\mathsf{FewP}$, which allows a polynomial bound on the number of accepting paths.

For a list as above use

$$
 1-\prod_{i=1}^k(1-c_i)=
 \sum_{\varnothing\ne S\subseteq\{1,\ldots,k\}}
 (-1)^{|S|+1}\prod_{i\in S}c_i.
$$

Guess the nonempty subset once by its bit vector, followed by one witness for each selected row. Separate odd and even cardinalities into the two counts. The left side is one if any count is one. On a no instance neither sign has a path, since every chosen subset needs a witness. This proves membership in $\mathcal D$. Finally $a>0$ is an NP test and $a-b$ is the desired gap. $\square$

The proof for $\mathsf{FewP}$ uses the whole ambiguity bound. We do not know an unrelativized inclusion of $\mathsf{FewP}$ in $\mathcal I_2$. Conversely an isolating row does not bound the number of accepting paths in another row. Section 6 makes both difficulties precise relative to an oracle.

### A promise interpretation

Consider the promise question on formulas with answer zero for no satisfying assignments and one for exactly one. Either answer is allowed if there are several. Then $\mathcal I_k$ is exactly the class decided by a polynomial-time construction of $k$ nonadaptive queries followed by OR, correct for every allowed answer pattern. A row converts to a Boolean formula by a polynomial-size verifier circuit with clauses fixing each gate's truth table and requiring the output true. Every accepting witness extends uniquely. Conversely the query formulas themselves give verifiers. On a no instance every query must force zero, and on a yes instance at least one must force one. This remains true if repeated queries must receive consistent answers. Deciding whether the number of solutions equals one on all inputs would be a different oracle convention.

## 2. Signed comparisons and the upper endpoint

A **splitter** is an integer function $g(F_0,F_1)$ on pairs of formulas required to return the index of the satisfiable formula when exactly one is satisfiable. When both are satisfiable or both are unsatisfiable its value is unrestricted, even in magnitude. A uniform splitter has no advice.

**Theorem 2.** The following statements are equivalent.

1. $\mathcal D=\mathsf{NP}$.
2. $\mathsf{NP}\subseteq\mathsf{SPP}$.
3. There exists a uniform $\mathsf{GapP}$ splitter.

**Proof.** Proposition 1 gives the first implication. For the second use the characteristic function of satisfiability of $F_1$ alone.

For the third implication fix an NP verifier on witnesses of length $p(|x|)$. For a shorter witness prefix $z$, form formulas testing for accepting completions of $z0$ and $z1$. Write $b_z$ for the splitter on this pair. Place weight $1-b_z$ on the left edge and $b_z$ on the right. Sum the products of edge weights along paths to accepting leaves only.

The sum below a subtree without accepting leaves is zero. By induction the sum below any live subtree is one. If just one child is live its incoming edge has weight one. If both are live their two incoming weights sum to one regardless of the splitter's behavior there. The base cases are the indicators at the leaves.

First guess the whole witness and check it. Reject without contributing any term if it fails. Otherwise generate one signed path for each factor and use the product of their signs. For $1-b_z$ include a single constant positive term and reverse the signs for $b_z$. All prefix formulas are constructed directly from the witness and input. Their sizes and the total number of guesses on a path are polynomially bounded. Separate the two final signs to obtain counts $a,b$. Their difference is the indicated sum and both vanish individually on a no instance. This proves the first statement. $\square$

**Local consequence.** If the language of extendible prefixes of some verifier of $L$ belongs to $\mathsf{SPP}$, then $L\in\mathcal D$. Use the right child's extension bit as $b_z$. In particular this works if extension many-one reduces to a known $\mathsf{SPP}$ language. A signed proof for a self-reducible problem can sometimes be strengthened just by making the original witness explicit. A signed characteristic function of $L$ alone need not supply the prefix tests by this argument.

The equivalence at the upper endpoint does not assert $\mathcal D=\mathsf{NP}\cap\mathsf{SPP}$. The proof uses signed tests for all of NP or, locally, for a particular family of auxiliary questions.

## 3. Advice and isolation

**Proposition 3.** Every NP verifier admits a polynomial-size list of affine restrictions, depending on the input length only, such that every positive input has a restriction leaving exactly one witness. Empty witness sets stay empty. Hence every NP language has an $\mathcal I_{\rm poly}$ representation with polynomial advice in the convention requiring correctness for the chosen advice.

**Proof.** We give the isolation argument of [Valiant and Vazirani, *NP is as easy as detecting unique solutions*](https://ics.uci.edu/~vazirani/ValVaz.pdf) in the form needed here. At input length $n$, let witnesses have $s$ bits. For each $j=1,\ldots,s+1$ choose $8(n+1)$ independent affine maps from $\mathbb F_2^s$ to $\mathbb F_2^j$ with uniform matrix and offset. Each row keeps just the witnesses mapped to zero.

For a nonempty witness set of size $h$, take $j$ with $2h\le 2^j<4h$. Distinct strings have independent uniform images. Their nonzero difference has uniform image under the linear part, and the offset makes the first image uniform independently of that difference. Conditional on a particular witness mapping to zero, the chance that another does so is at most $(h-1)2^{-j}<1/2$. Summing the disjoint unique-survival probabilities gives probability at least $1/8$ of isolation. Failure for this input has probability at most $(7/8)^{8(n+1)}<2^{-n}$. A union bound over all inputs of length $n$ gives a fixed list. $\square$

The advice need work only for the at most $2^n$ witness sets arising at length $n$ in the given verifier. A fixed family of subsets of an $N$-element universe isolating **every** nonempty subset by intersection must have at least $N$ members. Start with the whole universe, remove the single element hit by an isolating member, and continue on the remainder. The member used at any step has empty intersection with every later remainder and cannot be reused. This obstruction concerns fixed filters. Uniform verifiers may inspect the entire input description.

## 4. The oracle separation theorem

For an oracle $O$, all machines, including the verifiers, may query $O$. Write $\mathsf{UP}_{\le r}^{O}$ for acceptance with at most $r$ accepting paths on any input. Write $\mathsf P^{O,\mathcal I_{\rm poly}^O}$ for the union of $\mathsf P^{O,B}$ over languages $B\in\mathcal I_{\rm poly}^O$. This permits polynomially many adaptive queries to a single total language in the class, together with direct queries to $O$.

**Theorem 4.** There is a single oracle $O$ for which

$$
\begin{aligned}
\mathsf P^O &\subsetneq \mathsf{UP}^O=\mathcal I_1^O
\subsetneq\mathcal I_2^O\subsetneq\cdots,\\
\bigcup_{j\ge1}\mathcal I_j^O
&\subsetneq\mathcal I_{\rm poly}^O
\subsetneq\mathcal D^O
\subsetneq \mathsf{NP}^O\cap\mathsf{SPP}^O
\subsetneq\mathsf{NP}^O .
\end{aligned}
$$

The union here is over constant $j$. More precisely the following statements hold.

* For every fixed $k\ge1$, $\mathsf{UP}_{\le k+1}^{O}\not\subseteq\mathcal I_k^O$.
* $\mathcal I_2^O\not\subseteq\mathsf{FewP}^O$. Together with the first statement this gives incomparability, including for every fixed list bound $k\ge2$ in place of two.
* For every positive polynomial-time computable, polynomially bounded $k(n)$, $\mathcal I_{k(n)}^O\subsetneq\mathcal I_{k(n)+1}^O$.
* $\mathcal D^O\not\subseteq\mathsf P^{O,\mathcal I_{\rm poly}^O}$.

### Stage convention

Each separating language is unary, with nonunary inputs rejected. Reserve disjoint sets of oracle addresses by encoding a language tag, the length parameter $1^n$, a row index and a position in $\{0,1\}^n$. Use a prefix-free encoding of the fields. A row has $N=2^n$ positions. For each fixed tag and polynomially many rows the addresses have polynomial length and length at least $n$. Each application specifies legal row contents and the unary membership rule. The empty block is always legal. An upper-bound verifier can directly guess a position in a specified row, with one path per position searched.

Enumerate all requirements to defeat clocked polynomial-time machines for the claimed noninclusions, including proposed polynomial ambiguity bounds where appropriate. Use a separate tag for each source language, shared by all requirements against that language. Polynomial list lengths can be enumerated using clocked algorithms on $1^n$ and truncation to declared polynomial bounds, replacing nonpositive answers by one. These lengths are independent of the oracle. A proposed list for $\mathcal I_{\rm poly}^O$ can always be padded to such a bound.

At a stage choose a sufficiently large fresh $n$ greater than every address length already fixed. Hold previously fixed bits constant. All other bits off the designated block are provisionally zero. Choose a legal block defeating the current machine, as justified below. Permanently fix all still unspecified addresses up through the maximum of the block address lengths and the machine's polynomial query length bound. For reductions include the bounds of all inner verifiers on polynomially bounded query lengths. Future stages use longer addresses, so every transcript relevant to this stage is preserved. All remaining unspecified bits are zero. Any block never used has only zeros. The finite choices may be arbitrarily expensive.

### Two elementary tools

With the other oracle bits held fixed, a verifier with at most $t$ queries per path has a witness count represented on the free Boolean variables by a polynomial of degree at most $t$. Expand over all accepting transcripts, including the oracle answers. Each transcript contributes the product of the corresponding literals, with repeated queries allowed. The same holds for a difference of two such counts. This proof allows adaptive calls. Tying two positions to the same Boolean variable does not increase the degree.

The exact real polynomial degree of OR on $r$ bits is $r$. Multilinearization cannot increase degree. A multilinear polynomial on the Boolean cube is unique by induction on the last bit, and $1-\prod_{j=1}^r(1-X_j)$ has a nonzero monomial of degree $r$.

We also use a path selection argument. On a set of $M$ possible singleton positions choose one accepting path for each singleton trial. Draw an edge between distinct positions if one chosen path probes the other position. Every induced subgraph has average degree at most $2t$ since each position contributes at most $t$ probes. By repeatedly taking a vertex of degree at most $2t$ and deleting it and its neighbors, we obtain an independent set of size at least $M/(2t+1)$. On any subset of these positions the paths belonging to the selected positions survive together, with all bits outside the trial positions unchanged.

## 5. Fixed list lengths with bounded ambiguity

First, $\mathsf P^O\ne\mathsf{UP}^O$ follows by reserving one row with at most one mark. Accept if it is nonempty. A deterministic machine accepting the empty block fails there. If it rejects, an unqueried mark preserves its rejection.

Now fix a constant $k\ge1$, put $r=k+1$ and reserve one row with at most $r$ marks. Nonemptiness is in $\mathsf{UP}_{\le r}^O$. Suppose a $k$-row verifier list were correct on every such block at this stage. Its counts must all vanish at the empty block. For each nonempty mark set $S$ of size at most $r$, choose a row $j(S)$ with exactly one accepting path and fix that path.

Take a constant $h=h(k)$ such that every coloring of subsets of sizes $1$ through $r$ of an $h$-element set in $k$ colors has an $r$-element subset homogeneous at each size separately. This is the finite Ramsey theorem applied successively at the finitely many sizes. For completeness, its single-size form follows by induction on subset size $s$. The singleton case is pigeonholing. For $s>1$, choose successively enough vertices to apply the $(s-1)$-case, plus a final extra vertex. Each time a new $(s-1)$-set of chosen vertices appears, thin the remaining pool by pigeonholing so all its single-vertex extensions have the same color. There are only a bounded number of thinnings, each retaining at least a $1/k$ fraction of the remaining pool, so a sufficiently large initial set suffices. Color each $(s-1)$-set among the chosen vertices except the last by this common extension color. Homogeneity for that coloring gives homogeneity at size $s$ by taking the first $s-1$ elements of each $s$-set in selection order.

Choose a uniformly random ordered sample $H$ of $h$ distinct row positions. For a fixed set of $s$ sample indices, condition on the corresponding positions $S$. Its previously chosen path probes at most $t$ positions in the row outside $S$. The chance of hitting any of the other sampled positions is at most $(h-s)t/(N-s)$. The sum over $1\le s\le r$ and the $\binom hs$ choices tends to zero, since $h,r$ are fixed and $t$ is polynomial. Fix $H$ having no such hit. The path chosen for $S\subseteq H$ survives on every larger mark set within $H$.

Take $T\subseteq H$ of size $r$ homogeneous at each size for the coloring $j$. No color can occur at two sizes $s<u$. Indeed on a fixed $u$-subset of $T$ all the paths for its $s$-subsets survive in that row. Uniqueness on the $u$-subset forces them to be the same accepting transcript. It can have seen a marked bit in this row only in the intersection of all those $s$-subsets, which is empty. The transcript would accept the empty block. This contradicts the initial condition. There would have to be $r$ different colors among $k$ possibilities, an impossibility. Hence a legal defeating block exists.

## 6. Two rows versus polynomial ambiguity

Reserve two rows. A legal block is empty or has at least one row with exactly one mark. A positive input is a nonempty block. Reading the two rows gives membership in $\mathcal I_2^O$.

Against a proposed $\mathsf{FewP}^O$ verifier of ambiguity bound $q(n)$, first consider the empty block and each singleton in the first row, with the second row empty. If any trial is already incorrect or exceeds the bound, finalize that trial. Otherwise choose an accepting path for each singleton. Each reads its own mark since no path accepts the empty block. By the path selection argument choose $q(n)+1$ independent positions for large $n$. Mark them all and add one mark in the second row outside all their probes. There is space since at most $(q(n)+1)t$ positions were queried. The block is legal. All chosen paths survive and are distinct since each reads its own positive bit and avoids the others. This violates the ambiguity bound.

In the other direction Section 5 with $k=2$ gives a language in $\mathsf{UP}_{\le3}^O$ outside $\mathcal I_2^O$. Thus even a two-row guarantee and polynomial bounded ambiguity have different relativized content.

## 7. Growing lists and the passage to signed counts

The Ramsey argument used a fixed number of colors. A degree argument handles polynomially many output rows. Call a row **blocked** when two distinct accepting paths have been preserved in it. Keep their query answers fixed for the remainder of the stage. Maintain a provisional block on which every other output count is zero. This block may be outside the legal promise governing the source rows. Initially use the empty block, which must have all counts zero or already yields a legal failure.

### One more input row

For a list bound $k=k(n)$ reserve $k+1$ input rows with the same rule as in Section 6. The language is in $\mathcal I_{k+1}^O$. A proposed smaller list has $k$ output rows, each verifier using at most $t$ probes per path.

Take a fresh, still empty input row. Try adding just one mark there, excluding locations fixed by the preserved paths. Every trial is legal, since the new row is a singleton. If any trial has no output count one, finalize it. Otherwise for each trial choose a row of count one and its path. These rows are unblocked. Each path reads its own new mark, since at the provisional block all those counts were zero.

Choose $m=kt+1$ independent trial positions by the path selection argument. This is possible for large $n$ since at most $2kt$ locations are fixed by preserved paths. Let $U$ be the unblocked output indices. For a subset of the $m$ positions, write $c_i(X)$ for the counts when its characteristic vector is $X$. On every nonempty subset some unblocked count is positive, because a chosen path survives. At the empty subset all unblocked counts vanish.

Suppose that for every nonempty subset there were an $i\in U$ with $c_i(X)=1$. Then the polynomial

$$
 1-\prod_{i\in U}(1-c_i(X))
$$

would represent OR on $m$ bits with degree at most $kt<m$. Consequently some nonempty subset has no unblocked count equal to one. Set the row to that subset. At least one unblocked count is positive, so at least one is now at least two. Preserve two paths for every newly positive row. The invariant is restored, with strictly more rows blocked.

After at most $k$ such steps all outputs are blocked. Use one last fresh input row with a singleton outside the preserved probes. The resulting legal block defeats the list. This proves strictness for polynomially growing $k$ too. In particular the language obtained for $k(n)=n+1$ lies outside every constant list bound, since constant lists can be padded to $n+1$ for all sufficiently large lengths and finitely many shorter lengths can be decided directly.

### Balanced pairs of marks

To defeat **all** polynomial list bounds for one language, reserve just two input rows, denoted $+$ and $-$. Let $u,v$ count their marks. Legal blocks are the empty block and all blocks with $u-v=1$. The latter are positive. Reading both rows gives membership in $\mathcal D^O$.

We use a slightly stronger statement at a stage. Given any polynomially many forbidden positions held at zero and any list of $k$ polynomially many counts, all zero on the empty block, there is a legal **positive** block avoiding the forbidden positions on which no count is one. The case $k=0$ needs just one positive mark.

Maintain the same invariant as above and also keep $u=v$ in the provisional block. Use fresh free positions of the positive row for singleton trials. Adding one positive mark gives a legal positive block, so the preceding argument supplies $m=kt+1$ independent positions unless a trial already defeats the list.

For each selected position choose a distinct free negative position outside all probes of the selected and preserved paths. Keep all previous marks. The number of used or excluded locations is polynomial since there are at most $k$ steps, each adding at most $m$ pairs and involving at most $(m+2k)t$ probes, in addition to the initially forbidden locations. Tie each positive position to its negative mate by a common variable. Selected paths still survive whenever their positive position is turned on. The degree bound for the counts remains $t$. The same polynomial argument gives a nonempty subset of pairs restoring the invariant with at least one more blocked output. Balance is preserved.

Finally add one fresh positive mark outside the preserved probes and forbidden locations. This gives a legal positive block with no output count one, as claimed.

### Adaptive reductions

Consider a deterministic polynomial-time reduction having direct access to $O$ and to a proposed language $B$ specified by a polynomial list of verifiers relative to $O$. There is a forced interpretation of any valid list on every query. If all counts vanish, the answer must be no. If some count is one, it must be yes. If some count is positive but none is one, the list fails to represent **any** language on this oracle.

Follow the reduction on the empty block with these answers. If a requested query already has an invalid list or the machine accepts, finalize the empty block. Otherwise record the rejecting transcript. Forbid all directly probed block positions, and for each yes query forbid the positions probed by one accepting path in its list. Concatenate the rows of **all no queries** into a single list. The queried strings are fixed constants in this stage argument, even though they arose adaptively. The concatenated list is polynomial in size and all its counts are zero on the empty block.

Apply the balanced-pairs statement to this list and the forbidden positions. On the resulting legal positive block every old no query lacks a row of count one. Thus it still answers no unless its list is invalid. Every old yes query has a preserved accepting path. Thus it still answers yes unless its list is invalid, even if that path has lost uniqueness. Either the proposed verifier fails on a query, or all answers along the transcript remain unchanged and the reduction rejects a positive instance. This diagonalizes against every machine and proposed list together. In particular

$$
\mathcal D^O\not\subseteq\mathsf P^{O,\mathcal I_{\rm poly}^O}.
$$

**Promise variant.** The same oracle can also exclude deterministic polynomial-time adaptive reductions to a verifier with answer forced to zero at count zero and to one at count one, and either answer allowed at higher counts. Require correctness for every consistent choice of allowed answers. Include these reductions and verifiers in the stage enumeration. On the empty block answer yes at every positive count and no at count zero. Unless that legal transcript already fails, preserve one accepting path per yes query and apply the balanced-pairs statement to the zero-count queries, forbidding the same probes as above. The old yes answers remain allowed because their counts stay positive. The old no answers remain allowed because none of those counts becomes one. Identical queries had identical answers, so the retained transcript extends to a consistent legal oracle and still rejects. This argument permits off-promise queries and does not require the promise itself to be decidable.

## 8. Cancellation on negative inputs

For the next language use three rows $W,+,-$. Let $u,v$ be the counts in the last two rows. A legal no block has $W$ empty and $u=v$. A legal yes block has $W$ nonempty and $u-v=1$. The first row gives an NP verifier and the difference of the other two counts supplies an SPP test.

Suppose a proposed pair of $\mathcal D^O$ counts were correct on all legal blocks at this stage. On the provisional block with $W$ empty, a single positive mark and no negative marks, both counts must vanish. In fact an accepting path of either sign would survive after placing a single negative mark outside its probes. That would be an accepting path on a legal no instance, which $\mathcal D$ forbids.

Fix the single positive mark and keep the negative row empty. Vary the $N$ bits of $W$. The difference of the proposed counts must be zero at the empty set by the preceding argument. It must be one on every nonempty set by legality. Its degree is at most the polynomial query bound, contradicting the exact degree of OR. Thus the language is outside $\mathcal D^O$.

Finally reserve an unrestricted row and test nonemptiness. This is an NP language. Every proposed SPP gap on a fresh block would have to represent OR on all $2^n$ variables with polynomial degree. Again some legal block defeats it. The stage convention now gives all separations of Theorem 4 at once. $\square$

## 9. Remaining questions

The first unresolved operation is compression of a list. Even when two rows suffice, the other row can carry arbitrarily many accepting paths. Guessing both the row and a witness does not yield an unambiguous test. The second operation is eliminating cancellation from a signed witness construction while retaining at least one isolated row. A positive answer for every language in $\mathcal D$ would require a method that fails for some oracle. The third operation is making the advice of Section 3 uniform using the structure of the actual verifier. None of the oracle arguments excludes a method exploiting that structure in a way that does not relativize.
