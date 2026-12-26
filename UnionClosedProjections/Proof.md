# Strict majorities from a projection with unequal fibre sizes

Let $\mathcal F$ be a finite union-closed family. Choose a block $V$ of points. For $S$ in the trace family $\mathcal A=\{A\cap V:A\in\mathcal F\}$ put $m(S)=|\{A\in\mathcal F:A\cap V=S\}|$. Let $X,Y$ be independent traces drawn with law $P(S)=m(S)/|\mathcal F|$. Use base two throughout. Define

$$
 L=H(X),\qquad
 \Delta=\mathbb E\left[\log\frac{\max(m(X),m(Y))}{m(X\cup Y)}\right]_+ ,
$$

where the positive part is taken before averaging. Thus even very uneven multiplicities have zero cost if they increase under inclusion.

**Projection theorem.** Suppose the height of $\mathcal A$, counting members of a strict chain, is at most $h$. Write

$$
 b=\frac{1}{h+1}\left(\frac h{3h+4}\right)^h,\qquad
 L_0=\frac{8h}{b}\log(16e/b).
$$

If $L\ge L_0$ and $\Delta\le bL/8$, then at least $2^{bL/(4h)}-1$ points of $V$ occur in at least $(1/2+b/8)|\mathcal F|$ members of $\mathcal F$. One of them occurs in at least $(1/2+b/4)|\mathcal F|$ members. There is no height bound on $\mathcal F$ itself.

**Simultaneous theorem.** For a fixed union-closed $\mathcal A$ of height at most $h$ and $L_0\le l\le\log|\mathcal A|$, put $K=\lfloor 2^{bl/(4h)}-1\rfloor$. There is a single probability vector $q$ on the points of its union with $\max_i q_i\le1/K$ and

$$
 \mathbb E_P q(X)\ge 1/2+b/8,\qquad q(S)=\sum_{i\in S}q_i,
$$

simultaneously for all probability laws $P$ increasing under inclusion on $\mathcal A$ with entropy at least $l$. In particular this works for the uniform law on every upper set of size at least $2^l$.

We adapt the partition argument of *Many strict majorities in large union-closed families of bounded height* and the minimax formulation in *Frankl's conjecture: filter duality and a simultaneous form*. For background on entropy and unions see [Gilmer](https://arxiv.org/abs/2211.09055). The difficulty for projections is that small cells can have arbitrarily large conditional entropy relative to the average. The proof below uses the smaller of two conditional cross-entropies to pay for this variation. All needed estimates are given here. The unrestricted Frankl conjecture is outside the scope of these theorems.

## 1. A weighted inequality

Work with any probability law $P$ on $\mathcal A$ with $L=H(X)>0$ and support closed under union. Define $\Delta$ by replacing $m$ with $P$. This includes both the trace law above and increasing laws, allowing zeros in the latter. For any order of the coordinates, put

$$
 w_i=H(X_i\mid X_{<i}),\qquad
 \bar p=L^{-1}\sum_i w_i\Pr(i\in X).
$$

Take a partition of the support with label $Z$. For each nonempty cell $z$ write $U_z$ for the union of its members,

$$
 h_z=\mathbb E[-\log P(X)\mid Z=z],\quad
 w_{i,z}=H(X_i\mid X_{<i},Z=z),\quad
 D(z,z')=\sum_{i\notin U_{z'}} w_{i,z}.
$$

Thus $\mathbb E h_Z=L$ and $\sum_i w_{i,z}=H(X\mid Z=z)\le h_z$. Let $Z'$ be the label of $Y$.

Suppose that given any label, each point in the cell's union is absent with probability at most $s$. Then

$$
 \mathbb E D(Z,Z')\ge(1-\bar p-s)L-H(Z). \tag{1}
$$

Indeed $\Pr(i\notin U_{Z'})\ge 1-\Pr(i\in X)-s$. Also $\mathbb E w_{i,Z}\le w_i$ by conditioning, with total loss $H(Z)$ by the chain rule. Use independence and $\sum_i w_i=L$.

Given $z,z'$, the union reveals the projections of $X$ outside $U_{z'}$ and $Y$ outside $U_z$. These are conditionally independent and their entropies are at least $D(z,z')$ and $D(z',z)$ by conditioning on all earlier bits in the chain rule. Thus their sum is at most the entropy of $X\cup Y$ for those labels. Relative entropy against $P$ is nonnegative, so this last entropy is at most the conditional expectation of $-\log P(X\cup Y)$. In particular

$$
 D(z,z')+D(z',z)\le\min(h_z,h_{z'})+\Delta_{z,z'}, \tag{2}
$$

where $\Delta_{z,z'}$ is the conditional expectation of the positive log loss in $\Delta$. Indeed $-\log P(X\cup Y)$ is bounded by that loss plus the smaller of $-\log P(X)$ and $-\log P(Y)$.

Now take a coarser label $C$ determined by $Z$ such that every occurring point within each coarse cell has conditional absence probability at most $c<1/2$. Write $r_a=\Pr(C=a)$, $g_a=\mathbb E[h_Z\mid C=a]$, $\alpha=\sum_a r_a^2$, $v=1-2c$. Given that both coarse labels equal $a$, the conditional expectation of the left side of (2) is at most $2cg_a$. Indeed, given the first fine label, each positive weight survives in $D$ with probability at most $c$, and their sum before this test is at most $h_z$.

On distinct coarse cells apply (2) and bound the conditional mean of the minimum by $\min(g_a,g_b)$. Taking an arbitrary order on the labels yields

$$
 2\mathbb E D(Z,Z')\le L-v\sum_a r_a^2g_a
 -\sum_{a<b} r_ar_b|g_a-g_b|+\Delta .
$$

Here the two subtractions are the losses from the arithmetic mean on equal and unequal labels, respectively. Since $\sum_a r_ag_a=L$,

$$
 \alpha L-\sum_a r_a^2g_a
 =\sum_{a<b}r_ar_b(r_a-r_b)(g_b-g_a)
 \le \sum_{a<b}r_ar_b|g_a-g_b|.
$$

As $0<v\le1$, the combined subtraction is at least $v\alpha L$. Using (1) we conclude

$$
 2\bar p-1\ge v\alpha-2s-\frac{2H(Z)+\Delta}{L}. \tag{3}
$$

## 2. Choosing the partitions

For a threshold $t>0$, split on any occurring point with conditional absence probability $u\ge t$, separating presence from absence. Stop when no such point remains. Let the rank of a cell be the maximum length of a sequence of members each introducing a point outside the union of its predecessors. Its initial value is at most $h$ by taking successive unions in $\mathcal A$. The rank cannot increase in either branch and drops on absence, since any such sequence there could be extended with a member containing the splitting point.

Two bounds follow. First, if every split uses a threshold at least $s$, the entropy of the final label is at most $h\log(e/s)$. By the chain rule each node contributes at most its probability times $u\log(e/u)$, using the binary entropy bound. The probability-weighted sum of the $u$'s is the expected number of absence branches taken, at most $h$.

Second, for a fixed threshold $t$ the sum of squares of final cell probabilities is at least $a^h$ with $a=t/(2-t)$ for $0<t<1$. Within any node of rank $r$ the conditional sum of squares is at least $a^r$, by induction from the leaves and the inequality $u^2 a^{r-1}+(1-u)^2a^r\ge a^r$ for $u\ge t$.

Use $t=c=h/(2h+2)$ for $C$ and then refine every cell with threshold $s=b/16$ for $Z$. We get $v\alpha\ge b$ and $H(Z)\le h\log(16e/b)$. Under the entropy and loss hypotheses (3) gives $\bar p\ge1/2+b/4$.

Put first all coordinates $B$ with frequency at least $1/2+b/8$. Then $\bar p\le1/2+b/8+H(X_B)/(2L)$ by the chain rule. A shattered set of points has size at most $h$, since the singleton traces on it supply members each introducing a new point. Thus the number of traces on $B$ is at most $\sum_{j=0}^h\binom{|B|}j\le (|B|+1)^h$ by the Sauer–Shelah lemma and padding ordered lists. Consequently $h\log(|B|+1)\ge bL/4$. This proves the projection theorem.

Increasing laws have $\Delta=0$. For every such law with entropy at least $l$, uniform weights on any $K$ of its frequent points give the desired expectation. These laws form a compact convex set by concavity of entropy, and the capped probability vectors likewise form a compact convex set. The payoff is bilinear. The minimax theorem therefore supplies a single vector for the simultaneous theorem.

## 3. Applications to families of unbounded height

Let $\mathcal A$ and $\mathcal B$ be union-closed on disjoint ground sets, with only $\mathcal A$ of bounded height. In any nonempty upper set of their product the fibre sizes on $\mathcal A$ increase under inclusion, by keeping the second component fixed. If no fibre accounts for more than $2^{-l}$ of its members, the trace entropy is at least $l$. The common vector of the simultaneous theorem works for all such upper sets, even as $\mathcal B$ varies.

Here is a class with decreasing fibre sizes and no requirement of a product. Start with any union-closed $\mathcal A$ of fixed height bound $h$, with $n$ members and a minimal member $A_0$. Attach a fixed disjoint set $W$ to every member. At $A_0$ also allow the outside part to be any one of $r-1$ nested proper subsets of $W$, where $r=\lfloor\sqrt n\rfloor$ and $|W|\ge r$. This is union-closed by minimality. Its height is at least $r$, and for $n\ge4$ the multiplicity drops from $r$ to one on passing from $A_0$ to the top. Yet

$$
 L\ge \log((n+r-1)/r),\qquad
 \Delta\le\frac{2r\log r}{n+r-1}.
$$

Indeed the largest atom is $r/(n+r-1)$ and a positive loss requires at least one sample equal to $A_0$. The theorem gives polynomially many strict majorities **inside the original block** for all sufficiently large $n$ at fixed $h$.

