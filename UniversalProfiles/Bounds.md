# Countable circuit meets are coanalytic-complete and admit arithmetic selection

Work with arbitrary binary languages in the product topology. Use either bounded-round nonuniform $\mathrm{NC}^1$ or nonuniform $\mathrm{TC}^0$ oracle reductions. At input length $m$, one positive integer budget $k$ allows $(m+2)^k$ inputs, gates and wires in total, counting ordered query wires. The first model has binary Boolean gates, constants, negation and oracle gates with depth at most $k\lceil\log_2(m+2)\rceil$ and at most $k$ oracle gates on any path. The second allows unbounded AND, OR and majority at depth at most $k$. A reduction uses a common budget over all lengths, with no uniformity requirement. Degrees are mutual reducibility classes.

**Theorem 1.** Given a sequence of languages, each of the following is $\boldsymbol{\Pi}^1_1$-complete.

* Their degrees have a greatest lower bound.
* Their common lower cone has a countable cofinal subset.
* The set of all representatives of common lower degrees is $F_\sigma$.

In each case the lower bound holds with all but one upper language fixed and computable, using the same reduction in both orders. The effective analogues on uniformly computable families are lightface $\Pi^1_1$-complete. The tests are on sequences of representatives. Completeness uses continuous reductions from zero-dimensional Polish spaces, or computable many-one reductions for index sets.

**Theorem 2.** Despite this complexity, whenever the meet exists it has a representative truth-table reducible to the **first Turing jump** of the input sequence. The finite advice may depend on the sequence. Without advice there is a single total operation computable from the third jump which selects a representative whenever the meet exists. Thus the selector extends to a Borel map on the full input space. It need not recognize its success.

**Theorem 3.** The representative set of every common lower cone is either $F_\sigma$ or $\boldsymbol{\Pi}^0_3$-complete. In the latter case the test that every row of a binary array is finite reduces to membership by a continuous injection. If the cone lacks countable cofinality its cofinality is at least $\operatorname{cov}(\mathcal M)$, the least size of a cover of Baire space by meager sets.

The main step is to turn the possible real quantifier over generators into a choice of **one finite budget prefix**. This closes the existence upper bound left open in [A projective jump for countable circuit meets](../RankGeometry/Orders.md). That theorem supplies our hardness family. Sections 1–3 below also apply to unrestricted polynomial-size reductions, where the sharper finite-determination theorem there makes existence Borel.

## 1. The tree of finite budgets

Write $H=(H_i)_{i\ge0}$ for the input. Let $D_k(Y)$ denote all languages reducible to $Y$ with budget $k$, and put
$$
 I=\bigcap_i\bigcup_k D_k(H_i),\qquad
 K_s=\bigcap_{i<|s|}D_{s(i)}(H_i)
$$
for finite strings $s$ of positive integers, including the empty string. All these sets contain the empty language. Each $K_s$ is a product over lengths of finite sets of truth tables. Which tables are allowed at a given length depends effectively on finitely many input bits, since the number and size of circuits are bounded and query lengths are bounded. The allowed sets contain the zero table. In particular one can change any selection of lengths to zero.

Call $s$ **good** if $K_s\subseteq I$. This means exactly
$$
 \forall i\ \exists k\quad K_s\subseteq D_k(H_i).
 \tag{1}
$$
Indeed, if no budget suffices at one $i$, choose tables at successive strictly increasing lengths failing successively larger budgets there. This is possible past any finite cutoff since a sufficiently large budget can hardwire every table through the cutoff. Take zero elsewhere. The resulting member of $K_s$ fails to reduce to $H_i$. The same argument works with any single target $Y$ in place of $H_i$. At fixed budgets the inclusion is closed, with violations witnessed by one table at one length. Thus goodness is $\Pi^0_3$ relative to $H$ in the effective notation.

The strings that are not good form a tree $T_H$. If this tree is well founded, then
$$
 I=\bigcup_{s\ {\rm good}}K_s.
 \tag{2}
$$
Indeed every member has an infinite sequence of witnessing budgets, which must encounter a good prefix. This proves the $F_\sigma$ bound.

Conversely let $b$ be an infinite branch. For each $n$ choose $i_n$ witnessing failure of (1) for $s=b\upharpoonright n$. For each pair $(n,j)$ in a fixed enumeration choose a fresh increasing length and an allowed table from $K_{b\upharpoonright n}$ there failing budget $j+1$ from $H_{i_n}$. Given a binary array, put that table on its length when the corresponding bit is one, and zero otherwise. This is a continuous injection since the chosen tables are nonzero. If every row is finite, for each $i$ only finitely many chosen tables come from rows $n\le i$, and every later row respects budget $b(i)$ from $H_i$. Hardwire the exceptions. If row $n$ is infinite, the language fails every budget from $H_{i_n}$. Row finiteness is $\boldsymbol{\Pi}^0_3$-complete by [the array argument](../IntrinsicUniversality/Degrees.md), §4. The matching upper bound is immediate from the definition of $I$. Thus $I$ is $F_\sigma$ exactly for well-founded $T_H$.

## 2. Absorption of whole products

For strings $s,t$ put
$$
 B(s,t)\quad\Longleftrightarrow\quad
 \exists l\ \exists W\in K_s\quad K_t\subseteq D_l(W).
 \tag{3}
$$
At fixed $l$ the conditions on $(H,W)$ are closed by the finite-table tests. Quantifying over the compact language space preserves closedness. Effectively, emptiness of the possible $W$ is witnessed by a finite collection of inconsistent clopen tests, so $B$ is $\Sigma^0_2$ relative to the input. If $s$ is good and $B(s,t)$ holds, then $t$ is good by transitivity.

**Finite certificate criterion.** A meet exists exactly when $T_H$ is well founded and
$$
 \exists s\ \bigl(s\text{ good}\ \land\
 \forall t\ (t\text{ good}\ \Longrightarrow B(s,t))\bigr).
 \tag{4}
$$
If $Z$ represents a meet, $I=\bigcup_kD_k(Z)$ is $F_\sigma$, so the tree is well founded. By (2) some good $K_s$ contains $Z$. For every good $t$ all members of $K_t$ reduce to $Z$ with one common budget by the table argument of §1. This gives (4).

Conversely, take one witness $W$ per successful pair $(t,l)$ in (3) with the chosen $s$, and zero for unsuccessful pairs. Their tagged union $Z$ belongs to $I$. Indeed number these languages $W_j$ starting at one and use the tag $1^j0$ before the input. At total length $m$ run the at most $m$ possible suffix circuits in parallel, then select by the prefix. For each fixed $i<|s|$ all suffix circuits use budget $s(i)$ from $H_i$. To justify membership for **all** $i$, use (1) for the good $s$: for every $i$ a single budget works for every $W_j$. The parallel circuits have polynomial size with logarithmic depth and bounded oracle rounds, or constant depth in the threshold model. Each $W_j$ reduces to $Z$ by supplying a fixed tag. Thus (2) and (4) give $I=\downarrow Z$.

The tree has arithmetic membership relative to the input. Well-foundedness is coanalytic, and (4) is arithmetic. This proves the existence upper bound.

## 3. Uniform selection and cofinality

With $s$ fixed, the tagged language in §2 is uniformly truth-table reducible to $H'$. For each pair $(t,l)$ take the lexicographically first permissible $W$, or zero if none exists. For any desired prefix length, ask about nonemptiness of every section extending a prefix of that length. These are finitely many nonadaptive jump questions by the compactness argument following (3). The answers give the first permissible prefix or the zero default. Use a fixed computable ordering of binary words in which to read prefixes. The same procedure on a requested tagged input gives its bit.

Without advice the predicate on $s$ inside (4) is $\Pi^0_4$ relative to $H$. Indeed the disjunction of failure of goodness of $t$ with $B(s,t)$ is $\Sigma^0_3$. Thus failing strings can be enumerated from $H'''$. At length $m$ choose the first string not yet rejected after $m$ steps of this enumeration and use the preceding construction for this string. This defines a total operation even on inputs without a meet. Whenever a certificate exists the chosen string eventually stabilizes to the first one. Changing finitely many tables preserves degree, proving Theorem 2.

For countable cofinality replace (4) by
$$
 \forall t\ (t\text{ good}\ \Longrightarrow\
 \exists s\ (s\text{ good}\ \land\ B(s,t))).
 \tag{5}
$$
Together with well-foundedness this suffices, since one witness per good $t$ is cofinal by (2). We show that even a cofinal family of size less than $\operatorname{cov}(\mathcal M)$ forces these two conditions. Choose a family $\mathcal W$ of representatives of such a cofinal family. Then
$$
 I=\bigcup_{W\in\mathcal W,\ l\ge1} D_l(W).
$$
This is still fewer than $\operatorname{cov}(\mathcal M)$ closed pieces, since Baire space is not meager in itself.

If the tree has a branch, use the array map in §1 restricted to arrays of finite rows. Give each row the **discrete** topology on finite subsets of $\mathbb N$, so their product is Baire space and the map remains continuous. The preimage of each $D_l(W)$ is closed with empty interior. Indeed inside any basic open set take an unspecified row $n$. Since $W\in I$ it reduces to $H_{i_n}$ with some fixed budget. Thus all languages in $D_l(W)$ reduce to $H_{i_n}$ with one fixed enlarged budget by circuit composition. Choosing a single sufficiently late one in row $n$ contradicts that budget. This gives an impossible cover of Baire space.

Now fix any good $t$. Some $D_l(W)$ must contain a nonempty relatively open subset of $K_t$. Otherwise the intersections would cover $K_t$ by fewer than $\operatorname{cov}(\mathcal M)$ nowhere dense closed sets. To see the impossibility, map Baire space continuously and openly onto the product $K_t$ by a surjection from the discrete naturals onto each finite nonempty table set separately. The preimages would still be nowhere dense closed sets. A relatively open cylinder in $K_t$ fixes only finitely many tables, so all other allowed tables work at budget $l$ from $W$. Hardwiring the finitely many exceptional lengths gives $K_t\subseteq D_{l'}(W)$ at an enlarged budget. Since (2) gives a good $s$ containing $W$, this proves (5). We obtain both the cofinality gap and the coanalytic upper bound on countable cofinality.

## 4. A single hardness family

Use [the tree family](../RankGeometry/Orders.md), §§2–5. We recall the ingredients needed for hardness. A tree $T$ of finite sequences of natural numbers is replaced by $T^+$ with branches exactly the branches of $T$ prefixed by zero, together with finite auxiliary arms of arbitrarily large lengths. Use the sparse Boolean embedding $A\mapsto e_A$ modulo finite sets on pairs of sequences $(s,u)$ of equal positive length. It reflects almost inclusion. Put
$$
 D_T=\{(s,u):s\in T^+\},\qquad
 A_{j,k}=\{(s,u): |s|>j,\ s(j),u(j)\le k\}.
$$
The cited family has one varying upper representative for $e_{D_T}$ and fixed uniformly computable remaining representatives. In each restricted order its common lower degrees are precisely
$$
 x\le e_{D_T},\qquad \forall j\ \exists k\ x\le e_{A_{j,k}}.
$$
When $T$ is well founded the cone is the zero ideal, so all three tests hold. For an infinite branch $b$ of $T^+$ there is no meet and no countable cofinal family by the same result. For completeness the $F_\sigma$ test also fails as follows.

Assign to each array cell $(j,h)$ a distinct positive length $r>j$ by a fixed injection. For every cell with bit one include the pair
$$
 (b\upharpoonright r,u),\qquad
 u(j)=h,\quad u(i)=0\quad(i<r,\ i\ne j)
$$
in a set $S$. Use the continuous representative of $e_S$. Clearly $S\subseteq D_T$. For fixed $j$, lengths at most $j$ contribute only finitely many pairs. Thus $S\subseteq^* A_{j,k}$ for some $k$ exactly when row $j$ is finite, by choosing $k$ also at least $b(j)$. This continuously reduces row finiteness to membership in $I$. Consequently $I$ cannot be $F_\sigma$.

The same construction works on recursive tree indices with uniformly computable representatives as in the cited theorem. For clarity, the effective $F_\sigma$ **test** asks whether the representative set is topologically $F_\sigma$, without a requirement of effective witnesses. Section 1 shows that on computable sequences a positive answer automatically gives an arithmetic list of compact pieces via the good prefixes. The effective and boldface completeness of well-foundedness now give all three lower bounds.

In particular the earlier examples of uniformly computable upper sequences with nonzero common lower degrees but no hyperarithmetic representative of any such degree have no meet. In contrast, every computable upper sequence with a meet admits a representative of it truth-table reducible to the halting problem, regardless of the complexity of the well-founded budget tree.

## 5. Countable systems of ideal expressions

The same three theorems hold for the intersection of countably many ideals, each given as the ideal join of countably many finite lattice terms in principal ideals. Replace meet existence by principality of the intersection. Take the terms as finite syntactic inputs with the language parameters given alongside. This includes simultaneous constraints with arbitrarily many alternating finite ideal joins and intersections inside each countable join.

Here are the changes required for the proof. For each constraint $i$ let $D^i_k$ be the root section with budget $k$ at every node for the join of its first $k$ terms, using a left-associated binary tree. At each internal intersection reduce separately to each child, at each join reduce to both children jointly, and at a leaf reduce to the parameter. These increasing compact sections exhaust the ideal, by the finite-term description in [the fourth-level theorem](../IntrinsicUniversality/Degrees.md), §1. Increasing $k$ admits the old root unchanged by a single projection query at the new join. Finite-prefix feasibility is clopen and effective by propagating the required length cutoffs down the finite tree and filling unused lengths with zeros. A root language can be zeroed on arbitrary lengths. Consequently the possible prefixes for $K_s=\bigcap_{i<|s|}D^i_{s(i)}$ are the intersections of the possible prefix sets, since every possible prefix has its zero extension available in each constraint.

Products over lengths are no longer needed. For any fixed $s$, a language assembled on disjoint successive intervals of lengths from members of $K_s$, with zeros elsewhere, belongs to $K_{s'}$ for some fixed enlarged budget string $s'$ of the same length. Indeed tag the contributing witnesses at every node of each finite tree as in the cited proof. At length $m$ choose the corresponding root by a single query with the interval index as unary tag, choosing the intervals to start past their indices. This composes at a fixed larger budget. One may increase the number of terms as needed by propagating that root unchanged through additional joins. The same argument places a tagged union of the members themselves in the same ideal at an enlarged budget. In particular a mixture or tagged union of members from a single section $D^i_k$ stays in the $i$-th ideal.

Use the **right side** of (1) as the definition of good, with target $D^i_k$. Goodness still implies $K_s\subseteq I$. For a bad branch the construction in §1 now picks a finite interval of obstruction for every cell, taking a root in the indicated $K_{b\upharpoonright n}$, zeroing through the preceding cutoff and witnessing escape from $D^{i_n}_{j+1}$ by a finite prefix. Such an escape exists arbitrarily far out, since otherwise hardwiring the initial cutoff at the root would give one uniform larger budget for that target. Compactness gives the finite witness. In any output using this interval, membership in that target section would persist on zeroing all other lengths, a contradiction. For arrays of finite rows, all but finitely many active intervals at each fixed $i$ come from one bounded section of constraint $i$, so the tagging argument gives membership in $I$. For the category argument of §3, any language reducible at budget $l$ to a fixed $W$ in that ideal still belongs to a common enlarged section by composition at the root.

When the tree is well founded, (2) holds unchanged. For good $t$, inclusion of $K_t$ in a principal ideal implies a uniform budget to that generator: otherwise the same successive interval construction would give a mixture escaping every budget, still in $I$ by goodness and tagging. In the category argument, a nonempty relatively open cylinder of $K_t$ need no longer allow arbitrary tails. Instead, if **no** witness $W$ in a proposed cofinal family dominates all of $K_t$ at any one budget, use the following space of mixtures. At each stage choose an arbitrary finite next interval and a possible restriction there from $K_t$, requiring the next starting length to exceed the stage number. Start at length one with zero at length zero. These countably many choices with the discrete topology at each node give a copy of Baire space, by enumerating the infinitely many possible interval endpoints and allowed blocks at every node. All outputs lie in $I$. For any specified $W,l$ and any fixed initial choices one can choose the next block to escape $D_l(W)$ by the cutoff argument. Hence each closed preimage is nowhere dense. This proves the required domination for a small cofinal family.

All remaining fixed-budget tests use only effective clopen prefix feasibility, and the tagged union of witnesses for a good $s$ stays in every target ideal by (1). The certificate, jump bounds and cofinality proof therefore transfer. The lower bounds already use principal constraints alone.

These proofs are informal. The upper bounds and the selection and cofinality arguments are independent of the sparse Boolean embedding and exact-pair construction used for hardness.
