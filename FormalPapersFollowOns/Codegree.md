# Minimum codegrees in intersecting uniform families

Let $\mathcal F\subseteq\binom{[n]}k$ be pairwise intersecting and let $\delta_j(\mathcal F)$ be the smallest number of members extending a $j$-subset. A complete star consists of every $k$-set through a fixed vertex. Put $D_m=\min\{r: \binom{r+1}{2}\ge m\}$.

## Smaller thresholds for $(k-1)$-codegree

**Theorem.** For $k\ge2$, $n\ge 2k+D_{k-1}-1$ implies $\delta_{k-1}(\mathcal F)\le1$. For $n\ge 2k+D_k$, every family with $\delta_{k-1}(\mathcal F)\ge1$ is a complete star. In particular, the first bound settles the $k=4,d=3$ slice for all $n\ge9$, including $n=9,10$.

**Proof of the bound.** Suppose every $(k-1)$-set has at least two extensions in $\mathcal F$. Maintain a set $X$ of size $k+r$ and a nonempty selected family of edges inside $X$ with common intersection $I$. Begin with an edge and $X=I$ equal to that edge. For $S\subseteq X$ of size $k-1$, select $S$ with $|S\cap I|=\max(0,|I|-r-1)$, by taking as many elements outside $I$ as possible.

If an extension of $S$ uses a vertex outside $X$, add that edge, increasing $r$ by one and replacing $I$ by $S\cap I$. A growth step at $r$ therefore removes $r+1$ vertices from $I$, unless it empties $I$. If every extension lies in $X$, take two distinct extensions at once. Their intersection is $S$, so this step removes the same number of vertices and keeps $r$ fixed. Stop when $|I|\le1$. The cumulative decrease from $D_{k-1}$ growth steps alone would be at least $k-1$ unless the process had stopped already. Each step with fixed $r$ strictly decreases $|I|$. Thus $|X|\le k+D_{k-1}$ at termination.

The complement of $X$ contains a $(k-1)$-set $T$. Every edge extending $T$ must meet every selected edge, so its added vertex lies in $I$. This allows at most one extension, a contradiction. A complete star has minimum codegree exactly one. For $k=4$, $D_3=2$.

**Proof of uniqueness in the second range.** Suppose every $(k-1)$-set has an extension. Begin with $X$ equal to an edge together with one extra vertex, so $r=1$. Select $S$ by the same rule. While $|I|\ge2$, add any edge extending $S$. If its added vertex lies outside $X$, increase $r$ by one and lose $\min(r+1,|I|)$ vertices from the old intersection. If the new edge lies inside $X$, lose at least $\min(r,|I|-1)\ge1$ common vertices. By the time $r=D_k$, the growth steps alone would have removed at least $2+\cdots+D_k\ge k-1$ common vertices unless the process had stopped earlier. We obtain selected edges with union contained in a set of size $k+D_k$ and common intersection of size at most one.

Enlarge that set to $X$ of size $n-k$. Its complement has $k$ vertices, so existence of an extension of a $(k-1)$-set in the complement forces the selected edges to have a common vertex $v$. For any $(k-1)$-set $S\subseteq X\setminus\{v\}$, an extension $f$ missing $v$ would leave the selected edges and $f$ with empty common intersection and union of size at most $n-k+1$. A $(k-1)$-set outside this union then has no extension. Hence all such $S\cup\{v\}$ belong to the family. Also every $(k-1)$-set entirely in $[n]\setminus X$ extends only by $v$.

To propagate, write $A=X\setminus\{v\}$, $B=[n]\setminus X$, and $s=n-2k$. Then $|A|=k+s-1$ and $|B|=k$. If some edge misses $v$, let $a,b$ be the minimum of its respective intersection sizes with $A,B$, taken over all edges missing $v$. The two complete stars just constructed give $a\ge s+1$ and $b\ge2$. Every $(k-1)$-set with at most $a-2$ vertices in $A$ must extend by $v$, since adding one vertex would otherwise leave fewer than $a$ vertices in $A$. An edge missing $v$ with exactly $b$ vertices in $B$ would be disjoint from such a star edge if $b\le a-1$. Indeed, its complement in $A\cup B$ contains $k-b\ge k-a+1$ vertices of $B$ and at least $k-1$ vertices in total. Thus $b\ge a$. Interchanging the roles, every $(k-1)$-set with at most $b-2$ vertices in $B$ extends by $v$. For an edge missing $v$ with exactly $a$ vertices in $A$, the same complement calculation gives $a\ge b+s-1$. These two inequalities are incompatible because $s\ge D_k\ge2$. All edges therefore contain $v$, and minimum codegree at least one forces the complete star.

Gan, Han and Im use a small-union argument to prove both the bound and uniqueness at $n\ge2k+D_k+3$. The two-extension step gives the smaller threshold for the inequality. The two-block propagation gives the smaller threshold for uniqueness. [Gan, Han and Im, Theorem 1.2](https://arxiv.org/html/2605.17945v1). [DeepMind formalization of Huang and Zhang](https://github.com/google-deepmind/formal-papers-2024/tree/6af5c481513fba8bee15b96472b1d1a729a26fbb/arxiv/2407.14091).

## A three-degree bound one vertex closer to the conjectured threshold

**Theorem.** For $k\ge4$ and $n\ge2k+2$, an intersecting $k$-uniform family has $\delta_3\le\binom{n-4}{k-4}$, with equality only for complete stars. More generally, let $k>d\ge2$ and $n\ge2k+2$. The analogous inequality and its equality statement hold if $d=2$, if $n\ge2k+2d-3$, or if
$$
 k(k-1)(k-2)\le(k-d)(n-k-1)(n-k-2).
$$

**Proof.** Write $h$ for the indicator on the $k$-slice, $x=|\mathcal F|/\binom nk$, $E_i=\|h_i\|^2$ for the Kneser harmonic energies, $r=\binom{n-k}k$, and $c=r(k-d)/(n-k)$. Also set
$$
 L=\binom{n-d}{k-d},\quad H=\binom{n-d-1}{k-d-1},\quad
 R=\binom kd,\quad T=\binom{n-d}d,\quad p=H/L.
$$
Huang and Zhang's Lemma 3.2 gives
$$
 \mathcal A=\sum_{i=0}^d a_iE_i-c|\mathcal F|\le0,\qquad
 a_i=c+(-1)^i\binom{n-k-i}{k-i}.
$$
Their Lemma 3.3 says that $\delta_d\ge H$ implies
$$
 \mathcal B=\sum_{i=0}^d b_iE_i-2HTR|\mathcal F|+H^2T\binom nd\ge0,\qquad
 b_i=(-1)^i\binom{k-i}{d-i}\binom{n-d-i}{d-i}\binom{n-d-i}{k-d}.
$$
The inequality for $\mathcal B$ is strict when $\delta_d>H$.

Set $\gamma=b_1/a_1>0$. For $i\ge2$ write $S_i=(k-1)_{i-1}/(n-k-1)_{i-1}$, with falling factorials, and
$$
 T_i=S_i\prod_{j=1}^{i-1}
 \left(\frac{(d-j)(n-k-j)}{(k-j)(n-d-j)}\right)^2.
$$
The condition $b_i-\gamma a_i\le0$ is equivalent, by the binomial ratios in Huang and Zhang's Claim 2, to $(-1)^i(dT_i-kS_i)\le k-d$. For even $i$ this follows from $0\le T_i<S_i$. For odd $i\ge3$, the displayed numerical hypothesis gives $kS_3\le k-d$, and $S_i\le S_3$ because each new factor is at most one. Alternatively, in the original range $n\ge2k+2d-3$, Lemma A.3 gives the odd inequalities directly. There are no odd $i\ge3$ for $d=2$.

Put $x_*=k/n$. The remaining terms after cancelling $E_1$ give
$$
 0\le\frac{\mathcal B-\gamma\mathcal A}{b_0\binom nk}
 \le\frac{p}{x_*}(x-p)(x-x_*).
$$
For the last identity, use $E_0=x^2\binom nk$, $b_0=RTL$, $R\binom nk=L\binom nd$, and $\gamma/b_0=d(n-k)^2/[kr(n-d)^2]$. Counting incidences yields $x\ge p$, and Erdős–Ko–Rado gives $x\le x_*$. Hence the displayed polynomial is zero and strict minimum codegree is impossible.

For equality, the same chain forces $\mathcal A=0$. Since $n>2k+1$, Lemma 3.1 is strict, giving $c>\binom{n-k-d-1}{k-d-1}$. The exact Kneser expansion used in Lemma 3.2 then forces $E_i=0$ for every $i>d$. If $x=p$, the incidence count and $\delta_d\ge H$ force every $d$-degree to be $H$. The down-incidence operator has positive squared singular values on harmonic levels $0,\dots,d$ by Lemma A.1 and maps the positive levels into the orthogonal complement of constants. Thus $E_i=0$ also for $1\le i\le d$. This would make $h$ constant, impossible since $x=p\in(0,1)$. So $x=x_*$, and the equality classification in Erdős–Ko–Rado gives a complete star.

For $d=3,k\ge5$ at $n=2k+2$, the numerical hypothesis reduces to $k-5\ge0$; its right-hand side increases with $n$. For $k=4$ the first theorem supplies the bound at $n=9$ and uniqueness for $n\ge11$. At $n=10$, use the first proof's two-block uniqueness argument with a small-union family inside $k+D_k=7$ replaced by the following construction inside $6$ vertices. From an edge and a neighboring edge sharing three vertices (if such a neighbor exists), their union has size five and their intersection has size three. Choose a three-set in the union containing its two vertices outside the intersection, and add any extension. If it lies in the union the intersection drops to at most two and can be reduced to at most one inside six vertices by one more extension of a three-set avoiding that intersection. If the extension lies outside the union the intersection is already at most one. If no neighboring edge exists anywhere, minimum three-degree one makes $\mathcal F$ a Steiner system $S(3,4,10)$. But each vertex would then have degree $\binom92/\binom32=12$ and each pair degree $(10-2)/(4-2)=4$. For a fixed block, the number of other blocks meeting it in two points is $6(4-1)=18$, and the number meeting it in one point would be $4(12-1)-2\cdot18=8$. Intersectingness would give $1+18+8=27$ blocks, whereas the design count is $\binom{10}{3}/4=30$. Thus a neighboring edge exists. Take $X$ of size six containing the selected family and propagate with $s=2$ as above.

The exact conjectured threshold $2k+1$ for arbitrary $k,d$ remains beyond these arguments. [Huang and Zhang, Lemmas 3.1–3.3, A.1 and A.3, and Conjecture 4.1](https://arxiv.org/html/2407.14091v1).
