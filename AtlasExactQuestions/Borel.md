# A sharp obstruction to extending finite exhaustions across an index-two inclusion

## The question and the obstruction

[The union problem, Gao and Xiao, Problem 2.12](https://arxiv.org/abs/2404.17516) asks whether an increasing union of hyperfinite Borel equivalence relations is hyperfinite. It is [ProofAtlas 478, edition 36, status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). A relation is hyperfinite if it has an increasing exhaustion by Borel equivalence relations with finite classes. A relation is smooth if equality of a Borel real-valued invariant classifies its classes exactly.

One possible strategy would extend a given exhaustion of a hyperfinite subrelation to an exhaustion of a larger hyperfinite relation, allowing arbitrary delays. If any prescribed increasing finite exhaustion could be extended level by level, the union problem would follow by arranging an array increasing in both indices and taking its diagonal. Even a version allowing cofinal reindexing at each extension would suffice. Indeed, propagate each of the finitely many earlier diagonal choices to some later column, and at step $n$ also include the first $n$ columns of the first $n$ rows after propagation.

The following gives an obstruction even when size bounds, exact compatibility and monotonicity are relaxed.

**Theorem 1.** There are an index-two inclusion $E\subset H$ of hyperfinite Borel equivalence relations on a Polish space and an increasing Borel exhaustion $R_n$ of $E$ with every class of size exactly $2^n$ such that the following holds. For **every** sequence $S_j$ of smooth Borel equivalence relations whose classes are contained in $H$, and every pair of integer sequences $a_j,b_j\to\infty$, the set of base points where all three requirements hold eventually is meager.

1. The two copies of the point are $S_j$-equivalent.
2. Its entire $R_{a_j}$-class in copy zero is contained in its $S_j$-class.
3. Its entire $R_{b_j}$-class in copy one is contained in its $S_j$-class.

Here $E$ has two copies of each base orbit, and $H$ simply unites them. In particular no increasing finite exhaustion of $H$ can extend any cofinal subsequence of these prescribed levels, even with separate delays in the two copies. The bounds can be replaced by arbitrarily slowly diverging uniform class sizes by repeating levels. For the entire family below, the obstruction holds precisely for nonintegral offsets.

In contrast, **every** such extension problem admits an exact extension on an invariant conull set for each specified probability measure, by Section 4. The conclusion does not settle the unrestricted union problem. It limits the information one may insist on preserving from earlier rows.

## 1. Two interval systems on the same countable orbits

Use the additive compact group of 2-adic integers $\mathbb Z_2$, viewed as the inverse limit of the cyclic groups of orders $2^n$. For $z\in\mathbb Z_2$ write $[z]_n$ for its residue in $\{0,\ldots,2^n-1\}$. Fix $\tau\in\mathbb Z_2$ and put
$$
 X=\mathbb Z_2\setminus\big(\mathbb Z\cup(\tau+\mathbb Z)\big).
$$
This invariant dense $G_\delta$ is Polish. Let $D$ be the orbit relation on $X$ of addition by ordinary integers. With $M=2^n$ and $c\in\{0,\tau\}$ put
$$
 I_n^c(x)=\{x-[x-c]_n+i:0\le i<M\}.
$$
These are finite classes of an equivalence relation $P_n^c$. Every point in the displayed set has the same left endpoint, and $I_n^c(x)\subset I_{n+1}^c(x)$ by compatibility of residues. Both ends recede to infinity along the orbit since $x-c$ is not an ordinary integer. Indeed the residue and $2^n-1$ minus the residue are both nondecreasing, and boundedness of either sequence would give an ordinary integer or a negative ordinary integer, respectively. Thus both systems exhaust $D$.

On $X\times\{0,1\}$ take $E$ to be $D$ within each copy and $H$ to forget the copy. They are hyperfinite, the latter via the classes $I_n^0(x)\times\{0,1\}$. Take $R_n$ to consist of $P_n^0$ on copy zero and $P_n^\tau$ on copy one. Each $H$-class contains exactly two $E$-classes. For a concrete nonintegral choice use $\tau=-1/3$, which belongs to $\mathbb Z_2$ because 3 is odd.

## 2. Nonintegral offsets force a nonsmooth subrelation

Suppose $\tau\notin\mathbb Z$ and the eventual success set in Theorem 1 is nonmeager. The requirements are Borel by the explicit finite classes. By the Baire property, for some $j_0$ and residue cylinder
$$
 U=X\cap\{x:[x]_k=p\}
$$
the set $A$ on which all three conclusions hold at every $j\ge j_0$ is comeager in $U$. Remove the saturation of $U\setminus A$ under the integers from $X$ to obtain an invariant comeager Borel set $C$. This is possible since each integer acts by a homeomorphism and $U$ is clopen. Thus $U\cap C\subset A$.

Fix $j\ge j_0$ so large that, writing $n=\min(a_j,b_j)$, $M=2^n$ and $t=[\tau]_n$, we have
$$
 t\ge 2^k,\qquad M-t\ge2^k.
$$
Such $j$ exist by the same two-sided divergence as in Section 1. Choose $r_-\in[0,t)$ and $r_+\in[t,M)$ both congruent to $p$ modulo $2^k$. For every $x\in C$ with $[x]_n=r_+$ put $y=x-r_++M+r_-$. Then $x,y,x+M$ all belong to $U\cap C$. The shifted interval through $x$ contains $y$, since $[x-\tau]_n=r_+-t$ and $M+r_-<M+t$. The unshifted interval through $y$ contains $x+M$. Consequently
$$
 (x,0)\ S_j\ (x,1)\ S_j\ (y,1)\ S_j\ (y,0)\ S_j\ (x+M,0).
$$
This uses just the prescribed rows at $x,y$ and the flips there. Larger indices in either row preserve the steps by monotonicity.

Identify the full clopen cylinder of residue $r_+$ in $\mathbb Z_2$ with $\mathbb Z_2$ by $z\mapsto r_++Mz$. Its preimage of $C$ is an invariant comeager Borel set $C'$ for addition by one. On $C'$ the pullback of $S_j$ on copy zero is exactly integer orbit equivalence. Indeed it contains addition by one by the chain, and $M(z-z')\in\mathbb Z$ implies $z-z'\in\mathbb Z$ because an ordinary integer in $M\mathbb Z_2$ is a multiple of $M$ in $\mathbb Z$.

Integer orbit equivalence on $C'$ cannot be smooth. Any invariant Borel subset of $C'$ is meager or comeager. If nonmeager, it is comeager on a nonempty open set relative to $C'$, whose integer translates cover $C'$ by density of the integer subgroup. Applying this dichotomy to the inverse images of a countable separating family of Borel subsets of the real line forces any real-valued Borel invariant to be constant on a comeager set. A single orbit is countable and meager. This contradicts smoothness and proves Theorem 1.

The containment $S_j\subset H$ can be weakened to countability of the classes provided each $S_j$ remains smooth. The invariant would still be constant on a comeager set, which cannot lie in a countable class.

## 3. Integral offsets admit exact extension

Suppose $\tau\in\mathbb Z$. For $M>|\tau|$ match each interval in the first copy with the interval in the second copy whose left endpoint differs by exactly $\tau$. Form one class of size $2M$ from each matched pair of intervals. Explicitly these classes are
$$
 \big(I_n^0(x)\times\{0\}\big)
 \ \cup\
 \big((I_n^0(x)+\tau)\times\{1\}\big).
$$
They partition the space by translation invariance of $X$, contain all $R_n$-classes, and increase with $n$. Their union is $H$ because translating one copy by a fixed integer preserves every orbit. This proves the claimed dichotomy.

A further consequence concerns simultaneous restriction of two exhaustions of the **same** relation $D$. If $\tau\notin\mathbb Z$ and $A_j$ are increasing Borel sets covering $X$, then, for all sufficiently large $j$, the join of $P_{a_j}^0|A_j$ and $P_{b_j}^\tau|A_j$ is nonsmooth. Some $A_{j_0}$ is comeager in a cylinder. The two interval steps of Section 2, now within a single copy and without flips, yield the same contradiction for each sufficiently large $j$. Thus passing to growing vertex domains does not suffice either.

## 4. Exact extension modulo a prescribed measure

**Theorem 2.** Let $F_n$ be any increasing sequence of finite Borel subequivalence relations of a hyperfinite Borel relation $H$ on a standard Borel space $Y$. Given any Borel probability $\mu$ on $Y$, there are increasing finite Borel relations $S_n$ on all of $Y$ with $F_n\subset S_n\subset H$, and an invariant conull Borel set $Y_0$ on which they exhaust $H$.

**Proof.** Write $H=\bigcup_m T_m$ for an increasing finite Borel exhaustion. We may replace $\mu$ by a probability dominating it for which saturations of null sets remain null. Indeed enumerate points of each $H$-class by Borel functions $f_i(x)$, with repetitions allowed and $f_0(x)=x$, by Lusin–Novikov. Take the weighted sum of the pushforwards $(f_i)_*\mu$ with weights $2^{-i-1}$. A null set for this sum has $\mu$-null saturation since its saturation is the union of all its preimages. That saturation is also null for the sum by invariance.

For each fixed $n$ the Borel sets
$$
 B_{n,m}=\{x:[x]_{F_n}\subseteq[x]_{T_m}\}
$$
increase to $Y$ by finiteness and are $F_n$-invariant. Choose $m(n)\ge n$ with the new probability of $Y\setminus B_{n,m(n)}$ below $2^{-n}$. Write $B_n=B_{n,m(n)}$. On $B_n$ use $T_{m(n)}|B_n$ and on its complement use $F_n$ restricted there. The resulting finite relation $L_n$ contains $F_n$. The set of points eventually in all $B_n$ is conull by the summable bound. Remove the saturation of its complement to obtain the required $Y_0$. Every $H$-pair there belongs to $L_n$ for all sufficiently large $n$. Hence
$$
 S_n=\bigcap_{j\ge n}L_j
$$
works, including the inclusion of $F_n$ everywhere since $F_n\subseteq F_j$ for $j\ge n$. This completes the proof.

For nonintegral $\tau$ this yields a genuine category and measure distinction. The prescribed two-copy filtration can be extended on an invariant conull set for each probability, yet the simultaneous eventual compatibility set of any such extension must be meager. Any proof of hyperfiniteness by common finite approximations has to allow changes to prescribed earlier levels or impose additional compatibility hypotheses.
