# Many strict majorities in large union-closed families of bounded height

## 1. Results

Let $\mathcal F$ be a family of $M\ge2$ distinct subsets of a finite set. Take its ground set to be its union. Write $L=\log M$, with logarithms and entropies in base two, and let $p_i$ be the proportion of members containing $i$. Height counts members in a strict chain, including the empty set if present.

**Theorem 1.** Suppose $\mathcal F$ is union-closed of height at most $h$. Put

$$
 b_h=\frac{1}{h+1}\left(\frac h{3h+4}\right)^h.
$$

If $L\ge (8h/b_h)\log(8e/b_h)$, then

$$
 \max_i p_i\ge \frac12+\frac{b_h}4,\qquad
 \left|\left\{i:p_i\ge\frac12+\frac{b_h}8\right\}\right|
 \ge M^{b_h/(4h)}-1 .
$$

In particular the conclusions apply eventually for $h\le (1-\eta)\log_3 L$ for any fixed $0<\eta<1$. Indeed $1/b_h\le (h+1)e^{4/3}3^h$. Thus at each fixed height only finitely many family sizes are left to check for Frankl's conjecture. At bounded $M$ there are finitely many cases up to identifying elements with identical incidence columns.

The **breadth** $d$ is the largest number of members each containing a point absent from all the others. It can stay bounded along arbitrarily long chains.

**Theorem 2.** For a union-closed family of breadth at most $d$, let $p_{(k)}$ denote the $k$th largest frequency. For every $k$ up to the size of the ground set,

$$
 p_{(k)}\ \ge\ \frac12-\frac{5d+1+d\log(L^2+2)+d\log k}{L}.
$$

We give a second strict estimate in terms of Littlestone dimension in Section 5. The proofs also quantify how much the family must grow under pairwise union if these bounds on frequency fail. The unrestricted Frankl conjecture remains open in this work.

For context see [Gilmer](https://arxiv.org/abs/2211.09055) on entropy and unions, [Das and Wu](https://arxiv.org/abs/2412.03862) on higher frequencies, [Tian](https://arxiv.org/abs/2608.25147) on small heights, and *Bounded breadth and the constant one half* on asymptotics for fixed breadth. Theorem 2 gives an error of order $\log L/L$ at fixed breadth and fixed $k$. The main new step for strict majority is to use two partitions at different resolutions. The finer partition preserves information under union. When both labels belong to the same dense cell of the coarser partition, the information counted this way is small. This leaves fewer pairs on which it can reach the counting bound.

## 2. Two partitions and disjoint projections

We work first without union closure. Write

$$
 T=\log|\{A\cup B:A,B\in\mathcal F\}|\ge L.
$$

Let $X$ be a uniform random member, with indicator coordinates in **any** fixed order. Set

$$
 w_i=H(X_i\mid X_{<i}),\qquad
 \mu_i=w_i/L,\qquad \bar p=\sum_i\mu_i p_i .
$$

By the chain rule $\mu$ is a probability measure. For a label $Z$ determined by $X$ let $S_z$ be the union of the members in cell $z$ and put

$$
 w_{i,z}=H(X_i\mid X_{<i},Z=z),\qquad
 D(z,z')=\sum_{i\notin S_{z'}}w_{i,z}.
$$

Only nonempty cells are used. For any two labels,

$$
 D(z,z')+D(z',z)\le T . \tag{1}
$$

Indeed, take independent members in the two cells. From their union we can read the first member outside $S_{z'}$ and the second outside $S_z$. The two projections are independent. Each projection's entropy is at least its corresponding sum by the chain rule, since we condition on fewer earlier coordinates. Their joint entropy is at most $T$.

Let $Z'$ be an independent copy of $Z$. Define

$$
 u_i=\Pr(i\in S_Z,\ i\notin X),\qquad \epsilon=\sum_i\mu_i u_i .
$$

We have $\mathbb E w_{i,Z}\le w_i$, with total loss $\sum_i(w_i-\mathbb E w_{i,Z})=H(Z)$ by the chain rule and determinism. Consequently

$$
 \mathbb E D(Z,Z')
 =\sum_i(\mathbb E w_{i,Z})(1-p_i-u_i)
 \ge (1-\bar p-\epsilon)L-H(Z). \tag{2}
$$

A coarser label $C$ is a function of $Z$. Designate any collection of its cells as good, requiring for each good cell $a$ that

$$
 \Pr(i\notin X\mid C=a)\le c\qquad
 \text{for all }i\text{ occurring in that cell},
$$

where $0<c<1/2$. Write $\alpha=\sum_{a\ {\rm good}}\Pr(C=a)^2$. Given that both coarse labels equal a particular good $a$, each term of $D$ with positive weight has conditional probability at most $c$ of surviving the other label, by independence and $X\subseteq S_Z$. Also $\sum_i w_{i,z}=\log|\{A:Z(A)=z\}|\le L$. The conditional expectation of the left side of (1) is thus at most $2cL$ there. Using (1) elsewhere and (2) gives

$$
 2\bar p-1
 \ge (1-2c)\alpha-2\epsilon-\frac{2H(Z)}L
 -(1-\alpha)\frac{T-L}{L}. \tag{3}
$$

We can take no good cells, giving $\alpha=0$.

We will use the following elementary trace estimates. Breadth at most $d$ implies VC dimension at most $d$, since realizing the singleton traces on a shattered set supplies private points. On any $r$ coordinates the number of traces is then at most $\sum_{j=0}^d\binom rj\le(r+1)^d$. For the first bound, split traces by the last coordinate. After projection the two layers have union of VC dimension at most $d$ and intersection of VC dimension at most $d-1$, proving the bound by induction and Pascal's identity. For dimension zero there is at most one trace. The second bound follows by listing a subset in increasing order with zero padding. Therefore when the coordinates in a set $B$ come first,

$$
 \sum_{i\in B}\mu_i=H(X_B)/L\le d\log(|B|+1)/L. \tag{4}
$$

## 3. Height and a bound for the probability of equal labels

For this section it suffices that every sequence of members, each introducing a point outside the union of its predecessors, has length at most $h$. This holds at height $h$ under union closure by taking successive unions. It also implies breadth at most $h$.

For $0<s<1$ split a cell on any occurring point with conditional absence probability $q\ge s$, making absence and presence the two branches. Repeat until impossible. Each split is proper. Let $r$ be the maximum length of a sequence of the indicated kind in the current cell, allowing zero. Passing to the absence branch drops $r$ by at least one since we could append a member containing the point. Passing to the presence branch cannot increase it.

The entropy of the final label is at most $h\log(e/s)$. In fact each node contributes its probability times the binary entropy $H_2(q)\le q\log(e/q)$ by the chain rule. The probability-weighted sum of the $q$'s counts the expected number of absence branches traversed, at most $h$. This argument also permits varying split thresholds bounded below by $s$.

The sum of squared leaf masses is at least $a^h$ for $a=s/(2-s)$. Within any node, normalized by its mass squared, the corresponding sum is at least $a^r$. This follows by induction from the leaves because

$$
 q^2 a^{r-1}+(1-q)^2a^r\ge a^r
 \quad\text{when } q/(2-q)\ge a.
$$

Take $c=h/(2h+2)$ as the first split threshold. All the resulting coarse cells are good. Refine each using threshold $s=b_h/8<c$, obtaining $Z$. In every fine cell any occurring point has absence probability at most $s$, so $\epsilon\le s$. The full tree has $H(Z)\le h\log(e/s)$. The coarse tree gives $(1-2c)\alpha\ge (1-2c)(c/(2-c))^h=b_h$. Thus (3) yields

$$
 2\bar p-1\ge \frac34 b_h-\frac{2h\log(8e/b_h)}L-\frac{T-L}L . \tag{5}
$$

Under the hypotheses of Theorem 1, $T=L$ and $\bar p\ge1/2+b_h/4$. This holds for every order. Put first all coordinates with $p_i\ge1/2+b_h/8$, forming a set $B$. Then $\bar p\le1/2+b_h/8+\mu(B)/2$, so $\mu(B)\ge b_h/4$. Apply (4) with $d=h$ to finish the proof.

## 4. Breadth, one-coordinate differences and rare points

We construct $Z$ refining **any** preliminary label $C$ in a family of breadth at most $d$. We prove

$$
 H(Z)\le H(C)+d\log(L^2+2)+1,\qquad \epsilon\le5d/L . \tag{6}
$$

First observe that for any distribution on members, if a set $R$ of points has each point of probability at most $\tau$, then

$$
 \Pr(X\cap R\ne\varnothing)\le 4d\tau . \tag{7}
$$

If this probability is $v>0$, draw $2d$ independent rows conditioned on hitting $R$. Mark a point of $R$ on each by a deterministic rule. Given a row, the chance that its mark is in another row is at most $(2d-1)\tau/v$. There are at most $d$ rows whose marks occur in no other row, by breadth. Thus $2d(1-(2d-1)\tau/v)\le d$, proving (7).

Next, given $t$ coordinates, refine $C$ by the trace on them, calling the new label $J$. Write $p_{i,J}=\Pr(i\in X\mid J)$. Some choice of the $t$ coordinates, allowing repetitions, gives

$$
 \mathbb E\sum_i\mu_i p_{i,J}(1-p_{i,J})\le \frac d{t+1}. \tag{8}
$$

Here is the one-inclusion graph argument, following the method of [Haussler, Littlestone and Warmuth](https://doi.org/10.1006/inco.1994.1097). Draw $t+1$ coordinates independently from $\mu$, independently of $X$. In a fixed cell of $C$ and for fixed draws, give each trace vector its conditional probability as mass. Join vectors differing in exactly one position. Every induced graph with $N$ vertices has at most $dN$ edges. Indeed split its vector set into last-bit layers. Edges within the layers count at most the edges of their projected union plus those of their projected intersection. Cross edges number exactly the size of the intersection. The same dimension bounds as in the trace estimate prove the assertion by induction, starting with zero edges for dimension zero or zero positions. Repeated coordinates cannot increase VC dimension.

If one position is withheld, the expected conditional variance of that bit given the others is the sum over edges in that direction of $uv/(u+v)$ for endpoint masses $u,v$. Each term is at most $\min(u,v)$. Summing over positions and integrating the induced edge bound on vertices of mass at least $x$ over $0<x\le1$ gives at most $d$, since the masses sum to one. Average over $C$ and the draws. By symmetry the last position contributes at most $d/(t+1)$ in expectation. This proves (8) by fixing the first $t$ draws suitably.

Take $t=\lceil L^2\rceil$. In each $J$-cell, form $R=\{i:p_{i,J}\le1/L\}$ and add the bit recording whether the row hits $R$. This gives $Z$. The trace estimate proves the entropy bound in (6). In that cell the contribution to $\epsilon$ from points in $R$ is at most $4d/L$ by (7), since on the no-hit branch none occurs. For every other point the conditional probability of being absent but in the fine cell's union is at most

$$
 1-p_{i,J}\le L p_{i,J}(1-p_{i,J}).
$$

By (8) their average contribution is at most $Ld/(t+1)\le d/L$, proving (6).

Use a constant preliminary label with no good cells and put the $k-1$ most frequent coordinates first. Then $\bar p\le p_{(k)}+d\log k/L$ by (4). Equations (3) and (6) with $T=L$ give Theorem 2.

## 5. A strict estimate from Littlestone dimension

The Littlestone dimension $\ell$ is the greatest depth of a complete binary decision tree whose internal nodes ask membership of a point and all root-to-leaf answer strings are realized by members. Assume breadth at most $d$, and put

$$
 s=\frac1{16d},\qquad B=\frac9{32}\left(\frac s{2-s}\right)^\ell .
$$

**Theorem 3.** Without any closure assumption,

$$
 2\bar p-1\ge B-\frac{T-L}L
 -\frac{2}{L}\left(5d+\ell\log(e/s)+2+d\log(L^2+2)\right).
$$

Thus for union-closed families with fixed $\ell$ we again obtain a strict excess and polynomially many strict majorities for sufficiently large $M$. Indeed we may use $d=\ell+1$, since private points of $r$ members give all nonempty traces on those points by unions and hence shatter $r-1$ points. Shattering gives a complete decision tree. When the last error is at most $B/2$, repeat the argument after (5) with $B$ in place of $b_h$ and $d$ in place of $h$. The dependence on $\ell$ can be useful for long chains, where the dimension is only $\lfloor\log M\rfloor$ by binary search and the leaf count.

**Proof.** Split on any point with both answers of probability at least $s$ in the current cell. At least one branch drops the dimension, since two full-depth trees could be joined at the splitting point. Designate such a branch at each split. With its probability in place of $q$ and dimension in place of $r$, the two tree bounds in Section 3 give label entropy at most $\ell\log(e/s)$ and sum of squared masses at least $(s/(2-s))^\ell$.

Within each final cell, call a point rare if its conditional probability is below $s$. Record also the bit indicating whether the row meets any rare point, to form $C$. The no-hit portion is at least $3/4$ of each cell by (7). All points occurring there had absence probability below $s$ before this last split, hence at most $4s/3\le1/4$ afterwards. Designate the no-hit cells as good, with $c=1/4$. Then $(1-2c)\alpha\ge B$. Refine $C$ by (6) and substitute in (3), as required.

