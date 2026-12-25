# Individualizing generalized polygons with $O(\log\log n)$ points

## 1. Setting

**Generalized polygons.** An incidence structure $\mathcal S=(P,\mathcal L,\mathrm I)$ with points $P$, lines $\mathcal L$ and a symmetric incidence relation $\mathrm I$ has a bipartite *incidence graph* on $P\cup\mathcal L$. Write $d(u,w)$ for the distance in this graph. For $m\ge 2$, $\mathcal S$ is a *weak generalized $2m$-gon* if its incidence graph has diameter $2m$ and girth $4m$. Elements $u,w$ with $d(u,w)=2m$ are *opposite*. The *valency* of an element is the number of elements incident with it. A weak generalized $2m$-gon is *thick* if every element has valency at least $3$. It has *order* $(s,t)$ if every line has $s+1$ points and every point lies on $t+1$ lines. An *apartment* is a cycle of length $4m$ in the incidence graph. A *generalized quadrangle, hexagon, octagon* is the case $m=2,3,4$.

We identify a line with its set of points; two points lie on at most one common line (a second one would give a $4$-cycle). The *collinearity graph* $\Gamma$ of $\mathcal S$ has vertex set $P$, with distinct points adjacent when they are collinear. A path in $\Gamma$ of length $k$ between points at incidence distance $2k$ is called a *geodesic*; see Lemma 1.1(c).

By the Feit–Higman theorem [FH], finite thick generalized $2m$-gons with $m\ge 2$ exist only for $m\in\{2,3,4\}$. We use the following inequalities for a finite thick generalized $2m$-gon of order $(s,t)$:

* $m=2$ (Higman; see [PT, 1.2.3]): $s\le t^2$ and $t\le s^2$;
* $m=3$ (Haemers–Roos [HR]): $s\le t^3$ and $t\le s^3$;
* $m=4$ (Higman [Hi]): $s\le t^2$ and $t\le s^2$.

In all three cases write $s\le t^{k_m}$, $t\le s^{k_m}$ with $k_2=2$, $k_3=3$, $k_4=2$, and put
$$\alpha_m = 1+\frac{1}{(m-1)(k_m+1)},\qquad \alpha_2=\tfrac43,\quad \alpha_3=\tfrac98,\quad \alpha_4=\tfrac{10}{9}.$$

**Colour refinement.** For a vertex colouring $\chi$ of a graph, colour refinement replaces $\chi(v)$ by the pair consisting of $\chi(v)$ and the multiset of colours of the neighbours of $v$, and iterates until the partition into colour classes (*cells*) no longer changes. The result is the *stable* colouring. It is *equitable*: for any two cells $D,D'$, all vertices of $D$ have the same number of neighbours in $D'$. *Individualizing* a set $S$ of vertices means giving each vertex of $S$ its own new colour before refining. We use two standard properties: (i) the stable colouring obtained from a finer initial colouring is finer, so individualizing more vertices can only enlarge the set of singleton cells; (ii) with canonical naming of colours, colour refinement commutes with isomorphisms. The *individualization number* $\iota(\Gamma)$ is the least size of a set $S$ whose individualization makes the stable colouring discrete.

## 2. Basic facts about weak generalized polygons

**Lemma 1.1.** Let $\mathcal S$ be a weak generalized $2m$-gon.

(a) A walk in the incidence graph of length $\ell\le 2m$ that never immediately returns to the element it just left (a *non-backtracking* walk) is a shortest path between its ends, and the only one if $\ell<2m$. In particular its ends are at distance $\ell$, and elements at distance $<2m$ are joined by a unique shortest path.

(b) If $z$ is a point and $L$ a line not incident with $z$, there is a unique point $\mathrm{proj}_L(z)$ on $L$ nearest to $z$; every other point of $L$ is at distance $d(z,L)+1$ from $z$.

(c) If $x,y$ are points with $d(x,y)=2k<2m$, then the $\Gamma$-distance of $x,y$ is $k$, the path of length $k$ in $\Gamma$ is unique, and its points are the points of the shortest incidence path.

(d) If $a\neq b$ are collinear points on the line $L$, the common $\Gamma$-neighbours of $a,b$ are exactly the points of $L\setminus\{a,b\}$.

*Proof.* (a) A non-backtracking walk of length $\ell\le 2m$ has no repeated vertex: a repetition would give a closed non-backtracking subwalk of length at most $2m$, which contains a cycle of length less than $4m$. If its ends were joined by a path of length $\ell'<\ell$, the union of the two paths would contain a cycle of length at most $\ell+\ell'<4m$. If $\ell<2m$ and the ends were joined by a second path of length $\ell$, the union would contain a cycle of length at most $2\ell<4m$. Both are impossible.

(b) $d(z,L)$ is odd and at most $2m-1$, so by (a) the shortest path from $z$ to $L$ is unique; its last point is the unique point of $L$ at distance $d(z,L)-1$. Any other point $p\in L$ is reached by that path followed by $L,p$, a non-backtracking walk of length $d(z,L)+1\le 2m$, so $d(z,p)=d(z,L)+1$ by (a).

(c) A $\Gamma$-path $x=w_0,\dots,w_k=y$ gives an incidence walk of length $2k$ through the lines $w_{i-1}w_i$. If two consecutive lines coincided, $w_{i-1},w_{i+1}$ would be collinear and the $\Gamma$-path could be shortened. So a $\Gamma$-path of length $\le k$ yields a non-backtracking incidence walk of length $\le 2k$; by (a) the $\Gamma$-distance is $k$ and a $\Gamma$-path of length $k$ is the unique shortest incidence path.

(d) A common neighbour $w\notin L$ would give the cycle $a,L,b,bw,w,wa,a$ of length $6<4m$. ∎

**Lemma 1.2.** Let $\mathcal S$ be a weak generalized $2m$-gon.

(a) Opposite elements have the same valency.

(b) For every apartment $\Sigma$, every element is opposite some element of $\Sigma$.

(c) If $\mathcal S$ is thick, any two elements of the same type (two points, or two lines) have a common opposite element. Consequently a thick weak generalized $2m$-gon has an order $(s,t)$ with $s,t\ge 2$.

*Proof.* (a) Let $x,y$ be opposite. For $e$ incident with $x$, $d(e,y)=2m-1$, so by Lemma 1.1(a) there is a unique shortest path from $e$ to $y$; let $f(e)$ be its element incident with $y$. If $f(e)=f(e')$ with $e\neq e'$, the walks $x,e,\dots,f(e)$ and $x,e',\dots,f(e')$ would be two distinct paths of length $2m-1$ between elements at distance $\le 2m-1$, contradicting Lemma 1.1(a). So $f$ is injective; by symmetry the valencies are equal.

(b) Let $z$ be an element and $w\in\Sigma$ an element of $\Sigma$ nearest to $z$, at distance $k$. If $k=2m$ we are done. Otherwise let $e$ be the neighbour of $w$ on a shortest path from $z$ to $w$ (if $k\ge1$); by minimality $e\notin\Sigma$. Walk from $z$ to $w$ and then $2m-k$ steps along $\Sigma$ in either direction. This walk is non-backtracking (at $w$ it passes from $e\notin\Sigma$ to an element of $\Sigma$) and has length $2m$, so by Lemma 1.1(a) its end, an element of $\Sigma$, is opposite $z$.

(c) Let $x,y$ be of the same type with $d(x,y)=2k$, and let $x=u_0,u_1,\dots,u_{2k}=y$ be a shortest path ($k<m$). Choose an element $w$ incident with $u_k$ different from $u_{k-1}$ and $u_{k+1}$ (thickness; if $k=0$ any $w$), and extend $u_k,w$ to a non-backtracking walk $u_k,w,\dots,z$ of length $2m-k$ (every element has valency $\ge 2$). The walks $u_0,\dots,u_k,w,\dots,z$ and $u_{2k},\dots,u_k,w,\dots,z$ are non-backtracking of length $2m$, so $z$ is opposite both $x$ and $y$ by Lemma 1.1(a). By (a), $x$ and $y$ have the same valency. Hence all points have one valency $t+1$ and all lines one valency $s+1$. ∎

**Lemma 1.3.** In a generalized $2m$-gon of order $(s,t)$:

(a) the number of points depends only on $(s,t)$;

(b) for a line $L$, exactly $s^{m-1}t^{m}$ lines are opposite $L$;

(c) for a point $z$ on a line $L$, exactly $(st)^{m-1}$ points $y$ satisfy $d(z,y)=2m-2$ with the shortest path from $z$ to $y$ not passing through $L$.

*Proof.* By Lemma 1.1(a), elements at distance $j\le 2m-2$ from a fixed element correspond bijectively to non-backtracking walks of length $j$ from it, and the number of such walks depends only on $(s,t)$. (a) Counting points by their distance from a fixed point $x$: those at distance $\le 2m-2$ are counted by walks; each point opposite $x$ is the end of exactly $t+1$ non-backtracking walks of length $2m$ from $x$ (one through each line on it, the rest of the walk being the unique shortest path from $x$ to that line). So the total depends only on $(s,t)$. (b) Non-backtracking walks $L,p_1,L_1,\dots,p_m,L_m$ number $(s+1)t(st)^{m-1}$; each ends at a line opposite $L$ by Lemma 1.1(a), and each opposite line $M$ is reached by exactly $s+1$ of them (one through each point of $M$). (c) Walks of length $2m-2$ from $z$ starting with a line other than $L$ number $(ts)^{m-1}$, and they end at distinct points at distance $2m-2$ from $z$. ∎

## 3. Closed sets and sub-polygons

Fix a thick generalized $2m$-gon $\mathcal S$ of order $(s,t)$. For $C\subseteq P$, a *$C$-line* is a line containing at least two points of $C$. Call $C$ *closed* if

* **(P)** for $x,y\in C$ with $d(x,y)\le 2m-2$, every point on the shortest path from $x$ to $y$ lies in $C$; and
* **(PL)** for every $C$-line $L$ and every $x\in C$ not on $L$, $\mathrm{proj}_L(x)\in C$.

Let $\mathcal S_C$ be the incidence structure with point set $C$, line set the $C$-lines, and the induced incidence. A *sub-$2m$-gon* of $\mathcal S$ is a generalized $2m$-gon $(P',\mathcal L',\mathrm I')$ with $P'\subseteq P$, $\mathcal L'\subseteq\mathcal L$ and $\mathrm I'$ the induced incidence.

**Lemma 2.1 (colour refinement realizes the closure).** Individualize any set of points of $\Gamma$ and let $C$ be the set of singleton cells of the stable colouring. Then $C$ is closed.

*Proof.* For a singleton cell $\{u\}$ and each $j$, the set $N_j(u)$ of points at $\Gamma$-distance $j$ from $u$ is a union of cells. Indeed, by equitability each cell either is contained in $N_1(u)$ or misses it; inductively, if $N_0(u),\dots,N_{j-1}(u)$ are unions of cells, then all vertices of a cell outside $N_{\le j-1}(u)$ have the same number of neighbours in $N_{j-1}(u)$, so the cell lies in $N_j(u)$ or misses it.

(P): Let $x,y\in C$ with $d(x,y)=2k\le 2m-2$ and let $x=w_0,\dots,w_k=y$ be the $\Gamma$-geodesic. By Lemma 1.1(c), $N_i(x)\cap N_{k-i}(y)=\{w_i\}$; this set is a union of cells, so $\{w_i\}$ is a cell.

(PL): Let $a,b\in C$ lie on $L$, let $x\in C\setminus L$ and $p=\mathrm{proj}_L(x)$; we may assume $p\notin\{a,b\}$. By Lemma 1.1(d), $L\setminus\{a,b\}=N_1(a)\cap N_1(b)$ is a union of cells. By Lemma 1.1(b) and (c), $p$ is at $\Gamma$-distance $j:=(d(x,L)-1)/2$ from $x$, while every other point of $L$ is at incidence distance $2j+2$ from $x$ and so not at $\Gamma$-distance $j$. So the cell of $p$ lies in $(L\setminus\{a,b\})\cap N_j(x)=\{p\}$. ∎

**Lemma 2.2.** Let $C$ be closed and suppose $\mathcal S_C$ contains an apartment. Then $\mathcal S_C$ is a weak generalized $2m$-gon, and elements opposite in $\mathcal S$ are opposite in $\mathcal S_C$.

*Proof.* The incidence graph of $\mathcal S_C$ is a subgraph of that of $\mathcal S$, so its girth is at least $4m$, and it is exactly $4m$ because of the apartment. Write $d_C$ for its distance; $d_C\ge d$.

*Shortest paths between non-opposite points.* If $x,y\in C$ and $d(x,y)\le 2m-2$, all points of the $\Gamma$-geodesic lie in $C$ by (P), and consecutive ones span $C$-lines. So $d_C(x,y)=d(x,y)$.

*Every point of $C$ lies on a $C$-line.* Let $x\in C$ and let $L$ be a line of the apartment; $L$ contains two points of the apartment, so it is a $C$-line. If $x\in L$ we are done. Otherwise $p=\mathrm{proj}_L(x)\in C$ by (PL), $d(x,p)\le 2m-2$, and the first line of the geodesic from $x$ to $p$ is a $C$-line through $x$.

*Diameter.* For $x\in C$ and a $C$-line $M\not\ni x$: $p=\mathrm{proj}_M(x)\in C$ and $d(x,p)\le 2m-2$, so $d_C(x,M)\le d(x,p)+1\le 2m-1$. For two $C$-lines $L,M$: pick $x\in L\cap C$; then $d_C(L,M)\le 1+d_C(x,M)\le 2m$. For opposite points $x,y\in C$: take a $C$-line $M$ through $x$; then $d_C(x,y)\le 1+d_C(M,y)\le 2m$. So the diameter of $\mathcal S_C$ is at most $2m$, hence exactly $2m$ (the apartment contains opposite elements). Finally if $d(u,w)=2m$ then $2m\le d_C(u,w)\le 2m$. ∎

**The seeds.** Let $m\in\{2,3,4\}$. Choose opposite points $x,y$, three distinct lines $L_1,L_2,L_3$ through $x$ (possible as $t\ge2$), put $c_i=\mathrm{proj}_{L_i}(y)$, and choose $a_i\in L_i\setminus\{x,c_i\}$ (possible as $s\ge 2$). Let $\gamma_i$ be the shortest path from $x$ to $y$ through $L_i$, and write $\gamma_i(k)$ for its element at distance $k$ from $x$ ($0\le k\le 2m$); so $\gamma_i(1)=L_i$, $\gamma_i(2)=c_i$. The seed $\Sigma_m$ is:

* $m=2$: $\{x,y,a_1,a_2,a_3\}$;
* $m=3$: $\{x,y,a_1,a_2,a_3,b\}$, where $b$ is a point of the line $\gamma_1(3)$ other than $\gamma_1(2),\gamma_1(4)$;
* $m=4$: $\{x,y,a_1,a_2,a_3,b,e\}$, where $b$ is a point of the line $\gamma_1(3)$ other than $\gamma_1(2),\gamma_1(4)$, and $e\neq\gamma_1(4)$ is a point of a line $N$ through $\gamma_1(4)$ with $N\notin\{\gamma_1(3),\gamma_1(5)\}$.

So $|\Sigma_m|=m+3$.

**Lemma 2.3 (seed lemma).** Let $m\in\{2,3,4\}$. If $C$ is closed and $\Sigma_m\subseteq C$, then $\mathcal S_C$ is a thick generalized $2m$-gon; in particular it has an order $(s_C,t_C)$ with $s_C,t_C\ge 2$, and it is a sub-$2m$-gon of $\mathcal S$.

*Proof.* By (PL), $c_i\in C$ (the line $L_i$ contains $x,a_i\in C$ and $y\notin L_i$). Since $d(c_i,y)=2m-2$, all points of $\gamma_i$ lie in $C$ by (P), and every line of $\gamma_i$ is a $C$-line. The union $\gamma_1\cup\gamma_2$ is a closed non-backtracking walk of length $4m$, hence an apartment of $\mathcal S_C$. By Lemma 2.2, $\mathcal S_C$ is a weak generalized $2m$-gon, and opposition in $\mathcal S$ implies opposition in $\mathcal S_C$. Below, "valency" means valency in $\mathcal S_C$, and oppositions are verified in $\mathcal S$ with Lemma 1.1(a) by exhibiting non-backtracking walks of length $2m$.

*Symmetry of positions.* For $i\neq j$ and $0\le k\le 2m$, $\gamma_i(k)$ is opposite $\gamma_j(2m-k)$: walk back along $\gamma_i$ to $x$ and then along $\gamma_j$; the walk turns at $x$ from $L_i$ to $L_j\ne L_i$. By Lemma 1.2(a), $\mathrm{val}\,\gamma_i(k)=\mathrm{val}\,\gamma_j(2m-k)$. Using a third index, $\mathrm{val}\,\gamma_1(k)=\mathrm{val}\,\gamma_2(2m-k)=\mathrm{val}\,\gamma_3(k)$, and similarly for any pair of indices; so $v_k:=\mathrm{val}\,\gamma_i(k)$ does not depend on $i$, and $v_k=v_{2m-k}$. It suffices to show $v_k\ge 3$ for $0\le k\le m$.

* $v_0\ge3$: $x$ lies on the $C$-lines $L_1,L_2,L_3$.
* $v_1\ge3$: $L_1$ contains $x,a_1,c_1\in C$, which are distinct.
* $a_j$ is opposite $y$: walk from $y$ along $\gamma_j$ to $c_j$, then $L_j,a_j$ (non-backtracking since $a_j\ne c_j$). Hence $\mathrm{val}(a_j)=v_{2m}=v_0\ge3$.

*Case $m=2$.* $c_1$ is opposite $a_2$ (walk $c_1,L_1,x,L_2,a_2$). So $v_2=\mathrm{val}(a_2)\ge 3$.

*Case $m=3$.* The point $b$ is opposite $a_2$ (walk $b,\gamma_1(3),c_1,L_1,x,L_2,a_2$, non-backtracking as $b\neq c_1$) and opposite $c_2$ (walk $b,\gamma_1(3),c_1,L_1,x,L_2,c_2$). So $v_2=\mathrm{val}(c_2)=\mathrm{val}(b)=\mathrm{val}(a_2)\ge3$. The line $\gamma_1(3)$ contains the three points $\gamma_1(2),\gamma_1(4),b$ of $C$, so $v_3\ge 3$.

*Case $m=4$.* The point $b$ is opposite $\gamma_2(4)$ (walk $b,\gamma_1(3),\gamma_1(2),L_1,x,L_2,\gamma_2(2),\gamma_2(3),\gamma_2(4)$) and opposite $\gamma_2(6)$ (walk $b,\gamma_1(3),\gamma_1(4),\gamma_1(5),\gamma_1(6),\gamma_1(7),y,\gamma_2(7),\gamma_2(6)$, non-backtracking since $b\ne\gamma_1(4)$ and $\gamma_1(7)\ne\gamma_2(7)$, the paths $\gamma_1,\gamma_2$ being internally disjoint). So $v_4=\mathrm{val}(b)=v_6=v_2$. The point $\gamma_1(4)$ lies on the three $C$-lines $\gamma_1(3),\gamma_1(5),N$ (the line $N$ contains $\gamma_1(4),e\in C$), so $v_4\ge3$ and hence $v_2\ge 3$. The line $\gamma_1(3)$ contains $\gamma_1(2),\gamma_1(4),b$, so $v_3\ge3$.

(The paths $\gamma_i,\gamma_j$ are internally disjoint: a common interior element at distance $k$ from $x$ would give two distinct shortest paths of length $k<2m$ from $x$.)

So every element of the apartment $\gamma_1\cup\gamma_2$ has valency at least $3$. By Lemma 1.2(b) every element of $\mathcal S_C$ is opposite some element of this apartment, and by Lemma 1.2(a) has valency at least $3$. Thus $\mathcal S_C$ is thick, and by Lemma 1.2(c) it has an order. ∎

## 4. Growth of sub-polygons

**Lemma 3.1 (growth lemma).** Let $\mathcal S$ be a thick generalized $2m$-gon of order $(s,t)$ and $\mathcal S'$ a sub-$2m$-gon of order $(s',t')$.

(a) Distances in $\mathcal S'$ and in $\mathcal S$ agree on elements of $\mathcal S'$.

(b) If $s'<s$ then $s'^{\,m-1}t'^{\,m}\le (st)^{m-1}$. If $t'<t$ then $s'^{\,m}t'^{\,m-1}\le (st)^{m-1}$.

(c) If $\mathcal S'\neq\mathcal S$ then $s'<s$ or $t'<t$.

(d) If $m\in\{2,3,4\}$, $\mathcal S'\ne\mathcal S$ and $\mathcal S'$ is thick, then $st\ge (s't')^{\alpha_m}$.

*Proof.* (a) Let $u,w$ be elements of $\mathcal S'$ with $d(u,w)<d'(u,w)$ ($d'$ the distance in $\mathcal S'$; always $d\le d'\le 2m$). The two shortest paths, in $\mathcal S$ and in $\mathcal S'$, are distinct and have total length $<4m$, so their union contains a cycle of length $<4m$, a contradiction.

(b) Suppose $s'<s$. Then some line $L$ of $\mathcal S'$ carries a point $z$ of $\mathcal S$ that is not in $P'$. Let $M$ be a line of $\mathcal S'$ opposite $L$ in $\mathcal S'$, hence in $\mathcal S$ by (a). Then $d(z,M)=2m-1$ (it is odd, at most $2m-1$, and at least $d(L,M)-1$). Let $y_M=\mathrm{proj}_M(z)$, so $d(z,y_M)=2m-2$ and the shortest path from $z$ to $y_M$ does not pass through $L$ (otherwise $d(L,y_M)\le 2m-3$, while $d(L,y_M)\ge d(L,M)-1$).

*$y_M\notin P'$.* Otherwise $d(L,y_M)=2m-1$, and the walk $L,z,\dots,y_M$ is non-backtracking of length $2m-1$, hence the unique shortest path from $L$ to $y_M$. By (a) the shortest path in $\mathcal S'$ from $L$ to $y_M$ has the same length, so it is this path, and $z\in P'$; a contradiction.

*$M\mapsto y_M$ is injective.* If $y_M=y_{M'}$ with $M\ne M'$, the lines $M,M'$ of $\mathcal S'$ are at distance $2$ in $\mathcal S$, hence in $\mathcal S'$ by (a), so they meet in a point of $P'$, which is their unique common point $y_M$; this contradicts $y_M\notin P'$.

By Lemma 1.3(b) applied to $\mathcal S'$ there are $s'^{\,m-1}t'^{\,m}$ lines $M$, and by Lemma 1.3(c) applied to $\mathcal S$ at most $(st)^{m-1}$ possible points $y_M$. The second inequality is the first one applied to the dual polygons (points and lines exchanged; orders $(t,s)$ and $(t',s')$).

(c) If $s'=s$ and $t'=t$ then $|P'|=|P|$ by Lemma 1.3(a), and likewise for lines.

(d) Suppose $s'<s$. Since $\mathcal S'$ is thick, $s'\le t'^{\,k_m}$, so $s't'\le t'^{\,k_m+1}$ and $t'\ge (s't')^{1/(k_m+1)}$. By (b),
$$(st)^{m-1}\ge (s't')^{m-1}\,t'\ge (s't')^{\,m-1+\frac{1}{k_m+1}},$$
which is $st\ge(s't')^{\alpha_m}$. The case $t'<t$ is dual, using $t'\le s'^{\,k_m}$. By (c) one of the two cases occurs. ∎

## 5. The main theorem

**Theorem 4.1.** Let $m\in\{2,3,4\}$ and let $\Gamma$ be the collinearity graph of a finite thick generalized $2m$-gon $\mathcal S$ of order $(s,t)$. Then
$$\iota(\Gamma)\ \le\ m+3+\Big\lfloor \log_{\alpha_m}\log_4(st)\Big\rfloor .$$
Explicitly: $\iota\le 5+\lfloor\log_{4/3}\log_4(st)\rfloor$ for generalized quadrangles, $\iota\le 6+\lfloor\log_{9/8}\log_4(st)\rfloor$ for generalized hexagons, and $\iota\le 7+\lfloor\log_{10/9}\log_4(st)\rfloor$ for generalized octagons.

*Proof.* Individualize the $m+3$ points of a seed $\Sigma_m$ and let $X_0$ be the set of singleton cells. By Lemma 2.1, $X_0$ is closed, and it contains $\Sigma_m$; by Lemma 2.3, $\mathcal S_{X_0}$ is a thick sub-$2m$-gon of some order $(s_0,t_0)$ with $s_0t_0\ge 4$.

Suppose $X_i$ has been defined, is closed, contains $\Sigma_m$, and $X_i\ne P$. Individualize one more point $p\notin X_i$ and let $X_{i+1}$ be the new set of singleton cells. By monotonicity of colour refinement, $X_{i+1}\supseteq X_i\cup\{p\}$. By Lemmas 2.1 and 2.3, $\mathcal S_{X_{i+1}}$ is a thick generalized $2m$-gon of order $(s_{i+1},t_{i+1})$. Every $X_i$-line is an $X_{i+1}$-line, so $\mathcal S_{X_i}$ is a proper sub-$2m$-gon of $\mathcal S_{X_{i+1}}$, and Lemma 3.1(d), applied inside $\mathcal S_{X_{i+1}}$, gives $s_{i+1}t_{i+1}\ge (s_it_i)^{\alpha_m}$.

Whenever $X_k$ is defined, $s_kt_k\ge 4^{\alpha_m^{\,k}}$ by induction, and $s_kt_k\le st$: if $X_k=P$ then $\mathcal S_{X_k}=\mathcal S$, and otherwise $\mathcal S_{X_k}$ is a proper sub-$2m$-gon of $\mathcal S$ and Lemma 3.1(d) gives $st\ge (s_kt_k)^{\alpha_m}$. Hence $k\le\log_{\alpha_m}\log_4(st)$ for every defined $X_k$. So the construction stops, which happens only when the set of singleton cells is all of $P$, i.e. the colouring is discrete, after at most $\lfloor\log_{\alpha_m}\log_4(st)\rfloor$ additional individualized points. ∎

**Corollary 4.2.** Let $n=|P|$. Canonical forms (hence isomorphism) of collinearity graphs of finite thick generalized quadrangles, hexagons and octagons can be computed in time $n^{O(\log\log n)}$. Moreover $|\mathrm{Aut}(\Gamma)|\le n^{\iota(\Gamma)}=n^{O(\log\log n)}$.

*Proof.* Let $k=\iota(\Gamma)$; it is found by trying $k=0,1,2,\dots$. For every ordered $k$-tuple of vertices, individualize it, refine with canonical colour names, and if the result is discrete, order the vertices by colour and record the resulting adjacency matrix; output the lexicographically least matrix recorded. Since colour refinement commutes with isomorphisms, the output is a canonical form. There are at most $n^k$ tuples, each handled in polynomial time, and $k=O(\log\log(st))=O(\log\log n)$ because $st<n$. For the automorphism bound: an automorphism fixing a $k$-tuple whose individualization yields a discrete colouring fixes every cell, hence every vertex; so the orbit of such a tuple under $\mathrm{Aut}(\Gamma)$ is regular and has at most $n^k$ elements. ∎

**Remark 4.3.** Since $s\ge2$, every clique of $\Gamma$ with at least three vertices lies on a line (Lemma 1.1(d)), so the lines are exactly the maximal cliques. Thus $\Gamma$ determines $\mathcal S$, and $\mathrm{Aut}(\Gamma)=\mathrm{Aut}(\mathcal S)$; the corollary applies to the geometries themselves and to their duals.

**Remark 4.4 (the $\log\log$ term).** The $\log\log$ term comes only from the length of a chain of nested sub-polygons, and long chains exist: for $q=2^{2^r}$ the subfield chain $W(2)\subset W(4)\subset W(16)\subset\dots\subset W(q)$ of symplectic quadrangles has $r+1$ members, and an adversarial choice of the added points can follow it. The inequality of Lemma 3.1(b) is itself attained, e.g. for the parabolic quadric $Q(4,q)$ of order $(q,q)$ inside the elliptic quadric $Q(5,q)$ of order $(q,q^2)$, where $s'^{\,2}t'=q^3=st$. Whether $\iota$ is bounded by an absolute constant for all thick generalized quadrangles is open.

## 6. A contrast: unbounded rank

**Proposition 5.1.** Let $V=\mathbb F_2^{2m}$ with a non-degenerate alternating form $B$, and let $\Delta$ be the graph on $V\setminus\{0\}$ with $x\sim y$ iff $x\neq y$ and $B(x,y)=0$ (the collinearity graph of the symplectic polar space $W(2m-1,2)$, of rank $m$). Let $R$ be any isomorphism-invariant refinement procedure (colour refinement, $k$-dimensional Weisfeiler–Leman, and so on). The least number of individualized vertices after which $R$ produces a discrete colouring is exactly $2m=\log_2(n+1)$, where $n=2^{2m}-1$.

*Proof.* Lower bound: if $R$ is discrete after individualizing $S$, then every automorphism fixing $S$ pointwise preserves the resulting colouring and so is the identity. If $U=\mathrm{span}(S)\ne V$, pick $0\neq v\in U^{\perp}$; the transvection $x\mapsto x+B(x,v)v$ is an isometry, hence an automorphism of $\Delta$, it fixes $U$ pointwise and is not the identity. So $U=V$ and $|S|\ge 2m$. Upper bound for colour refinement (hence for any refinement at least as strong): individualize a basis $e_1,\dots,e_{2m}$. After one refinement step each other vertex $x$ is coloured by the vector $(B(x,e_i))_i$, which determines $x$ since $B$ is non-degenerate. ∎

This elementary fact, which we do not claim as new, shows that the bound of Theorem 4.1 depends on the rank of the geometry being $2$: polar spaces of unbounded rank over $\mathbb F_2$ need $\Theta(\log n)$ individualized points.

## References

* [FH] W. Feit, G. Higman, The nonexistence of certain generalized polygons, J. Algebra 1 (1964) 114–131.
* [HR] W. Haemers, C. Roos, An inequality for generalized hexagons, Geom. Dedicata 10 (1981) 219–222.
* [Hi] D. G. Higman, Invariant relations, coherent configurations and generalized polygons, in: Combinatorics (M. Hall, J. H. van Lint, eds.), Mathematical Centre Tracts 57, Amsterdam 1974, 27–43.
* [PT] S. E. Payne, J. A. Thas, Finite Generalized Quadrangles, Pitman 1984; 2nd ed., EMS 2009 (Higman's inequality 1.2.3; subquadrangles 2.2.1).
* [VM] H. Van Maldeghem, Generalized Polygons, Birkhäuser 1998.
