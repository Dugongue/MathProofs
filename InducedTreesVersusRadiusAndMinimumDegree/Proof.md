# Induced trees versus radius and minimum degree

## 1. Setting

All graphs are finite, simple and connected with $n\ge 2$. We write $d$ for the distance, $\operatorname{ecc}(v)$ for the eccentricity, $r=\operatorname{rad}(G)$, $\operatorname{diam}(G)$, $\delta(G)$ for the minimum degree, $\operatorname{tree}(G)$ for the largest order of an induced subtree, and $p(G)$ for the largest order of an induced path. A *centre* is a vertex of eccentricity $r$. A *geodesic* is a shortest path; every geodesic is an induced path, so $\operatorname{tree}(G)\ge p(G)\ge\operatorname{diam}(G)+1$.

**Conjecture 84 of Graffiti.pc** (DeLaViña, *Written on the Wall II*). For every connected graph $G$,
$$\operatorname{tree}(G)\ \ge\ \frac{2\operatorname{rad}(G)}{\delta(G)} .$$

For $\delta=1$ the conjecture reads $\operatorname{tree}(G)\ge 2r$. We use two published theorems.

* **[C]** (Erdős–Saks–Sós, *Maximum induced trees in graphs*, with a proof due to F. Chung.) Every connected graph satisfies $p(G)\ge 2\operatorname{rad}(G)-1$.
* **[F]** (Fajtlowicz, *A characterization of radius-critical graphs*.) Every connected graph of radius $r$ contains an induced $r$-ciliate (defined in §3).

Results of §2 use neither theorem, except Proposition 9(a), which uses [C]. Results of §4 use [F].

## 2. Unconditional results

**Lemma 1 (leaves raise the diameter).** Let $x$ be a leaf with neighbour $y$, and $n\ge 3$. Then $\operatorname{ecc}(x)=\operatorname{ecc}(y)+1\ge r+1$, so $\operatorname{diam}(G)\ge r+1$.

*Proof.* For $w\ne x$, every $x$–$w$ path passes through $y$, so $d(x,w)=d(y,w)+1$. Since $n\ge 3$ there is $w\notin\{x,y\}$, so $\max_{w\ne x}d(y,w)\ge 1=d(y,x)$ and $\operatorname{ecc}(y)=\max_{w\ne x}d(y,w)$. Hence $\operatorname{ecc}(x)=\operatorname{ecc}(y)+1$. ∎

**Proposition 2 (the case $\delta\ge 2$).** If $\delta(G)\ge 2$, then $\operatorname{tree}(G)>\operatorname{rad}(G)\ge 2\operatorname{rad}(G)/\delta(G)$.

*Proof.* $\operatorname{tree}(G)\ge\operatorname{diam}(G)+1\ge r+1>r\ge 2r/\delta$. ∎

**Proposition 3 (easy cases with $\delta=1$).** If $\delta(G)=1$, then $\operatorname{tree}(G)\ge 2r$ holds whenever $r\le 2$ or $\operatorname{diam}(G)\ge 2r-1$.

*Proof.* For $r=1$ an edge is an induced tree on $2$ vertices. For $r=2$ we have $n\ge 3$, so Lemma 1 gives $\operatorname{diam}\ge 3$ and a diametral geodesic is an induced $P_4$. If $\operatorname{diam}\ge 2r-1$, a diametral geodesic has at least $2r$ vertices. ∎

**Theorem 4 (radius three).** If $\operatorname{rad}(G)=3$ and $\operatorname{diam}(G)\ge 4$, then $\operatorname{tree}(G)\ge 6$. Consequently Conjecture 84 holds for all graphs of radius at most $3$.

*Proof.* If $\operatorname{diam}\ge 5$, a diametral geodesic has $6$ vertices. Let $\operatorname{diam}=4$ and let $R=s_0s_1s_2s_3s_4$ be a geodesic with $d(s_0,s_4)=4$. Since $\operatorname{ecc}(s_2)\ge 3$, there is $t$ with $d(s_2,t)\ge 3$; then $t\notin R$. Let $k=d(t,R)\ge 1$ and let $t=u_k,u_{k-1},\dots,u_1,u_0$ be a shortest path from $t$ to $R$, with $u_0\in R$. Then $u_1,\dots,u_k\notin R$, $u_2,\dots,u_k$ have no neighbour on $R$, and $u_1\cdots u_k$ is an induced path. Let $I=\{i:s_i\sim u_1\}\ne\varnothing$. Because $R$ is a geodesic, any two elements of $I$ differ by at most $2$. For $i\in I$, $d(s_2,t)\le|2-i|+k$, so
$$|2-i|+k\ge 3\qquad(i\in I).\tag{*}$$

*Case $|I|=1$*, $I=\{i\}$. Then $R\cup\{u_1,\dots,u_k\}$ induces a tree (a path with a pendant path at $s_i$) on $5+k\ge 6$ vertices.

*Case $\{i,i+2\}\subseteq I$.* Then $R'=s_0\cdots s_iu_1s_{i+2}\cdots s_4$ is an $s_0$–$s_4$ path of length $4$, hence a geodesic and an induced path, and $R'\cup\{u_2,\dots,u_k\}$ induces a tree on $4+k$ vertices ($u_2$ is adjacent to $u_1$ only). If $i=1$, then $(*)$ for $i=1$ gives $k\ge 2$; if $i\in\{0,2\}$, then $2\in I$ and $(*)$ gives $k\ge 3$. Either way $4+k\ge 6$.

*Case $I=\{i,i+1\}$.* The paths $s_0\cdots s_iu_1\cdots u_k$ and $s_4\cdots s_{i+1}u_1\cdots u_k$ are induced, with $i+1+k$ and $4-i+k$ vertices. If $i\in\{1,2\}$, then $2\in I$, so $k\ge 3$, and $\max(i+1,4-i)=3$. If $i=0$ then $1\in I$ gives $k\ge 2$, and the second path has $4+k\ge 6$ vertices; if $i=3$, likewise $k\ge 2$ and the first path has $4+k\ge 6$ vertices.

These cases cover all possibilities, since $I$ lies in a window of three consecutive indices. For the consequence: graphs with $\delta\ge2$ are covered by Proposition 2; with $\delta=1$, radii $1,2$ by Proposition 3; and with $\delta=1$, $r=3$, Lemma 1 gives $\operatorname{diam}\ge 4$. ∎

After Propositions 2, 3 and Theorem 4, **the only open case of Conjecture 84 is $\delta=1$, $r\ge 4$, $r+1\le\operatorname{diam}\le 2r-2$.** By [C], $\operatorname{tree}\ge 2r-1$ always holds, so the conjecture asks for one more vertex.

**Proposition 5 (attaching a vertex to an induced cycle).** Let $C$ be an induced cycle of length $L$ in $G$, let $x\notin C$ with $k=d(x,C)\ge 1$, and let $t_1t_2\cdots t_k$ with $t_k=x$ be a path with $d(t_i,C)=i$. Let $m=|N(t_1)\cap V(C)|\ge 1$. Then
$$\operatorname{tree}(G)\ \ge\ L-\max\bigl(1,\lceil m/2\rceil\bigr)+k .$$

*Proof.* We choose $D\subseteq V(C)$ with $|D|=\max(1,\lceil m/2\rceil)$ such that every component of $C-D$ (an arc of $C$) contains exactly one neighbour of $t_1$. Let $a_1,\dots,a_m$ be the neighbours of $t_1$ on $C$ in cyclic order.

* $m=1$: let $D$ be a vertex other than $a_1$.
* $m$ even: $D=\{a_1,a_3,\dots,a_{m-1}\}$; the arcs of $C-D$ are the $m/2$ open arcs between consecutive deleted vertices, and each contains exactly one of $a_2,a_4,\dots,a_m$.
* $m\ge 3$ odd, and some two cyclically consecutive neighbours are not adjacent on $C$: relabel cyclically so that $a_{m-1}$ and $a_m$ are such a pair, pick a vertex $w$ of $C$ strictly between them, and let $D=\{a_1,a_3,\dots,a_{m-2},w\}$. The arcs between consecutive deleted vertices contain exactly $a_2,a_4,\dots,a_{m-3}$, then $a_{m-1}$ (between $a_{m-2}$ and $w$), then $a_m$ (between $w$ and $a_1$).
* $m\ge 3$ odd, and every two cyclically consecutive neighbours are adjacent on $C$: then $t_1$ is adjacent to all of $C$ and $m=L$; let $D=\{a_1,a_3,\dots,a_m\}$. The arcs of $C-D$ are the single vertices $a_2,a_4,\dots,a_{m-1}$.

In all cases $|D|=\max(1,\lceil m/2\rceil)$. Now $(V(C)\setminus D)\cup\{t_1,\dots,t_k\}$ induces a tree: $C-D$ is a disjoint union of induced paths, each joined to $t_1$ by exactly one edge; $t_2,\dots,t_k$ have no neighbour on $C$; and $t_1\cdots t_k$ is an induced path, because $d(t_i,C)=i$ forbids chords. ∎

**Corollary 6 (a leaf and an isometric cycle).** If $G$ has a leaf and an isometric cycle $C$ of length $L\ge 6$ (that is, $d_C=d_G$ on $V(C)$), then $\operatorname{tree}(G)\ge L$. In particular, Conjecture 84 holds for every graph with $\delta=1$ that contains an isometric cycle of length $2\operatorname{rad}(G)\ge 6$.

*Proof.* A leaf $x$ is not on any cycle, so $k=d(x,C)\ge 1$; take $t_1,\dots,t_k$ as in Proposition 5. The neighbours of $t_1$ on $C$ are pairwise at $G$-distance at most $2$, hence at $C$-distance at most $2$. On a cycle of length $L\ge 6$ such a set has at most $3$ elements (for $L\ge 7$ it lies in three consecutive vertices; for $L=6$ the largest such sets are three consecutive vertices or every second vertex). If $k=1$ then $t_1=x$ has one neighbour, $m=1$, and Proposition 5 gives $\operatorname{tree}\ge L$. If $k\ge 2$ then $\max(1,\lceil m/2\rceil)\le 2\le k$, and again $\operatorname{tree}\ge L$. ∎

**Corollary 7 (attachments to an induced $2r$-cycle).** Let $\operatorname{rad}(G)=r\ge 3$ with $\operatorname{tree}(G)\le 2r-1$, and let $C$ be an induced cycle of length $2r$. Then every vertex outside $C$ has $0$ or at least $3$ neighbours on $C$, and a vertex with $3$ or $4$ neighbours on $C$ has no neighbour outside $N[C]$. If moreover $G$ has a leaf $x$, then $C$ is not isometric, $k=d(x,C)\ge 2$, and the vertex $t_1$ of Proposition 5 has at least $2k+1\ge 5$ neighbours on $C$.

*Proof.* Apply Proposition 5 with $L=2r$. A vertex with $1$ or $2$ neighbours on $C$ ($k=1$) gives $\operatorname{tree}\ge 2r-1+1$. A vertex with $3$ or $4$ neighbours and a neighbour at distance $2$ from $C$ ($k=2$) gives $\operatorname{tree}\ge 2r-2+2$. For a leaf, Corollary 6 shows $C$ is not isometric; $k=1$ would give $m=1$ and $\operatorname{tree}\ge 2r$; and for $k\ge 2$ we need $2r-\max(1,\lceil m/2\rceil)+k\le 2r-1$, i.e. $\lceil m/2\rceil\ge k+1$, i.e. $m\ge 2k+1$. ∎

**Lemma 8 (radius drop).** If $u$ is not a cut vertex of $G$, then $\operatorname{rad}(G)\le\operatorname{rad}(G-u)+1$.

*Proof.* Let $c$ be a centre of $G-u$ and $\rho=\operatorname{rad}(G-u)$. Distances in $G$ between vertices of $G-u$ are at most those in $G-u$, and $u$ has a neighbour $w$ in $G-u$, so $d_G(c,u)\le\rho+1$. Hence $\operatorname{ecc}_G(c)\le\rho+1$. ∎

**Proposition 9 (minimal counterexamples).** Let $H$ be a counterexample to Conjecture 84 of minimum order. Then $H$ has a leaf $x$ with neighbour $y$, radius $r\ge 4$, and $\operatorname{tree}(H)\le 2r-1$. Moreover:

* **(a)** every proper connected induced subgraph $K$ of $H$ containing $x$ has $\operatorname{rad}(K)<r$;
* **(b)** for every non-cut vertex $\omega\ne x$, $\operatorname{rad}(H-\omega)=r-1$, and every centre $c$ of $H-\omega$ satisfies: $\omega$ is the unique vertex of $H$ at distance $r$ from $c$, and all others are at distance at most $r-1$;
* **(c)** such a centre $c$ is not $x$, and $d(c,y)\le r-2$; hence $d(y,\omega)\ge 2$ for every non-cut vertex $\omega\ne x$, i.e. every neighbour of $y$ is a cut vertex or equals $x$.

*Proof.* By Proposition 2, $\delta(H)=1$; by Theorem 4, $r\ge 4$; and failure of the conjecture means $\operatorname{tree}(H)<2r$.

(a) If $|K|=1$ the claim is trivial. Otherwise $y\in K$ and $x$ is a leaf of $K$, so $\delta(K)=1$, and $\operatorname{tree}(K)\le\operatorname{tree}(H)\le 2r-1$. If $\operatorname{rad}(K)=r$, then $K$ is a smaller counterexample. If $\operatorname{rad}(K)>r$, then [C] gives $\operatorname{tree}(H)\ge p(K)\ge 2r+1$. Both are impossible.

(b) $H-\omega$ is connected, proper, and contains $x$, so $\operatorname{rad}(H-\omega)\le r-1$ by (a), and $\ge r-1$ by Lemma 8. Let $c$ be a centre of $H-\omega$. For $w\ne\omega$, $d_H(c,w)\le d_{H-\omega}(c,w)\le r-1$; since $\operatorname{ecc}_H(c)\ge r$, we get $d_H(c,\omega)\ge r$, and $d_H(c,\omega)\le r$ by the proof of Lemma 8.

(c) If $c=x$, then for $w\notin\{x,\omega\}$, $d(y,w)=d(x,w)-1\le r-2$; also $d(y,x)=1\le r-2$ and $d(y,\omega)=d(x,\omega)-1=r-1$; so $\operatorname{ecc}(y)\le r-1$, a contradiction. Hence $c\ne x$, every $c$–$x$ path passes through $y$, and $d(c,y)=d(c,x)-1\le r-2$. Therefore $d(y,\omega)\ge d(c,\omega)-d(c,y)\ge 2$. ∎

## 3. Ciliates

For $1\le t\le r$ the *$r$-ciliate* $C(2t,r-t)$ is the cycle $C_{2t}$ (for $t=1$, a single edge) with a pendant path of $r-t$ new vertices attached at every cycle vertex. Thus $C(2,r-1)=P_{2r}$ and $C(2r,0)=C_{2r}$.

**Lemma 10 (induced trees in ciliates).** $\operatorname{tree}(P_{2r})=2r$, $\operatorname{tree}(C_{2r})=2r-1$, and for $t\ge 2$ and $\ell\ge 0$, $\operatorname{tree}(C(2t,\ell))\ge(2t-1)(\ell+1)$. For $r\ge 3$ every $r$-ciliate other than $C_{2r}$ has an induced tree on at least $2r$ vertices.

*Proof.* Deleting one cycle vertex of $C(2t,\ell)$ together with its pendant path leaves a tree on $(2t-1)(\ell+1)$ vertices. For $2\le t\le r-1$ the function $h(t)=(2t-1)(r-t+1)$ is concave, with $h(2)=3(r-1)\ge 2r$ and $h(r-1)=2(2r-3)\ge 2r$ for $r\ge 3$; hence $h(t)\ge 2r$ on this range. The cases $t=1$ and $t=r$ are $P_{2r}$ and $C_{2r}$. ∎

If $G$ contains an induced $\rho$-ciliate $C(2t,\rho-t)$ with $t<\rho$, shortening every pendant path by one vertex gives an induced $(\rho-1)$-ciliate; and $C_{2\rho}$ contains an induced $P_{2\rho-2}$, which is a $(\rho-1)$-ciliate. Hence [F] yields an induced $\rho$-ciliate in every connected graph of radius at least $\rho$.

## 4. Consequences of Fajtlowicz's theorem

**Corollary 11.** If $\operatorname{rad}(G)=r\ge 3$ and $\operatorname{tree}(G)\le 2r-1$, then $G$ contains an induced $C_{2r}$, and every induced $r$-ciliate of $G$ is a $C_{2r}$.

*Proof.* [F] and Lemma 10. ∎

**Lemma 12 (a vertex far from all centres).** Let $\operatorname{rad}(G)=r\ge 2$. If some vertex $v$ satisfies $d(v,c)\ge r-1$ for every centre $c$, then $\operatorname{tree}(G)\ge 2r$.

*Proof.* Let $G'$ be $G$ with a new path $vz_1z_2$ attached at $v$. For $u\in V(G)$, $\operatorname{ecc}_{G'}(u)=\max(\operatorname{ecc}_G(u),d(u,v)+2)$, which is at least $r+1$: for a centre $u$ because $d(u,v)\ge r-1$, and otherwise because $\operatorname{ecc}_G(u)\ge r+1$. Also $\operatorname{ecc}_{G'}(z_i)\ge\operatorname{ecc}_G(v)+i\ge r+1$. So $\operatorname{rad}(G')\ge r+1$, and by [F] (with the remark after Lemma 10) $G'$ contains an induced $(r+1)$-ciliate $Z$.

If $Z$ avoids $z_1,z_2$, then $Z\subseteq G$ and Lemma 10 (with $r+1\ge 3$) gives $\operatorname{tree}(G)\ge 2r+1$. Otherwise $Z$ contains $z_1$ (it contains $z_2$ only together with its unique neighbour $z_1$, being connected with more than two vertices) and hence $v$, and a vertex in $\{z_1,z_2\}$ has degree at most $1$ in $Z$; so $Z$ is not a cycle. If $Z=P_{2r+2}$, the vertices $z_1,z_2$ in $Z$ lie at one end, and removing them leaves an induced path of $G$ on at least $2r$ vertices. If $Z=C(2t,\ell)$ with $t\ge 2$, $\ell\ge 1$, then $z_1$ (of degree at most $2$ in $G'$) is not on the cycle of $Z$, whose vertices have degree $3$ in $Z$; so $z_1$, $z_2$ lie on the pendant path at some cycle vertex $a$. Deleting $a$ and its pendant path leaves an induced tree of $G$ on $(2t-1)(\ell+1)\ge 2(r+1)$ vertices, by Lemma 10 applied to radius $r+1$. ∎

**Corollary 13 (structure of a counterexample).** Let $G$ be a counterexample to Conjecture 84 with leaf $x$ and radius $r\ge 4$. Then:

1. every vertex lies within distance $r-2$ of some centre;
2. $G$ contains an induced $C_{2r}$, every induced $r$-ciliate of $G$ is a $C_{2r}$, and no induced $C_{2r}$ is isometric;
3. for every induced $C_{2r}$, the leaf is at distance $k\ge 2$ from it and the attaching vertex $t_1$ has at least $2k+1\ge 5$ neighbours on it.

*Proof.* (1) is Lemma 12; (2) is Corollary 11 with Corollary 7; (3) is Corollary 7. ∎

Thus Conjecture 84 would follow from the statement: *every graph of radius $r\ge 4$ with a leaf and $\operatorname{tree}\le 2r-1$ contains an isometric $C_{2r}$* (by Corollary 6), or from the weaker statement that for some induced $C_{2r}$ the attaching vertex $t_1$ of the leaf has at most $2\,d(x,C)$ neighbours on it (by Proposition 5).
