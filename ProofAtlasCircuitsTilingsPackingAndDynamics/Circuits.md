# Partial formula minimization and depth-four circuits

## Statement and prior work

A partial Boolean table of length $N=2^q$ has entries $0,1,*$. Agreement means correctness at every defined input. A circuit has AND and OR gates of unbounded fan-in with input literals of either sign. A formula is a tree, measured by literal leaves, equivalently up to constants by its wires when unary gates are suppressed. In particular the circuit gate measure is different from the formula leaf measure.

**Theorem.** The following partial-table minimization problems are NP-hard under randomized polynomial-time many-one reductions with one-sided error. Yes instances always map to yes instances. On no instances soundness holds with probability $1-o(1)$.

* Minimum gate count in depth at most four.
* Minimum wire count in depth at most four.
* Minimum formula leaf count in depth at most four, and in unrestricted De Morgan formulas, including binary formulas.

More precisely, for some constants $\kappa,\omega>0$, a satisfiable input admits an agreeing object of size at most the supplied threshold $s$. On an unsatisfiable input even objects of size $s(\log N)^\kappa$ agree on at most a fraction $1/2+(\log N)^{-\omega}$ of the defined entries, with the stated probability. The negative side allows arbitrary depth and the respective size measure. Every fixed depth bound at least four is therefore covered. The formula construction also proves the result for unbounded-depth formulas of gates from any fixed finite bounded-arity basis containing AND, OR and input negations.

These are the randomized versions of [Hirahara's Problems 6 and 8](https://wiki.simons.berkeley.edu/doku.php?id=mc23:list-of-open-problems) and include the gate model of [ProofAtlas 490, edition 36 status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). [Werby, Theorems 1.1 and 1.3](https://hexagonmath.org/pdf/2612.07651v1#page=2) already gives randomized hardness starting at depth five for gates and six for AND/OR wires. His [Section 7](https://hexagonmath.org/pdf/2612.07651v1#page=10) asks about smaller depths. Our proof uses his source and several ingredients explained in [Tables](Tables.md). The direct product over a separate input selector permits the first level to read both the selector and the address mismatch terms. For formulas a second issue is the cost of copying subformulas. We trade the constant in a probability exponent for a short parity and encode the selector differently.

The [projection game argument](DepthThree.md) gives arbitrary fixed gaps at depth three in both circuit measures. The [regularized construction](Regular.md) strengthens this to growing gaps and formulas. No deterministic NP-hardness conclusion or exact minimization theorem for total tables is drawn.

## 1. Addressing a copy-independent row

Use all notation and the construction of [Tables](Tables.md). Choose $\tau=\xi=\alpha/8$, using the tunable walk length so $2^{D(K+1)}\le\Delta^\xi$. The number $R$ of copies is a power of two with $B\le R<2B$, where $B=\theta\lambda$. In particular $\log R=\Theta(\Delta)$.

On a yes instance choose a witness set of variables of weight at most $\theta$, and select one witnessed term per DNF. This choice is common to all copies. Use a rectangular Boolean array whose columns are the $R$ independent copies. Its rows are indexed by pairs consisting of a witness variable $v$ and an $r_v$-bit table address for $v$. There are at most
$$
 \sum_{v\text{ in witness}}2^{r_v}\le 2B
$$
rows. The array entries are hardwired into the agreeing circuit. They are not extra inputs.

For a location among the $D$ letters of the selected term and one of the $K$ walk steps, the row requested on $(j,z,x)$ is independent of the copy selector $b$. For **each candidate row** $a$, the predicate that this request differs from $a$ has a DNF on $(j,z)$ with
$$
 L=O\!\left(\nu(1+\max r_v)\,2^{1+(K-1)\max d_v}\right)
$$
terms of length $O(\log l)$ on valid indices. To see this, split by $j=j_0$. Either the variable is wrong, or a mismatch occurs in at least one address bit. A bit uses at most one initial seed coordinate and the indicated choice bits. Enumerate the assignments causing a mismatch, adjoining the index literals. In particular $L\log l=o(R/\log R)$ by the polynomial choice of $\lambda$ and $(K-1)\max d_v=O((\log\Delta)^2)$. Each required masked bit of $x$ or its complement likewise has a DNF of at most $\nu$ terms selected by $j$.

For a sign $e\in\{0,1\}$ the predicate that the lookup returns $e$ is
$$
 \bigwedge_a \left( [\text{requested row}\ne a]\ \vee\
             [b\text{ belongs to the columns with value }e\text{ in row }a]\right).
 \tag{1}
$$
Exactly one row has a false mismatch. Each clause is an OR of ANDs, as verified below. The desired label is the XOR of $m=D(K+1)$ bits consisting of the $DK$ lookups and $D$ masked bits, by parity in the chosen term. Use the OR over odd patterns of an AND testing the specified signs. For each lookup that AND absorbs the outer AND in (1). Each masked bit is used directly as an OR of ANDs. This gives, from inputs up, AND, OR, AND, OR.

## 2. Three different counts

**Gates.** Take $b$ in binary. Precompute $R$ equality gates, one per selector value. For a row test, the selector part in (1) is the disjunction of a subset of those gates. All mismatch terms can be shared by testing both polarities of each address bit under each index guard, for each of the $DK$ requests. Include also the variable mismatch guards themselves. The total number of bottom gates other than equality gates is $O(DK L+D\nu)=o(R)$, since a given bit mismatch term is independent of the rest of the candidate row. The next level uses at most $4DK B+2D$ gates for the signed clauses and masked bits. At the top there are at most $2^m+1$ gates. Hence the size is $O(DK R)$.

**Wires.** Let $k$ be the largest power of two at most $(\log R)/4$, for large $l$. Represent $b$ by its strip number in binary among $R/k$ strips, and by a vector of length $k$ with just one bit set for its position. Invalid vectors are undefined. This keeps $q=\Theta(\Delta)$. In each strip precompute for every subset of positions the AND testing the strip and requiring all excluded position bits to be zero. On valid vectors this is exact. The bank costs $O((R/k)2^k\log R)$ wires. Every subset of the $R$ selectors now costs at most $R/k$ incoming wires at the OR in (1).

Even if copied for each row, all mismatch terms for one row cost $O(L\log l)=o(R/\log R)$ wires. The signed row tests therefore use $O(DK BR/\log R)$ wires. The bank cost is smaller since $2^k\le R^{1/4}$. The top two levels contribute $O(2^m(DK B+D+1))$ wires, also smaller. Total size is $O(DK BR/\log R)$.

**Formula leaves.** Use the strip representation again. Inline the tests instead of sharing them. Every row clause has a DNF of leaf size $O((R/k)\log R+L\log l)=O(R)$. Each signed lookup has size $O(BR)$. Copying all signs needed for each odd pattern gives a formula with
$$
 O(2^m m BR)=O(\Delta^\xi m BR)
$$
leaves. Conversion to binary AND/OR trees costs no extra leaves and gives the unrestricted formula statement.

In each case use a sufficiently large fixed integral constant times the indicated bound as the public threshold, rounding up. These are polynomial-time computable from the source parameters without the witness, using the integer $2^m$ in the formula bound. The statements are asymptotic. Finitely many initial lengths may use a fixed decision table and fixed positive and negative instances. For example take a one-bit projection and a sufficiently long fixed Boolean table with agreement near one half against the finitely many allowed small objects, with threshold one. Such a table exists by the same description count as below and the independent bit tail bound.

## 3. Soundness

For $q=\Theta(\Delta)$ inputs the following log-cardinality upper bounds hold.

| Resource | Bound |
|---|---|
| $S$ AND/OR gates | $O(S^2+Sq+\log(q+2))$ |
| $S$ wires | $O((S+1)\log(S+q+2))$ |
| $S$ formula leaves | $O(S\log(q+2))$ |

For gates, use topological order, a type bit and a subset of all earlier signals and literals per gate. Repeated inputs can be dropped. For wires, remove irrelevant gates and empty inputs by simplification and list the wires. For formulas, encode the ordered tree with parentheses, its internal gate types and its literal labels. Unary gates may be suppressed or composed along every unary chain with constant overhead. The gate and wire counts also work for arbitrary symmetric gates with distinct input sources per gate in the gate model, and with repetition charged per wire in the wire model. The truth table as a function of Hamming weight takes fan-in plus one bits.

Take for example $\kappa=\alpha/8$ and $\omega=\alpha/16$. In the three cases substitute $S=\lceil s q^\kappa\rceil$ above. Using $R=\Theta(B)$ and $m=O(\log\Delta)$ the respective bounds divided by $RB$ are at most
$$
 O(m^2\Delta^{2\kappa}),\qquad O(m\Delta^\kappa),\qquad
 O(m\Delta^{\xi+\kappa}\log\Delta).
$$
Each is $o(\Delta^{\alpha-\tau})$. Section 3 of Tables now proves soundness because $\Delta^{-\tau}\le q^{-\omega}$ for large inputs. The length $N=2^q$ is polynomial in $l$, even with the additional selector and its redundant encoding. The yes circuit works for every choice of random bits.

The same proof applies to monotone partial-table minimization if one encodes every input bit by a pair consisting of the bit and its complement, leaving inconsistent inputs undefined. The yes object reads the literal as a positive input. For the no side restrict any opponent to the paired code, obtaining a predictor of the original type at no extra resource cost. The extra constant in $q$ is harmless.

## 4. Total tables at any fixed positive error below one half

Fix a rational $0<\delta<1/2$. Consider minimization with error **at most** $\delta$ on a uniform total truth table. The same three hardness statements for ordinary circuits and formulas hold with a polylogarithmic size gap at this same fixed error and one-sided reduction error. Simply filling undefined entries by independent bits would only give high-probability completeness.

First require a fixed number of additional guard bits to be zero on defined entries. The defined fraction $\rho$ is known exactly, independently of all table bits. It is $\rho_0$ of Tables times the fraction of valid selectors and the guard probability. Thus $\rho\ge l^{-O(1)}$. Choose the number of guards depending only on $\delta$ so $1-\rho>2\delta$. Use a new binary prefix to select an active dyadic fraction $p$ with
$$
             (1-\rho)/2<\delta/p<1/2-\rho/4 .
$$
The interval $(2\delta/(1-\rho/2),2\delta/(1-\rho))$ has length at least $\delta\rho$ and lies in $(0,1)$. Use $O(\log l)$ prefix bits and take the active event to be an initial interval. It has a CNF of $O(\log l)$ clauses by binary comparison with a constant. Zero out the circuit off this event by inserting those clauses in every odd-pattern AND. Each such OR of literals can be wired at the second level. The added size, even after copying, is polynomial in $\Delta$ and is absorbed by the same bounds.

Use additional ignored bits to repeat the input space and one last bit $u$. Off the active event output zero. Within the active event, on defined inputs use the true label for both values of $u$. At every other active input choose a fresh independent fair bit for $u=0$ and its complement for $u=1$, using a separate choice for each setting of all other bits. The agreeing yes object ignores $u$ and the repetition and guard bits. Its exact total error is $p(1-\rho)/2<\delta$.

On the no side first enforce the partial-table soundness event simultaneously for all restrictions obtained by fixing the new coordinates in any small candidate. This uses the same count, since the enlarged input length is still $\Theta(\Delta)$ and the number of restrictions increases the logarithm of the count by $O(\Delta)$. On the active defined region each candidate has error at least $3/8$ for all large inputs. Conditional on the partial table, the expected error on the remaining active region is one half. For each fixed candidate the errors summed per complementary pair are independent across pairs and bounded by two. By Hoeffding, the probability of a downward deviation of $\rho/16$ as a fraction of all active inputs is at most $\exp(-c\rho^2 L_{\rm act})$ with $L_{\rm act}$ the number of active inputs. By adding a sufficiently large fixed multiple of $\lceil\log l\rceil$ repetition bits, $\rho^2 L_{\rm act}$ dominates the polynomial log-count of candidates. Thus with probability $1-o(1)$ all candidates have total error at least
$$
 p\left((1-\rho)/2+3\rho/8-\rho/16\right)
 =p(1/2-3\rho/16)>\delta .
$$
Only the size gap is polylogarithmic. The separation between the error rates can shrink with input length.

## Scope

The construction needs no general theorem for packing independent functions into a formula. Selection is part of the input, and its encoding is part of the reduction. Invalid selectors can be left undefined in the partial problem. The completion argument spends positive error on the undefined region. It gives no zero-error total-function theorem.
