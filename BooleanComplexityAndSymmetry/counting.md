# Exact signed recovery of noisy unions of hidden cosets

## 1. The question and the result

For a witness verifier, let $W$ denote its set of accepting witnesses. How far can the signed counting methods used for isomorphism extend to verifiers whose witnesses do not form a transporter? We allow several parallel cosets, an unknown subgroup, and adversarial errors in either direction. In the additive case this includes Boolean satisfiability with a promise on the geometry of the satisfying assignments. All statements about recovery are uniform in the subgroup size, which can be exponential.

Use one of the following ambient groups $G$.

* A permutation group on $n$ points, given by generators with the degree charged to the input length.
* The additive group of an explicitly presented finite vector space, with coordinates in an explicit basis over the prime field and the dimension charged to the input length. We allow subgroups linear only over the prime field.
* A quotient of a permutation group by a specified normal subgroup, or a finite group with efficient series coordinates having cyclic or explicitly listed steps as specified in Section 2.

Use unique encodings of elements and fix a lexicographic order. Let $k\ge 1$ and $t\ge 0$ be given in unary or polynomially bounded in the input length. Suppose that membership in $W\subseteq G$ is decidable in deterministic polynomial time. The promise is that some $W_0$ satisfies
$$
 |W\mathbin{\triangle} W_0|\le t,\qquad
 W_0=\varnothing\quad\text{or}\quad
 W_0=\bigcup_{i=1}^s x_iH,\qquad H\le G,\quad 1\le s\le k .
$$
Neither $H$ nor the representatives are given. Normality is unnecessary.

**Theorem 1.** Under this promise there is an exact signed polynomial-time bit procedure for a canonical polynomial-length description of $W$. It gives either the sorted list of all elements or a canonical description of $W_0$ by its full right period subgroup and sorted left cosets, together with sorted lists of insertions and deletions. The rule deciding which description to return is specified below. The procedure also gives every bit of $|W|$, the nonemptiness bit and a witness if there is one. The result holds with an exact signed membership bit in place of deterministic membership and relativizes to a common oracle.

Here a signed bit is a GapP function taking the required value in $\{0,1\}$ on the promise. For families satisfying the hypotheses on every input the decision result is ordinary SPP and the recovery result is in $\mathrm{FP}^{\mathrm{SPP}}$. No claim of Boolean values off the promise is needed. On Boolean formulas take $G=\mathbb F_2^n$. The promise allows polynomially many parallel affine flats of unknown direction, with a polynomial total number of exceptional assignments.

The one-coset setting is motivated by [Arvind and Kurur's group and coset algorithms](https://doi.org/10.1016/j.ic.2006.02.002). The sparse case is related to [Köbler, Schöning, Toda and Torán](https://doi.org/10.1016/0022-0000%2892%2990022-B). We give the complete signed-counting argument rather than assuming a tensor or group isomorphism classification. Two oracle results in Sections 6 and 7 delimit what this approach proves about P versus NP.

## 2. Signed bits and canonical data

We use the usual signed path formulation of [GapP and SPP](https://doi.org/10.1016/S0022-0000%2805%2980024-8). A value is the sum of signs in $\{-1,0,1\}$ over strings of polynomial length with a polynomial-time sign predicate. Polynomial products are implemented by concatenating independent strings and multiplying signs. Exponential sums indexed by polynomial-length strings use one more guessed string. Encodings of variable length have a unique padded form.

For an adaptive deterministic polynomial-time procedure using signed bits, guess the answer transcript. Multiply the output bit by a factor $F$ for every guessed yes and $1-F$ for every guessed no, where $F$ is the signed answer on the query determined by that prefix. Only the correct transcript contributes. Even for a promise, the first wrong answer forces a zero factor, provided all queries on the correct transcript are promised. All transcripts are clocked, and any unused padding is forced to zero. This gives closure under a fixed number of such constructions. We will use it also for a polynomial-length output, one bit at a time.

If a set with a signed membership bit has at most $b$ elements for polynomially bounded $b$, we can recover its sorted list. For any prefix restricting the codes, let $a$ be the number of eligible elements. Sum over strictly increasing tuples of eligible elements of lengths $1\le j\le b$, weighting a tuple by $(-1)^{j-1}$ times the product of the membership bits. This is
$$
 \sum_{j=1}^{b}(-1)^{j-1}\binom aj=[a>0].
$$
Prefix search, excluding elements already reported, gives the list. This includes $b=0$.

We need canonical subgroup codes with polynomial-time validity, order, membership, canonical left coset representative and a polynomial-size generating list. For permutation groups these follow from deterministic [stabilizer-chain algorithms](https://www.cambridge.org/core/books/abs/permutation-group-algorithms/bases-and-strong-generating-sets/C423D50748A56030B37D16F6772D83C1). For clarity, for each point $i$ and each image in its orbit under the subgroup fixing $1,\ldots,i-1$, include the lexicographically least element of this subgroup realizing that image. Successive stripping shows these elements generate the subgroup. To minimize in a left coset $xA$, greedily fix the least possible image of each successive point. The remaining choices are a left coset of the next point stabilizer. Validate a proposed table by rebuilding it from the generated subgroup and checking inclusion in $G$. See also [Hulpke and Linton on subgroup and coset orderings](https://doi.org/10.1145/860854.860892). In the additive case use reduced row echelon bases and reduce representatives at the pivot columns. In all the stated models one can list any polynomial number of distinct subgroup elements up to exhaustion by breadth-first generation, keeping a list of previously encountered elements. Conjugates have generators by conjugating generators.

### Two further ambient group models

For a quotient $G=D/N$ of permutation groups given by generators, encode each element by the least representative of its $N$-coset in $D$. Encode a subgroup by the canonical table of its full preimage in $D$, checking that it contains $N$. Compute orders by dividing preimage orders by $|N|$, generators by projection, membership by lifting and canonical coset representatives by minimizing in the full preimage cosets. These procedures operate on quotient elements, so one corrupted quotient element costs just one unit of the error budget.

For the series model assume a chain
$$
 G=G_1\ge G_2\ge\cdots\ge G_{r+1}=1
$$
with an ordered left transversal $(v_{i,a}:0\le a<m_i)$ for each $G_{i+1}$ in $G_i$, starting with the identity. Each step is tagged in the input. Either the transversal is given explicitly or $G_{i+1}$ is normal in $G_i$ with cyclic quotient and $v_{i,a}=g_i^a$ for a given $g_i$ and binary index $m_i$. Each element has coordinates in the unique normal form $v_{1,a_1}\cdots v_{r,a_r}$. Require polynomial-time multiplication, inversion and access to these coordinates. We do not assume these costs for arbitrary presentations.

Here are details of the subgroup codes. Write $A_i=A\cap G_i$. Work upwards from the trivial subgroup, keeping a generating list for $A_{i+1}$ and the ability to select the lexicographically least element of $xA_{i+1}$. Throughout, elements of $A_i$ with the same $i$-th coordinate constitute one left coset of $A_{i+1}$ whenever that coordinate occurs.

At an explicit transversal step, include the least representative $u_b$ of each occurring coordinate $b$, including $u_0=1$. To verify a candidate list, check its form in $G_i$, increasing coordinate order and minimality modulo $A_{i+1}$. Put $U=\bigcup_b u_b A_{i+1}$. Test $h u_b\in U$ for every listed $b$ and every $h$ among the listed representatives and suffix generators. This is sufficient. Each such $h$ preserves $U$ under left multiplication by inclusion and finiteness. Hence the generated group lies in $U$, since $1\in U$, and the reverse inclusion is immediate. Its intersection with $G_{i+1}$ is $A_{i+1}$. To minimize $xA_i$, choose the $x u_b$ with least $i$-th coordinate and then minimize $x u_b A_{i+1}$. All earlier coordinates are fixed and the $i$-th coordinates are distinct, by the bijection of left coset sets induced by left multiplication within the tail after the fixed prefix is removed.

At a cyclic step let $d_i\mid m_i$ be the positive step of the image of $A_i$ in the cyclic quotient. If $d_i=m_i$, the subgroup is unchanged. Otherwise include the least $u_i\in A_i$ with $i$-th coordinate $d_i$. Check its form in $G_i$, minimality modulo $A_{i+1}$ and verify
$$
 u_i^{m_i/d_i}\in A_{i+1},\qquad
 u_i^{-1}h u_i\in A_{i+1}\quad\text{for every suffix generator }h .
$$
Finiteness makes conjugation preserve the suffix subgroup onto itself. The generated group is a union of exactly $m_i/d_i$ cosets of that subgroup, by the power relation and the cyclic image. Its intersection with $G_{i+1}$ is the suffix subgroup. To minimize $xA_i$, right multiply by a power of $u_i$ reducing the $i$-th coordinate modulo $d_i$, then minimize the remaining suffix coset. This works since right multiplication adds $d_i$ modulo $m_i$ at this position and leaves the prefix unchanged.

In both cases subgroup order follows by multiplying successive indices and membership is reduction to the identity. The least representative at each prescribed coordinate is unique, giving a unique code. Reduction descends once through the chain, and all powers use polynomially many group operations by repeated squaring. The model includes efficiently coordinated polycyclic groups and extensions with a coordinated polycyclic normal subgroup and permutation quotient when efficient lifts and coordinates are supplied. For the latter, lift a point stabilizer chain of the quotient above the normal subgroup. Its indices are bounded by the permutation degree.

## 3. Testing containment without knowing the subgroup

**Lemma 2.** For each candidate subgroup $A$ there is a deterministic polynomial-time list $T_A\subseteq A$, containing the identity, such that for every $x\in G$ and $a_0\in A$,
$$
 xA\subseteq W_0 \quad\Longleftrightarrow\quad x T_A a_0\subseteq W_0 .
$$
The list depends on the chosen generators of $A$ and on $k$, independently of the hidden $H$. There is an explicit polynomial bound $L\ge 1$ on its length uniform over all candidates for the given ambient parameters.

**Proof.** For $W_0=\varnothing$ the assertion holds by nonemptiness of the list. Otherwise put $C=A\cap H$. If $xa$ belongs to a particular left coset $x_iH$, then the elements $b\in A$ with $xb\in x_iH$ are precisely $aC$. Thus the test on $A$ is constant on each vertex of $A/C$, with at most $k$ accepting vertices. This is a set of left cosets even when $C$ is not normal.

Take the canonical generating list of $A$ or its termwise conjugate when testing a conjugate subgroup. The proof works with any supplied generating list within the same length bound and never needs to canonicalize conjugates. Pad the list with identities to a common positive length $m$ polynomial in the ambient parameters. Left multiplication by each generator is a permutation of $A/C$. Make the connected $2m$-regular undirected multigraph with one port for each generator and one for its inverse. The reverse ports are paired by a fixed involution. Loops and repeated neighbors are allowed. Use [Reingold, Theorem 5.4](https://omereingold.wordpress.com/wp-content/uploads/2014/10/sl.pdf#page=15) to form a universal traversal sequence for this consistent port convention for each size $1,\ldots,k+1$, taking the trivial walk for size one. Restart each walk at $a_0C$. For every prefix take the product of its labels as successive left multiplications, including the empty product. These products, with duplicates removed, are $T_A$. The sum of the sequence lengths plus $k+1$ is a suitable $L$. This bound is polynomial and can be determined before any candidate is chosen.

If there are at most $k$ vertices the sequence for the actual size visits them all. If there are more, the sequence for size $k+1$ alone must visit at least $k+1$ distinct vertices. Indeed, suppose it visited only a set $D$ of at most $k$ vertices. Each generator is partially specified on $D$ by the steps taken, reading inverse steps as prescriptions in the forward direction. These specifications are partial bijections. Their underlying undirected edges connect $D$. Some generator has an unspecified outgoing port in $D$, since otherwise $D$ would be invariant under all generators, contradicting connectivity of the original graph. That generator also has an unused incoming port. Insert a directed path between these two ports through all $k+1-|D|$ new vertices. Complete each partial bijection to a permutation on the enlarged set by matching unused sources and targets arbitrarily. The resulting connected graph has the same reverse port convention, and the sequence takes exactly the old walk there. This contradicts universality at size $k+1$. Since at most $k$ vertices accept, the test detects every failure of containment. $\square$

**Corollary 3.** For $|A|>2t L^2$ one can decide $xA\subseteq W_0$ from $W$ by polynomially many membership tests using only deterministic polynomial overhead.

Choose $2t+1$ disjoint right translates $T_A a_j$ in $A$. Each earlier translate forbids at most $L^2$ choices for the next $a_j$, by the equation $u a_j=v a_i$ for $u,v\in T_A$. The first $2t L^2+1$ distinct elements suffice. At most $t$ of the disjoint tests are corrupted. Take the majority of the all-yes indicators on these lists. This is a deterministic majority of actual answer bits, so it also works by the transcript rule when those bits are signed. $\square$

## 4. Canonical unions and short inclusion chains

For a nonempty union $U$ of at most $k$ parallel left cosets define
$$
 P(U)=\{h\in G: Uh=U\}.
$$
This subgroup contains any subgroup used in such a presentation. The set is therefore a union of at most $k$ left cosets of $P(U)$. Encode it by the canonical subgroup code and the sorted distinct canonical representatives of those cosets.

To check a code for $U=\bigcup_i x_i A$, first check all the local canonical conditions. Always $A\le P(U)$. If $h\in P(U)$, then $x_1h\in x_j A$ for some $j$, so $h=r_j a$ with $r_j=x_1^{-1}x_j$ and $a\in A$. It follows that $r_j\in P(U)$. Thus equality $A=P(U)$ is checked by rejecting if any $r_j\notin A$ preserves $U$. To test preservation, check
$$
 x_i r_j(r_j^{-1} A r_j)\subseteq U
$$
for every $i$ by Lemma 2 using the exact membership test for the displayed union $U$. Inclusion $Ur_j\subseteq U$ implies equality by finiteness. The same lemma tests inclusion of any two proposed unions. This proves uniqueness and polynomial-time recognition of the codes.

**Lemma 4.** Whenever two nonempty such unions satisfy $U\subsetneq V$, one has $|V|\ge(1+k^{-2})|U|$.

**Proof.** Write $A=P(U)$, $D=P(V)$ and $C=A\cap D$. A coset $xA$ in $U$ meets exactly $[A:C]$ distinct left cosets of $D$, since $xaD=xbD$ exactly when $a^{-1}b\in C$ for $a,b\in A$. These cosets all occur in $V$, so $[A:C]\le k$. Thus $U$ is a union of at most $k^2$ left cosets of $C$. The set $V$ is also a union of left cosets of $C$ and must have at least one more. $\square$

Every $k^2$ strict steps at least double size, by the binomial theorem. Hence for $|G|\le 2^q$ every chain has at most $1+k^2q$ members. We may take $q$ to be a polynomial bound on the bit length of a fixed-length element code.

## 5. Proof of Theorem 1

Set $B=k(2t L^2+1)$. Consider the poset of all canonically encoded nonempty unions of at most $k$ parallel cosets, of size at least $B$, contained in $W_0$. Each constituent coset has size at least $2t L^2+1$. Thus Corollary 3 recognizes the containment condition from $W$. All other conditions and strict inclusions use Section 4. With signed membership, the predicates used to recognize chains have exact signed bits.

The poset is empty if $|W_0|<B$, and otherwise has the unique greatest element $W_0$. For any polynomial-time bit $f$ on codes, form the signed sum
$$
 \sum_{\ell=1}^{1+k^2 q} (-1)^{\ell-1}
 \sum_{U_1\subsetneq\cdots\subsetneq U_\ell} f(U_1),
$$
where the inner sum runs over chains in this poset. This is GapP by the polynomial bound on code lengths and Lemma 4. In a nonempty poset, append the greatest element whenever missing, or remove it whenever present and the chain has length at least two. The paired terms have opposite signs and the same first element. Exactly the singleton chain of the greatest element survives. In the empty poset the value is zero.

Using $f=1$ gives the regime bit. In the large regime the bits of the code give the entire $W_0$. The regime and, in the large case, this particular $W_0$ are determined by $W$ because every promised explanation yields the same tests and hence the same poset. Recover $W\mathbin{\triangle} W_0$ by the sparse list procedure with bound $t$, and label each edit by membership in $W$. In the small regime recover $W$ directly with bound $B+t$. This proves the canonical description claim for the fixed parameters.

A coset count times a subgroup order, adjusted for insertions and deletions, gives the exact cardinality. If a witness is requested, one can use the first insertion or search the first $\min(t+1,|W_0|)$ distinct elements of $W_0$ in a fixed enumeration, discarding deletions. Small lists are immediate. Each operation uses a fixed number of layers of the signed constructions in Section 2. This proves the theorem. $\square$

The cancellation uses the first member of a short chain and a unique maximum. In particular a direct sum over all subgroup presentations of $W_0$ would give uncontrolled multiplicities. The method does not supply a polynomial-time way to evaluate an arbitrary signed sum.

## 6. A limit for larger error budgets

**Theorem 5.** For any recursive integer bound $t(n)$ that is not polynomially bounded, there is a recursive oracle $O$ such that the row
$$
 W_n=\{x\in\mathbb F_2^n: x\in O\}
$$
is empty or the whole space with at most $\min(t(n),2^{n-1})$ deletions for every $n\ge 1$, while the unary language of nonempty rows is in $\mathrm{RP}^O\cap\mathrm{NP}^O$ and outside $\mathrm{SPP}^O$. A separate example with no errors is obtained by allowing a non-polynomially bounded recursive number of cosets of the zero subgroup, with the conclusion $\mathrm{NP}^O\setminus\mathrm{SPP}^O$.

**Proof.** Fix all other rows. For a clocked signed machine on $1^n$ with at most $q(n)$ queries on each path, its gap is a multilinear polynomial of degree at most $q(n)$ in the $N=2^n$ row bits. Expand path transcripts as products of queried bits or their complements and multilinearize on the Boolean cube. Averaging this polynomial over strings of weight $w$ gives a rational polynomial $p(w)$ of degree at most $q(n)$, since a degree-$j$ squarefree monomial has mean $\binom wj/\binom Nj$.

Write $b=\min(t(n),2^{n-1})$. Correctness on every allowed row requires $p(0)=0$ and $p(w)=1$ at every integer $N-b\le w\le N$. The latter gives $b+1$ roots of the nonzero polynomial $p-1$. For $b\ge q(n)$ this is impossible. With a bound $k(n)$ on singleton cosets use instead the roots $1,\ldots,\min(k(n),N)$, choosing a length where their number exceeds $q(n)$.

Enumerate polynomially clocked signed machines. At each stage choose a fresh length above all frozen lengths meeting the indicated inequality. Set all other as yet unspecified rows through the maximum of that length and the clock bound to empty. Choose a permitted failing row and freeze the whole initial segment. The finite search exists by the polynomial argument and is effective, so the resulting oracle is recursive. A nonempty dense row is detected by a uniform sample with probability at least $1/2$, and either example has the obvious nondeterministic witness. $\square$

This obstruction is to uniform relativizing recovery with a larger budget. It says nothing against a proof using the syntax of a specific family of verifiers.

## 7. A single flat versus bounded numbers of accepting paths

**Theorem 6.** There is a recursive oracle $O$ for which every row $W_n$ is empty or a single affine flat in $\mathbb F_2^n$. Its unary nonemptiness language lies in $\mathrm{NP}^O\cap\mathrm{SPP}^O$ and has a verifier with zero or a power of two accepting paths. Yet it is outside randomized bounded-error polynomial time with direct $O$-access and any fixed finite tower of total, polynomially bounded accepting-path counts relative to $O$.

In this statement each level is a fixed finite family of polynomial-time nondeterministic machines. On a query string the answer is the exact number of accepting paths, in binary. A machine can ask lower levels and the base oracle adaptively. Its count must be bounded by a fixed polynomial in its input length **on every input**, for the final oracle. This includes ordinary total unambiguous decision oracles and their fixed finite iterations. The totality condition matters. For the distinction from loose access to promise problems see [Hirsch and Sokolov, Section 2](https://eccc.weizmann.ac.il/report/2014/050/download/#page=4).

**Proof.** Fix a proposed tower of depth $d$, a top randomized machine and clocks and count bounds. Work at input $1^n$ with all relevant oracle bits fixed except the $n$-th row. There are polynomial upper bounds on the lengths of all relevant queries at each level by composing the clocks down the finite tower. Include every input string at each level up to the corresponding bound, increasing the lower-level bounds to include all their subqueries. Write $q=q(n)\ge 1$ for a common polynomial upper bound on clocks and claimed path counts in this finite range. First suppose that all claimed bounds hold throughout this range for every allowed choice of the varying row.

Fix an ambient affine flat $J$ of dimension $m$ in the varying row. Let $E$ be empty or an affine subflat of $J$. Let $F$ be a uniformly random affine $s$-flat of $J$ containing $E$, where $0\le s\le m$ and $\dim E\le s$ when $E\ne\varnothing$. We compare oracle answers when the varying row is $E$ and when it is $F$.

For any fixed query at level $i$ or lower, the probability of a different answer is at most
$$
 \epsilon_i(m-s),\qquad
 \epsilon_i(r)=(3q^2)^i\,2^{-\lfloor r/2^i\rfloor}.
$$
Level zero consists of direct oracle queries. For a point of $J\setminus E$ the chance of inclusion in $F$ is $2^{s-m}$ for empty $E$, and otherwise is
$$
 \frac{2^s-|E|}{2^m-|E|}\le 2^{s-m}.
$$
This follows by affine symmetry. Points in $E$ or outside $J$ cause no change. This proves the base case, including $E=J$ by constancy.

For the induction, an accepting path is identified by its canonical sequence of nondeterministic choices, with unused padding forced to zero. For any fixed choice string, the remaining test is deterministic. If acceptance changes, some answer to a lower query on the old run must have changed. The first discrepancy argument handles adaptivity. At $E$ there are at most $q$ accepting strings for the given level-$i$ query, so the chance that any is lost at $F$ is at most
$$
 q^2\epsilon_{i-1}(m-s).
$$

To bound gains, put $c=s+\lfloor(m-s)/2\rfloor$. Choose $C$ a uniform $c$-flat of $J$ containing $E$, then $F$ a uniform $s$-flat of $C$ containing $E$. The marginal of $F$ is as before and the conditional law of $C$ given $F$ is uniform among $c$-flats of $J$ containing $F$. Indeed all nested pairs have equal weight by transitivity of the affine transformations preserving $E$, with the full affine group for empty $E$.

* Given $F$, with probability at most $q^2\epsilon_{i-1}(m-c)$ some string accepted at $F$ fails at $C$. This uses induction with base $F$ in ambient $J$.
* Given $C$, fix its at most $q$ accepted strings. With probability at most $q^2\epsilon_{i-1}(c-s)$ any of those strings has different acceptance at $E$ and $F$, by induction in ambient $C$ applied to the queries on its run at $E$.

Any string gained from $E$ to $F$ triggers at least one of these events. Adding the loss and gain bounds gives at most
$$
 3q^2\epsilon_{i-1}(\lfloor(m-s)/2\rfloor)=\epsilon_i(m-s).
$$
A change in the count requires a change of accepted strings. This proves the induction.

Now take $J=\mathbb F_2^n$, $E=\varnothing$, $s=0$. Thus $F$ is a uniform singleton. For any fixed random tape of the top machine, only its at most $q$ queries on the empty-row run need be considered. Its probability of changing output under the random singleton is at most $q\epsilon_d(n)$. Averaging also over the tape, the absolute difference between its acceptance probability on the empty row and its mean acceptance probability on singleton rows is at most that quantity. For all sufficiently large $n$ it is less than $1/3$. Correctness with error at most $1/3$ on all these rows would force a difference of at least $1/3$.

Finally enumerate all finite descriptions with polynomial clocks and claimed polynomial count bounds. At a fresh sufficiently large length, fix all other unassigned rows through the entire relevant range to empty. If any allowed $n$-th row violates a claimed count bound on one of the finitely many included inputs, choose it. The violation is permanent since every possible lower query is frozen. Otherwise the preceding argument supplies a row on which the top machine fails. Freeze that choice and advance beyond the frozen segment. Each stage is effective by finite enumeration, so the oracle is recursive. The upper bounds follow from Theorem 1 with $k=1,t=0$ and the witness count of an affine flat. $\square$

## 8. What remains for P versus NP

The signed cancellation in Theorem 1 gives an exact bit even for exponentially many witnesses. Theorem 6 blocks a relativizing replacement of that step by a fixed finite hierarchy of globally few accepting paths, including deterministic polynomial time as a special case. Theorem 5 limits a different strategy of extending signed recovery to general NP verifiers just by increasing the number of exceptional points. Neither theorem produces an unrelativized lower bound. A deterministic polynomial-time decision procedure for general circuit satisfiability, or a proof that none exists, remains missing.
