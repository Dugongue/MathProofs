# Two successive extensions by complete invariants preserve an oracle separation

[Fortnow and Grochow, Question 5.11](https://arxiv.org/pdf/0907.4775#page=16) asks for an oracle with $\mathrm{CF}\ne\mathrm{Ker}=\mathrm{PEq}$. We prove a version with two successive extensions for unrestricted relations, and equality on polynomially balanced relations at the final oracle.

Write $\mathrm{PEq}(U)$ for equivalence relations on binary strings decidable in deterministic polynomial time with oracle tapes $U$. Write $\mathrm{Ker}(U)$ for kernels of polynomial-time string functions with those tapes. A complete invariant is such a function with the given kernel. Write $\mathrm{CF}(U)$ when it must also return a representative. Polynomial balance means that for some integer $b\ge1$ equivalent strings satisfy $|x|+2\le (|y|+2)^b$ in both directions.

**Theorem.** There are decision oracles $A,B,C,D$, with $U=(A,B,C,D)$, and a unary language in $\mathrm{NP}^A\setminus\mathrm P^U$ such that
$$
\begin{aligned}
\mathrm{PEq}(A)&\subseteq\mathrm{Ker}(A,B),\\
\mathrm{PEq}(A,B)&\subseteq\mathrm{Ker}(A,B,C),\\
\mathrm{PEq}(U)_{\rm balanced}&=\mathrm{Ker}(U)_{\rm balanced}.
\end{aligned}
$$

Moreover $\mathrm{Ker}(A)$ contains a relation outside $\mathrm{CF}(U)$. The first two inclusions permit arbitrary length differences within a class. The second round may test equivalence using the previous invariants. The last equality permits all four tapes even in the decision procedure. We leave unrestricted equality at $U$ open.

Comparing a long string with a newly encountered short one may take queries as long as in the original comparison. A recursive attempt to fix all comparison answers thus lacks a decreasing length parameter. Our first round instead protects **all** table rows simultaneously with polynomially many exceptional single-bit changes per row. The second round then needs protection only for the rows actually read.

## 1. Stability of equivalence tests

Let $V$ and $I$ be finite. Fix one test orientation for each unordered pair, independent of the direction of any walk. For every bit vector $z\in\{0,1\}^I$ there is an equivalence relation $E_z$ on $V$. Each pair test is a deterministic decision tree in $z$ of depth at most $q\ge1$. Write $e_i$ for the word with its only one at $i$.

**Lemma.** Each $x$ can be given a set $S_x\subseteq I$ of size $O(q^3)$ such that
$$
i\notin S_x\cup S_y\quad\Longrightarrow\quad
E_{e_i}(x,y)=E_0(x,y).
$$
The bound is independent of $|V|$ and $|I|$.

Take one representative of each $E_0$-class. On the representatives make an undirected multigraph with an edge of color $i$ between distinct $x,y$ whenever $E_{e_i}(x,y)$ holds. Set $l=q+1$ and $K=10l^2(q+1)$. We seek nonnegative numbers $p_{x,i}$ with
$$
\sum_i p_{x,i}\le K,\qquad p_{x,i}+p_{y,i}\ge1
\quad\text{on each edge }xy\text{ of color }i.
$$
If infeasible, finite linear programming duality gives nonnegative vertex weights $w_x$ and edge weights $a_e$ such that
$$
\sum_{e\ni x,\ \mathrm{color}(e)=i}a_e\le w_x,\qquad
\sum_e a_e>K\sum_x w_x .
$$
These are the multipliers of the vertex and edge inequalities giving a strict contradiction against nonnegativity. Delete vertices whose remaining weighted degree is at most $K w_x$. The strict excess survives. In the nonempty remainder take the stationary random walk choosing an incident edge proportionally to weight. The probability of any given color from any vertex is at most $1/K$. The walk is reversible with vertex mass proportional to weighted degree.

For each step record its color and the coordinates read by its pair test on zero and on its own singleton, at most $2q+1$ coordinates. In a walk of length $l$, the probability that some step uses a color from another step's record is at most $l(l-1)(2q+1)/K<1$. Sum over ordered pairs of steps, conditioning on the past up to the later step when the record precedes it, and using the reversed walk otherwise.

Fix a walk with no such conflicts. Its colors are distinct. Set exactly these $l$ bits to one. Every walked edge passes its test, so the endpoints are equivalent. Turning off any one of the bits makes just its own step fail among the walked edges, by preservation of the recorded transcripts. The endpoints are then inequivalent, since their equivalence together with the two remaining subwalks would imply the failed step. The endpoint test must therefore read all $l$ bits on the all-selected input. This contradicts its depth.

Take the colors with $p_{x,i}\ge1/2$ at each representative. For any vertex use its representative's set and add the at most $q$ coordinates read in comparing it to its representative at zero. Outside these exceptions it stays with its representative. The edge constraints prevent distinct unexceptional representatives from merging. This proves the lemma.

## 2. Installing tables

Use a standard bit oracle model, counting the time to write queries. Enumerate three sorts of polynomially clocked tests, with separate tasks for each balance exponent in the third sort.

| Tapes read by the test | Required property | Tape for its invariant |
| --- | --- | --- |
| $A$ | equivalence | $B$ |
| $A,B$ | equivalence | $C$ |
| $A,B,C,D$ | equivalence with specified balance | $D$ |

A table has its own prefix code. For each word $x$ of length $m$ it stores one binary label of length at most $\sqrt{r(m)}$, using a row of bit addresses all of length
$$
r(m)=(m+c)^a
$$
with a sufficiently large even integer $a\ge 40$ and integer $c$. Addresses encode the prefix, the self-delimited word and a bit position, with padding. Use a fixed length field followed by data and zeros to store the variable-length label. Valid rows are recognizable and readable in time polynomial in $m+2$ for each fixed table. Other addresses are free.

Choose the padding so that for $B,C$ the running time of each comparison is strictly less than the tenth root of the **larger** row length. For $D$ we skip pairs violating the specified balance since they are inequivalent. For all other pairs require time strictly below the tenth root of the **smaller** row length. This is possible by the polynomial clock and balance. Increase $c$ so that for all $m$,
$$
\sqrt{r(m)}\ge 4(m+3).
$$

A condition fixes a finite length prefix on all four tapes and imposes finitely many installed tables. Within the prefix, label equality in each table must agree with its test on all pairs of complete rows there. These comparisons are determined by the prefix. A completion satisfies all installed tables everywhere.

At a test task, if some completion violates the required property, freeze a longer prefix witnessing the violation. Only finitely many comparisons are needed. Otherwise the test has the property in **every** current completion. Install its table in a fresh prefix with no addresses yet fixed, making the prefix code longer than the frozen length. Old tests retain their guarantees under the new constraint. No effectiveness of this case distinction is required.

Here is the extension justification. After any finite stage every locally consistent longer prefix extends. Construct rows in order of address length, choosing the free bits arbitrarily. Comparisons in each new batch are determined by shorter addresses. They give equivalence relations on the rows so far, with the specified balance where required. To justify this last assertion induct on installations. A prefix through the preceding length restricted to the earlier installations extends by induction, so the universal guarantee at installation applies to all comparisons determined there. A later freezing step only narrows the possible prefixes. For a class meeting a previous row use its old label. For new classes choose fresh distinct labels, possible since fewer than $2^{m+1}$ strings have length at most $m$ and capacity increases with length. This also proves the base case with no prior installations.

Equivalently, whole tapes may be filled in the order $A,B,C,D$, respecting the frozen prefix, since earlier tapes have no table dependencies on later ones. For this formulation one can fix arbitrary free bits in advance in the length construction above. The same reasoning works for a finite cutoff before completing the rest.

## 3. Protecting a whole first layer

Interleave the test tasks with diagonal tasks against every polynomially clocked deterministic machine $M$ on all tapes. The language is
$$
L_A=\{0^n\mid\text{some word of length }n\text{ belongs to }A\}.
$$
At a diagonal task take $n$ sufficiently large compared to the current frozen length, clocks and tables. Work up to a cutoff $T=n^k$ exceeding both $n^4$ and the running time of $M$ on $0^n$, with $k$ fixed for this task. New free bits are zero apart from the $2^n$ switches on tape $A$ at length $n$. The base setting has all switches off. We also use the settings with exactly one on.

Call rows of address length at most $n^4$ short. All short rows can have the same labels in all settings, respecting the old prefix. Their tests query only lengths below $n$, so choose these rows by the common extension procedure. Each table has at most $2^{O(n^{1/10})}$ short rows because $a\ge40$. At this task the number of installed tables is fixed. All costs below refer to numbers of rows or exceptional switches, independent of the time it might take to find the choices.

In each $B$ table apply the lemma to **all** words with rows through $T$. Tests depend on $A$ alone and are equivalences for all switch settings by §2. Here $q\le T$. Discard the switches exceptional for any short row in any such table, fewer than $2^{o(n)}$ in total. At any remaining singleton setting call a word protected if its exceptional set avoids that switch. Treat all words as protected at the base. The partitions on the protected words agree with the base partition.

We can choose labels in all these settings so that every protected word keeps its base label. The variable capacities require some care. Work in one table. For each base class $J$ and each setting where it has protected members, all these members lie in one class of that setting. Reserve the same label for this whole class. Classes reserved for distinct $J$ in the same setting are distinct. For a base class meeting the short rows the common label is already prescribed. No other reserved class can meet those rows.

For each remaining $J$ let $m$ be the **smallest word length in any class reserved for it**, across all retained settings including the base. There are at most $(2^n+1)2^{m+1}$ such $J$ with this minimum, by counting settings and words. Give these $J$ distinct labels of length $n+m+4$, avoiding the short labels. This fits for sufficiently large $n$ since the row at $m$ has capacity greater than $n^2$ and at least $4(m+3)$. Different minima use different lengths.

In each setting separately fill any classes still unassigned by increasing minimum word length $m$, avoiding all reserved labels. At length exactly $\sqrt{r(m)}$ there are enough choices. Indeed the number of reserved labels of length at most this capacity is bounded by the short count plus
$$
\sum_{n+j+4\le\sqrt{r(m)}} (2^n+1)2^{j+1},
$$
which is less than half the available number of strings of that exact length for large $n$. Previously filled classes add fewer than $2^{m+1}$. We now have full first tables through $T$ with only polynomially many exceptions per row among the retained switches.

## 4. Reading the upper tables on demand

Run $M$ in the base setting, supplying a full label whenever it probes any bit of a new row. Short rows are already fixed. We call each additional long row so assigned on $C$ or $D$ pinned. The $B$ tables are already filled. Use only labels inherited from short rows or fresh labels of length $n^2$ for pinned rows. Every long row has this capacity. Avoid all short labels when choosing fresh ones.

For a new $C$ row, compare its word with the short and already pinned words of its table, using the base $A,B$. If it belongs to a known class it receives that label, otherwise a fresh one. Keep the transcripts of the comparisons.

For a new $D$ row, compare in the same way, skipping pairs excluded by balance. Run these tests recursively, supplying any new rows as needed. In particular every new row address encountered during a comparison involving a requested row of length $r$ has length less than $r^{1/10}$. A newly encountered row of the same table cannot itself need comparison with the pending word if its length is this small. For precision, require also in choosing the padding that **any two words eligible by balance** with larger row length $r$ have smaller row length above the maximum possible query length in a test involving the larger word and any eligible partner. This follows by bounding the partner word length by $(m+2)^b$ for a word of length $m$, and the minimum eligible length plus two from below by $(m+2)^{1/b}$. Choose the padding exponent for that table larger than ten times the degree of the resulting polynomial bound expressed in the minimum length plus two, increasing $c$ for small lengths. Thus when assigning a pending row all newly encountered peers are ineligible. The comparisons initially scheduled suffice.

Here are details ensuring consistent answers to recursive requests. A partial list of pins is kept with all eligible pair comparisons against each other and short rows fixed by recorded transcripts and agreeing with the labels. At any such point the list admits a completion through $T$. Fill $C$ by equivalence classes, then fill $D$ in increasing order of row length. For a new unpinned word, comparisons with even the **later pinned** words are determined by shorter addresses because of the smaller-row time bound. If an existing or pinned label is forced, use it. Otherwise choose a new label avoiding all pins and short rows as well as previous labels in the table. The number of previous rows in that table through length $r(m)$ is less than $2^{m+1}$, and the number of pins and short rows is $2^{o(n)}$ as bounded below. The capacity suffices.

To justify the filling argument, induct on the number of installed $D$ tables, allowing arbitrary prescribed free bits, and allowing also a locally consistent initial segment of completed rows agreeing with the pins and their comparisons to this segment. It suffices to use the induction at an individual insertion. Suppose the word being inserted belongs to table $j$. Temporarily keep only the tables installed **before** $j$, treating all later table bits, including those of $j$, as free. Prescribe on these free tapes every pinned bit and every bit already filled, as well as the ordinary free bits. The induction hypothesis supplies a completion of those earlier tables preserving the shorter prefix and their pins. Indeed every comparison needed for their constraints on pinned rows is fixed by the recorded transcripts, and comparisons involving a shorter filled row are already fixed by still shorter addresses. The original frozen prefix at the task is preserved.

By the guarantee when $j$ was installed, its test in this provisional completion is an equivalence with the required balance. Its comparisons between pins have the recorded values because **all** pinned bits are preserved, including those in later tables. Its comparisons of the new word with pins or already filled words are fixed by shorter addresses. Hence their answers are consistent with assigning a single label to the new word, and assigning it cannot invalidate earlier fixed comparisons. This proves the induction, starting with no tables. For a row already pinned, keep its prescribed value. The same proof allows a partial batch of equal address length, since all eligible comparisons there query strictly shorter addresses.

Consequently, during the recursive requests, once the comparisons for a pending row have returned, the current pins admit a completion witnessing that the newly recorded comparison values are consistent. The pending row can be added to the pin list by the stated rule. If it inherits a label, all previous occurrences of that label must be eligible partners, by transitivity and balance in the completion. In particular the skipped pairs pose no conflict.

The recursion has bounded depth at this task. Each new recursive call from $D$ takes row length $r$ to below $r^{1/10}$, and recursion stops at $n^4$ starting from at most $n^k$. The number of requests is $2^{o(n)}$. To see this despite comparisons against previous pins, group row lengths into bands with successive endpoints $n^4,n^{40},n^{400},\ldots$ up to $T$. There are polynomially many direct probes. In descending band order, comparisons producing calls to a band must have **both** compared rows in strictly higher bands, by the smaller-row bound for $D$. Each pair is tested at most once, and each test costs at most $T$ probes. Thus squaring the previous count and multiplying by a polynomial a fixed number of times suffices. The $C$ comparisons at the end add at most a further quadratic factor times a polynomial and the short-row count. These estimates apply to every prefix of the interaction and ensure the promised label supply.

## 5. Changing the witness bit

Across the run and all recorded comparisons discard every switch directly queried on $A$, and every exceptional switch for any $B$ row read. The total loss including the first discards in §3 is $2^{o(n)}$, since each $B$ row costs only $O(T^3)$ exceptions. Choose a remaining switch.

If the run accepts, use the base setting. If it rejects, turn on the chosen switch with the corresponding first tables from §3. In either setting all recorded $A,B$ answers agree. The short rows are the same. All $C$ pins therefore respect their pair tests and comparisons to short rows. Keep these pins and complete $C$. All recorded $D$ comparisons still have the same transcripts when the pins are retained. The filling argument of §4 extends them. Thus the chosen prefix through $T$ preserves the entire run. Freeze it. The decision of $M$ on $0^n$ is wrong and cannot be repaired by future extensions.

Taking the union through the tasks gives the invariant inclusions since each successful installation lets a polynomial-time transducer read the appropriate row. Conversely kernels are decidable by comparing outputs. Guessing an $n$-bit word and checking its membership in $A$ recognizes $L_A$ on unary inputs.

The canonization separation follows by the padding argument of [Invariants versus Canonical Forms, §3](https://hexagonmath.org/pdf/2612.00981v2#page=9). For each pair of positive integers $n,d$ use a unary self-delimiting header. Make one class of the anchor with this header and $(n+2)^d$ padding symbols, and all records with the same header and an $n$-bit word in $A$. Use distinct tags for anchors and witness records. Other strings are singletons. Output the header with a common tag on valid records and anchors, and the input with a different tag otherwise. This takes polynomial time with $A$ by capping padding arithmetic at one more than the input length.

For a putative canonizer with tapes $U$ choose $d$ larger than its time exponent. For all sufficiently large $n$, when a witness exists its record of length $O(n+d)$ cannot canonize to the long anchor. The anchor must therefore canonize to a witness record. Without a witness it must return itself. Running the canonizer on the anchor decides $L_A$ in polynomial time since $d$ is fixed and finitely many small answers may be built in. This is a contradiction.

