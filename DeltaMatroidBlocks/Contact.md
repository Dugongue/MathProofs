# A boundary lemma for arbitrary Boolean delta-matroids

Use the [Boolean edge CSP conventions](Blocks.md). For a delta-matroid $R$ let $Q$ be the missing words and write
$$
                 I(u)=\{i:u+i\in Q\}\qquad (u\in Q).
$$
Here $+$ means flipping the indicated bits. A **contact** is a missing word with some neighbor in $R$. A missing word with no such neighbor is an **interior word**.

## 1. A common direction

At every contact $u$ the subcube $u+2^{I(u)}$ is contained in $Q$. Indeed choose $k$ with $u+k\in R$. If $u+S\in R$ for $S\subseteq I(u)$, exchange from $u+k$ toward $u+S$ at $k$ is impossible. Conversely this subcube property at every contact implies delta exchange for a nonempty relation. After a failed first flip, the target lies outside the indicated subcube, so some further differing flip works.

**Boundary lemma.** Let $M$ be a delta-matroid disjoint from $R$. If the contacts in $M$ have both parities then
$$
                     \bigcap_{z\in M}I(z)\ne\varnothing .
$$
In fact for any pair of contacts in $M$ at the smallest odd distance, every coordinate of their difference belongs to this intersection.

Let $x,w$ be such a pair, with difference $T$ and odd distance $d$. If $j\in T$ and $x+j\in R$, exchange in $M$ toward $w$ must use a second coordinate in $T$. For $d=1$ there is none. Otherwise the new word is a contact, being adjacent to $x+j$, at odd distance $d-2$ from $w$. This is impossible. Thus $T\subseteq I(x)\cap I(w)$. By the subcube property every direction in $I(x)$ stays outside $R$ also at $w$, and conversely. Hence $I(x)=I(w)$. These conclusions apply to every minimizing pair.

Fix any $z\in M$. Among all ordered pairs realizing the same difference $T$ with both endpoints contacts in $M$, take one with $x$ closest to $z$. Suppose $x+k\in R$ for some $k$ where $x,z$ differ. Then $k\notin T$ and $w+k\in R$. Exchange from $x$ toward $z$ at $k$ in $M$ gives a contact $x'=x+k+l$. If $l\in T$, then $x',w$ are contacts at distance $d$ differing at $k$, contradicting $w+k\in R$ by the preceding paragraph. Thus $l\notin T$.

Exchange in $M$ from $w$ toward $x'$ at $k$. A second flip in $T$ would give a contact $w+k+j$ at distance $d$ from $x$ differing at $k$, contradicting $x+k\in R$. The only remaining choice is $l$. Hence $w'=w+k+l$ is a contact in $M$. Now $x',w'$ realize $T$ with $x'$ closer to $z$. This contradiction proves that $z$ lies in $x+2^{I(x)}$. In particular $z+i\in Q$ for every $i\in T$, as claimed.

## 2. An algorithmic rule

Use a fixed finite library and a base of delta-matroids with a joint deterministic polynomial-time witness algorithm, including pins and free ends. Add tables in a fixed number of levels. At each new table $R$ require every one-coordinate projection to be at an earlier level or implementable there. For each parity $p$ represented in $R$, require at least one of the following options.

* The part $R_p$ of parity $p$ is itself a table available at an earlier level.
* By adding only contacts of parity $p$ to $R$ one obtains a delta-matroid $G$ available at an earlier level.

**Theorem.** The combined library has a deterministic polynomial-time feasibility and witness algorithm on arbitrary loopless multigraphs.

Use induction on levels and the [adaptive exterior procedure](Components.md#2-adaptive-replacements). Insert one edge at a time. With one disagreement, a reference row $f_v$ has parity $p$ at the vertex in question. Every recorded exterior word there is a contact of the other parity unless we have already solved the stage. Indeed it differs by one bit from a genuine current row, and before the terminal move only double flips are made.

For lower levels keep the exact tables. At a top-level vertex, the first option gives a valid interpolating replacement $R_p$, since all neighbors of the recorded words have parity $p$. Otherwise let $Y$ denote the list there. If some coordinate $i$ is in every $I(y)$ for $y\in Y$, use the projection deleting $i$ with a free bit restored. This includes the reference and excludes $Y$. If $y+j$ is missing then $y+j+i$ is missing too by Section 1, including cancellation when $i=j$. This proves agreement on all required neighbors. An empty list allows any coordinate. Nullary tables can be handled directly.

When the intersection is empty, use the second option. Enlarge the actual table at this one vertex to $G$, save the list and its exterior witnesses, and restart the stage with fresh lists and the same reference. Infeasibility after enlargement implies infeasibility before it. Given a solution after enlargement that uses a new word, that word has an exterior witness. Close it together with the saved witnesses under exchange as in [the constructive exterior argument](Cubes.md#2-converting-an-exterior-argument-into-a-witness). This gives a delta-matroid of witnessed words. If disjoint from $R$, it contains contacts of both parities, so Section 1 contradicts the empty intersection on $Y$. A witnessed row of $R$ therefore gives a solution before enlargement.

Undo enlargements in reverse order, so the stored exterior assignments are valid at each undo. Each restart removes one top-level table for the current stage. Between restarts all queries use lower levels, with polynomially many queries by the adaptive procedure. Fixed depth proves the bound.

## 3. A sufficient condition involving just one parity at a time

Write $L_p$ for the words of parity $p$ at distance at most one from $R$. Assume the base includes the coverable tables in use, as in the [arity-four theorem](../MixedParityEdgeCSP/Four.md). When $R_p$ is an even delta-matroid it gives the first option. Here even means all words have the same parity. When $L_p$ is an even delta-matroid the second option holds with
$$
                         G=R\cup L_p .
$$

To check exchange in $G$, use the subcube characterization from Section 1. A missing word of parity $p$ has no neighbor in $G$. At a contact $u$ of the opposite parity put $D=\{j:u+j\notin L_p\}$. No odd subset $S$ of $D$ gives $u+S\in L_p$. Otherwise exchange in $L_p$ from a neighbor $u+k\in L_p$ toward $u+S$ at $k$ would be impossible. No nonempty even subset of $D$ gives a row of $R$ either, since removing one bit of that subset would give an odd subset reaching $L_p$. This proves the characterization for $G$.

The whole of $L_p$ covers its own components. Use the entire opposite parity for each remaining component. Every neighbor of an original opposite-parity row lies in $L_p$, so both intermediates to any extra row at distance two are present. This proves coverability.

**Corollary.** At any arity, a fixed library of delta-matroids with at most two interior words of each parity per table is tractable, also jointly with coverable tables and the arity-four library. Indeed a whole parity missing at most two words satisfies even exchange whenever nonempty. For distance at least four, at least three possible second flips are available before exclusions. At distance two one reaches the target. Every interior word of a projection lifts to two interior words of the original table, one of each parity, so the hypothesis persists under projection. Apply induction on arity.

The [arity-five theorem](Five.md) also deals with failure of both even exchange tests at that arity. The boundary lemma itself has no arity bound. The algorithmic rule still requires the indicated smaller problems and local alternatives.
