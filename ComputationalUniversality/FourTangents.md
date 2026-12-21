# Four variables and sufficiently large odd degree

**Theorem.** There is an absolute $s_0$ such that, over every algebraically closed field and for each $s\ge s_0$, the general divided-power form $F$ of degree $2s-1$ in four variables is compressed and satisfies
$$
 \dim (S/I_F^2)_{2s}=4,\qquad (S/I_F^2)_{2s+1}=0 .
$$
Here $I_F$ is its apolar ideal in the polynomial ring $S$. This gives the large odd degree range in four variables of the small tangent space conjecture. The argument does not specify the least threshold.

We use the notation and the deformation argument of [the star configuration chapter](StarTangents.md), §§1–3 and 4–5. Those parts use only $n\ge 4$ and $s\ge 3$ apart from the proof of the rank lemma. We supply that lemma here with $m=s+2$, using a sparse set of marked triples. The randomness below selects a finite incidence pattern, independently of the coefficient field.

## 1. A system on four indices

Write $\bar T=[m]\setminus T$ and use concatenation for distinct indices forming a set. Put
$$
 R_{ijk}=r_{\overline{ijk}},\qquad C_{i|jk}=c_{\overline{ijk},i}.
$$
We must show that for general $G\in S_{2m-5}^*$ the multiset relations $M(c)=N(r)$ force every $R$ to vanish and each row $C_{i|jk}$ to be constant in $jk$.

Each triple is either blank or marked at exactly one of its indices. Choose $G$ as the sum over $i$ of linear functionals factoring through the quotient by $l_i$. In the summand for $i$ prescribe the value on $l_{\bar i}f$ to be
$$
 \sum_{jk: \,ijk\ \text{marked at }i} f(p_{\overline{ijk}}),
 \qquad f\in S_{m-4}.
$$
The sum uses unordered pairs. This prescription is possible because the points in that sum annihilate $l_i$ and multiplication by the image of $l_{\bar i}$ in the quotient ring is injective. Extend the resulting functional linearly. In particular $G$ kills products involving all $m$ labels. For $i\in Q$, $|Q|=4$, put
$$
 g_i(Q)=G(l_{\bar i}l_{\bar Q}).
$$
Only the summand for $i$ contributes. Its contributing triples are exactly those in $Q$ marked at $i$, each with nonzero coefficient. We require nonvanishing only when there is exactly one such triple.

For a split of $Q$ into two pairs $X,Y$, set $A=\bar Y$, $B=\bar X$ and use the relation comparing $l_A l_B$ across the three splits. With $i'$ denoting the mate of $i$, the expression
$$
 \sum_{i\in Q}g_i(Q) C'_{i|Q\setminus\{i,i'\}}
 -
 \sum_{h\notin Q}\ \sum_{x\in X,\ y\in Y}
 R_{xyh}\,g_x(X\cup\{y,h\})\,g_y(Y\cup\{x,h\})
 \tag{1}
$$
must be independent of the split, where
$$
 C'_{i|jk}=C_{i|jk}-R_{ijk}\,G(l_{\overline{jk}}l_{\overline{ijk}}).
$$

Indeed the doubled indices in $\bar Q$ give zero in $M$ since removal of one occurrence still leaves every index. The single indices give the stated derivative sum before changing $C$ to $C'$. In $N$ the omitted triple $T$ of the evaluation must meet both $X$ and $Y$, or one product has full support. If $T\subset Q$, write $T=\{i\}\cup\{j,k\}$ with $jk$ a pair of the split. Its two factors evaluate to $g_i(Q)$ and $G(l_{\overline{jk}}l_{\overline{ijk}})$, giving the change of variables. Otherwise $T=xyh$ with exactly one index outside $Q$. The products $l_B l_{\bar T}$ and $l_A l_{\bar T}$ are respectively $l_{\bar x}l_{\overline{X\cup\{y,h\}}}$ and $l_{\bar y}l_{\overline{Y\cup\{x,h\}}}$. This proves (1).

## 2. Sufficient properties of the marks

Use the following three conditions.

1. For each $i$ the graph on the remaining labels with edges $jk$ for triples $ijk$ marked at $i$ is connected.
2. Given a set of at most four labels, one can adjoin a fresh label $a$ so that every triple through $a$ and two of the given labels is blank. One can also prescribe that exactly one specified such triple is marked at one specified index of it, keeping the rest blank.
3. For every ordered triple $i,j,k$ which is blank or marked at $k$, there are distinct fresh $a,b$ with the following properties. Among the triples of $\{i,j,k,a,b\}$ other than $ijk$, exactly $ika$ and $jkb$ are marked, respectively at $i$ and $j$. For $Q=ijab$ and every $h$ outside these five labels, at most one triple consisting of $h$ and two members of $Q$ is marked.

To kill any given $R_{ijk}$, order its indices so that the third condition applies. All triples within $Q$ are blank, so the derivative sum vanishes. For $h$ outside the five labels, a nonzero product in (1) would need two distinct triples marked at $x$ and $y$, each involving $h$. For $h=k$ the only contributing centers can be $i,j$, since the possible mark at $k$ cannot be a center in $Q$. The pairs must be $ia,jb$ for both indicated marks to contribute. On that split the coefficient of $R_{ijk}$ is nonzero, and on the other two splits the sum is zero. Thus $R_{ijk}=0$.

Consequently $C'=C$. If $ijk$ is marked at $i$, adjoin $a$ making all triples involving $a$ blank within this four-set. The only nonzero coefficient is $g_i$, so
$$
 C_{i|jk}=C_{i|ja}=C_{i|ka}.
$$
For two adjacent graph edges $jk,kl$ at $i$ we may use the same $a$ by condition 2 applied to $ijkl$. Thus condition 1 gives a common value on all edges in row $i$. If $ijk$ is blank, choose $a$ so that the only mark on $ijka$ is on $ika$ at $i$. Then $C_{i|jk}$ agrees with the edge value $C_{i|ka}$. Finally suppose $ijk$ is marked at $j$, renaming $j,k$ if needed. Again choose $a$ so the only additional mark is on $ika$ at $i$. In row $j$ the entries on $ik,ia,ka$ are already equal by the edge and blank cases. Thus the contribution from $j$ is constant across splits. The nonzero coefficient at $i$ again forces $C_{i|jk}=C_{i|ka}$.

## 3. Existence of the pattern

Mark each triple independently with probability $p=m^{-3/4}$, choosing the center uniformly. At a given $i$ each graph edge is present independently with probability $p/3$. The probability of disconnection is at most
$$
 \sum_{1\le t\le (m-1)/2}\binom{m-1}{t}
 (1-p/3)^{t(m-1-t)}
 \le \exp(-\Omega(m^{1/4})),
$$
by summing a geometric majorant using $\binom{m-1}{t}\le m^t$. For each request in condition 2 the fresh labels are independent trials each succeeding with probability at least $(p/3)(1-p)^6$. Both conditions thus hold with probability tending to one by a union bound.

Fix $i,j,k$ and condition on the status of $ijk$. Expose all triples with exactly two members of this fixed set. In one half of the remaining labels seek candidates $a$ having only $ika$ marked among these exposed triples through $a$, with center $i$. In the other half seek $b$ analogously with only $jkb$ marked at $j$. Each success has probability $(p/3)(1-p)^2$. By binomial concentration, except with probability $\exp(-\Omega(m^{1/4}))$, each half gives at least $L=\lfloor m^{1/4}/20\rfloor$ candidates and at most $3m^{1/4}$ labels $h$ in total have $ijh$ marked. Pair the first $L$ successful labels of each half into $L$ disjoint candidate pairs.

For each candidate $(a,b)$ check that $iab,jab,kab$ are blank and check condition 3 for $h$ outside the fixed triple and **all** selected pairs. These checks, conditional on the exposure, are independent between candidates. Indeed any new triple examined must involve a label of the candidate and no label of another candidate. The probability of failure per candidate is bounded by
$$
 3p+ 3m^{1/4}\cdot 5p + m\binom52 p^2 = O(m^{-1/2}).
$$
The first term checks the three blanks. For each $h$ the status of $ijh$ is known. If it is marked we require all five remaining triples blank, and otherwise at most one of them may be marked. Hence the probability that at least half the pairs fail is at most $2^L(O(m^{-1/2}))^{\lceil L/2\rceil}$.

It remains to check $h$ belonging to another selected pair. Here $ijh$ is blank by candidate selection. Among the still unexposed triples whose marks could spoil these checks there are at most $10L^2$ possibilities, each involving precisely two candidate pairs. Their expected number of marks is at most $10L^2p$. The probability that at least $\lceil L/5\rceil$ are marked is bounded by
$$
 \binom{10L^2}{\lceil L/5\rceil}p^{\lceil L/5\rceil}
 \le (50eLp)^{\lceil L/5\rceil}.
$$
Outside this event fewer than $2L/5$ candidates can be spoiled, since each mark affects at most two candidates. Some candidate survives both stages. The bounds allow a union over all ordered triples. This proves existence for every sufficiently large $m$.

We have established the rank lemma on one specialization for each such $m$. The row constants always solve the equations with $R=0$, so maximal rank is open in the full space of $G$. In particular the additional nonvanishing conditions used to recover translations in §4 of the star argument can be imposed there. Its order-two argument and §5 now give the theorem. $\square$
