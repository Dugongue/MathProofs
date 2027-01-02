# A finite graph reading a computation through bounded rank deficits

In [Finite-rank oscillations](../MeasurementExtremaAndRankProfiles/rank.md), hereafter FR, a fixed yes/no test governs all large tree depths. Here a different bit can be transmitted at every depth. This gives a sharp arithmetical classification.

## Theorem 1. Programming the exact profile

Run a deterministic radius-one cellular automaton on the one-sided line from a fixed origin symbol followed by blanks. The origin uses a special left boundary. Blank triples remain blank. Write $b_k$ for a chosen bit of the origin after $k-1$ steps, suppressed for $k<6$ by a finite counter.

For each girth requirement $g\ge3$ we can effectively construct a connected simple cubic graph $X$ of girth at least $g$ and a positive integer $Q$. In dimension $m$ let $M_X(m)$ be the largest total rank of orthogonal projections at its vertices annihilating each other along edges. Zero projections are allowed. The following formula holds over $\mathbb Q,\mathbb Q(i),\mathbb R,\mathbb C$ with standard forms. Put
$$
 s_k=8(2^k-1),\qquad B(m)=\min\{m,32+((m-8)\bmod 16)\},
$$
where the remainder belongs to $\{0,\ldots,15\}$. Then
$$
 \delta(m):=Qm-M_X(m)=
 \begin{cases}
 24+j & m=s_k+j,\quad 0\le j<16,\quad b_k=1,\\
 B(m)&\text{otherwise}.
 \end{cases} \tag{1}
$$

The exceptional windows are disjoint. At every positive dimension the deficit is between 1 and 47, so the strict supremum is the supplied integer $Q$, unattained over each field. Every maximum in (1) has rational witnesses.

Consequently eventual periodicity of this deficit is $\Sigma^0_2$-complete for real or complex packings, even under these promises. Infinitely many dimensions with deficit 24 is a $\Pi^0_2$-complete property. The same reduction controls fitting matrices, alternation conflicts and a single compression.

**Background.** The tree and equal-rank transfer are from NuShen, [One Missing Dimension, Appendices F–H](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Graph-Theory/One-Missing-Dimension/paper.pdf). We use FR §§1–4 and NuShen's [Boundary Domains II, Theorem 8.1](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/II/paper.pdf#page=14). Preserving just the limiting value would lose the conclusion.

## 1. A clock forced by one lost dimension

Allow arbitrary idempotents over any field of characteristic different from two. Each idempotent is the positive part $(I+x)/2$ of a sign $x^2=I$. In dimension $t$ take $V,U_0,U_1$ each a product of two signs and impose
$$
 Q_0=VPV^{-1},\quad R_i=U_iQ_0 U_i^{-1},\quad
 R_0R_1=R_1R_0=0,\quad [Q_0,P]=[P,U_i]=0,\quad (VU_i-U_iV)P Q_0=0 .
$$
The loss is the rank of $B_0=I-R_0-R_1$. Put $T=VP$ and $a_h=\operatorname{rank} T^h$. Because $TU_iQ_0=U_iTQ_0$ and $Q_0T=T$, the same intertwining holds for all powers. Thus $T^hR_i$ has image in the $i$th branch and rank $a_{h+1}$, using $Q_0=TV^{-1}$. The integers
$$
 e_h=a_h-2a_{h+1}
 =\dim\big(\operatorname{im}T^h/T^h\operatorname{im}(R_0+R_1)\big)
$$
are nonnegative, weakly decreasing by the induced surjections, and eventually zero since $a_{h+1}\le a_h/2$. Thus $t=\sum_{h\ge0}2^h e_h$. Loss zero forces $t=0$. Loss one forces $e_h=1$ precisely for $0\le h<k$ for some $k$, so $t=2^k-1$ and $T^k=0$. Every nonzero $v\in\operatorname{im}B_0$ has $T^{k-1}v\ne0$, since it must generate the last quotient under this map.

Conversely use the binary words of length less than $k$. The empty word is the omitted root. Let $P$ select lengths below $k-1$, $Q_0$ words starting in zero and $R_i$ words ending in $i$. Let $V$ prepend zero on internal words and extend by any bijection of complements. Let $U_i$ fix the root and send $bw$ to $w(b\oplus i)$. On an internal word $0w$ both compositions give $0wi$. Every permutation is a product of two involutions by reflecting each cycle twice. These witnesses are orthogonal and rational.

## 2. Forcing the computation on a triangle

Add an idempotent $E$ commuting with $P$ and containing $B_0$ (inclusions hold on both sides). Add invertibles $W,J$, each a product of two signs, and an idempotent $L$. Require
$$
 [W,J]=[W,E]=[J,L]=0,\qquad LE=EL=PE,\qquad (W-V)EP=0.
$$
The letters $W,J$ describe a step in time and a step to the right. Only the action of $W$ on the internal part of the distinguished column $E$ is tied to the tree.

Introduce a finite partition by label idempotents $D_a$, pairwise annihilating and summing to $I$. An active label includes the automaton state, an origin bit and a frontier bit. Use also an inactive blank label. Require the four partitions
$$
 (J D_a J^{-1})_a,\quad (D_a)_a,\quad
 (J^{-1}D_a J)_a,\quad(W^{-1}D_a W)_a
$$
and $L$ to commute pairwise entrywise. They read left, centre, right and next at a single cell. On $L$ impose these local implications by a finite table.

* At an active centre update by the automaton rule, keeping the origin bit and clearing the frontier bit. Ignore the left neighbour at the origin. At a frontier use a virtual blank right neighbour. Otherwise require the relevant neighbours active.
* If the left neighbour is an active frontier, force the next centre to be an active nonorigin frontier. Its state comes from the update on the left neighbour's state followed by two blanks, as this centre was outside the previous triangle.

Both implications apply whenever triggered. Unforced rows need no output restriction. Place $B_0$ under the initial origin label with both flags set. Place $E(I-P)$ under the sum of active origin labels having output one. These are commuting inclusions.

**Soundness even for nonsymmetric idempotents.** In a loss-one solution choose $v$ as in §1 and write $v_j=T^jv$. All $v_j$ for $0\le j<k$ are nonzero and in the image of $E$ by induction, since $V P v_j=W P v_j$. At row $j$ the vectors
$$
 J^a v_j,\qquad 0\le a\le j
$$
have the correct labels, with frontier at $a=j$. This holds initially. For $j<k-1$ replace each vector by $LJ^a v_j=J^aPv_j$, which is nonzero and retains its label. Since $J$ commutes with $L$, the neighbouring labels needed by the update persist as well. Applying $W$ gives the required next vector $J^a v_{j+1}$. At the new site $a=j+1$ only the left label is needed. Even if the current label there is unknown, the implication holds on the entire left-frontier subspace in $L$, by the commuting table. This proves induction without assuming an independent basis of sites. Finally $Pv_{k-1}=0$ since $V$ is invertible. The terminal constraint forces $b_k=1$.

**Completeness.** If $b_k=1$, take the tree of §1. Its $k$ all-zero words, including the empty word, form column zero of a rectangle of $k$ rows and $k+2$ columns. There is space since $k(k+2)\le2^k-1$ for $k\ge6$. Use any other basis vectors for the remaining cells. Let $E$ select column zero and $L$ all rows except the last within the rectangle. Let $W,J$ shift cyclically down and right in the rectangle and fix unused vectors. Assign the genuine computation to $0\le a\le j$ in row $j$, leaving other cells inactive. With the two spare columns cyclic wraparound triggers no unwanted update. All constraints hold. In particular loss one occurs **exactly** at the accepted tree sizes.

## 3. Encoding and reading the loss

Use also the cyclic system of FR §2 in dimension $t$. The variables $V',U'$ are products of two signs, $W',K'$ are signs, and
$$
 U'V'U'^{-1}=V'^2,\qquad K'=V'W'V'^{-1}W'.
$$
The good idempotent is the negative part of $K'$. Loss zero would give $W'V'W'=-V'$. The nonempty spectrum of $V'$ over an algebraic closure would be permuted by squaring yet closed under negation, impossible. The determinant of $K'$ forces even good rank. On an odd cycle let $V'$ translate by one, $U'$ double the index and $W'$ alternate signs, losing just one dimension at the wrap. Two odd summands work in positive even dimension. Thus the minimum loss $c(t)$ is one for odd $t$, two for positive even $t$ and zero for $t=0$. The good idempotent of the computation system is $I-B_0$.

We invoke the eight-copy construction of FR §3. Its inputs are commuting truth tables on signs and restricted equations $wA=A$ with $w$ a word and $A$ a specified idempotent. Its soundness gives eight equivalent sectors on the base signs. Its lifts for our witnesses multiply all ranks by eight. To specify the interface precisely, conjugation of idempotents is conjugation of their signs. The restrictions here use $A=I,PQ_0,EP$. The controlled comparison of FR applies verbatim to $EP$, which is a commuting intersection just like $PQ_0$. Indeed $w=V^{-1}W$ fixes that sector pointwise. In the witnesses it is a permutation fixing a coordinate subspace, hence $Aw=A$ as required in the converse. The intersections and all label partitions use ordinary Boolean tables. Products of two signs representing permutations do not need commuting factors. Three magic squares in that construction force the multiplicity by three mutually commuting pairs of anticommuting signs. All lifts of the displayed witnesses are rational, with the good idempotents still coordinate projections.

As in FR §4 use one clique per sign (two vertices) and one per table (allowed rows), each row joined to the opposite declarations. Full cliques recover the constraints because their images span. Conversely joint eigenspaces give full packings. Use **48 disjoint copies** of each system separately. Add four singleton cliques for the cyclic system and three for the computation system. Each singleton is adjacent to the bad vertex of the designated sign in every copy of its own system. Pad the two graphs with isolated singleton cliques to a common clique count $q\ge48$. Take their complete join with each other and with $q-1$ independent vertices. Call the graph $H$. Aligning the clique lists across the join, leaving one empty place in the independent part, partitions it into $q$ cliques.

In dimension $m$, measure loss from $qm$. For joins the exact maximum is the maximum of the sums over dimension splits by FR §1. For projections this follows by taking orthogonal spans. For general idempotents quotient the first span by its intersection with the other span. No individual rank is lost because the original maps kill the other span. Iterate for three parts.

The independent part costs one per dimension. The cyclic and independent parts alone achieve $B(m)\le47$ by taking either only the independent part or the largest odd $t$ with $8t\le m$ and filling the remainder. In any optimal split each occupied system therefore has one full copy by integrality. Its dimension is $8t$ and each singleton image lies in that copy's good image. Thus the cyclic cost is at least $32c(t)$ and the computation cost is at least 24 times the base loss. No positive even cyclic size parameter and no computation loss above one can contribute to an optimum. Nor can both systems contribute, since $32+24>47$. Conversely realize each allowed choice by repeating the same full assignment and using the good projection at every added singleton. Hence the only possible improvements to $B(m)$ come from costs $24+m-s_k$ for accepted $s_k\le m$. At $m=s_k+j$ the baseline is $32+(j\bmod16)$, so strict improvement occurs exactly for $0\le j<16$. This proves (1) for $H$ with $Q=q$.

The proof works over every field of characteristic different from two for arbitrary idempotents. In characteristic two the six parity tables of a magic square instead force loss at least one fourth of the dimension **per copy** by FR §4. Thus the independent part is optimal, with loss $m$. Since $B(m)\le m$, taking the best fitting field never improves (1).

For orthogonal packings apply NuShen's cubic conversion in Boundary Domains II, Theorem 8.1, to $H$. It adds a known integer $J_0$ to the normalized score at every dimension without changing field. Concretely the alternating paths read a common subspace at even sites by intersection, costing at most the sum of adjacent codimensions. The odd-cycle fillers give their exact integer contributions with zero at the attachment. Thus $Q=q+J_0$ proves Theorem 1. No claim about the nonsymmetric variant of cubic conversion is needed.

## 4. Complexity and transfers

A one-sided tape machine on blank input is simulated by a radius-one rule by keeping the head state at the scanned cell and passing it to the appropriate neighbour. Program it to enumerate a given c.e. set without repeats and signal at the origin for one step per new element, clearing the signal between reports. An extra track saves the return position. Thus the bit sequence is eventually zero exactly when the set is finite.

For clarity, finiteness is $\Sigma^0_2$-complete. For a decidable $R$, at stage $s$ enumerate the least $i\le s$ passing $R(i,j)$ for $j\le s$, or $s+1$ if none passes. This stabilizes if $\exists i\,\forall j\, R(i,j)$ and tends to infinity otherwise. Finiteness is itself expressed by an eventual bound on the enumeration. With finitely many reports (1) is ultimately periodic. With infinitely many, the large occurrences of 24 are precisely the reporting sizes $s_k$, with unbounded consecutive gaps. The upper classifications follow since fixed-dimensional real and complex optima are decidable by real closed field elimination and periodicity has the form $\exists N,p>0\,\forall m\ge N$. The same argument gives completeness on the promised family with an integer cap as part of the input. Over rational fields we assert the same profiles and hardness, without invoking a general decision procedure there.

**Alternation conflicts.** Apply [Boundary Domains I, Theorem 2.1](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/I/paper.pdf#page=5) to $X$. Its signed acyclic instance preserves the total rank at each order in both directions. Hence (1) and the classification hold also for projective packings of conflict graphs of [alternation rank](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Computer-Science/Alternation-Rank/paper.pdf). This is a statement about the associated packing problem, not the classical query cost.

**Equal ranks and fitting.** Apply the transfer of FR §1 directly to $H$ of order $n$. The fitting graph is the complement of the projection graph. For the least ambient dimension at common rank $r$ in the orthogonal model, or minimum fitting rank at block size $r$ over any field of characteristic other than two or over all fields, it gives
$$
 D(r)=nr+\min\{m:qm-\delta(m)\ge r\}.
$$
In particular the supplied unattained value is $\rho=n+1/q$ and $1\le E(r)=qD(r)-(qn+1)r\le q+46$. The capacity $qm-\delta(m)$ is strictly increasing since $q\ge48$, and the correction at its right endpoint is exactly $\delta(m)$. Thus all sufficiently late occurrences of $E(r)=24$ are exactly $r=qs_k-24$ for accepted $k$. In the finite case $E$ has eventual period $16q$. This proves the same completeness for eventual periodicity, and also for semilinearity of the epigraph. Indeed in the periodic case the epigraph is Presburger definable, and otherwise its intersection with the line $qD-(qn+1)r=24$ has nonperiodic rank set. For the upper bound on semilinearity one may existentially guess a finite semilinear description and universally compare membership. Here the fixed-size tests are decidable over real and complex projections, algebraically closed fitting fields of fixed characteristic, fixed finite fitting fields, and for all-fields fitting. For the last case one can enumerate finite fields and in parallel search for a contradiction from the field axioms. Any finite system of polynomial equations solvable in a field is solvable in a finite field by passage from the finitely generated entry ring to a maximal residue field. Rank bounds use factorizations. These are theoretical decision arguments only.
