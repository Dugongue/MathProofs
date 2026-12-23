# Changing the diagonal separately at each source and target

Let $P$ be the mixed adjacency matrix of a [minimal linkage](../SeeseLinks/Critical.md) on rows $X\cup I$ and columns $Y\cup I$. Fix an arbitrary base diagonal on the internal set $I$. All vector spaces are binary. Put $N=P^{-1}[I,I]$. For each $j\in I$ and each subset $D\subseteq I$ write
$$
 S(j,D)=\operatorname{supp}((P+\operatorname{diag}_I(1_D))^{-1}e_j),\qquad
 E(j,D)=S(j,D)\cap D.
$$
The sets $S(j,D)$ can contain output terminals. The error sets $E(j,D)$ consist only of internal points.

By the [minimality criterion](../SeeseBalance/Flow.md) all these inverses exist. There is one strict order of the internal points such that
$$
 P1_{S(j,D)}=e_j+1_{E(j,D)},\qquad
 \text{every point of }E(j,D)\text{ is later than }j.
 \tag{1}
$$
Indeed the first identity is multiplication. For the second, take a linear extension of the acyclic inverse support with arcs $j\to i$ for $N_{ij}=1$. A diagonal toggle at $v$ updates $N$ to $N+Ne_ve_v^\top N$ because $N_{vv}=0$. Strict lower triangularity persists, and every new arc follows a previous directed path. The reverse toggle gives the converse reachability inclusion. Consequently even the reachability order is independent of $D$. No formula naming this order is assumed.

Use a fixed ordinary MSO certificate for local parities as in [the separation tests](Separation.md). Call $(j,D)$ readable if the column solution $S=S(j,D)$ admits certificates on each row $w$ for the parity of
$$
 \{v\in S:(P+\operatorname{diag}_I(1_D))[w,v]=1\}.
$$
This is an existential test for $S$ using the known right hand side $e_j$. Each row may use fresh parameters. Invertibility forces every accepted $S$ to be the actual solution. The certificates can simply be verified individual orders. There is no demand to order $S$ itself.

## Changes with a bounded number of missing sources

**Theorem 1.** Assume that outside $b$ internal sources each $j$ has at least one readable choice of $D$ for which $E(j,D)$ is individually orderable by a fixed test. Then a single ordinary MSO transduction supplies an internal matrix within rank $b$ of $N$. It can use fresh local choices at different occurrences. The order on the linkage is never queried.

For the proof, take **all** passing witnesses, guessing and checking the order of $E$ when required. The vectors $e_j+1_E$ on $I$ have span of codimension at most $b$, since one per successful source gives independent vectors by (1). Each can be paired with any set by parity along its individual order and one singleton check. Its image under $N$ is exactly $1_{S\cap I}$ by (1). Apply the coordinate basis argument of [Theorem 2](Separation.md) on $I$, with these input and output vectors. This proves the assertion even for arbitrarily many witnesses per source. $\square$

## Only intersections with the target need be counted

For $i\in I$ put $Z_i=\{v\in I:N_{iv}=1\}$. These are mathematical sets in the hypothesis below. They are not given to the transduction.

**Theorem 2.** Let $J,H\subseteq I$ be marked sources and targets. Suppose for each $i\in H$ and $j\in J$ some readable $(j,D)$ satisfies
$$
 E(j,D)\subseteq J,\qquad E(j,D)\cap Z_i
 \text{ has a certified parity}.
 \tag{2}
$$
Then ordinary MSO supplies $N[H,J]$ exactly. The choice of $D$ may depend on both $i$ and $j$, and it may vary again when testing a different candidate set. The only extra parity in (2) concerns one intersection, even if $E(j,D)$ has no supplied order.

**Proof.** For queried $i$ guess $Z\subseteq J$. For every $j\in J$ require some readable witness with $E\subseteq J$ satisfying the certified bit equation
$$
 [j\in Z]+|E\cap Z|\equiv[i\in S]\pmod 2.
$$
The correct $Z_i\cap J$ works by (1) and (2). For any passing candidate with an error take its last wrong position $j$ in the external order. Every point of the witness error set at $j$ is later and in $J$, so its intersection parity is the true one. The equation forces the correct bit at $j$, a contradiction. Consequently taking membership in the unique passing set gives the required entry formula. $\square$

The same argument works for any family of correct equations at $j$ whose other indexed variables are later in a common order, with the same availability of certified evaluations at the true row. The use of a diagonal proves that common direction automatically.

## A relaxation for checking an individual bit

Write $R=X\cup I$ and let $Z_i^*$ be the full row support of $P^{-1}$ at the target $i$. Order $X$ before $I$. Fix one queried internal source $a$. For each $U\subseteq R$ containing $a$, take its last point $j$, necessarily internal. Suppose there is a choice of $D$ for which

* the row parities of the toggled matrix on $S(j,D)$ admit certificates on $U\cup Z_i^*$,
* $E(j,D)\cap Z_i^*$ admits a parity certificate.

No other row checks are needed. The choice may depend on $U$. Then the bit $N_{ia}$ is supplied, even if one cannot certify a complete inverse column for the chosen diagonal.

Indeed guess $Z\subseteq R$ and for every $U$ containing $a$ guess $j\in I\cap U,D,S$. Test the toggled equations with right hand side $e_j$ only on $U\cup Z$. Require $E=S\cap D$ disjoint from $U$ and check the bit equation of Theorem 2 on $Z$. These checks certify both equalities in (1) of [the separation test](Separation.md), since toggling adds the vector $1_E$ to $P1_S$. Soundness follows even for guesses that do not solve the remaining equations. For completeness take $Z=Z_i^*$ and the witness at the last point of $U$. Equation (1) above ensures $E$ misses $U$. The test never needs to recognize the last point or the order.

## Recovering just the order

With readability at each internal point having an outgoing cover, and **without** the extra parity in (2), keep the arcs witnessed by any readable solution. All are strict comparisons by (1), and every cover is in every inverse support since it cannot be represented by a longer path. Reachability of the retained arcs recovers the order by ordinary MSO. This conclusion alone supplies no inverse bits at general comparable pairs.

For example in the path $x,a,b,c,y$ with singleton terminal shores and zero diagonal, the mixed matrix in path order is the identity plus the second subdiagonal. The second subdiagonal squares to zero in size four, so the inverse has the same numerical array. Thus $a\to b\to c$ but $N_{ca}=0$. Testing order intervals cannot simply replace the inverse equations.
