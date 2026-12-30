# Matching individual witnesses from proofs about lists

The ability to translate a list of distinct witnesses into an equally long list need not specify which output belongs to which input. Even the translations of one-element lists in opposite directions need not be inverses. We construct a bijection from such translations by using only lists discovered from the supplied witness. We then prove cancellation for polynomial expressions in witness sets.

## 1. A uniform threshold criterion

Let $R(x,u),S(x,v)$ be polynomial-time tests with explicit polynomial witness length bounds. Write $R_x$ and $S_x$ for their accepting sets. Use unique encodings of words, pairs and lists, and sort each set of witnesses in shortlex order (length first, then lexicographically). Write $L_R(x,j,A)$ for the open test that $A$ is a strictly increasing list of $j$ members of $R_x$. Include the empty list at $j=0$. Define $L_S$ in the same way.

In the formal statements use the universal first-order version $T=\mathsf{PV}_1$ of Cook's theory, with polynomial-time functions represented by terms. We give both an external algorithmic result and conditions for its proof in $T$. Take a common positive integer bound $K=K(|x|)$ given by a fixed polynomial. The assertions $|R_x|,|S_x|\le K$ mean that neither side admits a list of $K+1$ distinct witnesses. They do not supply the actual cardinalities.

**Theorem 1.** Assume these bounds. The following two conditions are equivalent.

1. There are polynomial-time maps in both directions translating any list of $j$ distinct witnesses on one side into a list of $j$ distinct witnesses on the other, uniformly for $0\le j\le K$.
2. There are polynomial-time maps $f(x,u),g(x,v)$ restricting for every $x$ to mutually inverse bijections between $R_x$ and $S_x$.

If $T$ proves both bounds, then the following conditions are also equivalent.

* There is a single proof in $T$ of
$$
 \forall x,j\ \big(j\le K(|x|)\ \longrightarrow\
 ((\exists A\, L_R(x,j,A))\leftrightarrow(\exists B\, L_S(x,j,B)))\big).
 \tag{1}
$$
* There are terms $f,g$ for which $T$ proves the universal closures of
$$
 \begin{aligned}
 R(x,u)&\longrightarrow S(x,f(x,u))\land g(x,f(x,u))=u,\\
 S(x,v)&\longrightarrow R(x,g(x,v))\land f(x,g(x,v))=v .
 \end{aligned}
 \tag{2}
$$

Even when the bounds are only true on standard inputs, (1) suffices for the external bijections. More generally, correctness on standard inputs only needs the two list translations of condition 1.

**From the proof to list translations.** A forward implication in (1) yields
$$
 T\vdash\forall x,j,A\ \exists B\
 \big((j\le K(|x|)\land L_R(x,j,A))\longrightarrow L_S(x,j,B)\big).
$$
The matrix is open. By [Cook's PV witnessing theorem, slide 12](https://www.cs.utoronto.ca/~sacook/slidesPrint.pdf#page=12), $B$ can be replaced by a term of the input parameters with a proof of correctness in $T$. In brief, Herbrand's theorem for a universal theory gives finitely many term candidates whose disjunction is provable. A conditional term selects the first candidate satisfying the open matrix, with a default on failure. Apply the same argument in reverse. This yields two uniform list translations $F,G$. The uniformity in $j$ matters when the bound grows.

**Converse.** Apply $f$ to every entry of the given list and sort. No two outputs agree since $g$ recovers each input. The same argument in reverse yields condition 1, and yields (1) inside $T$ from (2). It remains to prove that the two list translations yield (2).

## 2. Finding a small table from one witness

Fix $x$ and suppress it in the notation. Distinguish the two sides by tags, even when their underlying strings coincide. Call the vertices of $\{0\}\times R_x$ red and those of $\{1\}\times S_x$ blue. For any set $A$ of vertices let $A_R,A_S$ be its two parts. Apply $F$ to the sorted red list and tag the result blue, and apply $G$ to the sorted blue list and tag the result red. Use the empty output on the empty list. Thus
$$
 |F(A_R)|=|A_R|,\qquad |G(A_S)|=|A_S|.
$$

Start with one valid vertex $z$. Maintain an explicit list $D$ of discovered vertices, initially $\{z\}$. In a trial, give each $a\in D$ the initial row $C_0(a)=\{a\}$. Update all rows simultaneously by
$$
 C_{t+1}(a)=
 \bigcup_{b\in C_t(a)} C_t(b)
 \ \cup\ F(C_t(a)_R)\ \cup\ G(C_t(a)_S).
 \tag{3}
$$
Every set operation returns a sorted list without repetitions. If any output includes a vertex outside $D$, append one such vertex to $D$ and restart the trial from singleton rows. One may always choose the first new vertex in a fixed scan order. If an entire update stays inside $D$ and changes no row, keep that table and stop.

Each restart discovers a fresh accepting vertex. There are at most $N=2K$ trials. In a trial of size $m=|D|$, every row contains its own index, and hence each row can only grow by (3). The sum of the row sizes starts at $m$ and stays at most $m^2$ while the trial stays inside $D$. Each update without escape or stabilization increases this sum. Thus $m^2+1$ updates suffice per trial. All scans, sorts, unions and applications of the two translations have polynomial cost in $|x|+K$. In particular the procedure does not need a test for whether a further witness exists.

### Agreement between trials with different starting points

Call a trial successful if it stabilizes without escape. For two successful trials on $D,D'$, all rows indexed by $a\in D\cap D'$ agree as sets of tagged vertices at every time, repeating a stationary table as necessary. This holds initially. If it holds at time $t$, the common row at $a$ lies inside $D\cap D'$. Every row consulted in its union in (3) therefore agrees in both trials. The two list translations also receive the very same sorted inputs. This proves the induction.

This observation is essential because an initial witness and its eventual mate can discover different ambient lists.

## 3. The matching

Write $C(a)$ for a stationary row in one successful trial. Equation (3) gives
$$
 a\in C(a),\qquad b\in C(a)\ \Longrightarrow\ C(b)\subseteq C(a).
$$
Moreover, $F(C(a)_R)\subseteq C(a)_S$ and $G(C(a)_S)\subseteq C(a)_R$. Equality of the input and output list lengths in each direction implies
$$
 |C(a)_R|=|C(a)_S|.
$$

For a row $A$ appearing in this table put
$$
 E_A=\{a\in D\mid C(a)=A\}.
$$
Every $E_A$ is itself balanced between red and blue. Indeed, $E_A\subseteq A$ by reflexivity. Every $b\in A$ has $C(b)\subseteq A$, and if a row $B$ is contained in $A$ its entire group $E_B$ lies in $A$. Thus $A$ is the disjoint union of $E_A$ and the groups $E_B$ for strictly smaller rows $B\subsetneq A$. Induction on row size now gives balance of $E_A$ by subtracting the already balanced groups from the balanced row $A$.

Match red to blue in each $E_A$ by equal rank in the two sorted lists. Given $z$, return its mate in $E_{C(z)}$. For the reverse call starting at that mate $y$, the common row at $y$ is $A=C(z)$ by agreement of successful trials. Every member of $A$ occurs in both trials and has the same row in both. Since all of $E_A$ lies in $A$, the two calls match exactly the same lists. The reverse call returns $z$.

Untagging gives $f,g$. On the tagged space the rule is a single involution swapping the colors of all valid vertices, and it can fix all invalid inputs. Any bit of the mate is available by composing this term with the bit projection. All bits refer to the same mate.

## 4. Proof inside PV

Here are details of the bounded reasoning in the construction. They are needed because the true finite bound on an accepting set by itself supplies no list enumerating it inside the theory.

Use arrays of words of the specified length bounds with length fields and fixed padding. Take $N$ trials, each with $N^2+1$ updates available, and freeze the state on success. Test for overflow and malformed data before each operation and use a default output on any failed check. With these clocks and explicit caps, the trial procedure defines PV terms on all inputs. In the following argument assume the two no-list bounds and the two universal correctness assertions for $F,G$.

The induction used below is open induction up to a polynomial in input length. One can implement it by induction on notation with a clock word of the required polynomial length. In detail, to establish an open invariant $I(i)$ through $i\le p(|x|)$, use $I(\min(|t|,p(|x|)))$ on the binary notation of $t$ and then substitute a word of length $p(|x|)$. The same method applies with other parameters present. The relevant arrays, including complete histories if retained, have polynomial length.

We spell out the finite verifications to distinguish scans of available data from searches over all potential witnesses.

* A test that every entry of an explicit array passes an open predicate is implemented by a scan returning the first failing index, with a sentinel for success. The update either retains the previous failure or checks the new entry. Induction on the prefix length proves that any returned failure is genuine. For an arbitrary index $i$ at which the test fails, the scan has found a failure by step $i+1$ and retains one thereafter. Hence a successful scan implies the test at any specified entry. Conversely a failed scan supplies a counterexample index. This also handles comparisons of two tables and all bounded nested row and column tests below, by scanning tuples of indices.
* For sets represented by sorted lists, inserting one word at its first possible position either preserves the list on equality or increases its length by one. The entries before and after that position are copied in order. Induction over successive insertions proves the membership rule for union. For a sorted sublist of a sorted list, the positions of its entries in the larger list strictly increase. Induction on positions proves the length inequality, strict if a specified extra entry occurs, by inserting that entry first. Partitioning an explicit list by a test preserves the sum of the two lengths, by the update of the two prefix counts. These proofs also verify sorting distinct words and the count identities for groups of equal rows.
* At the start of each trial, distinctness and acceptance of the list $D$ are checked by the preceding scans. More than $K$ entries of either color would supply a forbidden sorted list by retaining its first $K+1$ entries. Thus both colors have size at most $K$. Induction through each update proves that all current rows are valid subsets of $D$ containing their own indices until an escape occurs. The lists sent to $F,G$ are therefore within the proved bounds. An escape supplies a valid new entry. If $D$ already has $N$ elements, the extra element would again construct a forbidden list. Inside a trial, after $t$ strict updates the sum of row sizes is at least $|D|+t$. After $s$ restarts the discovered list has size $1+s$. These open counter inequalities exclude exhaustion of either clock.
* Given two successful histories as parameters, scan their common indices by comparing the vertex codes, even if list positions differ. The invariant at step $t$ is success of the scan for equal rows at all common indices. The induction in Section 2 proves the step by taking any purported failing index at the next step and applying the previous scan to its index and each child index. Repetition after stabilization satisfies the same row equations.
* In a stationary table the invariant for the induction in Section 3 is that all row groups of size parameter $|A|\le s$ have equal red and blue counts. Check each distinct row once by its first index, and compute its group by scanning row equality. For a row of size $s+1$, partition its entries by those first indices. Each entry is counted once. Each strictly smaller group contributes equal counts by the preceding scan, so the new group does too. This proves the invariant up to $s=N$. Matching positions in equal-length lists and the two-history agreement then give the two inverse identities.

All these invariants are open tests on explicit arrays and terms. The argument uses no induction over a potentially exponential set of strings. This proves the internal direction of Theorem 1.

## 5. Local cost without a global ambiguity bound

There is also an external statement without a polynomial bound on the total number of witnesses. Assume uniform translations on **all** finite distinct lists, running in polynomial time in the instance and the explicit list length in bits. Assume as before that individual witnesses have polynomial length in $|x|$. Use the same restarting trials without the global clock. Each fiber is finite, so the termination and matching arguments still apply.

For a valid seed $z$, let $A_z$ be its stationary row. The set discovered from $z$ is exactly $A_z$. To see this, restrict the successful trial to $A_z$. For each $a\in A_z$, all of its intermediate rows are contained in $C(a)\subseteq A_z$. Thus this restriction is itself a successful trial, as follows by induction in (3). Starting the original search again with $\{z\}$, whenever its discovered set is contained in $A_z$ the rows before escape agree with the corresponding rows of that restricted trial. The first escape, if any, therefore still belongs to $A_z$. Induction over restarts proves the inclusion, and the reverse follows from $A_z$ being a row of the discovered table.

In fact $A_z$ is the smallest domain of a successful trial containing $z$, by agreement on shared indices. The running time per seed is polynomial in $|x|+|A_z|$. Thus polynomially bounded stationary rows suffice for polynomial-time translation even when a whole witness fiber is exponentially large. This local bound concerns the supplied list translators and can depend on their choice.

## 6. Cancellation of polynomial expressions in witness sets

All sets in this section have polynomially bounded cardinality and polynomially bounded element length. Operations use canonical tuple encodings and distinct tags for disjoint unions. Let $d\ge 1$ be fixed and let $B_0(x),\ldots,B_d(x)$ be auxiliary witness sets with polynomial-time tests. Write
$$
 P_x(Z)=\bigsqcup_{i=0}^d B_i(x)\times Z^i ,
$$
where $Z^0$ consists of the empty tuple. The same coefficient sets occur on both sides.

**Theorem 2.** Suppose that given any witness on either side $R_x,S_x$, one can obtain in polynomial time an index $i\ge1$ and an element of $B_i(x)$. Suppose there are uniform list translations both ways for $P_x(R_x)$ and $P_x(S_x)$. Then $R_x,S_x$ have mutually inverse polynomial-time translations on individual witnesses.

The analogous implication holds in PV with proofs of the bounds, the seed condition and the threshold equivalence for the two expressions. A proof of the seed condition may assert existence, since the input witness is available as a parameter for PV witnessing.

**Proof.** Suppose a sorted list $A$ of $j>0$ distinct $R$-witnesses is given. Maintain explicit sets $D_i\subseteq B_i(x)$ of known coefficients. Start with a single supplied coefficient of positive degree. Construct the list of all tagged objects in
$$
 \bigsqcup_{i=0}^d D_i\times A^i .
$$
Its length is $\sum_i |D_i|j^i$. Translate this list to a distinct list of the same length on the $S$ side. If at least $j$ different $S$-witnesses occur among the tuple coordinates, sort them and return the first $j$.

Otherwise, if every coefficient in the output already belonged to its known set, the output could contain at most
$$
 \sum_i |D_i|(j-1)^i\ <\ \sum_i |D_i|j^i
$$
distinct objects. The constant term uses one empty tuple even at $j=1$. The strict inequality follows from the known positive-degree coefficient. So in the unsuccessful case some coefficient is new. Add it and repeat. There are at most $\sum_i |B_i(x)|$ iterations, without needing the exact sizes. The empty input list gives the empty output directly.

All lists have polynomial size since $d$ is fixed. Applying the same procedure in reverse gives the other list translation. Theorem 1 gives the individual bijections. Internally the displayed counts are counts of explicit lists formed by a fixed number of nested loops. In the unsuccessful case the inclusion test compares the translated list with the list formed from the known coefficients and the observed coordinates. The argument in Section 4 verifies the length comparison and the increasing discovery counter. Product and sum bounds follow by projecting a putative overlong list onto its coefficient and coordinate sets, then enumerating the corresponding products of those explicit sets.

Several cases follow at once.

* **Additive cancellation.** A bijection between $R_x\sqcup C_x$ and $S_x\sqcup C_x$ with polynomial-time inverse allows cancellation of $C_x$. Take $B_0=C_x$ and $B_1$ a known singleton. The size of $C_x$ need not be available.
* **Multiplicative cancellation.** A bijection with polynomial-time inverse between $B_x\times R_x$ and $B_x\times S_x$ allows cancellation of $B_x$ when a member of $B_x$ is available from either kind of input witness. No enumeration of $B_x$ is assumed.
* **Fixed powers.** A bijection with polynomial-time inverse between $R_x^d$ and $S_x^d$ gives one between $R_x$ and $S_x$. A list of $j^d$ distinct $d$-tuples must use at least $j$ distinct coordinates. Here the only coefficient needed is a known singleton of degree $d$.

### The cost of an unavailable coefficient

For semantically total singleton factors $B_x$ the universal external assertion of multiplicative cancellation **without** the seed assumption is equivalent to
$$
 \mathsf P=\mathsf{UP}\cap\mathsf{coUP}.
$$

Indeed, let $B_x$ be any polynomial-time verifier's unique accepting set on each input, with polynomial witness length and existence on all inputs. Put $R_x=\{*\}$ and $S_x=B_x$. Duplication and projection give mutually inverse translations between $B_x\times\{*\}$ and $B_x\times B_x$. Cancelling $B_x$ would produce its member from $x$ and $*$ alone. For any language in $\mathsf{UP}\cap\mathsf{coUP}$, tag its unambiguous yes and no witnesses to obtain such a singleton on every input. Reading the recovered tag decides the language.

Conversely, every bit of the padded unique witness and its complement have unambiguous verifiers, since a witness always exists. Under the displayed equality, recover all polynomially many bits in deterministic polynomial time and use the result as the seed in Theorem 2. This last characterization concerns semantic totality. For a proof of totality in PV, the witnessing theorem already supplies the seed.
