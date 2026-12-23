# A one-context antichain for automatic partial orders

Consider an injective presentation of a well-founded partial order on a regular language of finite ranked trees over a finite alphabet. The order is recognized by a synchronous bottom-up automaton on the padded convolution of two trees. Queries are arbitrary regular languages on the names. Words are included as unary trees with a terminating leaf.

**Theorem 4.** If the order is not a wqo, there exist a tree $t$, an outer context $U$ and a nonempty context $C$, each context having one hole, such that
$$U[C^n[t]],\qquad n=0,1,\ldots$$
is an infinite antichain. Here $C^0$ is the identity context. Thus logspace downsets have either just the computable hit degree or all c.e. hit degrees, according as the order is wqo or not. The case is decidable from the presentation under the stated promise.

The decision input from the literature is the [Ramsey quantifier theorem of Bergsträßer, Ganardi, Lin and Zetzsche, Theorem 2.3](https://arxiv.org/abs/2205.09015). It decides the existence of an infinite clique in the regular incomparability relation. The argument below supplies the more specific iterated context used for the spectrum.

## Proof of the pumping assertion

Fix deterministic complete bottom-up automata for the domain and order. Padding supplies a blank in one coordinate wherever just the other tree has a node. The **profile** of a filling $s$ consists of its domain state and three order states, obtained on $(s,s)$, $(s,\bot)$ and $(\bot,s)$, where $\bot$ denotes absence of that subtree. All profiles range over a fixed finite set.

An outer context $V$ determines two subsets of states. The first records which domain states at the hole cause acceptance. The second does the same for the order automaton with identical outer context on the two sides. Call these the acceptance sets of $V$. Appending a fixed context at the hole transforms the two sets by inverse images under fixed state maps.

By well-foundedness and infinite Ramsey, failure of wqo provides an infinite antichain. We build contexts $U_i$ starting with the empty context. At step $i$ keep a regular language $L_i$ of eligible fillings such that

* every $U_i[s]$ with $s\in L_i$ is in the domain and incomparable with each previously selected tree,
* there is an infinite antichain of such trees with fillings of one common profile $p_i$.

Initially use the whole domain and thin by profile. Choose one filling $t_i$ from the current antichain. Intersect $L_i$ with the condition that $U_i[s]$ be incomparable with $U_i[t_i]$. This gives a regular language $L'$ by fixing one input of a synchronized relation and taking inverse image under a context. The remaining antichain is still infinite.

Thin the remaining sequence to one root symbol, one profile per child position and one state per child position of a deterministic automaton for $L'$. The root has positive arity since a fixed leaf cannot vary. Any recombination of children from these tuples lies in $L'$. For each child position consider the order on its observed values obtained by freezing all siblings at one tuple and wrapping with the root and $U_i$. This induced order is well-founded. Moreover a comparison of two child values is independent of which common observed siblings are used on both sides, because their diagonal order states are fixed.

At least one child sequence has an infinite antichain in this induced order. Otherwise each admits an infinite nondecreasing subsequence by Ramsey and well-foundedness, and successive thinning gives one subsequence nondecreasing at every position. Between two tuples of this subsequence replace the children one at a time. All mixed tuples are eligible, and every replacement is nondecreasing by independence from siblings. Transitivity compares the original trees, a contradiction.

Freeze siblings at such a varying position and call the one-level context $D_i$. Set $U_{i+1}=U_i D_i$ and $L_{i+1}=\{s:D_i[s]\in L'\}$. The child antichain gives the next invariant. In particular $D_i$ sends profile $p_{i+1}$ to $p_i$, since recombinations have the same profile as the thinned tuples.

Only finitely many triples of profile and two acceptance sets occur. Choose $i<j$ with a common triple occurring infinitely often and with $j-i$ larger than the height of $t_i$ plus one. Put $U=U_i$, $C=D_i\cdots D_{j-1}$ and $t=t_i$. The context $C$ preserves the common profile and pulls both acceptance sets back to themselves. The auxiliary languages $L_i$ need not repeat.

All $U[C^n[t]]$ are in the domain. In comparing two of them, strip their common copies of $C$ using the acceptance-set equality. It remains to compare $t$ and $C^k[t]$ inside $U$ for $k\geq1$, in either direction. The hole of the first copy of $C$ lies below the entire tree $t$. Hence the inserted subtree on that side interacts only with padding there. Its one-sided state equals that of $t_j$, by profile preservation. The comparison is exactly the comparison of $U_i[t_i]$ and $U_j[t_j]$, already incomparable by construction. This proves the assertion. ∎

## From a witness to degrees

One can search over finite triples $U,C,t$. The candidate language is regular, and domain inclusion and absence of distinct comparable pairs are decidable by regular operations. With the clique decision this gives an effective choice of case and witness. In the wqo case each principal upward cone is regular by fixing an argument. A finite basis then gives regularity of every downset.

In the other case use the strict downward closure of the displayed antichain as background. It is regular by projection of the strict order restricted to second arguments in the antichain. It misses the antichain. A deterministic automaton iterates a fixed state transformation along $C$, giving effective eventual periodicity. Conversely every ultimately periodic set of exponents selects a regular sublanguage by grouping copies of $C$. Size increases by the same positive constant per copy, so the exponent is recovered by counting nodes. The [transfer proof](README.md) now applies.

For an explicit tree with navigable child links, a fixed bottom-up automaton uses logarithmic space. Recompute subtree sizes by input scans and visit a largest child first. On descent into any other child, retain a constant-size record of completed sibling states. Such a descent at least halves subtree size, so at most logarithmically many records coexist. After a child returns recover its parent and child position by scanning the input and recompute the visit order. A largest-child descent has no earlier states to save. Parenthesized or ranked prefix encodings support the same navigation by counters. Thus regular recognition and the coding construction respect the stated space bound.

## Scope of well-foundedness

Reverse natural order has an infinite descending chain and only regular downsets on unary names. There is also a tree-automatic example with an infinite antichain but no infinite regular antichain. Present $\mathbb N\times\mathbb N^{\mathrm{op}}$ by a root with two unary branches. The diagonal is an antichain. Every regular tree sublanguage here is a finite union of rectangles by the two child states. A rectangle with two or more points contains a comparable pair by fixing one coordinate. Thus all regular antichains are finite. This is why a general clique decision alone would not suffice for the pumping argument.
