# Four-dimensional spaces of alternating forms in five variables are not rigid

## 1. Setting and statements

Let $q$ be a prime power, $n\ge2$, $N=\binom n2$, and let $\Lambda(n,q)$ be the space of alternating $n\times n$ matrices over $\mathbb F_q$ (that is, $X^{\mathsf T}=-X$ with zero diagonal), equivalently the space of alternating bilinear forms on $\mathbb F_q^n$. The group $\mathrm{GL}_n(q)$ acts by $X\mapsto P^{\mathsf T}XP$. For a subspace $S\le\Lambda(n,q)$ put

$$\mathrm{Aut}(S)=\{P\in\mathrm{GL}_n(q):P^{\mathsf T}SP=S\}.$$

Scalars always lie in $\mathrm{Aut}(S)$; $S$ is *rigid* if $\mathrm{Aut}(S)=\mathbb F_q^\times I$. The preprint *Random alternating matrix spaces are rigid exactly from dimension three* (Hexagon 2612.04193) asks (its Question 10.3) for the exact set of $(n,m,q)$ for which rigid $m$-dimensional subspaces exist.

**Theorem 1.** Let $q\ge3$. No $4$-dimensional and no $6$-dimensional subspace of $\Lambda(5,q)$ is rigid.

**Proposition 2 (counting).** If $|\mathrm{PGL}_n(q)|>\binom Nm_q$ (the number of $m$-dimensional subspaces of $\Lambda(n,q)$), then no $m$-dimensional subspace of $\Lambda(n,q)$ is rigid. This applies, for every prime power $q$, to all $(n,m)$ with $n\le4$, to $n=5$ with $m\in\{1,2,3,7,8,9\}$, and to $m\in\{1,2,N-2,N-1\}$ for every $n\ge3$ (here and below $1\le m\le N-1$).

**Corollary 3.** Let $q\ge3$ and $n\le5$. If $\Lambda(n,q)$ has a rigid $m$-dimensional subspace with $1\le m\le N-1$, then $(n,m)=(5,5)$.

*Proof of Corollary 3.* Combine Proposition 2 with Theorem 1. ∎

Theorem 1 uses one published input, the generic stabiliser for $\mathrm{SL}_5$ on $4$-dimensional subspaces of $\Lambda^2$ of the natural module, determined by Guralnick and Lawther [GL]. Two further ingredients, the counting criterion and the existence of rational points on positive-dimensional stabilisers when $q\ge3$, are proved in the package *Nets of alternating forms in six variables are never rigid* (its Theorems 3.1 and 2.3) and are cited from there. Everything else is proved here.

## 2. Preliminaries

Throughout, $K=\overline{\mathbb F}_q$ and $F$ is the $q$-power Frobenius, acting entrywise on matrices; it induces a bijective group endomorphism of $\mathrm{GL}_n(K)$ and of $\mathrm{PGL}_n(K)$, whose fixed points in $\mathrm{GL}_n(K)$ are $\mathrm{GL}_n(q)$. For $S\le\Lambda(n,q)$ let $S_K=S\otimes K\le\Lambda(n,K)$ and

$$H_S=\{g\in\mathrm{PGL}_n(K): g\cdot S_K=S_K\},$$

a closed subgroup of $\mathrm{PGL}_n(K)$. Since $S$ has a basis over $\mathbb F_q$, $F(S_K)=S_K$, hence $F(H_S)=H_S$.

**Lemma 2.1 (rational points).** The $F$-fixed points of $\mathrm{PGL}_n(K)$ are the images of $\mathrm{GL}_n(q)$. Consequently $H_S^F=\mathrm{Aut}(S)/\mathbb F_q^\times$, and $S$ is rigid if and only if $H_S^F=1$.

*Proof.* If $g\in\mathrm{GL}_n(K)$ and $F(g)=cg$ with $c\in K^\times$, choose $a\in K^\times$ with $a^{q-1}=c^{-1}$; then $F(ag)=a^qcg=ag$, so $ag\in\mathrm{GL}_n(q)$ represents the same element of $\mathrm{PGL}_n(K)$. If $P\in\mathrm{GL}_n(q)$ stabilises $S_K$, it maps $S=S_K\cap\Lambda(n,q)$ onto itself; conversely $P\in\mathrm{Aut}(S)$ stabilises $S_K$. ∎

**Lemma 2.2 (connected groups over $\mathbb F_q$, $q\ge3$).** Let $C$ be a connected linear algebraic group of positive dimension defined over $\mathbb F_q$. If $q\ge3$, then $C(\mathbb F_q)\ne1$.

*Proof.* This is Lemma 2.1 of the package *Nets of alternating forms in six variables are never rigid*, proved there from Lang's theorem: a non-trivial $\mathbb F_q$-split unipotent group has at least $q$ rational points, and an $\mathbb F_q$-torus of dimension $t\ge1$ has at least $(q-1)^t\ge2$. ∎

**Corollary 2.3.** Let $q\ge3$. If $\dim H_S\ge1$, then $S$ is not rigid.

*Proof.* The preimage of $H_S$ in $\mathrm{GL}_n(K)$ is the stabiliser of $S_K$ in $\mathrm{GL}_n(K)$; it contains the scalars $\mathbb G_m$, so its dimension is $\dim H_S+1\ge2$. Theorem 2.3 of the package *Nets of alternating forms in six variables are never rigid* (stated there for the same action $X\mapsto P^{\mathsf T}XP$) then gives a non-scalar element of $\mathrm{Aut}(S)$. ∎

**Lemma 2.4 (duality).** The canonical pairing between alternating forms on $V=\mathbb F_q^n$ and $\Lambda^2V$ is nondegenerate in every characteristic and $\mathrm{GL}(V)$-invariant. Sending $S$ to its annihilator $S^\perp\le\Lambda^2V$, and identifying $\Lambda^2V$ with the alternating forms on $V^*$, gives a bijection between $m$-dimensional and $(N-m)$-dimensional subspaces under which $\mathrm{Aut}(S)$ corresponds to $\mathrm{Aut}(S^\perp)$ via the isomorphism $P\mapsto P^{-\mathsf T}$, which maps scalars onto scalars. Hence $S$ is rigid if and only if $S^\perp$ is.

*Proof.* The pairing $\langle\omega,u\wedge v\rangle=\omega(u,v)$ is the standard perfect pairing between $\Lambda^2V^*$ and $\Lambda^2V$; invariance gives $\mathrm{Stab}(S)=\mathrm{Stab}(S^\perp)$ inside $\mathrm{GL}(V)$, and the action of $\mathrm{GL}(V)$ on forms on $V^*$ is the contragredient one. ∎

## 3. The counting criterion

*Proof of Proposition 2.* If $S$ is rigid, its $\mathrm{GL}_n(q)$-orbit has $|\mathrm{GL}_n(q)|/(q-1)=|\mathrm{PGL}_n(q)|$ elements, all of them $m$-dimensional subspaces; so $|\mathrm{PGL}_n(q)|\le\binom Nm_q$. This proves the criterion.

For the list we cite Theorem 3.1 of the package *Nets of alternating forms in six variables are never rigid*: for every prime power $q$, the inequality $|\mathrm{PGL}_n(q)|>\binom Nm_q$ holds whenever $m(N-m)<n^2-1$. Put $e=n^2-1-m(N-m)$. The values of $e$ are: $n=3$, $m\in\{1,2\}$: $e=6$; $n=4$: $e=10,7,6,7,10$ for $m=1,\dots,5$; $n=5$: $e=15,8,3$ for $m=1,2,3$ (and the same for $N-m$), and $e=0,-1$ for $m=4,5$; and in general $e=n(n+1)/2$ for $m\in\{1,N-1\}$ and $e=n+3$ for $m\in\{2,N-2\}$. So $e\ge1$ in all the listed cases. ∎

(The criterion is sharp in the sense that for $(n,m)=(5,4)$ one has $e=0$ and the count does not decide; Theorem 1 treats this case for $q\ge3$.)

## 4. Proof of Theorem 1

By Lemma 2.4 it suffices to treat $m=4$. Let $\mathcal G=\mathrm{Gr}(4,\Lambda(5,K))$, an irreducible projective variety of dimension $4\cdot6=24$, on which $\mathrm{PGL}_5(K)$ (of dimension $24$) acts.

**Input from [GL].** Guralnick and Lawther determine generic stabilisers for simple algebraic groups acting on Grassmannians of irreducible modules, in every characteristic. For $G=\mathrm{SL}_5$ and the module $\Lambda^2$ of the natural module (highest weight $\omega_2$), $k=4$, [GL, Proposition 6.14 and Table 1.5] state: in every characteristic $p$ there is a dense orbit, and there is a dense open subset $\hat X\subseteq\mathrm{Gr}_4$ such that the stabiliser in $G/Z(G)$ of every point of $\hat X$ is isomorphic to the symmetric group $S_5$. Here $G/Z(G)=\mathrm{PGL}_5(K)$ as an abstract group, and the space of alternating forms on $K^5$ is $\Lambda^2$ of the dual of the natural module, which is the same situation after the contragredient isomorphism of $\mathrm{GL}_5(K)$.

Now let $q\ge3$ and let $S\le\Lambda(5,q)$ have dimension $4$.

*Case 1: $\dim H_S\ge1$.* Then $S$ is not rigid by Corollary 2.3.

*Case 2: $\dim H_S=0$.* Then the orbit $\mathcal O=\mathrm{PGL}_5(K)\cdot S_K$ has dimension $24-0=24=\dim\mathcal G$. An orbit is open in its closure, and its closure is an irreducible closed subset of $\mathcal G$ of full dimension, hence equal to $\mathcal G$. So $\mathcal O$ is open and dense, and it meets the dense open set $\hat X$. Stabilisers of points in one orbit are conjugate, so $H_S\cong S_5$.

Since $F(H_S)=H_S$ and $F$ is injective, $F$ restricts to an automorphism $\alpha$ of the finite group $H_S\cong S_5$. Every automorphism of $S_5$ is inner, so $\alpha$ is conjugation by some $g\in H_S$. The fixed points of $\alpha$ form the centraliser of $g$ in $H_S$, which contains $g$ if $g\ne1$ and is all of $H_S$ if $g=1$. In either case $H_S^F\ne1$, and $S$ is not rigid by Lemma 2.1. ∎

**Remark 4.1.** In Case 2 the argument works for every $q$, including $q=2$: a $4$-dimensional $S$ with finite stabiliser is never rigid. For $q=2$ the obstacle is Case 1, since a positive-dimensional stabiliser whose identity component is a split torus has no non-identity $\mathbb F_2$-points.
