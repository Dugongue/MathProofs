# A sharp output exponent for transversal enumeration at every fixed rank under SETH

## 1. Scope and statements

[ProofAtlas #397, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for output-polynomial enumeration of the minimal transversals of arbitrary finite hypergraphs. The unrestricted question has a **conditional negative answer already** by [Kobayashi, Kurita and Wasa](https://arxiv.org/abs/2610.11473) under the Exponential Time Hypothesis. [Elbassioni, Gajjala and Ray](https://arxiv.org/abs/2612.11633) give a matching quasipolynomial scale for duality testing. We do not resolve #397 unconditionally.

This note addresses the cost of the output in the bounded-rank regime. [Mary, Theorem 6.1, Corollaries 6.2–6.3 and Remark 6.4](https://arxiv.org/pdf/2610.28012#page=8) gives a lower exponent $t$ at input rank $2t$ under the Strong Exponential Time Hypothesis (SETH), leaving a gap at rank three. We give a direct reduction with a different use of the polynomial encoding of Kobayashi, Kurita and Wasa. It gives exponent $r-1$ at rank $r$, **including rank three**. The key is to allow a separate failed clause as a witness for each block with several selected assignments. These choices need only be consistent with the actual selected vertices.

Use explicit hypergraphs $G=(V,E)$, with rank the largest **input** edge size. A transversal meets every edge. Minimality is by inclusion. Write $Q$ for the number of minimal transversals, and $|G|$ for the explicit input length. We count deterministic bit operations, allow space polynomial in combined input and output, and require all outputs exactly once followed by termination. The lower bounds also apply without a space restriction. The model allows the polynomial in the input length to depend on the fixed rank.

**Theorem 1.** Fix an integer $r\ge3$. Under SETH, for every real $c<r-1$ there is no algorithm with either guarantee below, even on $r$-uniform hypergraphs.

1. Given $G$ and a list of $s$ distinct minimal transversals, decide whether another exists in time $\operatorname{poly}(|G|)(s+1)^c$.
2. Enumerate all minimal transversals in total time $\operatorname{poly}(|G|)(Q+1)^c$.

Both tasks admit the corresponding upper bounds at $c=r-1$ for rank at most $r$, unconditionally. At $r=3$ the sharp output exponent is therefore two under SETH. In particular SETH excludes polynomial delay already for 3-uniform inputs. Here delay counts the time to the first output, the time between successive outputs, and the time from the last output to termination, also allowing zero outputs. More generally even delay bounded by $\operatorname{poly}(|G|)(i+1)^\delta$ after $i$ outputs is impossible for $\delta<r-2$, by summing the delays. Section 5 attains the indexed delay exponent $r-2$ with output-dependent storage.

For the SAT hypothesis, let $s_d$ be the infimum of exponents $\alpha$ allowing deterministic $d$-CNF satisfiability in time $2^{\alpha n}$ times a polynomial in input length for $n$ variables. We use $\sup_d s_d=1$. This is a hypothesis. The reduction and all combinatorial counting bounds below are unconditional.

## 2. A hereditary family with small forbidden sets

Fix $t=r-1\ge2$ and a fixed clause width $d$. Take a formula on $n$ variables with $m$ clauses. Remove repetitions, so $m=n^{O(d)}$ for large $n$. Handle the empty conjunction and an empty clause directly. We describe the construction for all sufficiently large $n$, handling finitely many other sizes by exhaustive search.

Put
$$
 b=\lceil\log_2(n+2)\rceil^2,\qquad
 q=2^b,\qquad k=\left\lceil\frac{n}{tb}\right\rceil .
$$
Add fewer than $tb$ unused variables to have exactly $k$ blocks of $tb$ bits. Thus $q\ge m$, $k>d$ and $k>r$ for large $n$. Choose distinct field elements $a_1,\ldots,a_m\in\mathbb F_q$. One may construct the field by exhaustive search over monic degree-$b$ binary polynomials and testing for proper factors of degree at most $b/2$, in $2^{O(b)}$ bit operations using the existence of irreducible polynomials of every positive degree over finite fields.

Each of the $k$ blocks has a disjoint vertex set consisting of its $q^t$ possible assignments. Identify the $tb$ bits of a vertex $u$ with the $t$ coefficients of a polynomial $p_u$ of degree less than $t$ over the field, using the same bijection in every block. A vertex **lights** clause $j$ when it makes a literal of that clause in its own block true. Vertices in blocks untouched by the clause never light it.

For $X\subseteq V$, a block is called multiple when it contains at least two vertices of $X$. Declare $X$ independent if for **each** multiple block $i$ there exists a label $j$ satisfying both conditions

* $p_u(a_j)$ is constant over the members of $X$ in block $i$,
* no member of $X$ anywhere lights clause $j$.

Call such a label admissible for $i$. Different blocks can use different labels. Independence is hereditary since restricting a set preserves witnesses for all blocks still multiple.

**Small obstruction lemma.** Every dependent set contains a dependent subset of size at most $t+1$.

Choose a multiple block with no admissible label and two distinct selected vertices in it. Their polynomials agree on at most $t-1$ clause points by the root bound. For each such label choose one further selected vertex witnessing failure. Either it is in the same block and disagrees at that point, or it lights the clause. The original pair and those witnesses leave this block multiple with no admissible label. This proves the lemma.

Take $G$ to have as edges the minimal dependent sets. It has rank at most $t+1=r$. Test all sets of size at most $r$ and all single deletions to construct $G$. With $v=kq^t$ vertices this takes $v^{O(r)}\operatorname{poly}(m,n)$ time, which is $2^{o(n)}$ for fixed $r,d$. The independent sets of $G$ are exactly the sets declared independent above. Complements interchange maximal independent sets and minimal transversals.

## 3. The two types of maximal independent sets

A set using at most one vertex per block is always independent. If it omits a block it can add a vertex there. Otherwise it selects a complete assignment. For a satisfying assignment every clause is lit, so adding a second vertex anywhere is impossible. If clause $j$ is unsatisfied, choose a block untouched by that clause. In that block there are $q^{t-1}\ge2$ assignments giving the same value at $a_j$ as the selected assignment, since evaluation is a surjective linear functional. Add a different one. This makes the block multiple with admissible label $j$. Thus the **maximal** independent sets with no multiple block are exactly the satisfying full selectors.

Here is the crucial bound on all other maximal independent sets. Choose the nonempty set $D$ of multiple blocks of such an $X$, and one admissible label $j_i$ for each $i\in D$. Let $J=\{j_i:i\in D\}$ and let $A_i$ be the vertices in block $i$ that light none of $J$. Fix $j_*$ to be the least index in $J$.

* In each multiple block $i$, record the common field value $z_i$ at $a_{j_i}$. Then $X$ contains **all** vertices in $A_i$ with this value. Adding any missing one preserves every chosen witness.
* In each singleton block $i$, record the field value $z_i$ of its member at $a_{j_*}$. Again $X$ contains all vertices in $A_i$ with this value. Adding another would preserve the previous witnesses and give the new multiple block witness $j_*$. This argument is why even a singleton costs just one field element.
* In an empty block record an empty flag. In fact $A_i$ must then be empty, since any one of its members could be added.

In all cases $X$ is uniquely recovered from the records. There are at most
$$
 B=(1+q+mq)^k
$$
records, since each block contributes an empty flag, a singleton value or a label and value. Generate all records with some multiple block, decode by the two fiber rules, and check their claimed block types, independence and maximality directly. Reject incorrect records and deduplicate, for example with a binary trie on vertex masks. This computes exactly the list of these maximal sets. Its complements give a list $S$ of $s\le B$ distinct minimal transversals. The formula is satisfiable exactly when $S$ is incomplete.

Since $kb=n/t+O(b)$ and $k\log_2(m+2)=o(n)$, the construction of $G,S$ takes at most
$$
 B\,2^{o(n)}=2^{n/t+o(n)}
$$
time. Importantly $|G|=2^{o(n)}$ alone. Listing the additional solutions corresponding to satisfying assignments is never needed during this construction.

## 4. Uniform inputs, decision and total time

To make the input $r$-uniform, take as edges **all** dependent $r$-sets in the construction. Independence agrees with the original rule on sets of size at least $r$, since a small forbidden subset can be extended inside the set to size $r$. Maximality therefore agrees there as well. Delete any records giving smaller maximal sets and explicitly include the complements of all maximal independent sets of size less than $r$ in the new hypergraph. This costs $v^{O(r)}\operatorname{poly}(m,n)$ time and adds at most $v^{O(r)}$ records. No satisfying full selector is lost or added to the list since $k>r$. The same size and time estimates hold.

Suppose the decision algorithm of Theorem 1 exists for some $c<t$. Enlarge $c$ if necessary to a rational in $[1,t)$. Running it on these instances decides $d$-SAT in time $2^{cn/t+o(n)}$ including construction. The bound $c/t<1$ is independent of $d$, violating SETH.

Now suppose the total-time enumeration algorithm exists instead. Choose fixed constants for its time guarantee, enlarging the input polynomial and exponent as needed so the bound is explicit, nondecreasing and $1\le c<t$. Simulate it up to that bound with $Q$ replaced by $s$ (round up). If it fails to terminate in time, report satisfiable. Indeed on an unsatisfiable instance the list is complete and the algorithm must have stopped by the timeout. If it terminates, report satisfiable exactly when it printed more than $s$ sets. This is correct whatever the order of enumeration and even if the first output is delayed until almost the full time bound. Counting outputs adds at most a polynomial factor in $v$ per output, absorbed into $2^{o(n)}$. The same SETH contradiction results. This proves the lower bounds.

## 5. Matching upper bounds

We include a direct exchange argument to fix the exponent in the familiar bounded-rank enumeration method. For earlier incremental algorithms see [Boros, Gurvich, Elbassioni and Khachiyan](https://doi.org/10.1142/S0129626400000251) and the references in [Mary](https://arxiv.org/abs/2610.28012). No novelty of the upper-bound method is assumed.

Enumerate maximal independent sets, returning complements if transversals are requested. Handle a hypergraph with an empty edge by returning no solutions. Start from a greedy maximal independent set and maintain a queue of newly discovered maximal sets, suppressing duplicates by a trie. For a processed set $I$ and $x\notin I$, form on $I$ the hypergraph with edges
$$
 E_x=\{e\setminus\{x\}: x\in e\in E,\ e\setminus\{x\}\subseteq I\}.
$$
For every minimal transversal $T$ of this hypergraph greedily extend $(I\setminus T)\cup\{x\}$ to a maximal independent set and insert it if new. The seed is independent by construction. No vertex in $T$ can return since it has a private edge in $E_x$ meeting $T$ only there. Consequently different $T$ give distinct extensions for this fixed pair $(I,x)$, at most $Q$ in all.

To reach any target maximal set $M\ne I$, take $x\in M\setminus I$. Then $I\setminus M$ hits $E_x$ by independence of $M$, so one of the minimal transversals lies in $I\setminus M$. Its extension strictly increases the intersection with $M$, retaining every previous member of $I\cap M$ and adding $x$. Iteration proves reachability and hence completeness.

For rank at most two each $E_x$ has rank at most one and has at most one minimal transversal, computable directly. The cost is polynomial in the input times $Q+1$. At higher rank use recursion on $E_x$, whose rank is one less and whose input size is polynomial in the original size. There are at most $|V|Q$ calls, each producing at most $Q$ outputs. Induction gives total time $\operatorname{poly}(|G|)(Q+1)^{r-1}$ for fixed $r\ge2$. Trie operations take polynomial time per candidate with standard indexed storage. A timeout at the known total bound with $Q$ replaced by $s$ gives the decision result.

**Delay at the boundary.** Use the queue implementation with bit-cost indexed storage, reporting each solution immediately on discovery. In every recursive enumeration the first $a$ distinct outputs or exhaustion, whichever happens first, take at most $P(|G|)a^{r-1}$ steps for a fixed polynomial $P$ and $a\ge1$. For rank two this follows from the queue bound. For the induction step at most $a$ vertices of the search graph are processed and each recursive call needs at most its first $a$ outputs or exhaustion. Indeed it delivers its outputs one by one, and the first $a$ from any one call map injectively to $a$ parent solutions including any previously seen ones. The same count as for total time proves the assertion. Output and storage operations can be charged polynomial cost per candidate since all indices have polynomial bit length.

Buffer the root outputs. By the time of the $a$th scheduled release simulate up to a cumulative $P(|G|)a^{r-1}$ steps or exhaustion. Release one waiting output, or terminate if the buffer is empty and the simulation exhausted. Thus after $i$ releases the additional work until the next release or termination is at most a polynomial in the input times $(i+1)^{r-2}$ by differencing consecutive powers. This uses polynomial space in the combined input and output lengths.

For the **total** bound alone, one can also avoid indexed storage on a multitape machine. Run search in rounds, extending every known solution each time, and sort and deduplicate all candidates by merge sort after each round. The reachability proof bounds the number of rounds by $|V|+1$. At rank two only polynomially many candidates arise per processed solution. At larger ranks their total is at most $|V|Q^2$ per round, absorbed by the exponent $r-1$. All logarithmic sorting factors are polynomial in $|V|$. Use the same implementation recursively. The delay argument above uses the indexed implementation.

## 6. Maximum minimal hitting set

A consequence is an exact exponent for a second problem. Fix $h\ge4$. For a hypergraph $H$ with $v$ vertices and $m$ edges, testing for a minimal transversal of size at least $h$ has a bound
$$
 (v+1)^{O_h(1)}(m+1)^{h-2}.
$$
Under SETH the exponent $h-2$ cannot be reduced by a fixed positive amount, even allowing arbitrary polynomial dependence on $v$ at fixed $h$.

Here are both transfers for clarity. Write $\operatorname{Tr}(H)$ for the family of minimal transversals, and take hypergraphs reduced by deleting redundant supersets. Then $\operatorname{Tr}(\operatorname{Tr}(H))=H$. Indeed a set hits all minimal transversals just when it contains an edge, as otherwise its complement is a transversal. Reduction of $m$ input edges by pair tests costs at most quadratic dependence on $m$ for the upper bound.

List the minimal transversals $L$ of $H$ of size below $h$ by exhaustive testing of small subsets. If any edge of $H$ fails to be a minimal transversal of $L$, the list $L$ is incomplete by duality. Otherwise ask if the rank-at-most-$(h-1)$ input $L$ has a further minimal transversal beyond $H$. Incompleteness is equivalent in both directions by double duality. This proves the upper bound.

Conversely start with a reduced input $G$ of rank at most $h-1$ and list $S\subseteq\operatorname{Tr}(G)$. The list is complete exactly when $\operatorname{Tr}(S)=G$. Check equality for sets of size below $h$ by exhaustive testing in time polynomial in $|G|$ times $|S|+1$. If equality holds there, a difference occurs exactly when $S$ has some minimal transversal of size at least $h$. Thus an improved exponent for this last test contradicts Theorem 1.

## 7. Verification and boundaries

[Check.py](Check.py) compares the decoded list with exhaustive maximal independent sets in small fields, checks the uniform conversion, and exercises the exchange recursion. These finite checks do not imply SETH or verify the asymptotic statement by enumeration. The input polynomial in the upper bound can grow with $r$. In the lower bound, constructing the small obstructions by subset enumeration also has rank-dependent cost. The fixed-rank theorem supplies no unconditional exclusion of output-polynomial enumeration for unrestricted inputs.
