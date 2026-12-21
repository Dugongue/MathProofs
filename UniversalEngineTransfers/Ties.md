# Encoding a Boolean circuit entirely in tie values

Use the complementary tests of [Operation.md](Operation.md) with threshold $1/2$. Comparisons here include equality. Each triple has the same predicate $(1-AB)Z$ and forbidden patterns $001,110$ for that cost and its complement, respectively.

**Theorem.** For every Boolean circuit with one output there is a polynomial-size system with the following properties.

1. The center equations have exactly one solution, with all coordinates in $\{0,1/2,2/3,3/4,1\}$. Under strict input comparisons the system always admits rules.
2. Under inclusive comparisons the actual families of supported rules, counted as functions on the entire real interval, are in bijection with accepting inputs to the circuit. The inputs are recovered by evaluating designated rules at $1/2$.
3. The incidence graph, with one node per designated triple, is planar. Each site is in at most three triples. Distinct triples share at most one site.

In particular, prescribing all rational thresholds in advance can leave a complete Boolean circuit satisfiability problem. Counting their successful tie assignments is equivalent under parsimonious polynomial reductions to counting accepting inputs. Here the count includes every auxiliary choice.

## The relation at a tie

The limiting argument in [Operation.md](Operation.md) gives $(1-ab)z=1/2$ for independently chosen closure intersections. Consequently uniqueness of a solution makes every feasible rule a threshold, even with no measurability assumption. When $a,b>0$, denote the three tie labels by $u,v,w$. On an output $001$ the first two probabilities are at most their centers and the last at least its center. Unless all three are exactly at their centers this strictly increases the cost. Indeed decreasing either positive factor decreases their product, and increasing the last probability increases the cost when that product is at most $ab$. The reverse argument applies on $110$, where a product reaching one simply gives zero cost. Thus the entire condition is

$$
R(u,v,w)\qquad\Longleftrightarrow\qquad w\in\{u,v\}.
$$

With strict input comparisons even this condition disappears. A triple with a zero factor will be checked directly.

## Constants, including their labels

Use independent copies of the cyclic unit device in [Cubic.md](Cubic.md). Its unit and zero sites are forced by support, and each half site necessarily has tie label zero. Indeed in $(1-h_{i+1}b_i)h_i=1/2$ take the first two laws zero, the last at $1/2$. A tie label one at $h_i$ would give $001$ at cost $1/2$. The converse checks are in the construction of that device. Each device therefore has a unique inclusive rule family. We can take either a unit site or a zero site as exterior port, reflecting the drawing on the sphere to put the chosen vertex on the outer face.

In the following list all constants are private to the single use where specified. A named probability followed by a label means the threshold and the rule's tie value.

* A free half is $a$ in $(1-xa)y=1/2$ with two units $x,y$. Either label works.
* A half with label zero is $a$ in $(1-xb)a=1/2$ with unit $x$ and zero $b$. The necessity follows by taking both first laws zero. For sufficiency on $001$ the zero-site probability is zero and the last probability exceeds $1/2$. On $110$ the first probability is one, the second positive and the last at most $1/2$.
* Two halves of label zero as factors force a last site at $2/3$ of label zero. A half and a $2/3$ site of label zero as factors force a last site at $3/4$ of label zero.
* Use a $3/4$ site $d$ of label zero and a unit $x$ to impose $(1-dz)x=1/2$. This forces $z=2/3$ and its label one by $R$.
* With such a $z$ and a half $b$ of label zero, $(1-ab)z=1/2$ forces a half $a$ of label one.

Every step is a tree of attached devices with one external port. The last port has only one internal use. All other sites have at most three. Distinct inputs requiring the same constant use disjoint copies. In particular we have fixed labels of either sign at both $1/2$ and $2/3$.

## A signal with arbitrarily many occurrences

A Boolean signal may be required in the first two positions of $R$ at center $1/2$, or in its last position at center $2/3$. Build a cycle alternating half sites $p_i$ and sites $q_i$ of value $2/3$, with indices cyclic modulo $l\ge3$. Pin just $p_1$ to be a free half. For every $i$ use the triples with respective sites

$$
(p_i,H_1,q_i),\qquad (p_{i+1},H_0,q_i),
$$

where $H_j$ is a fresh half with fixed label $j$. The center equations give $p_i=p_{i+1}$ and then $q_i=2/3$. Their labels satisfy

$$
\mathrm{label}(p_i)\le\mathrm{label}(q_i)
\le\mathrm{label}(p_{i+1}).
$$

Thus all labels around the cycle are equal, with exactly one realization of each bit. Every site except $p_1$ can serve once more as a port of the appropriate type. Make the cycle long enough to put any prescribed list of ports on the exterior in the prescribed order, leaving unused sites between consecutive used ports. The private constant attachments and the pin at $p_1$ fit inside. The unused sites introduce no extra tie choices.

## Logic and planar assembly

Take first and second arguments of every relation at halves and last arguments at $2/3$. The center equations then hold independently of all bits. In the following formulas numerals indicate the fixed labels at the center appropriate to their position.

* Negation $v=\neg u$ is $R(u,v,0)$ and $R(u,v,1)$.
* Disjunction $w=u\lor v$ is $R(u,v,w)$, $R(u,1,w)$ and $R(v,1,w)$.
* Acceptance of a signal $w$ is $R(w,0,1)$.

The disjunction conditions require $w$ at least each input and equal to one of them. Negation requires that the two inputs include both bits. Every gate therefore has a unique extension of its input labels. If constant circuit wires are needed, label zero can also be required by $R(w,1,0)$.

Temporarily draw each signal as a junction. Negation uses two paths between its junctions. Disjunction places the first relation centrally with arms to all three junctions and uses the remaining two relations on paths along the boundary from each input to the output. Private constants are leaves. Both gates allow every cyclic order of the ports. Conjunction and NAND follow by composing negation and disjunction.

For explicit planarization, XOR has a planar implementation by four NAND gates. Form $p=\operatorname{NAND}(u,v)$, $q=\operatorname{NAND}(u,p)$, $r=\operatorname{NAND}(v,p)$ and $w=\operatorname{NAND}(q,r)$. Draw the two inputs across the top, the first gate between them leading to $p$ centrally, the second and third gates to left and right beneath their respective inputs, and the last gate below them. If $u=v=1$, then $p=0$ and $q=r=1$. Otherwise $p=1$ and $w=u\lor v$. This is XOR.

At a crossing with cyclic boundary order $u,v,u',v'$ form

$$
s=u\mathbin{\mathrm{XOR}}v,\qquad
u'=s\mathbin{\mathrm{XOR}}v,\qquad
v'=s\mathbin{\mathrm{XOR}}u .
$$

Draw $s$ centrally, the three gates around it, and the shared inputs $v,u$ respectively between gates one and two and between gates three and one. This preserves each signal with unique internal data. The argument holds even if the new dependency diagram has a directed cycle, since every solution still transmits both signals unchanged and every original solution determines all crossing data. A generic straight drawing before this replacement has at most quadratically many crossings. Uncrossed stretches connecting signal junctions can be contracted, or can transmit a bit by two successive negations.

Finally replace every signal junction by its cycle, taking one separate port per incidence. The cycle construction also covers an unused input bit. No triple on external ports can share two sites with a cycle triple, since used ports were spaced apart. Different external triples use distinct ports. Within each cycle adjacent triples share one site, and all private trees and cyclic unit devices satisfy the same intersection bound. The asserted planarity and degree follow.

All centers are now forced by the private pieces and signal cycles alone, before imposing the Boolean relations. Strict comparisons permit any supported tie choices by monotonicity. With inclusive comparisons the labels are fixed everywhere by the input bits and the circuit, and work exactly when the output accepts. This proves the bijection. Conversely on any system with prescribed rational thresholds one can check a proposed tie vector by a polynomial-size Boolean circuit. On each triple each chosen output restricts the corresponding probability to one interval with known endpoint inclusion. Its extremal costs follow by monotonicity, or by the finite face test in [Endpoint.md](Endpoint.md) for binary thresholds. With fixed arity one can tabulate the allowed tie patterns directly. This proves the counting equivalence.
