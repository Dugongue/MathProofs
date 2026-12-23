# Intersections of longest cycles at superlinear graph order

Smith's conjecture asks whether every two longest cycles in a $k$-connected graph share at least $k$ vertices. We prove it when the order is $O(k^{3/2})$ with a sufficiently small absolute constant. In particular, for **every** fixed $A$, the conjecture holds for all sufficiently large $k$ whenever the graph has at most $Ak$ vertices.

**Theorem.** Let $G$ be a finite simple $k$-connected graph on $n$ vertices, $k\ge2$. Put $b=\lceil 4n/k\rceil$. If

$$
k\ge 10^{12} b^2,
$$

then any two longest cycles of $G$ have at least $k$ common vertices.

The constant is for convenience. Since $b\le 5n/k$, the hypothesis holds, for example, if $n\le k^{3/2}/5000000$. We do not prove the conjecture for arbitrary $n$.

For context, [Gutiérrez, Theorem 1](https://arxiv.org/abs/2611.07145) proves the conjecture when $n\le9k-30$, and [Ma, Ning and Zhao](https://arxiv.org/abs/2609.20724) obtain an unconditional intersection bound of $k/600$. Our first step uses the fan idea from [Gutiérrez, Proposition 6 and Lemma 7](https://arxiv.org/pdf/2611.07145). We count fan ends in blocks, then use neighbourhoods in place of fans to get a sharper estimate. This forces many paths of maximum possible order in different exterior components. Connectivity then lets us join two of these paths while replacing the paths used in the construction.

## 1. A bound on paths outside a longest cycle

Path order counts vertices. Length counts edges. Write $G-C$ for deletion of all vertices of a cycle $C$. If $C$ is longest, a path with distinct ends on $C$ and all internal vertices outside $C$ cannot be longer than either arc of $C$ between its ends, by replacement.

Every longest cycle has length at least $k+1$. Indeed an end of a longest path has at least $k$ neighbours on it, and the farthest gives such a cycle. Also, for each component $H$ of $G-C$, its neighbourhood on $C$ has size at least $k$, since otherwise its deletion separates $H$ from a surviving vertex of $C$. No two of these neighbours are consecutive, by the replacement observation. Thus every non-Hamiltonian longest cycle has length at least $2k$.

**Claim 1.** No path in $G-C$ has order $r=8b^2$.

Suppose $v_1,\ldots,v_r$ is such a path $P$. By the fan lemma, for each $i$ take $k$ paths from $v_i$ to distinct vertices of $C$, mutually disjoint except for $v_i$, stopping at the first vertex of $C$. Discard those meeting any other vertex of $P$. At least $k-r+1$ paths remain for each index. Different indices need no disjointness condition.

Partition $C$ in cyclic order into blocks of at most $b$ vertices, using $\lceil |C|/b\rceil$ blocks. In one block, suppose two retained paths from $v_i$ end there. For any retained path from $v_j$ ending in the block, we have $|i-j|\le b$. To see this when $i\ne j$, start along the latter path at $v_j$. If it never meets the two paths from $v_i$, join it to either of them via $P[v_i,v_j]$. Otherwise stop at its first contact with one of them, follow that path out to its end on $C$, and use the other path from $v_i$ on the other side of $P[v_i,v_j]$. In both cases we have a simple path through $P[v_i,v_j]$ between distinct vertices of the block, internally outside $C$. The arc within the block has length at most $b-1$, giving the bound.

Consequently the block contains at most $(2b+1)b\le r$ ends counted with multiplicity if any index occurs twice, and at most $r$ otherwise. Since $k\ge 10^{12}b^2$,

$$
r(k-r+1)\le r\left\lceil |C|/b\right\rceil
\le r(k/4+1),
$$

a contradiction. This proves Claim 1.

## 2. The maximum exterior path forces a nearly full cycle

Take longest cycles $C,D$ of equal length $L$. Suppose $X=V(C)\cap V(D)$ has size $x<k$. Neither cycle is Hamiltonian. Let $p$ be the largest order of a path in either $G-C$ or $G-D$. We have $1\le p<8b^2$. Put

$$
t=1000b,\qquad s=pt.
$$

By the hypothesis $p<8b^2<k/8$. In particular $p<L$, so $X$ is nonempty. Between consecutive vertices of $X$ along either cycle there are at most $p$ internal vertices, hence $L\le(p+1)x$. This also holds for $x=1$ by deleting its sole vertex from a cycle. Since $L\ge2k$ and $p<k/8$, we have $p\ge2$ and $x\ge2$.

Fix either cycle as the base, say $C$. Take any path $P=v_1\cdots v_p$ in $G-C$ of order $p$ if one exists. We shall choose sets $A_i$ of vertices of $C$ so that any distinct $u\in A_i$, $w\in A_j$ can be joined by a path internally outside $C$ of length at least $2+|i-j|$.

Call vertices of exterior degree at most $2p$ in $G-C$ low. In $G-C$, every set of fewer than $p$ vertices misses a path from $V(P)$ to the low vertices, allowing trivial paths. Indeed a component after deletion containing a surviving vertex of $P$ has a vertex of remaining degree at most $p-1$, by taking an end of a longest path in that component. Its original exterior degree was at most $2p-2$. Menger's theorem therefore supplies $p$ vertex-disjoint paths from $V(P)$ to low vertices. Every $v_i$ is a start, so no path meets any other vertex of $P$.

Take $A_i$ to be the neighbours on $C$ of the low end reached from $v_i$. Thus $|A_i|\ge k-2p$. The disjoint paths give the required attachment for $i\ne j$. For $i=j$ one can simply join $u,w$ through the low end, which suffices for the length bound even if this path misses $v_i$.

Write $U=\bigcup_i A_i$ and $I(u)=\{i:u\in A_i\}$. For successive $u,w$ in $U$ around $C$, the intervening arc has length at least

$$
2+\max_{i\in I(u),\,j\in I(w)} |i-j|
\ \ge\ 1+\frac{|I(u)|+|I(w)|}{2}.
$$

Indeed the maximum is at least half the sum of the two index spans, by comparing opposite extremes. Summation gives

$$
L\ge |U|+\sum_i |A_i|\ge(p+1)(k-2p).
\tag{1}
$$

One of the two bases admits such a path, so the last bound always holds. Now $n\ge L\ge(p+1)k/2$ by (1). This sharpens the preliminary bound to $p\le 2n/k\le b/2$. Hence $2p\le t$ and

$$
s=pt\le500b^2<k/10000.
$$

We also use the same arc summation with a different choice of sets. If $P$ lies in a component of $G-C$ of order at most $t$, take $A_i$ to be the actual neighbours of $v_i$ on $C$. These sets have size at least $k-t$ and provide the attachment property directly. Thus $|U|\le L-p(k-t)\le k+s$.

## 3. A supply of interchangeable paths

Call the internal vertices between two successive members of $X$ on a cycle a gap, allowing an empty gap. Call a gap full if it has $p$ vertices. For either cycle the total shortage is

$$
(p+1)x-L\le 2(p+1)t\le4s
$$

by (1). Thus at most $4s$ gaps are not full. A full gap of $D$ is a longest path in $G-C$. Distinct full gaps lie in distinct components there. Indeed, if two disjoint paths of order $p$ in the same component existed, a shortest path joining them, together with the longer side of each from the contact point, would contain at least $2\lceil(p+1)/2\rceil>p$ vertices. The same holds with $C,D$ interchanged.

Call a full gap of $D$ good if its component in $G-C$ has order at most $t$ and contains no vertex of any other gap of $D$. At most $n/t\le k/4000$ full gaps fail the first test and at most $4s$ fail the second, since each nonempty nonfull gap lies in just one component. Thus fewer than $k/500$ gaps of $D$ are not good. Define good gaps of $C$ symmetrically. By (1) we have $x\ge k-2p$, so each cycle has at least $99k/100$ good gaps.

Every vertex of a good gap of $D$ is adjacent to all but at most $4s$ members of $X$. Indeed apply the construction of Section 2 to that gap. The $A_i$ are now actual neighbourhoods on $C$, each of size at least $k-t$. Each consecutive pair intersects in at least

$$
2(k-t)-(k+2s)\ge k-4s
$$

vertices. Their intersection lies in $X$, since a common neighbour on $C$ outside $D$ could be inserted into the corresponding edge of $D$. Each vertex belongs to a consecutive pair as $p\ge2$. This proves the assertion, also valid for good gaps of $C$.

Call $z\in X$ typical if it is adjacent to both end vertices of at least three quarters of all good gaps of $C$. Each such gap fails this test of adjacency for at most $8s$ choices of $z$. Double counting gives at most $32s$ atypical vertices. Therefore at least $9k/10$ good gaps of $D$ have both bounding vertices in $X$ typical. Call these gaps eligible.

## 4. Joining two paths

For each eligible gap $P$ of $D$, its component in $G-C$ has at least $k$ neighbours on $C$. Choose one $u_P$ outside $X$, and a shortest path from $P$ to $u_P$ with all vertices except $u_P$ in that component. Its interior avoids $D$ by goodness and shortestness.

If some $u_P$ lies in a good gap $Q$ of $C$, join $P$ to $Q$ by this path. Otherwise all choices lie in at most $k/500$ nongood gaps of $C$. Since $9k/10>k/500$, two eligible gaps $P,P'$ of $D$ choose vertices of the same gap of $C$. Join them by their chosen paths and the portion of this gap between $u_P$ and $u_{P'}$, possibly a single vertex. The chosen paths run in distinct components off $C$, and the joining portion avoids $D$. Thus this is again a simple path whose interior avoids $D$.

In either case retain, in each of the two joined full gaps, a longer portion from its contact vertex to an end, including both vertices of that portion when they are distinct. The resulting path $R$ has at least $2\lceil(p+1)/2\rceil>p$ vertices. Its ends are adjacent to all but at most $8s$ vertices of $X$ in common. It meets $D$ only in the one or two eligible gaps used to form it. Among good gaps of $C$ it meets at most one.

Choose a further eligible gap of $D$ whose bounding vertices are both common neighbours of the ends of $R$. At most $16s$ gaps fail this condition, and $9k/10>16s+2$. Replace the interior of that further gap by $R$. For each of the one or two original gaps of $D$ used in $R$, substitute a different good gap of $C$ disjoint from $R$. These substitutions can be made because both bounding vertices are typical, so at least half the good gaps of $C$ have both ends adjacent to both bounding vertices. There are more than enough to exclude the one possibly meeting $R$ and a previously chosen substitute.

Perform the replacements simultaneously, keeping the cyclic order of $X$. The new gap interiors are pairwise disjoint, avoid $X$, and miss all retained gaps of $D$. This gives a simple cycle, with no loss at the original gaps and a strict gain at the further gap. The contradiction proves the theorem.

## Consequence for longest paths

If $G$ is $k$-connected on $n$ vertices and $k+1\ge10^{12}\lceil4(n+1)/(k+1)\rceil^2$, every two longest paths have at least $k$ common vertices. Indeed add a universal vertex to obtain a $(k+1)$-connected graph. Closing a longest path through the new vertex gives a longest cycle, since any cycle through that vertex opens to a path in $G$, and every cycle avoiding it already has a spanning path on its own vertex set. Apply the theorem and subtract the new vertex. This is the standard reduction recalled in [Gutiérrez, Section 1](https://arxiv.org/pdf/2611.07145).
