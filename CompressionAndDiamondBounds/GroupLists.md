# Compression with ambiguous observations of a group

A multiclass label may reveal a group element while leaving an extra symbol undetermined. This note allows that symbol to depend arbitrarily on the hypothesis, with no compatibility across inputs. The number of possible group elements at a single input can be infinite.

We use exact realizable compression and the sequence convention of [Attias, Hanneke and Ramaswami, Definition 2.1 and Open Problem 3.3](https://arxiv.org/pdf/2410.13012#page=4). A message consists of examples from the sample, with order and repetitions allowed, and a bit string. Its size is the total length. The decoder must give one function agreeing with the whole sample. It need not belong to the class. See [the list reduction](Labels.md) for the conversion from short lists to single predictions.

## 1. A theorem for group projections

Let $\mathcal H\subseteq Y^X$ be nonempty of finite graph dimension $d$. Thus $d$ is the VC dimension of the binary class of graphs $\{(x,y)\mapsto\mathbf1[h(x)=y]:h\in\mathcal H\}$.

For each $x$ let $\pi_x$ map the possible labels at $x$ into a group $G_x$. Each fiber has size at most $q$, a positive integer. Assume the set of all projected hypotheses

$$
\mathcal P=\{(\pi_x(h(x)))_{x\in X}:h\in\mathcal H\}
$$

is a left coset of a subgroup of $\prod_x G_x$. Neither the factors nor the subgroup need be finite or commutative. No closure condition on the original labels is imposed.

**Theorem 1.** For every realizable sample, at most $2d$ labeled examples from it determine lists of at most $64q^3$ labels per input containing every required answer. The lists use a fixed rule and no auxiliary bits. Consequently, if the graph class has a binary compression scheme of size $k\ge 1$, there is a multiclass scheme of size

$$
O\left(d+k+\frac{k\log(2q)}{\log(2+k)}\right).
$$

In particular every universal binary bound $f$ transfers at cost $O(f(d))$ when $q$ is bounded by a fixed polynomial in $1+d$. The implicit constant in that assertion may depend on the polynomial. The size bound concerns the graph dimension of the original class, even when the projected class has larger graph dimension.

**Proof.** Translate all projected values by the inverse of a fixed representative on the left. Henceforth the projected class is a subgroup $G$. For a finite set of inputs $U$ write

$$
K_U=\{g\in G:g(x)=1\text{ for every }x\in U\}.
$$

Let $S$ be the set of distinct sample inputs. Put $B=64q^2$. Among $T\subseteq S$ choose one minimizing

$$
B^{|T|}[K_T:K_S], \tag{1}
$$

counting infinite indices as infinity. A finite value is attained at $S$. The decoder is sent the examples on $T$.

For $x\in S\setminus T$, comparison with $T\cup\{x\}$ and multiplicativity of subgroup index give

$$
[K_T:K_{T\cup\{x\}}]\le B.
$$

All group elements consistent with the projected message form a coset of $K_T$. The displayed index is exactly the number of possible projected values at $x$ in that coset. For $x\in T$ there is only one. The decoder reverses the initial translation and lists all labels over those values at every input for which there are at most $B$ projected values, and gives an empty list elsewhere. It needs no knowledge of $S$. This gives lists of size at most $qB$.

To bound the cost, comparison with each single deletion gives

$$
[K_{T\setminus\{x\}}:K_T]\ge B\qquad(x\in T).
$$

If a deletion index is infinite the inequality is automatic. For each $x\in T$ choose $B$ elements of $K_{T\setminus\{x\}}$ with distinct values at $x$. Multiplying one choice for each $x$ realizes a full grid of $B^{|T|}$ projected patterns on $T$. Only the factor chosen for $x$ affects its value, so commutativity is unnecessary.

Write $m=|T|$. Choose one original hypothesis for each grid pattern. Their restrictions are distinguished by at most $mqB$ binary equality queries, one for every possible fine label over every chosen group value on $T$. If $d=0$ all hypotheses agree and the result is immediate. If $m\ge2d>0$, the Sauer–Shelah inequality gives

$$
B^m\le\sum_{i=0}^d\binom{mqB}{i}\le (e m qB/d)^d .
$$

With $u=m/d\ge2$ this requires $B^{u-1}/u\le e q$. The left side increases for $u\ge2$ and at two is $32q^2>e q$. This contradiction proves the list bound. Ties in (1) and the order of transmission can be fixed in advance. [The list reduction, Theorem 1 and Corollary 2](Labels.md) gives the stated costs. $\square$

### Example

Take an arbitrary group $D$, arbitrary homomorphisms $\phi_x:D\to G_x$ and any collection of pairs $(z,c)$ with $z\in D$ and $c:X\to\{1,\ldots,q\}$ such that every $z$ occurs. Return the label $(\phi_x(z),c(x))$ at $x$. The homomorphisms give the projected subgroup. The colorings allowed for two different parameters can be unrelated.

For instance, use an infinite group $A$, let $D=A^r$ and let the inputs be $(i,j)$ with $1\le i\le r$ and $j$ in an infinite set. The projected answer is $z_i$. One may allow all colorings differing from a parameter-dependent baseline on at most $s$ inputs **provided the resulting graph dimension is finite**. A concrete finite-dimensional case uses a baseline depending only on $z_i$ and $(i,j)$. In this case $d\le r+s$ when $q\ge2$. Indeed, take a graph-shattered set and the hypothesis matching all references. Each represented row has a single reference group element. In each such row, retain one reference and require agreement there, forcing that group element. For every other point in the row, prescribe disagreement if the reference color is the baseline and agreement otherwise. Each such point consumes a color change. Thus at most $s$ points beyond the first per row are possible. Every input still admits infinitely many labels.

### Why the original graph dimension matters

Here is a family where simply replacing the graph dimension by that of the projected class loses an unbounded factor. Let $r\ge2$, $b=\lfloor\log_2 r\rfloor$ and take $r$ independent blocks. In each block choose a word $v\in\{0,1\}^b$ and an integer $z$. On the $j$th input in that block give the label $(z,v_j,v)$, projected to $(z,v_j)$ in $\mathbb Z\times\mathbb Z/2\mathbb Z$. Every input admits infinitely many labels and $q\le 2^b\le r$. The projected image is a subgroup and graph-shatters all $rb$ positions by setting $z=0$ and varying every bit. The original class has dimension exactly $r$. One point in a block fixes its whole word and integer, so no two points from the same block can occur in a shattered set. Conversely one point in each block is shattered.

## 2. A proper stable scheme without ambiguity

A second argument applies to a different closure condition. Suppose for each $x$ there is a ternary operation $m_x$ on its labels satisfying the Mal'tsev identities

$$
m_x(a,b,b)=a,\qquad m_x(b,b,a)=a .
$$

Assume that the coordinatewise operation on any three hypotheses gives a hypothesis. Group cosets satisfy these identities with $m_x(a,b,c)=ab^{-1}c$. In fact, for the following result only the two stated identities on the relevant coordinates need to be realized by a common hypothesis.

**Theorem 2.** The graph dimension equals the Natarajan dimension, and there is a proper stable labeled compression scheme of size at most $d$ without bits, repetitions or use of order. Here stability means that deleting an unretained example of a realizable sample leaves the message unchanged.

**Proof.** Regard a realizable sample as a set $S$ of labeled examples. Write $V(S)$ for the hypotheses consistent with it. Choose a subset $T\subseteq S$ of minimum cardinality with $V(T)=V(S)$, breaking ties by a fixed well-order on finite sets. Transmit $T$ in a fixed order. Return a fixed member of $V(T)$ chosen by a well-order of $\mathcal H$. On unrealizable inputs one can send nothing. Removing an unretained example leaves $T$ available and leaves the version space unchanged by the two inclusions. It creates no new competing subset. This proves stability.

Fix $h\in V(T)$. For each $x$ represented in $T$ there is $h_x$ agreeing with $h$ on all other inputs in $T$ and differing at $x$, by minimality. On the retained inputs any subset of these changes can be combined. Start from $g=h$. For each desired new change at $x$, replace $g$ by the coordinatewise operation applied to $(g,h,h_x)$. It preserves all other retained values and installs $h_x(x)$ at $x$. Thus the retained inputs admit every combination of two fixed labels each. This is Natarajan shattering, which implies graph shattering, so $|T|\le d$.

Finally, on any graph-shattered set the all-matching hypothesis and the hypotheses missing exactly one match supply precisely the same witnesses. The combination argument converts such a set to a Natarajan-shattered set. This gives the dimension equality. $\square$

The two theorems have different hypotheses. In Theorem 1 the extra symbols can destroy closure even if the projected class is a subgroup. The proof there uses a large grid in the projection to pay for this ambiguity. Neither result requires a proper or stable binary decoder.
