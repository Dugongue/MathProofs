# Internal partitions with restrictions on short cycles

An internal partition divides the vertices of a finite simple graph into two nonempty classes so that each vertex has at least half of its neighbors in its own class. [DeVos’s question](https://www.openproblemgarden.org/op/friendly_partitions) asks whether, for every fixed degree, all sufficiently large regular graphs admit one.

**Theorem.** Suppose that

1. distinct four-cycles have no common edge,
2. distinct triangles have no common vertex, and
3. no triangle shares an edge with a four-cycle or a five-cycle.

Let $a,b$ be integer functions on the vertices with $a,b\ge 3$ and $d\ge a+b-1$ pointwise. Then there is a partition into nonempty sets $A,B$ with $d_A(u)\ge a(u)$ for $u\in A$ and $d_B(v)\ge b(v)$ for $v\in B$. Here $d_S$ counts neighbors in $S$.

In particular, **every triangle-free graph of minimum degree at least five in which four-cycles are pairwise edge-disjoint has an internal partition**, by taking $a=b=\lceil d/2\rceil$. The same conclusion holds with triangles under the three hypotheses above. There is no order threshold.

The proof adapts the extremal partition argument of [Ma and Yang, Section 3](https://arxiv.org/abs/1706.07292), who allow arbitrary triangles in the absence of four-cycles. The point here is to exclude certain configurations of low-degree vertices even when squares occur. This is a sufficient condition for the regular-graph problem. For comparison, [Lin and Zeng, Theorem 1.2](https://arxiv.org/abs/2610.19014) deal with all sufficiently large regular graphs of degrees five and eight.

## Extremal exchanges

Increase $a$ if necessary to obtain $d=a+b-1$. For a function $f$, call a nonempty vertex set $U$ good for $f$ if $d_U\ge f$ on $U$, and call a set deficient for $f$ if it contains no such set.

Suppose the theorem fails. There are no disjoint sets good for $a$ and $b$ respectively. Indeed, starting with the first set, add vertices outside both sets whenever they have at least $a$ neighbors in the growing set. At termination the complement is good for $b$.

Partitions $(A,B)$ with both sides deficient for their respective functions exist. Take a minimal good set $U$ for $a$. Its complement is deficient for $b$, and some $u\in U$ has $d_U(u)=a(u)$ by minimality. Move $u$ to the complement. It has only $b(u)-1$ neighbors there, so both resulting sides are deficient.

Among these partitions maximize

$$
e(A)+e(B)+\sum_{u\in A} b(u)+\sum_{v\in B} a(v),
$$

where $e(S)$ counts induced edges. Call a maximizing partition optimal. In any optimal partition let

$$
X=\{x\in A:d_A(x)<a(x)\},\qquad
Y=\{y\in B:d_B(y)<b(y)\}.
$$

Both are nonempty. Both sides have size at least three since every vertex of $X$ has at least $b$ neighbors across and similarly for $Y$.

Moving $x\in X$ to $B$ increases the objective by $2(a(x)-d_A(x))-1$. Thus $B+x$ contains a good set for $b$. Likewise $A+y$ contains a good set for $a$ for every $y\in Y$. If $xy$ were absent these good sets would omit $y$ and $x$ respectively and be disjoint. Hence all edges between $X$ and $Y$ are present.

Exchanging any $x\in X,y\in Y$ preserves deficiency. Indeed, any good set for $b$ in $B+x-y$ must contain $x$. It must intersect the good set for $a$ in $A+y$, necessarily at $x$. This would give $d_A(x)=a(x)-1$, hence $d_{B-y}(x)=b(x)-1$, impossible. The other side follows symmetrically. The exchange increases the objective by

$$
2\big(a(x)-d_A(x)+b(y)-d_B(y)-2\big).
$$

Consequently all deficits on $X,Y$ are exactly one, and every such exchange gives another optimal partition.

## Excluding simultaneous multiplicity

Call $w\in A\setminus X$ a support of $x\in X$ if $wx$ is an edge and $d_A(w)=a(w)$. Use the symmetric convention in $B$. On either side the low vertices induce maximum degree at most one, since two incident edges there would give two triangles through a common opposite low vertex. Hence $A\setminus X$ and $B\setminus Y$ are nonempty.

Suppose $|X|,|Y|\ge2$. Every edge between the two sets lies on a four-cycle. No vertex outside $X$ in $A$ can see two vertices of $X$, since these already have two common neighbors in $Y$ and a third would yield edge-sharing four-cycles. By deficiency of $A\setminus X$, some vertex there has fewer than $a$ neighbors there. It must be a support $w$ of some $x$. Similarly obtain a support $v$ of $y$. Neither $wy$ nor $vx$ can be present, as either would place a triangle on a square edge. Exchanging $x,y$ now makes $w,y$ low on one side and $v,x$ low on the other. Hence $wv$ is present, giving another square on $xy$, impossible.

We have shown that **at least one low set is a singleton in every optimal partition**. It follows that whenever $w,x,y,v$ form a path with $w,v$ supports of $x,y$ respectively, at least one of $wy,xv$ is present. Otherwise the same exchange gives two low vertices on both sides.

## Supports exist on both sides

Take a vertex $w$ of $A\setminus X$ with fewer than $a(w)$ neighbors in that set. If it has just one neighbor in $X$, it is a support. Otherwise it sees exactly two, say $x,x'$, since three together with any $y\in Y$ would yield edge-sharing squares. Now $Y=\{y\}$, and deficiency of $B-y$ gives a support $v$ of $y$.

The square $xwx'y$ rules out $xx',wy,xv,x'v$ by the triangle restriction, and $wv$ by the square restriction. If $d_A(w)=a(w)$ the path $w,x,y,v$ is impossible by the preceding paragraph. Thus $d_A(w)=a(w)+1$.

Exchange $x,y$, then $y,v$. The second exchange is legal since $v$ lost $y$ without gaining $x$, and $y$ is low after the first exchange. The sides are now $A-x+v,B-v+x$. Here $x',y$ are low and $w,x$ are their respective supports. The path $w,x',y,x$ has neither required chord, a contradiction. This proves that every vertex deficient upon removal of its side’s low set has exactly one neighbor in that low set and is a support. This statement holds on both sides.

## The triangle case

Choose supports $w,v$ of $x,y$. By symmetry take $wy$ present, so $wxy$ is a triangle. In particular $xv$ is absent. Any other support pair on the $A$ side would, together with $y,v$, force a second triangle through $y$. Thus $(x,w)$ is unique. Likewise any support pair on the $B$ side must use $y$, since a different low endpoint would force a second triangle through $x$.

The set $A\setminus(X\cup\{w\})$ is nonempty since $w$ has at least three neighbors in $A$ and just one in $X$. Choose a vertex $z$ deficient there. It must see $w$, by uniqueness of the support pair. It sees no vertex of $X$, since an edge to $x$ creates another triangle and an edge to $x'\ne x$ creates the square $zw y x'z$ sharing $wy$ with the triangle. Thus $d_A(z)=a(z)$. Neither $zy$ nor $zv$ is present, by the triangle and square restrictions at $wy$.

Exchange $x,y$ and then $y,v$ as above. In $A-x+v$ both $w,v$ are low, since $wv$ would give another triangle through $y$. Also $z$ supports $w$. In $B-v+x$ the vertex $y$ is low. If $y$ originally had a second support $v'$, it still supports $y$ since neither $v'v$ nor $v'x$ is possible by the triangle restriction. But $z,w,y,v'$ has neither required chord. Thus $(y,v)$ was the unique support pair in $B$.

Return to the original partition. Choose $t$ deficient in $B\setminus(Y\cup\{v\})$, nonempty as before. It must see $v$. It cannot see $y$ by the triangle restriction, nor another $y'\in Y$ because $tvyxy't$ would be a five-cycle sharing $xy$ with the triangle. Hence $d_B(t)=b(t)$. Also $tx$ is absent by the square $tvyxt$ that would result. Consequently in the same optimal partition $(A-x+v,B-v+x)$, both $y,t$ are low opposite $w,v$, the final contradiction. $\square$
