# Boolean edge CSP through arity five

**Theorem.** Every fixed finite library of Boolean delta-matroids of arity at most five has deterministic polynomial-time edge feasibility and witness construction on arbitrary loopless multigraphs. One may simultaneously include any fixed finite family of coverable delta-matroids of arbitrary arity.

A bit is shared by the endpoints of each edge. Each vertex tests the ordered word of its incident bits. In a delta-matroid, exchange from one allowed word toward another permits flipping any prescribed differing bit, either alone or with one other differing bit, while remaining allowed. Even delta-matroids occupy one parity, possibly odd.

We use the [boundary reduction](Contact.md#2-an-algorithmic-rule), starting with coverable tables. This also gives a short independent proof of the [arity-four theorem](../MixedParityEdgeCSP/Four.md). Up to three bits each nonempty parity part is an even delta-matroid, since distinct rows have distance two. On four bits suppose the parity part together with all missing words of that parity adjacent to the table fails even exchange. After complementing and permuting bits, the failed exchange runs from $d$ toward $abc$ at $d$. Thus $a,b,c$ have distance greater than one from the table. This excludes the empty word, those three singletons and all pairs. The singleton $d$ must be real, as it has no possible real neighbor. Exchange from $d$ toward $abc$ at $d$ excludes $abc$ as an actual row. Hence $d$ is fixed, reducing to three bits. Otherwise the larger parity test of [Section 3 of the boundary argument](Contact.md#3-a-sufficient-condition-involving-just-one-parity-at-a-time) works for every represented parity. All one-bit projections have already been treated, proving the four-bit case.

Now all one-bit projections of a five-bit table $R$ are available. A fixed coordinate can be separated as a unary pin, so suppose none is fixed. Fix a represented parity $p$. Write $R_p$ for the rows of parity $p$ and $L_p$ for the words of that parity at distance at most one from $R$. If either satisfies even exchange, [the two parity tests](Contact.md#3-a-sufficient-condition-involving-just-one-parity-at-a-time) suffice. We prove that in all other cases one can enlarge $R$ to a coverable table by adding only missing words of parity $p$ adjacent to actual rows. That is precisely the second option of the reduction.

## 1. When the larger parity test fails

An exchange failure in $L_p$ must have endpoints at distance four. Complement bits to make the failed first step arrive at the empty word, and permute coordinates. In support notation the endpoints are now $d$ and $abc$, the requested bit is $d$, and $p$ is odd in these coordinates. Put $J=\{a,b,c\}$ and call $d,e$ the two distinguished bits. The three singletons in $J$ are absent from $L_p$. Thus none is in $R$, the empty word is absent from $R$, and every pair meeting $J$ is absent from $R$.

Since $d\in L_p$, at least one of $d,de$ is in $R$. The triple $abc$ cannot be in $R$. Indeed exchange from $d$ toward $abc$ at $d$ would fail, and if only $de$ were available, exchange from $de$ toward $abc$ at $e$ would first force $d$. It follows that every row of $R$ meets $\{d,e\}$.

Since $abc\in L_p$, some $sJ$ is in $R$ for $s$ one of $d,e$. Here juxtaposition denotes union. Write $t$ for the other bit. The singleton $s$ is present. If $de$ is present use exchange from $de$ toward $sJ$ at $t$. Otherwise $d$ is present, and in case $s=e$ use exchange from $d$ toward $eJ$ at $d$. Since $s$ is not fixed, exchange from $s$ toward any row omitting it at $s$ forces $t$. Exchange from $sJ$ toward $t$ at $s$ now forces $tJ$.

For each $u\in\{d,e\}$, exchange from $uJ$ toward $u$ at each member of $J$ forces $u$ together with each pair in $J$, since $u$ together with a singleton of $J$ is absent. We have proved that the odd rows consist exactly of

* every $uY$ with $u\in\{d,e\}$ and $Y\subseteq J$ even, and
* some selection among the four rows $deX$ with $X\subseteq J$ odd.

The only even rows with just one distinguished bit are $dJ,eJ$, both present.

## 2. When the smaller parity test fails too

Among the first group of odd rows, exchange holds by exchanging either the two distinguished bits or two members of $J$. Two distinct rows in the second group differ in just two positions. Between groups only a pair $sY,deX$ with $Y=J\setminus X$ has distance four. In the direction from $deX$ one can always flip $t$ and a member of $J$ together, where $t$ is the distinguished bit other than $s$. In the direction from $sY$ any requested member of $J$ can be paired with another member of $J$. For the request at $t$ the three potential partners give precisely the three second-group candidates other than $deX$.

Hence failure in $R_p$ forces exactly one second-group row $deX$. Put $Y=J\setminus X$. Ordinary exchange from $dY$ toward $deX$ at $e$ forces $deY$, because none of the two-flip alternatives is present. Every other odd subset of $J$ differs from $Y$ in just one bit. Consequently **all three missing second-group words are contacts**, witnessed by this single row $deY$.

## 3. A coverable enlargement

Add the three missing words just identified. The resulting table $G$ contains exactly all odd words meeting $\{d,e\}$ on its odd side. Its even side is unchanged.

First $G$ satisfies exchange. Use the [missing-word characterization](Contact.md#1-a-common-direction). At a missing even word meeting $\{d,e\}$ the only possible direction staying outside $G$ is deletion of a sole distinguished bit. A missing word meeting neither distinguished bit has all its $J$ directions missing. If even, it enters $G$ on adding either distinguished bit. If odd, it is either $J$, with both such additions present, or a singleton with no neighbor in $G$. These are all missing words, and at every contact the subcube spanned by the missing directions is missing throughout.

For each parity take as cover all words of that parity meeting $\{d,e\}$. These are even delta-matroids. To see this, for a distance at least four there are at least three choices for the partner of a requested flip. If the request removes the only distinguished bit, pair it with the addition of the other one, which must occur in the target. In every other case at most one partner could remove the last distinguished bit. At distance two just take the target.

The odd cover adds nothing. For an even row of $G$ and an extra even cover row at distance two, a common distinguished bit ensures both intermediates are in $G$. Without a common one the two flips must interchange $d,e$ with the $J$ part fixed. But the only even rows of $G$ with just one distinguished bit are $dJ,eJ$, and both are already present. This proves the cover condition of [Kazda, Kolmogorov and Rolínek](https://arxiv.org/pdf/1602.03124#page=5).

Thus every represented parity admits the required local alternative. The boundary reduction applies the appropriate alternative at each vertex according to the current reference, proving the theorem. The proof uses the five-coordinate bound in Section 1. It does not give a classification at arbitrary arity.
