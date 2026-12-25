# Stability of graph tensors and orbit-closure hardness of graph isomorphism

## 1. Setting

Graphs are finite, simple and undirected. For a graph $X$ on $[n]$ the *arcs* are the ordered pairs $(i,j)$ with $ij\in E(X)$. Write $e_1,e_2,\dots$ for standard basis vectors. $K$ denotes an algebraically closed field; from §5 on, $K=\mathbb C$.

**The graph tensor.** Let
$$T_X=\sum_{k=1}^{n} e_k\otimes e_k\otimes e_k+\sum_{(i,j)\ \text{arc}} e_i\otimes e_j\otimes e_{n+1}\ \in\ K^n\otimes K^n\otimes K^{n+1}.$$
Its slices along the third factor are $E_{11},\dots,E_{nn}$ and the adjacency matrix $A_X$. Let $G=\mathrm{SL}_n\times\mathrm{SL}_n\times\mathrm{SL}_{n+1}$ and $\tilde G=\mathrm{GL}_n\times\mathrm{GL}_n\times\mathrm{GL}_{n+1}$ act factorwise. A tensor is *unstable* if $0$ lies in the Zariski closure of its $G$-orbit, and *polystable* if its $G$-orbit is closed.

**One-parameter subgroups.** For integer vectors $\alpha,\beta\in\mathbb Z^n$, $\gamma\in\mathbb Z^{n+1}$ with $\sum\alpha=\sum\beta=\sum\gamma=0$, $\lambda(t)=(\mathrm{diag}(t^{\alpha_i}),\mathrm{diag}(t^{\beta_j}),\mathrm{diag}(t^{\gamma_k}))$ lies in $G$ for $t\in K^\times$ and multiplies the coefficient of $e_i\otimes e_j\otimes e_k$ by $t^{\alpha_i+\beta_j+\gamma_k}$. If all coefficients of a tensor $T$ sit at positions of non-negative weight, $\lim_{t\to0}\lambda(t)T$ exists (the polynomial map $t\mapsto\lambda(t)T$ extends to $t=0$) and equals the sum of the terms of $T$ of weight $0$; this limit lies in the closure of $G\cdot T$. Rational weights may be used after multiplying by a common denominator.

**Fractional perfect matchings.** The *bipartite double cover* $B(X)$ has left vertices $[n]$, right vertices $[n]$, and an edge $\{i,j'\}$ for every arc $(i,j)$. $X$ has a *fractional perfect matching* (FPM) if some doubly stochastic matrix is supported on the arcs. By the Birkhoff–von Neumann theorem this holds iff $B(X)$ has a perfect matching. An arc is *allowed* if it belongs to some perfect matching of $B(X)$. If $M$ is a perfect matching of $B(X)$, so is its transpose $\{(j,i):(i,j)\in M\}$; hence $(i,j)$ is allowed iff $(j,i)$ is, and the allowed arcs form a spanning subgraph $X'$ of $X$. When $X$ has an FPM, $X'$ contains a perfect matching of $B(X)$, so $X'$ has an FPM.

## 2. Instability without a fractional perfect matching

**Theorem 2.1.** If $X$ has no fractional perfect matching, then $T_X$ is $G$-unstable. In particular every $G$-invariant polynomial of positive degree vanishes at $T_X$.

*Proof.* By Hall's theorem there is a set $S$ of left vertices with $|N(S)|<|S|$, where $N(S)$ is its neighbourhood in $B(X)$. Write $s=|S|$, $r=|N(S)|$, so $r<s\le n$. Every arc $(i,j)$ with $i\in S$ has $j\in N(S)$. We choose rational $\alpha,\beta$ with zero sums such that $\alpha_i+\beta_j>0$ for every arc.

*Case $s<n$.* Put $\alpha_i=-1$ for $i\in S$ and $\alpha_i=s/(n-s)$ otherwise, and $\beta_j=u$ for $j\in N(S)$ and $\beta_j=-ru/(n-r)$ otherwise, where $u$ satisfies $1<u<s(n-r)/(r(n-s))$ (if $r=0$, any $u>1$). Such $u$ exists because $r(n-s)<s(n-r)$ is equivalent to $r<s$. Both sums vanish. For an arc $(i,j)$: if $i\in S$ then $j\in N(S)$ and $\alpha_i+\beta_j=u-1>0$; if $i\notin S$ and $j\in N(S)$ the sum is $s/(n-s)+u>0$; if $i\notin S$ and $j\notin N(S)$ it is $s/(n-s)-ru/(n-r)>0$ by the choice of $u$.

*Case $s=n$.* Put $\alpha=0$, $\beta_j=n-r$ on $N(S)$ and $\beta_j=-r$ elsewhere. The sum of $\beta$ is $r(n-r)-(n-r)r=0$, and every arc has $j\in N(S)$, so $\alpha_i+\beta_j=n-r>0$.

Let $\varepsilon>0$ be the minimum of $\alpha_i+\beta_j$ over arcs, and put $\gamma_{n+1}=-\varepsilon/2$ and $\gamma_k=-(\alpha_k+\beta_k)+\varepsilon/(2n)$ for $k\le n$. Then $\sum\gamma=0$. The weight of $e_k\otimes e_k\otimes e_k$ is $\varepsilon/(2n)>0$ and that of $e_i\otimes e_j\otimes e_{n+1}$ is $\alpha_i+\beta_j-\varepsilon/2\ge\varepsilon/2>0$. So $\lambda(t)T_X\to 0$ as $t\to 0$. ∎

**Corollary 2.2.** For every graph $Y$, the tensor $T_{Y\sqcup P_3}$ ($P_3$ the path with three vertices) is unstable. Hence on the family $\{T_{Y\sqcup P_3}\}$ all invariant polynomials vanish identically.

*Proof.* A doubly stochastic matrix supported on the arcs of a disjoint union restricts to one on each component, and $P_3$ has none: with middle vertex $2$, row $1$ forces the entry at $(1,2)$ to be $1$, row $3$ forces the entry at $(3,2)$ to be $1$, and then column $2$ sums to $2$. ∎

## 3. Recovering the graph

**Lemma 3.1.** Let $X,Y$ be graphs on $[n]$ that have fractional perfect matchings. Then $T_X$ and $T_Y$ lie in the same $\tilde G$-orbit iff $X\cong Y$.

*Proof.* If $\pi$ is an isomorphism, the permutation matrices $(P_\pi,P_\pi,P_\pi\oplus1)$ carry $T_X$ to $T_Y$.

Conversely, a graph with an FPM has an edge, so $A_X\ne0$ has zero diagonal, the $n+1$ slices of $T_X$ are linearly independent, and $T_X$ is concise in the third factor. Let $V_X=\{D+cA_X: D\text{ diagonal},\ c\in K\}$ be the slice span. If $(g,h,k)T_X=T_Y$ then $gV_Xh^{\mathsf T}=V_Y$. We determine the rank-one elements of $V_X$.

If $c=0$, the rank-one elements are the nonzero multiples of the $E_{ii}$. Suppose $c\ne0$ and $D+cA_X=uv^{\mathsf T}$, with $U=\mathrm{supp}\,u$ and $W=\mathrm{supp}\,v$. Off the diagonal, $u_iv_j=c(A_X)_{ij}$, so the arcs are exactly $(U\times W)\setminus\Delta$. As $A_X\ne0$ there are $i\in U$, $j\in W$, $i\ne j$. Let $i'\in U$. If some $j'\in W$ differs from $i'$, the arc $(i',j')$ has reverse $(j',i')$, so $i'\in W$. Otherwise $W=\{i'\}$, so $j=i'$ and the arc $(i,i')$ has reverse $(i',i)$, forcing $i\in W=\{i'\}$, which is false. Thus $U\subseteq W$, symmetrically $W\subseteq U$, and $X$ is a complete graph on $U$ together with isolated vertices. A graph with an FPM has no isolated vertex, so $X=K_n$.

Hence if $X\ne K_n$ the rank-one lines of $V_X$ are exactly the $n$ lines $KE_{ii}$. For $X=K_n$ there are more: the line $KJ$ (all-ones matrix) for $n\ge3$, and infinitely many lines for $n=2$. The map $M\mapsto gMh^{\mathsf T}$ is a linear isomorphism $V_X\to V_Y$ preserving rank, so $X=K_n$ iff $Y=K_n$; in that case $X\cong Y$. Otherwise it permutes the lines $KE_{ii}$: $g e_i\otimes he_i$ is a multiple of $e_{\pi(i)}\otimes e_{\pi(i)}$ for a permutation $\pi$. So $g=P_\pi D_1$ and $h=P_\pi D_2$ with $D_1,D_2$ invertible diagonal. Then $gA_Xh^{\mathsf T}=P_\pi(D_1A_XD_2)P_\pi^{\mathsf T}$ has zero diagonal and lies in $V_Y$, so it equals $cA_Y$ for some $c$, necessarily $c\ne0$. Comparing supports, $\pi$ maps arcs of $X$ onto arcs of $Y$. ∎

## 4. Non-closed orbits

**Lemma 4.1 (allowed arcs).** Let $\sigma$ be a perfect matching of $B(X)$, viewed as a permutation with arcs $(i,\sigma(i))$. Let $D_\sigma$ be the digraph on $[n]$ with an arc $i\to\sigma^{-1}(j)$ for every arc $(i,j)$ of $X$ with $j\ne\sigma(i)$. An arc $(i,j)$ with $j\ne\sigma(i)$ is allowed iff $i$ and $\sigma^{-1}(j)$ lie in the same strongly connected component of $D_\sigma$.

*Proof.* If $(i,j)$ lies in a perfect matching $M$, consider the permutation $\rho=\sigma^{-1}\circ M$ of $[n]$. Then $\rho(i)=\sigma^{-1}(j)\neq i$, and along the cycle of $\rho$ through $i$ every step $k\mapsto\rho(k)$ has $\rho(k)\ne k$, i.e. $M(k)\ne\sigma(k)$, so it is an arc of $D_\sigma$. Hence $\sigma^{-1}(j)$ reaches $i$, and $i\to\sigma^{-1}(j)$ directly. Conversely, if $k=\sigma^{-1}(j)$ reaches $i$, take a shortest directed path $k=u_1\to u_2\to\dots\to u_r=i$ and put $u_0=i$; then $u_0,\dots,u_{r-1}$ are distinct. Define $M(u_l)=\sigma(u_{l+1})$ for $0\le l<r$ and $M(x)=\sigma(x)$ for other $x$. Each $(u_l,\sigma(u_{l+1}))$ is an arc of $X$ by definition of $D_\sigma$, $M$ is a bijection, and $M(i)=\sigma(k)=j$. ∎

**Theorem 4.2.** Suppose $X$ has a fractional perfect matching and $X'\ne X$. Then $T_{X'}$ lies in the closure of $G\cdot T_X$ but not in $\tilde G\cdot T_X$. In particular the $G$-orbit of $T_X$ is not closed, and $T_X$ is strictly semistable or unstable.

*Proof.* Fix $\sigma$ and $D_\sigma$ as in Lemma 4.1, and let $\phi(i)$ be the number of vertices reachable from $i$ in $D_\sigma$ (including $i$). If $i\to k$ is an arc of $D_\sigma$ then the set reachable from $k$ is contained in that reachable from $i$, so $\phi(i)\ge\phi(k)$, with equality iff $i$ is reachable from $k$, i.e. iff $i,k$ lie in one strongly connected component. Let $c$ be the mean of $\phi$ and put
$$\alpha_i=\phi(i)-c,\qquad \beta_j=c-\phi(\sigma^{-1}(j)),\qquad \gamma_k=-(\alpha_k+\beta_k)\ (k\le n),\qquad\gamma_{n+1}=0.$$
All three sums vanish. The weight of $e_k\otimes e_k\otimes e_k$ is $0$. The weight of the arc $(i,j)$ is $\phi(i)-\phi(\sigma^{-1}(j))$, which is $0$ if $j=\sigma(i)$ and otherwise is $\ge 0$ with equality iff the arc is allowed (Lemma 4.1). Therefore $\lambda(t)T_X\to T_{X'}$ as $t\to0$.

If $T_{X'}=(g,h,k)T_X$ for some $(g,h,k)\in\tilde G$, then $X\cong X'$ by Lemma 3.1 (both have FPMs), which is impossible because $X'$ has fewer edges. A closed $G$-orbit contains its limit points, so $G\cdot T_X$ is not closed. ∎

## 5. Polystable examples and the incidence tensor

From now on $K=\mathbb C$ and $G$ has maximal compact subgroup $\mathrm{SU}\times\mathrm{SU}\times\mathrm{SU}$.

**Lemma 5.1 (free tensors with uniform marginals).** Let $T\in\mathbb C^a\otimes\mathbb C^b\otimes\mathbb C^c$ have *free support*: any two distinct positions in its support differ in at least two coordinates. Suppose its marginals are uniform: $\sum_{j,k}|T_{ijk}|^2=\|T\|^2/a$ for every $i$, and similarly for the other two factors. Then the $\mathrm{SL}_a\times\mathrm{SL}_b\times\mathrm{SL}_c$-orbit of $T$ is closed.

*Proof.* The moment map at $T$ for the maximal compact subgroup is, up to normalisation, the triple of traceless components of $\rho_1=T_{(1)}T_{(1)}^{*}$, $\rho_2$, $\rho_3$, where $T_{(1)}$ is the $a\times bc$ flattening. The $(i,i')$ entry of $\rho_1$ is $\sum_{j,k}T_{ijk}\overline{T_{i'jk}}$; for $i\ne i'$ every term vanishes by freeness, so $\rho_1$ is diagonal with the marginals on the diagonal, hence scalar. The same holds for $\rho_2,\rho_3$, so the moment map vanishes at $T$. Equivalently $T$ is a critical point, hence (Kempf–Ness) a point of minimal norm, of the norm function on its orbit, and by the Kempf–Ness theorem [KN] an orbit containing such a point is closed. ∎

**Proposition 5.2.** If $X$ is a perfect matching ($n$ even, $n/2$ disjoint edges), then $T_X$ is polystable.

*Proof.* The support of $T_X$ consists of the positions $(k,k,k)$ and $(i,j,n+1)$ for arcs, and is free: two diagonal positions differ in all coordinates; a diagonal and an arc position differ in the third coordinate and in one of the first two; two arc positions with the same first coordinate coincide because $X$ is a matching, and likewise for the second. Let $\mu=n^{-n/(2(n+1))}$ and $k=\mathrm{diag}(\sqrt n\,\mu,\dots,\sqrt n\,\mu,\mu)\in\mathrm{SL}_{n+1}$. Then $(1,1,k)T_X=\mu\,T^\circ$ with $T^\circ=\sqrt n\sum_k e_k\otimes e_k\otimes e_k+\sum_{\text{arcs}}e_i\otimes e_j\otimes e_{n+1}$. The squared marginals of $T^\circ$ are $n+1$ for each index of the first two factors, and $n$ for each index of the third factor, which are uniform (the total is $n(n+1)$). By Lemma 5.1 the orbit of $\mu T^\circ$, which is the orbit of $T_X$, is closed. ∎

**The incidence tensor.** For a graph $X$ with $n$ vertices and $m$ edges let
$$\mathrm{Inc}_X=\sum_{v\in e} e_v\otimes e_e\otimes e_{(v,e)}\ \in\ \mathbb C^{n}\otimes\mathbb C^{m}\otimes\mathbb C^{2m},$$
the sum over the $2m$ flags (incident vertex–edge pairs). Let $H=\mathrm{SL}_n\times\mathrm{SL}_m\times\mathrm{SL}_{2m}$.

**Theorem 5.3.** Let $X,Y$ be $d$-regular graphs with $n$ vertices, $d\ge3$. Then $\mathrm{Inc}_{X\sqcup X}$ and $\mathrm{Inc}_{Y\sqcup Y}$ have closed orbits under $\mathrm{SL}_{2n}\times\mathrm{SL}_{2m}\times\mathrm{SL}_{4m}$, and the following are equivalent:

1. the orbit closures of $\mathrm{Inc}_{X\sqcup X}$ and $\mathrm{Inc}_{Y\sqcup Y}$ intersect;
2. the two tensors lie in the same orbit;
3. $X\cong Y$.

*Proof.* *Closed orbits.* The support of $\mathrm{Inc}_Z$ is free because the third coordinate determines the position. For a $d$-regular graph $Z$ the squared marginals are $d$ for each vertex, $2$ for each edge and $1$ for each flag, which are uniform since $|V|\,d=2|E|$. Lemma 5.1 applies with $Z=X\sqcup X$ and $Z=Y\sqcup Y$.

*(1)⇔(2).* A closed orbit equals its closure, so if two closed orbits have intersecting closures they share a point and coincide.

*(2)⇒(3).* Let $Z=X\sqcup X$, $Z'=Y\sqcup Y$. The tensor $\mathrm{Inc}_Z$ is concise in the third factor (its slices are the distinct matrix units $E_{v,e}$, $v\in e$), with slice span $S_Z=\mathrm{span}\{E_{v,e}:v\in e\}$ in the space of $|V|\times|E|$ matrices. Equal orbits give $g,h$ with $gS_Zh^{\mathsf T}=S_{Z'}$.

A rank-one matrix $uw^{\mathsf T}$ lies in $S_Z$ iff $\mathrm{supp}\,u\times\mathrm{supp}\,w$ consists of flags. If $|\mathrm{supp}\,u|\ge2$, then every edge in $\mathrm{supp}\,w$ contains two given vertices, so $\mathrm{supp}\,w$ is a single edge $e$ and $\mathrm{supp}\,u\subseteq e$. Hence the projectivized rank-one locus of $S_Z$ is the union of the projective spaces
$$\mathrm{St}_v=\mathbb P(e_v\otimes\mathrm{span}\{e_e:e\ni v\})\cong\mathbb P^{d-1},\qquad \mathrm{Ed}_e=\mathbb P(\mathrm{span}\{e_a,e_b\}\otimes e_e)\cong\mathbb P^{1}\quad(e=ab).$$
None of these is contained in another: $\mathrm{St}_v\not\subseteq\mathrm{Ed}_e$ since $d-1>1$; $\mathrm{Ed}_e\not\subseteq\mathrm{St}_v$ since $(e_a+e_b)\otimes e_e\notin\mathrm{St}_v$; distinct stars, and distinct edge lines, are distinct subspaces. So these are the irreducible components, of dimensions $d-1\ge2$ and $1$. The linear isomorphism $M\mapsto gMh^{\mathsf T}$ maps the rank-one locus of $S_Z$ onto that of $S_{Z'}$ and so permutes components, preserving dimension. Stars go to stars: all elements of $\mathrm{St}_v$ have column space $Ke_v$, so the image star is $\mathrm{St}_{\pi(v)}$ with $ge_v\in Ke_{\pi(v)}$, and $\pi$ is a bijection of the vertex sets because $g$ is invertible. Edge lines go to edge lines: $he_e\in Ke_{\psi(e)}$ for a bijection $\psi$ of edge sets. Then $gE_{v,e}h^{\mathsf T}$ is a nonzero multiple of $E_{\pi(v),\psi(e)}$ and lies in $S_{Z'}$, so $\pi(v)\in\psi(e)$ whenever $v\in e$. For $e=ab$ the edge $\psi(e)$ contains the two distinct vertices $\pi(a),\pi(b)$, so $\psi(e)=\pi(a)\pi(b)$, and $\pi$ is an isomorphism $Z\to Z'$. The components of $Z$ are copies of components of $X$, so $X\sqcup X\cong Y\sqcup Y$ implies $X\cong Y$ by unique decomposition into connected components.

*(3)⇒(2).* An isomorphism $\pi:X\to Y$ induces $\pi\sqcup\pi:Z\to Z'$, and the induced permutations of vertices, edges and flags of $Z$ are each a product of two copies of one permutation, hence even. Their permutation matrices have determinant $1$ and carry $\mathrm{Inc}_Z$ to $\mathrm{Inc}_{Z'}$. ∎

**Corollary 5.4.** Graph isomorphism is polynomial-time many-one reducible to orbit closure intersection for $\mathrm{SL}_a\times\mathrm{SL}_b\times\mathrm{SL}_c$ acting on $\mathbb C^a\otimes\mathbb C^b\otimes\mathbb C^c$, even restricted to inputs with free support and closed orbits.

*Proof.* Isomorphism of regular graphs is polynomial-time equivalent to graph isomorphism [BC], and regular graphs of degree at most $2$ (disjoint unions of cycles) are handled directly in polynomial time. For $d$-regular inputs with $d\ge3$ use $X\mapsto\mathrm{Inc}_{X\sqcup X}$ and Theorem 5.3. ∎

**Corollary 5.5.** For non-isomorphic $d$-regular graphs $X,Y$ with $d\ge3$, some $\mathrm{SL}_{2n}\times\mathrm{SL}_{2m}\times\mathrm{SL}_{4m}$-invariant polynomial takes different values on $\mathrm{Inc}_{X\sqcup X}$ and $\mathrm{Inc}_{Y\sqcup Y}$.

*Proof.* The orbits are closed and distinct by Theorem 5.3, and disjoint closed orbits of a reductive group acting on an affine space are separated by invariant polynomials [MFK, Chapter 1, Corollary 1.2]. ∎

## References

* [BC] K. S. Booth, C. J. Colbourn, Problems polynomially equivalent to graph isomorphism, Technical Report CS-77-04, University of Waterloo, 1977.
* [KN] G. Kempf, L. Ness, The length of vectors in representation spaces, in: Algebraic Geometry (Copenhagen 1978), Lecture Notes in Math. 732, Springer 1979, 233–243.
* [MFK] D. Mumford, J. Fogarty, F. Kirwan, Geometric Invariant Theory, 3rd ed., Springer 1994.
