# Periodic perfect matchings in non-bipartite periodic graphs: tight odd cuts are the local obstruction

For bipartite periodic graphs with a residually finite symmetry group, every finite piece of a perfect matching occurs in a periodic perfect matching as soon as there is an invariant fractional perfect matching with values strictly between $0$ and $1$ ([Integer flows on periodic networks](IntegerFlowsOnPeriodicNetworks.md), Corollary A and Theorem 1(a)). We show that for non-bipartite graphs this naive analogue fails, even for cubic bridgeless graphs over $\mathbb{Z}$, and that the correct hypothesis is slack in Edmonds' odd-set inequalities. Under that hypothesis we prove the patch-extension property, with periods linear in the radius over $\mathbb{Z}$ and polynomial over $\mathbb{Z}^d$; when the tight odd sets are pairwise disjoint we determine the closure of the periodic perfect matchings exactly.

References of the form "Lemma 6 (flows)" point to [Integer flows on periodic networks](IntegerFlowsOnPeriodicNetworks.md).

## 1. Setting

Throughout, $\Gamma$ is a connected, locally finite, countably infinite multigraph without loops, and $G$ is a group acting on $\Gamma$ by automorphisms with finite vertex stabilisers and finitely many vertex orbits. Let $\Delta$ be the maximum degree, $\delta(S)$ the set of edges with exactly one endpoint in $S$, $E(S)$ the set of edges with both endpoints in $S$, and $z(F)=\sum_{e\in F}z_e$.

* A *perfect matching* (PM) is a set $x$ of edges covering every vertex exactly once; we identify it with its indicator function. It is *periodic* if its stabiliser in $G$ has finite index.
* The *patch-extension property* (PEP) holds if for every PM $x$ and every finite set $W$ of edges there is a periodic PM $y$ with $y=x$ on $W$; equivalently, periodic PMs are dense in the space of PMs.
* $\mathcal Z$ is the set of $G$-invariant $z:E\to[0,1]$ with $z(\delta(v))=1$ for every vertex $v$ and $z(\delta(S))\ge1$ for every finite vertex set $S$ of odd size.
* $\Gamma$ is *strict* if some $z\in\mathcal Z$ has $z_e>0$ for all $e$ and $z(\delta(S))>1$ for every finite $S$ of odd size at least $3$. Put $\varepsilon_0=\min_ez_e>0$. Then $\varepsilon:=\min\big(1,\inf\{z(\delta(S))-1\}\big)$, the infimum over finite odd $S$ with $|S|\ge3$, is positive: if $|\delta(S)|>2/\varepsilon_0$ then $z(\delta(S))>2$; otherwise $z(\delta(S))$ is a sum of at most $2/\varepsilon_0$ values of $z$, which takes finitely many values, so only finitely many sums occur, each $>1$.
* A finite odd $S$ with $|S|\ge3$ is *periodically tight* if $z(\delta(S))=1$ for every $z\in\mathcal Z$; $\mathcal T$ denotes the set of these.
* **Parity condition (E):** some subgroup $K\le G$ of finite index acts freely on $V(\Gamma)$ and $|K\backslash V(\Gamma)|$ is even.
* For a subgroup $H$ acting freely on vertices and on edges without inversions, $\Gamma_H=H\backslash\Gamma$ is the quotient multigraph and $p:\Gamma\to\Gamma_H$ the quotient map. A $G$-invariant $z$ induces a function on the edges of $\Gamma_H$, also denoted $z$.

*Averaging.* If $y$ is a periodic PM and $N\le{\rm Stab}(y)$ is normal of finite index, then $\bar y=[G:N]^{-1}\sum_{gN\in G/N}g\cdot y$ lies in $\mathcal Z$: it is invariant, $\bar y(\delta(v))=1$, and $|g\cdot y\cap\delta(S)|$ is odd, hence at least $1$, for odd $S$.

## 2. Results

**Theorem 4 (obstructions).**
(a) *The triangle chain $\Gamma_1$.* Its vertices are $w_t$ and $b^j_t$ ($t\in\mathbb{Z}$, $j\in\{-1,0,1\}$); its edges are the three edges of each triangle $T_t=\{b^{-1}_t,b^0_t,b^1_t\}$ and the edges $b^j_tw_{t+j}$. It is connected, cubic, bridgeless and non-bipartite, and $G=\mathbb{Z}$ acts freely by $t\mapsto t+1$. The constant $1/3$ lies in $\mathcal Z$, $\Gamma$ satisfies (E), and every edge lies in a periodic PM. There is a PM $x$ in which $T_0$ is matched to the outside along all three edges $b^j_0w_j$, while no periodic PM contains these three edges. So the PEP fails.
(b) *The blown-up honeycomb $\Gamma_\triangle$.* Replace every black vertex of the honeycomb lattice by a triangle whose three corners are joined to the three white neighbours. $\Gamma_\triangle$ is cubic, $3$-edge-connected and non-bipartite, the colour-preserving translations $\Lambda\cong\mathbb{Z}^2$ act freely and cocompactly, $1/3\in\mathcal Z$, and there is a PM in which one triangle sends all three edges out, while in every periodic PM every triangle sends exactly one edge out.
(c) *Parity.* Let $P$ be a Gupta–Sidki $p$-group ($p$ an odd prime). It is finitely generated, infinite, residually finite and amenable. Some connected Cayley graph of $P$ has a PM, and no Cayley graph of $P$ has a periodic PM.

**Theorem 5 (extension under strictness).** Let $G$ be residually finite and let $\Gamma$ be non-bipartite and strict, with (E). Then the PEP holds. More precisely, let $x$ be a PM, $W$ a finite set of edges and $\Omega=V(W)$, and let $G_0$ be as in Lemma A below.
(i) If $G$ is not virtually cyclic, there are $\rho$ and a finite set $F\subseteq G_0\setminus\{1\}$ such that for every $H\le G_0$ that is normal in $G$, of finite index, $\rho$-deep (Lemma B), disjoint from $F$, and with $|H\backslash V|$ even, some $H$-invariant PM agrees with $x$ on $W$. Such $H$ exist.
(ii) If $G$ is infinite and virtually cyclic, with $\sigma$ as in Lemma E, the same holds for $H=\langle\sigma^M\rangle$ whenever $|V(\Gamma_H)|$ is even and $M\ge M_0$, where $M_0\le\kappa(|W|+{\rm diam}_h\Omega+1)$ for a constant $\kappa$ depending only on $\Gamma$, $G$ and $z$, and ${\rm diam}_h$ is the spread of levels. For windows of radius $R$ the period is therefore linear in $R$.
(iii) If $G=\mathbb{Z}^d$ ($d\ge2$) acts freely by translations and $W$ lies in a box of radius $R$, the conclusion holds for $H=M\mathbb{Z}^d$ whenever $|V(\Gamma_H)|$ is even and $M\ge\kappa(R+1)^{d^2/(d-1)}$.
With $W=\emptyset$ the proof shows that $\Gamma$ has a PM invariant under every such $H$.

If $\Gamma$ is bipartite and strict, the PEP holds by Theorem 1(a) (flows): the network of the proof of Corollary A (flows) has the strict invariant flow $z$, since $0<z_e<1$ (if $z_e=1$ for $e=uv$, positivity forces $u,v$ to have no other edges, so $\Gamma$ would be a single edge).

**Theorem 6 (closure when tight sets are disjoint).** Let $G$ be residually finite, let $\Gamma$ satisfy (E), and suppose some $z\in\mathcal Z$ is positive on all edges. Assume the members of $\mathcal T$ are pairwise disjoint. Then a PM $x$ is a limit of periodic PMs if and only if $|x\cap\delta(S)|=1$ for every $S\in\mathcal T$.

**Corollary 7 (examples).** In each case $G$ is a cocompact residually finite group of symmetries.
1. *Triangular lattice.* The PEP holds, with periods all even $M\ge\kappa(R+1)^4$ for the tori $M\mathbb{Z}^2$.
2. *Heptagonal tiling $\{7,3\}$.* The PEP holds.
3. *Truncated hexagonal tiling $3.12.12$.* The PEP holds, including for patches in which a triangle sends three edges out.
4. *Regular graphs.* A non-bipartite $k$-regular $\Gamma$ in which every finite odd $S$ with $|S|\ge3$ has $|\delta(S)|\ge k+2$ has the PEP, provided $k$ is odd or (E) holds.
5. *$\Gamma_1$ and $\Gamma_\triangle$.* The periodic PMs are dense in the set of PMs in which every triangle sends exactly one edge out.

**Proposition 8 (T-joins).** Let $G$ be residually finite and $T\subseteq V$ a $G$-invariant set. A *$T$-join* is an edge set whose odd-degree vertices are exactly those of $T$. If some finite-index subgroup acting freely on $V$ has an even number of orbits on $T$, then periodic $T$-joins are dense in the set of $T$-joins. If not, there is no periodic $T$-join.

## 3. Standard facts

* **Tutte's theorem** (W. T. Tutte, J. London Math. Soc. 22 (1947) 107–111). A finite multigraph has a PM iff ${\rm odd}(\Gamma-U)\le|U|$ for every vertex set $U$, where odd counts components of odd order. If $|V|$ is even, ${\rm odd}(\Gamma-U)\equiv|U|\pmod2$.
* **Edmonds' perfect matching polytope theorem** (J. Edmonds, J. Res. Nat. Bur. Standards 69B (1965) 125–130). For a finite multigraph, the convex hull of the indicator vectors of PMs is $\{y\ge0:\ y(\delta(v))=1\ \forall v,\ y(\delta(S))\ge1\ \forall S\text{ odd}\}$. Used only in Theorem 6.
* **$T$-joins.** A finite multigraph has a $T$-join iff every component contains an even number of vertices of $T$.
* **Euler's bound.** A finite connected simple planar graph with $n\ge3$ vertices that contains a cycle and has girth $g$ has at most $g(n-2)/(g-2)$ edges.
* **Isoperimetry** (flows, Lemmas 6 and 7). A group acting freely on vertices and edges without inversions, with finitely many orbits, makes $\Gamma$ the graph of a network (orient each edge orbit invariantly); boundary sizes do not depend on orientations.
  * **(I1)** If $G_0$ is infinite and not virtually cyclic, then for every $B$ there are $C_B$ and a finite $F_B\subseteq G_0\setminus\{1\}$ such that for every normal subgroup $H$ of $G_0$ of finite index with $H\cap F_B=\emptyset$, every vertex set $S$ of $\Gamma_H$ with $|\delta(S)|\le B$ has $\min(|S|,|V(\Gamma_H)\setminus S|)\le C_B$.
  * **(I2)** If $G_0=\mathbb{Z}^d$ ($d\ge2$) acts by translations, then $\min(|X|,|V(\Gamma_M)\setminus X|)\le C_1|\delta(X)|^{d/(d-1)}$ for all $M$ and all vertex sets $X$ of $\Gamma_M=M\mathbb{Z}^d\backslash\Gamma$.

## 4. Reductions

**Lemma A.** If $G$ is residually finite, there is a normal subgroup $G_0$ of finite index that acts freely on vertices and on edges, without inversions.

*Proof.* Choose representatives $v_1,\dots,v_k$ of the vertex orbits and $e_1,\dots,e_m$ of the edge orbits. Let $\Phi$ be the union of the sets ${\rm Stab}(v_i)\setminus\{1\}$ and of the sets of elements swapping the endpoints of some $e_l$. If $e_l=uw$, the elements with $hu=w$ form a coset of the finite group ${\rm Stab}(u)$, so $\Phi$ is finite. Let $G_0$ be normal of finite index with $G_0\cap\Phi=\emptyset$. By normality, $G_0$ meets no conjugate of these sets, so it fixes no vertex and inverts no edge; an element fixing an edge setwise without inverting it fixes its endpoints, hence is $1$. ∎

**Lemma B (depth).** For $\rho\ge1$ let $F_\rho=\{g\in G_0\setminus\{1\}:d(v_i,gv_i)\le2\rho\text{ for some }i\}$, a finite set. Call $H\le G_0$, normal in $G$, *$\rho$-deep* if $H\cap F_\rho=\emptyset$. Then $p$ is injective on every ball of radius $\rho$, $\Gamma_H$ is loopless, and $p$ maps the edges at $\tilde v$ bijectively onto the edges at $p(\tilde v)$.

*Proof.* If $u\ne hu$ ($h\in H$) lie in a ball of radius $\rho$, write $u=gv_i$; then $d(v_i,g^{-1}hgv_i)\le2\rho$ and $g^{-1}hg\in H\setminus\{1\}$, a contradiction. Endpoints of an edge lie in a ball of radius $1$, so they have distinct images. Two distinct edges at $\tilde v$ with the same image would be $e$ and $he$ with $h\ne1$; as $h\tilde v\ne\tilde v$, the other endpoint $w$ of $e$ satisfies $hw=\tilde v$, and $w\ne hw$ lie in the ball of radius $1$ about $\tilde v$. ∎

**Lemma C (descent and parity).** Let $H$ be $\rho$-deep. If $y$ is an $H$-invariant PM of $\Gamma$, then $p(y)$ is a PM of $\Gamma_H$; conversely the preimage of a PM of $\Gamma_H$ is an $H$-invariant PM. If (E) holds with $K$, every finite-index subgroup $H$ of the normal core $K'$ of $K$ has $|H\backslash V|=[K':H]\,[K:K']\,|K\backslash V|$ even.

*Proof.* By Lemma B the edges of $\Gamma_H$ at $p(\tilde v)$ correspond to the edges at $\tilde v$, and by $H$-invariance an edge at $p(\tilde v)$ lies in $p(y)$ iff its lift at $\tilde v$ lies in $y$. The counting formula holds since all these groups act freely. ∎

**Lemma D (lifting small connected sets).** Let $H$ be $\rho$-deep, let $Y\subseteq V(\Gamma_H)$ induce a connected subgraph with $|Y|\le\rho-1$, let $y\in Y$ and $\tilde y\in p^{-1}(y)$, and put $\tilde Y=p^{-1}(Y)\cap B(\tilde y,|Y|-1)$. Then $p$ maps $\tilde Y\cup N(\tilde Y)$ bijectively onto $Y\cup N(Y)$ and $\tilde Y$ onto $Y$ ($N$ denotes the set of neighbours), and maps the edges of $\Gamma$ meeting $\tilde Y$ bijectively and incidence-preservingly onto the edges of $\Gamma_H$ meeting $Y$.

*Proof.* Every vertex of $Y\cup N(Y)$ is reached from $y$ by a path of length at most $|Y|$ whose vertices except possibly the last lie in $Y$; lifting from $\tilde y$ gives surjectivity, with lifts in $B(\tilde y,|Y|)$, on which $p$ is injective since $|Y|\le\rho$. Two edges meeting $\tilde Y$ with the same image are $e$ and $he$ with all four endpoints in $B(\tilde y,|Y|)$; injectivity there forces $h=1$. ∎

*Canonical lifts.* Let $\Omega$ be a finite vertex set and suppose $p(\omega)\in Y\cup N(Y)$ for some $\omega\in\Omega$. Choose $y\in Y$ with $d(y,p(\omega))\le1$ and its lift $\tilde y$ with $d(\tilde y,\omega)\le1$. If $\rho\ge|Y|+2+{\rm diam}\,\Omega$, then $\tilde Y\cup N(\tilde Y)\cup\Omega\subseteq B(\omega,\rho)$, on which $p$ is injective; we call this lift *canonical*. Then every vertex of $\tilde Y\cup N(\tilde Y)$ whose image lies in $p(\Omega)$ is the corresponding vertex of $\Omega$, and every edge meeting $\tilde Y$ whose image is $p(f)$ for an edge $f$ with endpoints in $\Omega$ equals $f$.

**Lemma E (bands, two-ended case).** Let $G$ be infinite and virtually cyclic. There is $\sigma\in G_0$ of infinite order with $\langle\sigma\rangle$ normal of finite index in $G$; each $\langle\sigma^M\rangle$ is then normal in $G$. Choose representatives $\mathcal D$ of the $\langle\sigma\rangle$-orbits and levels $h(\sigma^nv)=n$ ($v\in\mathcal D$), and constants $\lambda,\kappa'$ as in Lemma 8 (flows). For $M>\lambda$, $\Gamma_M:=\langle\sigma^M\rangle\backslash\Gamma$ is loopless, $p$ maps edges at a vertex bijectively, and levels on $\Gamma_M$ are defined modulo $M$. Let $Z\subseteq V(\Gamma_M)$ occupy at most $\mathsf N$ residues of levels, and $M\ge(\mathsf N+1)(2\lambda+2\kappa'+2)$. Then:
* the complementary residues contain an arc of length at least $2\lambda+2\kappa'+1$; let $n_0$ be its middle, $J_{\rm in}=[n_0-\lambda,n_0+\lambda]$ and $J_{\rm out}=[n_0-\lambda-\kappa',n_0+\lambda+\kappa']$;
* any two vertices of the *band* (level residues in $J_{\rm in}$) are joined by a path whose level residues lie in $J_{\rm out}$, hence avoiding $Z$;
* if $T\subseteq V(\Gamma_M)$ avoids the band, then with $\Delta=\{v:n_0\le h(v)<n_0+M\}$ and $\tilde T=p^{-1}(T)\cap\Delta$, the map $p$ sends $\tilde T\cup N(\tilde T)$ bijectively onto $T\cup N(T)$ and the edges at $\tilde T$ bijectively onto the edges at $T$.

*Proof.* Take a cyclic subgroup of finite index in $G_0$ and its normal core in $G$; it is infinite cyclic, $=\langle\sigma\rangle$, and $\langle\sigma^M\rangle$ is characteristic in it. Loops and identified edges at a vertex would join vertices whose levels differ by a nonzero multiple of $M>\lambda$. At most $\mathsf N$ bad residues cut the circle of $M$ residues into at most $\mathsf N$ arcs of total length at least $M-\mathsf N$, one of length at least $(M-\mathsf N)/\mathsf N\ge2\lambda+2\kappa'+2$ (if $\mathsf N\ge1$). The second item is proved as ($\dagger$) in Lemma 8 (flows). For the third, the levels of $\tilde T$ lie in $[n_0+\lambda+1,n_0+M-\lambda-1]$, so its neighbours lie in $\Delta$; $p$ is injective on $\Delta$, which is a fundamental domain, and edges with both endpoints in $\Delta$ have distinct images. ∎

## 5. Proof of Theorem 4

**(a)** *Structure.* $w_t$ is adjacent to $b^1_{t-1}$, $b^0_t$, $b^{-1}_{t+1}$, and each corner has two triangle neighbours and one white neighbour, so $\Gamma_1$ is cubic; it is connected and contains triangles. Triangle edges lie on triangles, and the edges $b^0_tw_t$, $w_tb^{-1}_{t+1}$, $b^0_{t+1}w_{t+1}$, $w_{t+1}b^1_t$ lie on the $6$-cycle $b^0_t\,w_t\,b^{-1}_{t+1}\,b^0_{t+1}\,w_{t+1}\,b^1_t\,b^0_t$; so there are no bridges. A finite odd $S$ has $|\delta(S)|\equiv3|S|\equiv1\pmod2$ and $\delta(S)\ne\emptyset$, hence $|\delta(S)|\ge3$; so $1/3\in\mathcal Z$. (E) holds since $\Gamma_1$ is cubic: for a free action without inversions, $3|K\backslash V|=2|K\backslash E|$; here $K=2\mathbb{Z}$ gives $|K\backslash V|=8$.

*Periodic PMs.* For fixed $j\in\{-1,0,1\}$ let every $T_t$ send $b^j_tw_{t+j}$ and match its other two corners by the triangle edge. These invariant PMs cover every edge.

*Tightness.* Let $z$ be any $\mathbb{Z}$-invariant function with $z(\delta(v))=1$ for all $v$, and let $z_j$ be its value on the orbit $\{b^j_tw_{t+j}\}$. Each white vertex meets exactly one edge of each of the three orbits, so $z_{-1}+z_0+z_1=1$; and $\delta(T_t)$ consists of one edge of each orbit, so $z(\delta(T_t))=1$.

*The matching $x$.* $T_0$ sends $b^j_0w_j$ for $j=-1,0,1$. For $t\ge1$, $T_t$ sends $b^1_tw_{t+1}$ and uses $b^{-1}_tb^0_t$. For $t\le-1$, $T_t$ sends $b^{-1}_tw_{t-1}$ and uses $b^0_tb^1_t$. Then $w_s$ ($s\ge2$) is covered only by $T_{s-1}$, $w_s$ ($s\le-2$) only by $T_{s+1}$, and $w_{-1},w_0,w_1$ only by $T_0$; every corner is covered once.

*No periodic extension.* Let $y$ be a periodic PM, invariant under $M\mathbb{Z}$, and $\bar y$ its average, which lies in $\mathcal Z$. By tightness $\bar y(\delta(T_0))=1$, i.e. the average over $k$ of $|y\cap\delta(T_k)|$ is $1$. Each $|y\cap\delta(T_k)|$ is odd (the corners matched inside $T_k$ come in pairs), so all equal $1$, and $y$ cannot contain the three edges at $T_0$. ∎

**(b)** Use brick-wall coordinates: the honeycomb has vertices $(i,j)\in\mathbb{Z}^2$, horizontal edges $(i,j)(i+1,j)$ and vertical edges $(i,j)(i,j+1)$ for $i+j$ even. Black vertices are those with $i+j$ even; the black vertex $(i,j)$ has neighbours $(i\pm1,j)$ and $(i,j+1)$, and the white vertex $(i,j)$ has neighbours $(i\pm1,j)$ and $(i,j-1)$. $\Lambda=\langle(2,0),(1,1)\rangle$ preserves colours and acts freely with one black and one white orbit. Write $T_{(i,j)}$ for the triangle replacing the black vertex $(i,j)$; it "sends left", "right" or "up" according to the neighbour $(i-1,j)$, $(i+1,j)$, $(i,j+1)$.

*Tightness and periodic PMs.* The three external edge orbits each meet every white vertex once and every triangle once, so as in (a) $z(\delta(T))=1$ for every $\Lambda$-invariant $z$ with degree $1$; the averaging argument of (a) shows that in every periodic PM every triangle sends exactly one edge out. A finite odd $S$ has $|\delta(S)|\ge3$ by Section 9.3 below, so $1/3\in\mathcal Z$.

*A PM in which $T_{(0,0)}$ sends three edges.* Let $T_{(0,0)}$ send left, right and up; for $k\ge1$ let $T_{(-k,-k)}$ send left and $T_{(k,-k)}$ send right; let every other triangle send up. Triangles sending one edge match their other two corners internally. A white vertex $(i,j)$ can be covered only by $T_{(i,j-1)}$ (up), $T_{(i-1,j)}$ (right) or $T_{(i+1,j)}$ (left).
* The targets of the special triangles are $(0,1)$, $(\mp1,0)$ and $(-k-1,-k)$, $(k+1,-k)$ for $k\ge1$; these are distinct. The target $(0,1)$ is covered from below by $T_{(0,0)}$, and its side neighbours $T_{(\pm1,1)}$ are ordinary and send up. Every other target is covered from the side by its sender; the triangle directly below it is special and does not send up ($T_{(\mp1,-1)}$ for $(\mp1,0)$; $T_{(-k-1,-k-1)}$, resp. $T_{(k+1,-k-1)}$, for $(-k-1,-k)$, resp. $(k+1,-k)$); and its other side neighbour is ordinary and sends up. So each target is covered exactly once.
* A white vertex that is not a target is covered from below unless the triangle below is special; this happens only for $(0,1)$ (a target) and for $(\mp k,-k+1)$, $k\ge1$, which for $k=1$ are the targets $(\mp1,0)$ and for $k\ge2$ are the targets $(\mp(k-1)\mp1,-(k-1))$. Otherwise it is covered exactly once from below, and not from the side, since side neighbours that are ordinary send up and special ones send to their listed targets.
So every white vertex is covered once, and the construction is a PM.

*$3$-edge-connectivity.* $\Gamma_\triangle$ is quasi-isometric to $\mathbb{Z}^2$, hence one-ended, so a finite edge cut has a finite side $S$, and $|\delta(S)|\ge3$ by Section 9.3. ∎

**(c)** N. Gupta and S. Sidki (*On the Burnside problem for periodic groups*, Math. Z. 182 (1983) 385–388) constructed, for each odd prime $p$, an infinite $2$-generated $p$-group $P$ acting faithfully on a rooted locally finite tree; the pointwise stabilisers of the levels are normal of finite index with trivial intersection, so $P$ is residually finite. It is amenable, being a bounded automata group (L. Bartholdi, V. Kaimanovich and V. Nekrashevych, *On amenability of automata groups*, Duke Math. J. 154 (2010) 575–598); this is used only in the remark below. In a finite quotient every element has $p$-power order, so by Cauchy's theorem every finite quotient is a $p$-group, of odd order.

*A PM exists.* By B. Seward (*Burnside's problem, spanning trees and tilings*, Geom. Topol. 18 (2014) 179–210), every infinite finitely generated group admits a translation-like action of $\mathbb{Z}$: a free action $(n,g)\mapsto g\cdot n$ with $c:=\sup_gd(g,g\cdot1)<\infty$. Its orbits partition $P$ into bi-infinite paths in the Cayley graph with respect to the symmetric generating set $B(c)\setminus\{1\}$. Fix a base point in each orbit and match the $2n$-th element of each orbit with the $(2n+1)$-st.

*No periodic PM.* Let $\Gamma$ be any Cayley graph of $P$ (left multiplication action) and $y$ a PM with stabiliser of finite index; let $H$ be a normal subgroup of finite index inside it. The map sending $Hg$ to $Hg'$, where $g'$ is the $y$-partner of $g$, is a well-defined involution of $H\backslash P$ ($y$ is $H$-invariant). A fixed point $Hg=Hg'$ means $g'=hg$ with $h\in H\setminus\{1\}$; the partner of $hg$ is then $hg'=h^2g$, but it is $g$, so $h^2=1$, impossible in a group of odd exponent. So the involution is fixed-point-free on a set of odd size $[P:H]$, a contradiction. ∎

*Remarks.* So for non-bipartite graphs, amenability together with residual finiteness does not even give one periodic PM; compare Fricke's theorem in the bipartite case. And $\Gamma_1$ satisfies Petersen's hypotheses (cubic, bridgeless) and the bipartite-type strictness ($z\equiv1/3$ with $0<z<1$); what fails is slack in the odd-set inequalities.

## 6. Quotient strictness

**Lemma Q.** Let $G$ be residually finite and $\Gamma$ strict with $z,\varepsilon_0,\varepsilon$ as in Section 1; put $\varepsilon'=\min(\varepsilon,\varepsilon_0)$ and $B_0=2/\varepsilon_0$. Assume: in case (i), $H$ is $\rho$-deep with $\rho\ge C_{B_0}+1$ and $H\cap F_{B_0}=\emptyset$; in case (ii), $H=\langle\sigma^M\rangle$ with $M\ge(2B_0+1)(2\lambda+2\kappa'+2)$; in case (iii), $H=M\mathbb{Z}^d$ is $\rho$-deep with $\rho\ge C_1B_0^{d/(d-1)}+1$. Assume moreover $|V(\Gamma_H)|$ even. Then every $S\subseteq V(\Gamma_H)$ of odd size satisfies $z(\delta(S))\ge1$, and $z(\delta(S))\ge1+\varepsilon'$ if $3\le|S|\le|V(\Gamma_H)|-3$.

*Proof.* If $|\delta(S)|>B_0$ then $z(\delta(S))>2$. Assume $|\delta(S)|\le B_0$. Note $z(\delta(S))=z(\delta(V\setminus S))$ and $|V\setminus S|$ is odd.

*Cases (i) and (iii).* By (I1), resp. (I2), some $T\in\{S,V\setminus S\}$ has $|T|\le\rho-1$; as $|V(\Gamma_H)|\ge\rho+1$ (an injective ball of radius $\rho$ in an infinite connected graph has at least $\rho+1$ vertices), $T\ne V(\Gamma_H)$. Let $T_1,\dots,T_r$ be the vertex sets of the components of the subgraph induced on $T$; $\delta(T)$ is the disjoint union of the $\delta(T_k)$. Each $T_k$ lifts by Lemma D to a finite $\tilde T_k$ with $z(\delta(\tilde T_k))=z(\delta(T_k))$. Each $\delta(T_k)$ is non-empty, since $\Gamma_H$ is connected. Some $T_k$ is odd, so $z(\delta(\tilde T_k))\ge1$, and $\ge1+\varepsilon$ if $|T_k|\ge3$; if $r\ge2$, the other components add at least $\varepsilon_0$. So $z(\delta(S))\ge1$, and $\ge1+\varepsilon'$ unless $r=1$ and $|T|=1$, i.e. unless $|S|=1$ or $|V\setminus S|=1$.

*Case (ii).* Apply Lemma E with $Z$ the set of endpoints of $\delta(S)$ ($\mathsf N\le2B_0$). The band is connected by paths avoiding $\delta(S)$, so it lies in $S$ or in $V\setminus S$; let $T$ be the other side. Then $\tilde T=p^{-1}(T)\cap\Delta$ is finite and odd with $z(\delta(\tilde T))=z(\delta(T))$, and we conclude as before. ∎

## 7. Proof of Theorem 5

Fix $x$, $W$, $\Omega=V(W)$, the forced edges $F_1=x\cap W$, the forbidden edges $E_0=W\setminus x$, and $\tilde V_F=V(F_1)$. Let $H$ be as specified below, with $|V(\Gamma_H)|$ even and $p$ injective on a set containing $\Omega$ as described.

In $\Gamma_H$ put $V_F=p(\tilde V_F)$ and $\Gamma'_H=\Gamma_H-V_F-p(E_0)$ (delete the vertices $V_F$ and the edges $p(E_0)$). Let $D$ consist of $p(E_0)$ and the edges with exactly one endpoint in $V_F$; then $m:=|D|\le|W|+\Delta|\Omega|$, and every edge of $D$ has an endpoint in $p(\Omega)$. Since $p(F_1)$ is a matching, $|V_F|$ and $|V(\Gamma'_H)|$ are even. A PM of $\Gamma'_H$ together with $p(F_1)$ is a PM of $\Gamma_H$ containing $p(F_1)$ and avoiding $p(E_0)$, whose preimage (Lemma C) is an $H$-invariant PM agreeing with $x$ on $W$. By Tutte's theorem it suffices to exclude $U\subseteq V(\Gamma'_H)$ with $q:={\rm odd}(\Gamma'_H-U)>|U|$; by parity such $U$ has $q\ge|U|+2$. Suppose it exists. Let $\mathcal C$ be the set of components of $\Gamma'_H-U$, $I$ the set of vertices forming singleton components, and call the other components non-singleton.

**Step A (strictness bounds the barrier).** If $C\in\mathcal C$ and $e\in\delta(C)$ (in $\Gamma_H$), then $e$ joins $C$ to $U$ or $e\in D$. Each edge of $D$ lies in at most two such boundaries and $z\le1$. Summing $z(\delta(u))=1$ over $u\in U$,
$$\sum_{C\in\mathcal C}z(\delta(C))\le|U|-\sigma_0+2m,\qquad\sigma_0:=2z(E(U)).\tag{A1}$$
Lower bounds $lb(C)$ by Lemma Q: $1$ for odd $C$ with $|C|=1$ or $|V\setminus C|=1$; $1+\varepsilon'$ for the other odd $C$ (their number is $n_{\rm mid}$; note $|V\setminus C|$ is odd); $\varepsilon_0$ for even $C$ (their number is $n_{\rm even}$), since $\delta(C)\ne\emptyset$ (if $C=V(\Gamma_H)$ then $U=\emptyset$ and $q=0$). With $q\ge|U|+2$, (A1) gives
$$\varepsilon'n_{\rm mid}+\varepsilon_0n_{\rm even}+\sigma_0+\sum_C\big(z(\delta(C))-lb(C)\big)\le2m-2,\tag{A2}$$
all summands being non-negative. Hence $n_{\rm mid}\le2m/\varepsilon'$, $n_{\rm even}\le2m/\varepsilon_0$, at most $n_{\rm mid}+n_{\rm even}+1$ components are non-singleton, $|E(U)|\le m/\varepsilon_0$, every component has $z(\delta(C))\le2m$ and so $|\delta(C)|\le B:=(2m+2)/\varepsilon_0$, and $\sum_{\text{non-singleton}}|\delta(C)|\le\varepsilon_0^{-1}\big((1+\varepsilon')(n_{\rm mid}+n_{\rm even}+1)+2m\big)$. Therefore the exceptional set
$$X'=V_F\cup V(D)\cup V(E(U))\cup\bigcup_{C\text{ non-singleton}}V(\delta(C))$$
satisfies $|X'|\le c_0(|W|+1)$ with $c_0$ depending only on $\Gamma$ and $z$.

**Step B (odd cycles make the barrier local).** As $\Gamma$ is non-bipartite and cocompact, there are $L_0,r_0$ such that every vertex is within $r_0$ of an odd cycle of length at most $L_0$. Put $r_1=r_0+L_0$ and require $H$ to be $r_1$-deep (in case (ii): $M>2r_1\lambda$). *Claim: $U\cup I\subseteq B(X',r_1)$.* Suppose $v\in U\cup I$ and $B(v,r_1)\cap X'=\emptyset$. For a vertex $a$ of this ball: if $a\in U$, every neighbour lies in $I$ (a neighbour in $U$, in $V_F$, or in a non-singleton component would put $a$ in $V(E(U))$, $V(D)$ or $V(\delta(C))$); if $a\in I$, every edge at $a$ not in $D$ goes to $U$, and edges in $D$ are excluded; if $a$ lies in a non-singleton component $C$, all its neighbours lie in $C$, and $a\notin V_F$. Following geodesics from $v$, the whole ball lies in $U\cup I$ and every edge inside it joins $U$ to $I$, so the ball induces a bipartite graph. But it contains the injective image of an odd cycle of $\Gamma$. Hence $|U\cup I|\le|X'|\Delta^{r_1+1}$.

**Step C (one big component).**
*Case (i).* Require $H\cap F_B=\emptyset$, $\rho\ge C_B+2+{\rm diam}\,\Omega$, and $|V(\Gamma_H)|>K_1+2C_B$ with $K_1:=|\Omega|+c_0(|W|+1)\Delta^{r_1+1}+(2m/\varepsilon'+2m/\varepsilon_0+1)C_B$; these depend only on $W$, and the last follows from depth since $|V(\Gamma_H)|\ge\rho+1$. By (I1) each component $C$ has $\min(|C|,|V\setminus C|)\le C_B$. If all had $|C|\le C_B$, then $|V(\Gamma_H)|\le|V_F|+|U\cup I|+\sum_{\text{non-singleton}}|C|\le K_1$. So some component $A_0$ has $|V\setminus A_0|\le C_B$, and it is unique as $|V|>2C_B$. The *clusters* are the vertex sets $Y$ of the components of the subgraph induced on $V\setminus A_0$; each has at most $C_B$ vertices and lifts by Lemma D, canonically if $Y\cup N(Y)$ meets $p(\Omega)$. A cluster with $Y\cup N(Y)$ disjoint from $p(\Omega)$ meets no edge of $D$.

*Case (ii).* Let $Z=B(X',r_1)$. Then $|Z|=O(|W|+1)$ and $p(\Omega)\subseteq X'\subseteq Z$. Apply Lemma E to $Z$ together with the residues of the level interval spanned by $\Omega$, i.e. $\mathsf N\le|Z|+{\rm diam}_h\Omega+1$, so $M\ge(|Z|+{\rm diam}_h\Omega+2)(2\lambda+2\kappa'+2)$ suffices; choose $n_0$ so that all levels of $\Omega$ lie in $(n_0+\lambda+\kappa',n_0+M-\lambda-\kappa')$. The band avoids $U\cup I\cup V_F\subseteq Z$, and its vertices are joined by paths avoiding $Z$, hence avoiding $U$, $V_F$ and the edges of $p(E_0)$; these paths lie in $\Gamma'_H-U$. So the band lies in one component $A_0$, and $Y:=V\setminus A_0$ avoids the band and lifts into $\Delta$ by Lemma E; the lift is canonical in the sense of Lemma D since $p$ is injective on $\Delta\supseteq\Omega$. Use this single cluster.

In both cases every component $C\ne A_0$ lies in exactly one cluster, and $U\cup V_F\subseteq V\setminus A_0$.

**Step D (parity).** Let $\Gamma'=\Gamma-\tilde V_F-E_0$ and $x'=x\setminus F_1$; since $x\supseteq F_1$ and $x\cap E_0=\emptyset$, $x'$ is a PM of $\Gamma'$. For a cluster $Y$ with lift $\tilde Y$ put $U_Y=U\cap Y$, let ${\rm odd}_Y$ be the number of odd components inside $Y$, and let $e_Y$ be the number of $x'$-edges from $\tilde U_Y$ to $V(\Gamma')\setminus\tilde Y$.

*D1. For a component $C\subseteq Y$, every $\Gamma'$-edge $\tilde e$ at a vertex of $\tilde C$ ends in $\tilde C\cup\tilde U_Y$.* Its image $e$ is an edge at $C$. If the lift is canonical and $e\in D$, then either $e=p(f)$ with $f\in E_0$, so $\tilde e=f$ by canonicity, or $e$ has an endpoint $p(\tilde v)$ with $\tilde v\in\tilde V_F$, so the corresponding endpoint of $\tilde e$ is $\tilde v$; either way $\tilde e\notin E(\Gamma')$. If the lift is not canonical, $D$ does not meet $Y$. So $e\notin D$, hence $e\in E(\Gamma'_H)$, its other end lies in $C\cup U$ and therefore in $Y$, and by Lemma D (or Lemma E) $\tilde e$ ends at the lift of that vertex in $\tilde Y$.

*D2.* $\tilde Y$ consists of $\tilde U_Y$, the sets $\tilde C$ ($C\subseteq Y$), and lifts of vertices of $V_F\cap Y$, which by canonicity are vertices of $\tilde V_F$. Let $\tilde Y'=\tilde Y\setminus\tilde V_F\subseteq V(\Gamma')$. All its vertices are covered by $x'$, and by D1 only the $e_Y$ vertices of $\tilde U_Y$ counted above have partners outside $\tilde Y'$. So $|\tilde Y'|\equiv e_Y$, i.e. $|U_Y|+{\rm odd}_Y\equiv e_Y\pmod2$. Each odd $\tilde C$ has a vertex whose $x'$-partner lies in $\tilde U_Y$ (by D1 and parity); these partners are distinct and differ from the $e_Y$ vertices matched outside $\tilde Y$. Hence ${\rm odd}_Y\le|U_Y|-e_Y$.

Now $q=\sum_Y{\rm odd}_Y+[\,|A_0|\text{ odd}\,]$ and, as $|V(\Gamma_H)|$ and $|V_F|$ are even,
$$|A_0|=|V(\Gamma_H)|-|V_F|-\sum_Y\Big(|U_Y|+\sum_{C\subseteq Y}|C|\Big)\equiv\sum_Ye_Y\pmod2.$$
If $A_0$ is odd then $\sum_Ye_Y\ge1$. In both cases $q\le\sum_Y(|U_Y|-e_Y)+[\sum_Ye_Y\text{ odd}]\le|U|$, contradicting $q\ge|U|+2$. ∎

*Existence of $H$ in case (i).* Let $K'$ be the normal core of the subgroup $K$ of (E), and $N_1$ a normal subgroup of finite index avoiding the finite set $F_\rho\cup F_B\cup F_{B_0}$ (residual finiteness). Then $H=K'\cap G_0\cap N_1$ is normal in $G$, $\rho$-deep, avoids $F_B$ and $F_{B_0}$, and $|H\backslash V|$ is even by Lemma C. The requirements of Lemma Q, Step B and Step C are all of this form.

*Bounds.* In case (ii) all requirements read $M\ge{\rm const}\cdot(|W|+{\rm diam}_h\Omega+1)$, besides the constants of Lemma Q and Step B. In case (iii), use (I2) in place of (I1): with $m=O((R+1)^d)$ we get $C_B\le C_1B^{d/(d-1)}=O((R+1)^{d^2/(d-1)})$, so $\rho=O((R+1)^{d^2/(d-1)})$, and $M\mathbb{Z}^d$ is $\rho$-deep once $M>2\rho a_0$, where $a_0$ bounds the displacement along an edge. The size requirement $|I|M^d>K_1+2C_B$, with $K_1=O((R+1)^{d+d^2/(d-1)})$, needs only $M\ge\kappa(R+1)^{(2d-1)/(d-1)}$, which is weaker because $d^2-(2d-1)=(d-1)^2\ge0$. ∎

*Where the hypotheses are used.* Strictness enters only through Lemma Q in Step A; non-bipartiteness only in Step B (for bipartite strict graphs large bipartite barriers exist, and the flow argument is used instead); (E) in Lemma Q and Step D; residual finiteness to make $H$ deep.

## 8. Proof of Theorem 6

*Necessity.* Let $y$ be periodic and $\bar y\in\mathcal Z$ its average over $G/N$. If $|y\cap\delta(S)|\ge3$ for some $S\in\mathcal T$, then $\bar y(\delta(S))\ge(3+[G:N]-1)/[G:N]>1$, a contradiction. The condition $|x\cap\delta(S)|=1$ involves finitely many edges, so it passes to limits.

*A maximally strict $z^*$.* Let $z^0\in\mathcal Z$ be positive and $\varepsilon_0=\min z^0$. For invariant $z$, the value $z(\delta(S))$, and whether $S\in\mathcal T$, depend only on the vector $\tau(S)$ counting the edges of $\delta(S)$ in each edge orbit (and on $|S|$ being odd and at least $3$). If $|\delta(S)|>2/\varepsilon_0$, every $z=tz^0+(1-t)z'$ with $t>0$, $z'\in\mathcal Z$, has $z(\delta(S))>1$. For each of the finitely many vectors $\tau$ with $|\tau|\le2/\varepsilon_0$ realised by some odd $S\notin\mathcal T$ with $|S|\ge3$, choose $z_\tau\in\mathcal Z$ with $z_\tau(\delta(S))>1$. The average $z^*$ of $z^0$ and the $z_\tau$ lies in $\mathcal Z$, is positive, and has $z^*(\delta(S))>1$ for every finite odd $S\notin\mathcal T$ with $|S|\ge3$.

*Contraction.* Let $\bar\Gamma$ be obtained by contracting each $S\in\mathcal T$ to a vertex and deleting the edges inside it.
* $\bar\Gamma$ is connected, locally finite, infinite and loopless; $G$ acts on it with finite stabilisers (an element fixing $S$ maps a given vertex of $S$ into $S$) and finitely many orbits.
* $\bar z:=z^*$ has degree $1$ at contracted vertices, since $z^*(\delta(S))=1$ for $S\in\mathcal T$; so $\bar z\in\mathcal Z(\bar\Gamma)$.
* $\bar\Gamma$ is strict. Let $\bar S$ be finite and odd with $|\bar S|\ge3$, and $\hat S\subseteq V(\Gamma)$ the union of its parts. Each part has odd size, so $|\hat S|$ is odd and at least $3$, and $\delta_\Gamma(\hat S)=\delta_{\bar\Gamma}(\bar S)$. If $\hat S\in\mathcal T$, then $\hat S$ is itself contracted, so it is a single part, contradicting that it is a union of at least $3$ parts (the parts are disjoint). Hence $\bar z(\delta(\bar S))=z^*(\delta(\hat S))>1$.
* (E) passes to $\bar\Gamma$: by residual finiteness take $K$ of finite index inside the normal core of the subgroup of (E), normal in $G$ and acting freely on $\mathcal T$ (only finitely many elements map a representative tight set to itself). Then $|K\backslash V(\bar\Gamma)|=|K\backslash V(\Gamma)|-\sum(|S|-1)$, the sum over the $K$-orbits of $\mathcal T$, which is even.
* $0<\bar z<1$, as in the remark after Theorem 5.

So if $\bar\Gamma$ is non-bipartite, Theorem 5 makes its periodic PMs dense; if it is bipartite, Theorem 1(a) (flows) does, applied to the network of the proof of Corollary A (flows) with the strict flow $\bar z$ in place of $1/k$ (regularity is used there only to produce a strict flow).

*Lifting.* Let $x$ satisfy $|x\cap\delta(S)|=1$ for all $S\in\mathcal T$; then the image $\bar x$ of $x$ is a PM of $\bar\Gamma$. Let $\mathcal W$ be the finite set of tight sets meeting $V(W)$, and let $\bar W$ be the image of $W\cup\bigcup_{S\in\mathcal W}\delta(S)$ (edges inside tight sets removed). Take a periodic PM $\bar y$ of $\bar\Gamma$ agreeing with $\bar x$ on $\bar W$, invariant under a normal subgroup $H$ of finite index; shrinking $H$, we may assume it acts freely on $\mathcal T$ and that the members of $\mathcal W$ lie in distinct $H$-orbits (finitely many conditions).

For $S\in\mathcal T$, $\bar y$ uses exactly one edge of $\delta(S)$, at a vertex $s_S\in S$. We need a PM of $S-s_S$.
* Let $S+t$ be the finite graph obtained from $\Gamma$ by contracting $V\setminus S$ to one vertex $t$ and deleting edges not meeting $S$. Then $z^*$ is a fractional PM of $S+t$ satisfying all odd-set inequalities: for odd $T\subseteq S$ directly, and for odd $T\ni t$ via the odd set $S\setminus T$.
* By Edmonds' theorem $z^*$ lies in the PM polytope of $S+t$. Every edge of $\delta(S)$ has $z^*>0$, so it lies in a PM of $S+t$. Hence $S-s$ has a PM for every endpoint $s\in S$ of an edge of $\delta(S)$.
* For each $H$-orbit of $\mathcal T$ choose a representative $S$, the member of $\mathcal W$ if the orbit contains one. If $S\in\mathcal W$, take $x$ restricted to $E(S)$, which is a PM of $S-s_S$ because $\bar y=\bar x$ on $\delta(S)$; otherwise take any PM of $S-s_S$. Translate it by $H$; this is consistent since $H$ acts freely on $\mathcal T$ and $s_{hS}=hs_S$.
The union of $\bar y$ (read in $\Gamma$) and these internal matchings is an $H$-invariant PM $y$ of $\Gamma$. It agrees with $x$ on $W$: on edges between parts because $\bar y=\bar x$ on $\bar W$, and inside members of $\mathcal W$ by construction. ∎

## 9. Proofs for Corollary 7

All examples are non-bipartite, and their symmetry groups are finitely generated linear groups, hence residually finite (Mal'cev); for lattices in $\mathbb{R}^2$ this is elementary.

**9.1 Triangular lattice** ($6$-regular, $z\equiv1/6$). Let $S$ be finite with the induced subgraph connected, $n=|S|$. If it is a tree, $|\delta(S)|=6n-2(n-1)\ge14$ for $n\ge3$. Otherwise Euler's bound gives $|E(S)|\le3n-6$, so $|\delta(S)|\ge12$ (for $n\ge3$). A disconnected $S$ has at least two components, each with $|\delta|\ge6$. So $z(\delta(S))\ge2$ for odd $|S|\ge3$, and $\Gamma$ is strict. (E) holds with $K=2\mathbb{Z}\times\mathbb{Z}$ (vertex set $\mathbb{Z}^2$). Theorem 5(iii) with $d=2$ applies; $|V(\Gamma_M)|=M^2$ is even iff $M$ is even.

**9.2 $\{7,3\}$.** It is cubic, planar, of girth $7$. For $S$ with connected induced subgraph and $n\ge3$ vertices: a tree gives $|\delta(S)|=n+2\ge5$; otherwise $|E(S)|\le7(n-2)/5$, so $|\delta(S)|\ge(n+28)/5>5$. A single vertex has $|\delta|=3$ and an edge $4$, so a disconnected $S$ has $|\delta(S)|\ge6$. Thus $z\equiv1/3$ has $z(\delta(S))\ge5/3$ for odd $|S|\ge3$. (E) is automatic for odd degree $k$: if $K$ acts freely without inversions, $k|K\backslash V|=2|K\backslash E|$. The orientation-preserving symmetry group is the $(2,3,7)$ triangle group, which is not virtually cyclic, so Theorem 5(i) applies.

**9.3 Blown-up cubic bipartite graphs.** Let $\Sigma$ be a bipartite cubic "skeleton" and blow up some of its vertices into triangles (each corner joined to one former neighbour). For a vertex set $S$ let $A^*\subseteq V(\Sigma)$ be the set of parts meeting $S$ (a part is a triangle or an unblown vertex), let $\mathsf p$ be the number of *partial* triangles (with $1$ or $2$ corners in $S$) and $\mathsf o$ the number of non-triangle edges in $\delta(S)$. A partial triangle contributes exactly $2$ triangle edges to $\delta(S)$, so $|\delta(S)|=2\mathsf p+\mathsf o$.

*Skeleton fact:* $|\partial_\Sigma A|\ge3$ for non-empty finite $A$, and $\ge4$ if $|A|\ge2$.
* Honeycomb: for $A$ inducing a connected subgraph with $n$ vertices, a tree gives $|\partial A|=n+2$; otherwise girth $6$ gives $|E(A)|\le3(n-2)/2$ and $|\partial A|\ge6$. Boundaries add over components.
* Chain ($b_t\sim w_{t-1},w_t,w_{t+1}$, levels $t$): let $a\le b'$ be the extreme levels of $A$. At level $a$ at least two edges from $A$ to levels $\le a$ are cut (if $b_a\in A$: its edge to $w_{a-1}$, and its edge to $w_a$ or, if $w_a\in A$, the edge $w_ab_{a-1}$; if only $w_a\in A$: its edges to $b_{a-1}$ and $b_a$), and likewise at level $b'$ two edges to levels $\ge b'$. If $a<b'$ these four edges are distinct. If $a=b'$, then $|A|=1$, or $A=\{b_a,w_a\}$ with $|\partial A|=4$.

*$\Gamma_\triangle$ and $\Gamma_1$ (all black vertices blown up), $z\equiv1/3$: the only odd $S$ with $|S|\ge3$ and $|\delta(S)|\le3$ are the triangles.* Here $|\delta(S)|\equiv|S|\equiv1\pmod2$.
* If $\mathsf p=0$, then $|\delta(S)|=|\partial A^*|$, which is $\ge4$, hence $\ge5$, unless $|A^*|=1$, i.e. $S$ is a triangle.
* If $\mathsf p\ge2$, then $|\delta(S)|\ge4$, hence $\ge5$.
* If $\mathsf p=1$ with partial triangle $T_0$, then $|A^*|\ge2$ (otherwise $|S|\le2$). Every edge of $\partial A^*$ at a whole part is cut, and at most two are lost at the missing corners of $T_0$; so $\mathsf o\ge|\partial A^*|-2\ge2$ and $|\delta(S)|\ge4$, hence $\ge5$.
In particular $|\delta(S)|\ge3$ for every finite odd $S$, so $1/3\in\mathcal Z$. Together with the tightness of triangles (Section 5), $\mathcal T$ is the set of black triangles, which are pairwise disjoint, and $1/3>0$. Cubic graphs satisfy (E). Theorem 6 gives Corollary 7.5; the contracted graph is the bipartite skeleton.

*$3.12.12$ (every honeycomb vertex blown up), with $z=1/2$ on non-triangle and $1/4$ on triangle edges.* This $z$ is invariant (triangles are the only $3$-cycles) and has degree $1$. A partial triangle contributes two edges of weight $1/4$, so $z(\delta(S))=(\mathsf p+\mathsf o)/2$. The non-triangle edges form a PM, so $\mathsf o\ge1$ for odd $S$. If $\mathsf p=0$, then $\mathsf o=|\partial A^*|\ge3$; if $\mathsf p=1$, then as above $\mathsf o\ge2$; if $\mathsf p\ge2$, then $\mathsf p+\mathsf o\ge3$. So $z(\delta(S))\ge3/2$ for odd $|S|\ge3$, and also $z(\delta(S))\ge1$ for all odd $S$. Hence $3.12.12$ is strict (the constant $1/3$ is not strict here, as triangles have $|\delta|=3$), cubic, non-bipartite, and Theorem 5 applies.

**9.4 Regular graphs.** For $z\equiv1/k$, $z(\delta(S))=|\delta(S)|/k$; since $|\delta(S)|\equiv k|S|\equiv k\pmod2$ for odd $S$, the condition $|\delta(S)|\ge k+1$ is equivalent to $|\delta(S)|\ge k+2$, and it makes $z$ strict (and $z\in\mathcal Z$, as single vertices have $|\delta|=k$). (E) is automatic for odd $k$. Apply Theorem 5. ∎

## 10. Proof of Proposition 8

*Necessity.* Let $J$ be a periodic $T$-join and $H$ a deep subgroup inside its stabiliser (Lemmas A and B). By Lemma B, $p(J)$ has the same degree at $p(\tilde v)$ as $J$ at $\tilde v$, so it is a $p(T)$-join of the finite graph $\Gamma_H$, and $|H\backslash T|$ is even.

*Sufficiency.* Let $J$ be a $T$-join, $W$ finite, $\Omega=V(W)$, and $H$ deep (as in Theorem 5, with the depth requirements below) with $|H\backslash T|$ even. A $p(T)$-join of $\Gamma_H$ agreeing with $J$ on $p(W)$ exists iff every component $Q$ of $\Gamma_H-p(W)$ (edges removed) has even demand $\sum_{v\in Q}\big([v\in p(T)]+\deg_{p(J\cap W)}(v)\big)$, by the $T$-join criterion. Each $Q$ has $\delta(Q)\subseteq p(W)$, so $|\delta(Q)|\le|W|$, and $Q\cup N(Q)$ meets $p(\Omega)$ unless $\delta(Q)=\emptyset$.
* If $G$ is not virtually cyclic: by (I1) with $B=|W|$, at most one $Q$ has more than $C_{|W|}$ vertices; every other $Q$ is connected with $\delta(Q)\ne\emptyset$, and lifts canonically by Lemma D.
* If $G$ is infinite and virtually cyclic: by Lemma E with $Z=p(\Omega)$, the band lies in one $Q$ (its connecting paths avoid the edges of $p(W)$, whose endpoints lie in $Z$), and every other $Q$ lifts into $\Delta\supseteq\Omega$.
For a canonically lifted $\tilde Q$ we have $\delta(\tilde Q)\subseteq W$, and in $\Gamma$
$$\sum_{v\in\tilde Q}[v\in T]\equiv\sum_{v\in\tilde Q}\deg_J(v)\equiv|J\cap\delta(\tilde Q)|,\qquad\sum_{v\in\tilde Q}\deg_{J\cap W}(v)\equiv|J\cap W\cap\delta(\tilde Q)|=|J\cap\delta(\tilde Q)|,$$
so the demand of $Q$ is even. The total demand is $\equiv|H\backslash T|+2|J\cap W|\equiv0$, so the remaining component also has even demand. ∎

(For $\mathbb{Z}^d$ this is an instance of the density of periodic points for group shifts; see B. Kitchens and K. Schmidt, *Automorphisms of compact groups*, Ergodic Theory Dynam. Systems 9 (1989) 691–735. It shows that the obstruction of Theorem 4(a),(b) comes from the inequalities, not from parity.)
