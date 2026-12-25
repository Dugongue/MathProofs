# Rosenfeld's face-colouring bound: proofs

## 1. Setting

Fix $d\ge2$. A **family** $B$ is a set of distinct $d$-element subsets (blocks) of a finite ground set. A **face** is a $(d-1)$-set; its degree $\deg_B(F)$ is the number of blocks containing it, and $r=r(B)=\max_F\deg_B(F)$. The **face graph** $G(B)$ has vertex set $B$, two blocks being adjacent when they share $d-1$ points, i.e. a face; it is an induced subgraph of the Johnson graph $J(n,d)$ when the ground set is $[n]$. **Rosenfeld's question** asks whether always
$$\chi(G(B))\le r+d-1. \tag{R}$$
For $d=2$ this is Vizing's theorem. Two adjacent blocks share exactly one face, namely their intersection.

Throughout, colourings are proper vertex colourings of $G(B)$, and $K=r+d-1$.

## 2. Small ground sets

**Theorem 2.1.** If $r\le2$, then (R) holds.

*Proof.* Each block has $d$ faces, each lying in at most $r-1$ further blocks, and each neighbour of $T$ is counted once (through the face $T\cap U$). So $\Delta(G(B))\le d(r-1)$, and greedy colouring uses at most $d(r-1)+1$ colours. Now $d(r-1)+1-(r+d-1)=(d-1)(r-2)\le0$ for $r\le2$. ∎

For $r=2$ the bound is attained by the $d+1$ subsets of size $d$ of a $(d+1)$-set, and for $r\ge3$ Brooks' theorem improves the greedy bound to $d(r-1)$; see Proposition 2.4 of the package *Johnson families meeting Rosenfeld's face-colouring bound, and a first-moment barrier*.

**Theorem 2.2.** $\chi(J(n,d))\le n$. Consequently (R) holds for every family on $n$ points whose face degree satisfies $r\ge n-d+1$, the largest possible value.

*Proof.* Identify the ground set with $\mathbb Z/n$ and colour $T$ by $\sum_{t\in T}t\bmod n$. If $T,U$ share $d-1$ points, then $U=(T\setminus\{a\})\cup\{b\}$ with $b\ne a$, and the colours differ by $b-a\not\equiv0$. A face lies in at most $n-d+1$ blocks, so $r\le n-d+1$, and $r=n-d+1$ gives $K=n$. ∎

Theorem 2.2 is used, as its Lemma 2.1, in the package *Johnson families meeting Rosenfeld's face-colouring bound, and a first-moment barrier*, which shows that equality $\chi(J(n,3))=n$ holds for $n=6$ and for $n\equiv4\pmod 6$.

**Complementation.** For a family $B$ on $[n]$ let $C=\{[n]\setminus T:T\in B\}$, a family of $(n-d)$-sets. Two $d$-sets $T,U$ share $d-1$ points iff $|T\cup U|=d+1$ iff their complements share $n-d-1$ points. So $G(B)\cong G(C)$. A face $F$ of $B$ lies in $T$ iff $[n]\setminus T\subseteq[n]\setminus F$, a set of size $n-d+1$; so $\deg_B(F)$ is the number of members of $C$ inside $[n]\setminus F$.

**Theorem 2.3.** (R) holds for every family on at most $d+2$ points.

*Proof.* If $n\le d$ there is at most one block. If $n=d+1$, any two $d$-subsets share $d-1$ points, so $G(B)$ is complete on $|B|\le d+1$ vertices; a face lies in exactly two $d$-subsets of $[d+1]$, so $r\le2$ and Theorem 2.1 applies.

Let $n=d+2$. By complementation $C$ is a set of $2$-sets, i.e. the edge set of a simple graph $H$ on $[n]$, and $G(B)\cong L(H)$, the line graph (two edges are adjacent iff they share one vertex). Also $\deg_B(F)$ is the number of edges of $H$ inside the $3$-set $[n]\setminus F$, so $r\le3$. If $r\le2$ apply Theorem 2.1. If $r=3$, then $K=n$ and Vizing's theorem gives $\chi'(H)\le\Delta(H)+1\le n$. ∎

**Lemma 2.4.** $\chi(J(7,3))\le6$.

*Proof.* Write the triples of $\{0,1,\dots,6\}$ as strings. The following six classes partition all $35$ triples:

- $C_1$: $013,\ 124,\ 235,\ 346,\ 045,\ 156,\ 026$;
- $C_2$: $046,\ 015,\ 126,\ 023,\ 134,\ 245,\ 356$;
- $C_3$: $012,\ 034,\ 056,\ 135,\ 146,\ 236$;
- $C_4$: $014,\ 025,\ 036,\ 123,\ 246,\ 345$;
- $C_5$: $016,\ 024,\ 035,\ 125,\ 456$;
- $C_6$: $136,\ 145,\ 234,\ 256$.

($7+7+6+6+5+4=35$.) Two triples are adjacent in $J(7,3)$ iff they share a pair. Within each class no pair of points is covered twice: $C_1$ and $C_2$ are Fano planes (each of the $21$ pairs is covered exactly once), and in $C_3,\dots,C_6$ one checks directly that the $18$, $18$, $15$ and $12$ pairs listed are distinct. So each class is independent. ∎

**Theorem 2.5.** Let $d\ge4$ with $d\equiv0,3,4,5\pmod6$. Then (R) holds for every family on $d+3$ points.

*Proof.* Let $n=d+3$. By complementation, $C$ is a family of triples with $G(B)\cong G(C)$, and $\deg_B(F)$ is the number of triples of $C$ inside the $4$-set $[n]\setminus F$; so $r\le4$ and $K=r+n-4$. For $r\le2$ use Theorem 2.1. For $r=4$, $K=n$ and Theorem 2.2 (with $d=3$, applied to $G(C)\subseteq J(n,3)$) applies. For $r=3$ it suffices to show $\chi(J(n,3))\le n-1$. Here $n\equiv3,0,1,2\pmod 6$ and $n\ge7$.

- $n\equiv1,3\pmod6$, $n\ge9$: a large set of Steiner triple systems of order $n$ exists (Lu; Teirlinck), i.e. a partition of all triples into $n-2$ Steiner triple systems. Two triples of one Steiner system share at most one point, so each system is independent in $J(n,3)$, and $\chi(J(n,3))\le n-2$.
- $n\equiv0,2\pmod6$, $n\ge8$: $J(n,3)$ is an induced subgraph of $J(n+1,3)$ with $n+1\equiv1,3\pmod 6$ and $n+1\ge9$, so $\chi(J(n,3))\le n-1$.
- $n=7$ (that is, $d=4$): Lemma 2.4. ∎

**Remark 2.6.** The proof shows that for $d\equiv1,2\pmod6$ the statement on $d+3$ points is equivalent to: *every family $C$ of triples on $n=d+3$ points in which every $4$-set contains at most three triples of $C$ satisfies $\chi(G(C))\le n-1$.* For $d=3$ ($n=6$) the argument above would need $\chi(J(6,3))\le5$, and this is false: $\chi(J(6,3))=6$ (Theorem 3.3 of the package *Johnson families meeting Rosenfeld's face-colouring bound, and a first-moment barrier*). So for $d=3$ on $6$ points with $r=3$ one must use that every $4$-set contains at most three triples of $C$; that case is not settled here.

## 3. Slicing and Galvin's theorem

We use **Galvin's theorem**: the line graph of a bipartite multigraph of maximum degree $\Delta$ is $\Delta$-choosable [Galvin 1995].

For $d=3$ and a point $z$, the **link** of $z$ in $B$ is the graph $L_z$ on the other points with edge set $\{T\setminus\{z\}:z\in T\in B\}$. Its degrees are $\deg_{L_z}(a)=\deg_B(\{z,a\})\le r$. The slice $S_z=\{T\in B:z\in T\}$ induces in $G(B)$ exactly the line graph of $L_z$: $\{z,a,b\}$ and $\{z,a',b'\}$ share two points iff $|\{a,b\}\cap\{a',b'\}|=1$.

**Theorem 3.1.** Let $B$ be a family of triples with face degree at most $r$. Suppose every non-empty subfamily $B'\subseteq B$ has a point whose link in $B'$ is bipartite. Then $G(B)$ is $(2r-1)$-choosable.

*Proof.* Induction on $|B|$; the empty family is trivial. Let lists $\mathcal L(T)$ of size $2r-1$ be given. Choose $z$ whose link in $B$ is bipartite. The family $B\setminus S_z$ satisfies the hypothesis (its subfamilies are subfamilies of $B$), so it can be coloured from its lists. A block $T=\{z,a,b\}\in S_z$ has neighbours outside $S_z$ only among blocks not containing $z$, and such a neighbour contains $\{a,b\}$; there are at most $r-1$ of them. Deleting their colours leaves at least $r$ colours in every list of $S_z$. The graph $G(B)[S_z]$ is the line graph of the bipartite graph $L_z$ of maximum degree $\le r$, hence $r$-choosable by Galvin's theorem. Colour $S_z$ from the reduced lists. ∎

**Corollary 3.2.** If there is a set $Z$ of points meeting every block of $B$ in exactly one point and every link $L_z$, $z\in Z$, is bipartite, then $G(B)$ is $(2r-1)$-choosable. In particular every $3$-partite family of triples (blocks meet each of three fixed parts in one point) with $r\le 3$ satisfies (R), even in its list-colouring form: $G(B)$ is $5$-choosable when $r=3$.

*Proof.* In a non-empty subfamily choose $z\in Z$ lying in one of its blocks; its link there is a subgraph of $L_z$, hence bipartite. Apply Theorem 3.1. For a $3$-partite family take $Z$ to be one part; the link of $z\in Z$ is bipartite between the other two parts. For $r=3$, $2r-1=5=r+d-1$; for $r\le2$ use Theorem 2.1 (whose greedy argument also works for lists). ∎

**Theorem 3.3.** Let $B$ be a $d$-partite family of $d$-sets (the ground set is split into parts $P_1,\dots,P_d$, and every block meets each part in exactly one point), with face degree at most $r\ge1$. Then $G(B)$ is $\big((d-1)(r-1)+1\big)$-choosable.

*Proof.* Induction on $d$. For $d=2$, $B$ is the edge set of a simple bipartite graph of maximum degree $r$ (faces are points), $G(B)$ is its line graph, and Galvin's theorem gives $r$-choosability. For $d\ge3$, let $f(d)=(d-1)(r-1)+1$ and assign lists of size $f(d)$. Slice along $P_1$: for $z\in P_1$ let $S_z$ be the blocks through $z$ and $L_z=\{T\setminus\{z\}:T\in S_z\}$, a $(d-1)$-partite family on $P_2,\dots,P_d$. A face $F'$ of $L_z$ lies in as many members of $L_z$ as $F'\cup\{z\}$ lies in blocks of $B$, so $L_z$ has face degree at most $r$; and $T\cup\{z\},T'\cup\{z\}$ are adjacent iff $T,T'$ are, so $G(B)[S_z]\cong G(L_z)$. Colour the slices one after the other. A block $T=\{z\}\cup T'$ has neighbours in other slices only among blocks containing the face $T'$, at most $r-1$ of them. So when $S_z$ is coloured, every list keeps at least $f(d)-(r-1)=f(d-1)$ colours, and $G(L_z)$ is $f(d-1)$-choosable by induction. ∎

**Corollary 3.4.** For $d$-partite families, (R) holds in list form whenever $(d-2)(r-2)\le1$, i.e. for $r\le2$, for $d=2$, and for $(d,r)=(3,3)$.

*Proof.* $(d-1)(r-1)+1-(r+d-1)=(d-2)(r-2)-1$. ∎

## 4. A reduction of the case $d=3$, $r=3$ to a list-colouring statement about subcubic graphs

For $d=3$ and $r=3$ we have $K=5$, and every link is subcubic. Edge colourings below are proper edge colourings of graphs; an **edge list assignment** gives each edge $e$ a list $\mathcal L(e)$, and a graph is $\mathcal L$-colourable if it has a proper edge colouring with each colour taken from the list of its edge. A subgraph means an edge subset, with lists restricted.

**Property (LL).** A subcubic graph $G$ has property (LL) if for every edge list assignment with $\mathcal L(e)\subseteq\{1,\dots,5\}$ and $|\mathcal L(e)|\ge3$, every inclusion-minimal non-$\mathcal L$-colourable subgraph $H\subseteq G$ has all its lists equal to one and the same $3$-set.

(LL) is inherited by subgraphs: a minimal non-colourable subgraph of $G'\subseteq G$ is also one of $G$ (extend the lists arbitrarily). A bipartite subcubic graph is $\mathcal L$-colourable for any lists of size $\ge3$ by Galvin's theorem, so it has (LL) vacuously.

We use two facts about a minimal non-$\mathcal L$-colourable $H$ whose lists all equal a $3$-set $A$:

- (M1) every edge of $H$ is adjacent to at least $3$ edges of $H$ (otherwise colour $H-e$ by minimality and extend to $e$);
- (M2) any proper edge colouring of $H-e$ from $A$ fails to extend to $e$.

**Theorem 4.1.** Let $B$ be a family of triples with face degree at most $3$ such that every link $L_z$ has property (LL). Then $\chi(G(B))\le5$.

*Proof.* Suppose not, and let $B$ be a counterexample with $|B|$ minimal. Links of subfamilies are subgraphs of links of $B$, so they have (LL), and every proper subfamily is $5$-colourable. Fix a block $S=\{z,u,v\}$ and a $5$-colouring $\varphi$ of $B\setminus\{S\}$.

*Step 1.* For a point $x\in S$, assign to each edge $ab$ of $L_x$ (block $xab$) the list $\mathcal L_x(ab)=[5]\setminus\{\varphi(abw):abw\in B,\ w\ne x\}$. Since the pair $ab$ lies in at most three blocks, $|\mathcal L_x(ab)|\ge3$. A proper $\mathcal L_x$-colouring of $L_x$, combined with $\varphi$ on the blocks not containing $x$, is a $5$-colouring of $B$: blocks through $x$ sharing a pair with $x$ correspond to adjacent edges of $L_x$, and the other neighbours of $xab$ contain $ab$ and are excluded by the list. So $L_x$ is not $\mathcal L_x$-colourable; let $H_x$ be a minimal non-colourable subgraph. The restriction of $\varphi$ colours $L_x$ minus the edge corresponding to $S$, so $H_x$ contains that edge. By (LL), all lists on $H_x$ equal one $3$-set $A_x$. In particular the list of the edge of $S$ is $A_x$, so the pair $S\setminus\{x\}$ lies in exactly two further blocks, coloured by the two colours $U_x=[5]\setminus A_x$.

*Step 2.* The neighbours of $S$ are the six blocks counted in $U_z,U_u,U_v$ (two through each of the pairs $uv$, $zv$, $zu$). Since $S$ cannot be coloured, $U_z\cup U_u\cup U_v=[5]$. Three $2$-sets covering $5$ colours overlap in exactly one colour $\rho$, contained in exactly two of them. Relabel so that $U_z=\{a,b\}$, $U_u=\{\rho,s\}$, $U_v=\{\rho,t\}$ with $\{a,b,\rho,s,t\}=[5]$. Then $A_u=\{a,b,t\}$ and $A_v=\{a,b,s\}$.

*Step 3 (a colour-$\rho$ edge is never in $H_u$ or $H_v$).* Let $xy$ be an edge of $L_u$ whose block $uxy$ has $\varphi(uxy)=\rho$. If $xy\in H_u$, then its list is $A_u$, so the two other blocks through the pair $xy$ have colours $[5]\setminus A_u=\{\rho,s\}$; one of them has colour $\rho$ and shares the pair $xy$ with $uxy$, contradicting properness of $\varphi$. The same argument applies to $H_v$.

*Step 4 (the shape of $H_u$).* In $L_u$ the vertex $v$ has exactly the edges $vz$ (the block $S$), $vc$ and $vd$, where $uvc,uvd$ are the two other blocks through $uv$, with $\varphi(uvc)=a$, $\varphi(uvd)=b$. The vertex $z$ has the edges $zv$ and two edges coloured $\rho$ and $t$ (the two other blocks through $uz$, colours $U_v$). By (M1) the edge $zv\in H_u$ has at least three neighbours in $H_u$; by Step 3 the $\rho$-edge at $z$ is excluded, so $H_u$ contains $vc$, $vd$ and the $t$-edge at $z$, and $z$ has degree $2$ in $H_u$.

In the same way, in $L_v$ the edge $zu$ (block $S$) lies in $H_v$, its neighbours at $u$ are $uc$, $ud$ (the blocks $uvc$, $uvd$), and at $z$ it has a $\rho$-edge (excluded) and an $s$-edge; so $uc,ud\in H_v$. Hence the list of $uc$ in $L_v$ equals $A_v=\{a,b,s\}$, i.e. the two other blocks through the pair $uc$ have colours $\{\rho,t\}$; similarly for $ud$.

Return to $L_u$. The vertex $c$ has the edges $cv$ and the two edges given by the other blocks through $uc$, coloured $\rho$ and $t$. By (M1) for $vc\in H_u$ and Step 3, the $t$-edge at $c$ lies in $H_u$, and $c$ has degree $2$ in $H_u$. The same holds for $d$. So in $H_u$ the vertex $v$ has degree $3$ with neighbours $z,c,d$, each of degree $2$, and the second edge at each of $z,c,d$ has $\varphi$-colour $t$. None of these $t$-edges joins two of $z,c,d$ (for instance if the $t$-edge at $z$ were $zc$, then $zc$ would have only the two neighbours $zv$, $cv$ in $H_u$, contradicting (M1)), and none ends at $v$. So their other endpoints lie outside $\{v,z,c,d\}$.

*Step 5 (recolouring).* The restriction of $\varphi$ to $H_u-v$ (delete $v$ and its three edges) is a proper edge colouring with colours in $A_u=\{a,b,t\}$, because $\varphi(e)\in\mathcal L_u(e)=A_u$ for every edge $e\ne zv$ of $H_u$. In $H_u-v$ each of $z,c,d$ has degree $1$, with its edge coloured $t$. The component of $z$ in the subgraph of edges coloured $t$ or $a$ is a path starting at $z$; swap $t$ and $a$ on it. The result is still a proper colouring from $A_u$. The path has one other end, so at most one of $c,d$ is affected, and the colours of the edges at $(z,c,d)$ are now $(a,t,t)$, $(a,a,t)$ or $(a,t,a)$. Colour $(vz,vc,vd)$ by $(t,a,b)$, $(t,b,a)$ or $(t,a,b)$ respectively. In each case the three edges at $v$ get distinct colours from $A_u$ and differ from the colour of the other edge at their far endpoint. This is a proper $\mathcal L_u$-colouring of $H_u$, contradicting the choice of $H_u$. ∎

**Corollary 4.2.** If (LL) holds for every subcubic graph, then every family of triples with face degree at most $3$ satisfies (R).
