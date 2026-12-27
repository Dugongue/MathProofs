# Finite matches in a three-pair correspondence construction

## Scope

For three indexed pairs of words the finite Post correspondence problem asks whether some nonempty sequence of indices gives identical concatenations. A finite match repeats to an infinite match when its common word is nonempty. The reverse implication fails. The [four-pair undecidability theorem](https://arxiv.org/abs/2612.09469) concerns finite matches. The [three-pair preprint on infinite correspondence](https://www.preprints.org/manuscript/202612.1798) explicitly excludes finite matches in its hard family.

Here we vary the spacing and payload in the latter construction, retaining its two deletion tiles and one production tile. We give an exact finite correspondence, a computable obstruction from consecutive production blocks, and a sharp boundary with arbitrarily long primitive solutions. A separate finite graph criterion applies to unrestricted triples, including erasing pairs. General decidability remains open in this analysis.

## An exact finite correspondence

All positions begin at zero. Choose integers $d,k\ge2$, $m\ge1$, and a word $P$ on $b,c$. Define the code

$$
 E(b)=B=0^{d-1}1,\qquad E(c)=J=0^{kd-1}1B^m .
$$

Extend by concatenation. Write $\widehat{W1}=1W$. The three pairs are

$$
 D=(\widehat B,0),\qquad C=(\widehat J,0),\qquad
 A=(\widehat B,1B^m E(P)).
$$

Use auxiliary letters $r,s$, with costs $g(r)=1,g(s)=k$, extended additively to words, and define a morphism

$$
 H(r)=b^{m+1}P,\qquad H(s)=cP .
$$

**Theorem 1.** Finite matches are in bijection with words $w$ beginning in $r$ satisfying

$$
 |H(w)|=d g(w),\qquad H(w)[1+d(g(u)-1)]=b
 \quad\text{for every nonempty prefix }u\text{ of }w .
$$

**Proof.** Append a single $1$ to both concatenations. The upper row becomes $1E(V)$, where $V$ records $b$ on $D,A$ and $c$ on $C$. The lower row must start with $A$, giving $1E(b^mP)$. At the next code boundary a run of deletions followed by $A$ must have length $d-1$ or $kd-1$, by the position of the first $1$. Its contribution, including that $A$, decodes as $H(r)$ or $H(s)$, respectively. In the longer case the codeword $J$ absorbs the $B^m$ of the production. The trailing deletions followed by the appended $1$ must decode as $B$, since $J$ requires a further $B^m$. This uses prefix freeness at each boundary.

Record the opening $A$ by $r$, then each subsequent production by its run type. The decoded lower word after the initial bit is $H(w)$ with its first $b$ moved to the end. The number of tiles is $dg(w)$, counting the first production and the final deletions together. The first production sits at position zero and the others at the successive partial sums of $dg$ on the letters after the opening $r$. For a nonempty prefix $u$, the corresponding production is therefore at $d(g(u)-1)$ in $V$, since the initial $r$ has cost one. Thus the required $b$'s at production positions in $V$ give exactly the displayed tests after the rotation. Conversely these tests permit placing the prescribed productions and filling every remaining position uniquely by $D$ or $C$ according to the rotated word. Cancelling the appended bit proves equality. $\square$

In particular $|H(s)|\ge kd$ rules out a match because the opening move has strictly positive excess length and no move has negative excess. Likewise $|H(r)|<d$ rules out a match, while $|H(r)|=d$ gives a match.

## A sharp obstruction in the mixed range

Suppose $|H(s)|=qd$, $m=hd$, where $1\le q<k$ and $h\ge1$. Put

$$
 T=P[0]P[d]\cdots P[(q-1)d],\qquad
 F(r)=b^h T,\quad F(s)=T .
$$

Sampling $H$ at positions $1\bmod d$ gives $F$. Write $R,S$ for the counts of $r,s$. The tests now require

$$
 (q+h-1)R=(k-q)S ,
$$

and a partition of $F(w)$ into successive intervals of lengths $g(w_i)$, each ending on $b$ at sampled index $g(u)-1$ for the corresponding nonempty prefix. The order of these intervals must be the order in $w$. If $T=b^q$, any positive integer solution of the count equation gives a match by taking all $r$'s first.

Form a directed graph on residues $i\bmod q$ for which $T[i]=b$. Draw edges to $i+1$ and $i+k$ modulo $q$ whenever the target exists. Suppose this graph is acyclic. Let $L$ be the largest number of vertices in a path, zero for the empty graph. Set

$$
 M=\left\lfloor\frac{(L+1)k-1}{q}\right\rfloor-1 .
$$

**Theorem 2.** Every match satisfies $S\le MR$. At equality the only candidate words are powers of $rs^M$, and existence is decided by testing that single block.

**Proof.** Factor $w$ uniquely into blocks $rs^t$. Each contributes $b^h T^{1+t}$. Any last positions of partition intervals inside this power of $T$ follow a directed walk in the graph, so there are at most $L$. An interval ending beyond the power covers at most $k-1$ sites at the end. The intervals ending inside cover at most $Lk$ sites. Hence $q(1+t)\le (L+1)k-1$, giving $t\le M$. Equality in the sum forces every $t=M$. In that case the count equation equates the two lengths already on one block, so all endpoint tests repeat blockwise. $\square$

**Corollary.** Suppose $q\mid k-1$, $q<k-1$, and $T$ contains $c$. There is no match for

$$
 h>(k-1)(k-1-q).
$$

At equality there is a match exactly when $T=cb^{q-1}$. All matches then come from powers of $rs^{k-2}$.

**Proof.** Both increments equal $1$ modulo $q$. The graph omits at least one residue, so $L\le q-1$, giving $M\le k-2$. Substitute this bound into the count equation. At the stated boundary $S=(k-2)R$, forcing the claimed block. Its sampled output ends with $T^{k-1}$ and has total length $1+k(k-2)$. The interval ends in this suffix, numbered backward with the last symbol numbered one, are precisely $1,1+k,\ldots,1+(q-2)k$ (the empty list when $q=1$), since the suffix has length $q(k-1)$ and the first interval ends strictly before it. Their residues relative to the suffix are all nonzero residues modulo $q$. Every earlier end lies on $b$. This proves both directions, including $q=1$. $\square$

The shortest tile sequence at equality therefore has length $d(1+k(k-2))$ whenever the test passes. The estimate distinguishes payloads with the same multiplicities. For example $q=2,k=5,h=8$ admits $T=cb$ and excludes $T=bc$. The other letters of $P$ may be held fixed.

## A joint obstruction for general pairs

Here is a finite sufficient test for decidability on an input, using all index counts before bounding the delay. Fix any finite list of pairs and denote the two output morphisms by $f_1,f_2$. Build a finite graph whose paths compare two independently chosen index sequences. A state records the unmatched suffix on the longer side, or the empty state $o$ for equal outputs. At a nonempty state append a tile on the shorter side only. At $o$ either side is allowed. Cancel the common prefix and reject incompatible words. Every new suffix is a suffix of a single tile output, including when this output is empty. Label each edge by the chosen side and index.

Every pair of sequences with equal outputs admits such an interleaving from $o$ to $o$. Indeed the shorter side always has an unused tile when the outputs differ in length, and at equality one can choose any nonexhausted side. Conversely every return gives equal outputs. The remaining requirement is equality of the two index sequences.

Give an edge choosing index $i$ on side one weight $e_i$, and on side two weight $-e_i$ in the free abelian group on the indices. Write $\delta$ for the sum of coordinates. Retain only edges that occur positively in some nonnegative rational circulation with total vector weight zero. This is an effective linear feasibility test per edge, since a positive coordinate can be scaled to at least one. Restrict to the strongly connected component of $o$.

**Theorem 3.** If the scalar weight $\delta$ sums to zero around every directed cycle in the retained component, existence of a nonempty match is decidable there by a finite search. Moreover every match admits a comparison in which the difference of index lengths never exceeds the number of retained vertices minus one in absolute value.

**Proof.** The edge counts of a match give a circulation of vector weight zero, so its entire comparison survives. The cycle hypothesis gives a potential on vertices by summing $\delta$ along paths from $o$. Two paths to the same vertex have equal sum by closing with the same return path. Removing cycles leaves a simple path, proving the bound since each increment has magnitude one. In cohomological terms the scalar edge cochain becomes exact on the support allowed by the joint vector constraints.

Augment each vertex by the unmatched suffix of the two index sequences and its side. Cancel common index prefixes and reject mismatches. Its length is the absolute potential, so only finitely many possibilities arise. A nonempty return to the initial augmented state is precisely a match. $\square$

The same argument allows preliminary refinement by finite memory. For example keep the last $j$ indices on each side, initially padded on the left by a fresh symbol. Add signed coordinates counting the length-$(j+1)$ windows completed by each append. Require identical terminal memories and add a closing edge of weight zero from each allowed terminal vertex to a fresh initial vertex, with a zero edge from there to the padded start. Apply the circulation and cycle tests to this graph. A match contributes equal window counts and survives. During the final suffix search use the closing edge only at empty index delay and require an actual tile before closing. Thus the criterion remains sound for every fixed $j$. There is no claim that some finite refinement always passes the cycle test.
