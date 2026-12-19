# Inflexible three-manifold targets and the dimension ladder for mapping degree sets

**Status: Informal, for review.**

Crossover with X. Peng, *Mapping degrees to the Heisenberg manifold and undecidability of three-manifold domination*, Hexagon 2612.03117v1 (CC BY 4.0).

## Summary

Peng proved that a fixed Heisenberg-type target $Y_e$ realizes exactly the c.e. sets $B\ni 0$ with $B=\mathcal S(B)$, closed under multiplication by squares. The squares appear because $D(Y_e,Y_e)$ is the set of squares. We ask what fixed targets in low dimensions can realize, and whether some closed $3$-manifold realizes **every** c.e. set containing $0$. The results are as follows. (1) No prime $3$-manifold is a universal target. A universal $3$-dimensional target must be a connected sum with at least two summands, all of geometry $S^3$, $S^2\times\mathbb R$, $\mathbb E^3$, Nil, Sol or $\mathbb H^2\times\mathbb R$, and at least one of them aspherical. (2) The self-degree obstruction does **not** rule out dimension $3$. If every summand of a connected sum has $b_1\ge1$ and one summand is aspherical, then every self-map of nonzero degree is a $\pi_1$-automorphism of degree $\pm1$. Hence $N=Y_e\#(S^1\times S^2)$ satisfies $D(N,N)=\{0,1\}$ and has simplicial volume $0$. It realizes every set $\mathcal S(A)$ and also $\{0,1\}$, so it realizes strictly more than $Y_e$. The same one-handle construction works for any aspherical target with residually finite $\pi_1$ and $b_1\ge1$, in every dimension $n\ge3$. Whether $Y\#(S^1\times S^2)$ is universal is open. We reduce the question to an "epimorphism degree" problem through an exact lifting criterion. (3) Products with Peng's sources give exact classifications in dimensions $4$, $5$ and $6$. The target $Y_e\times S^1$ realizes exactly the c.e. sets closed under all integer multiples. $Y_e\times\Sigma_g$ ($g\ge2$) realizes exactly the symmetric square-closed c.e. sets. $Y_e\times Z$, with $Z$ a chiral hyperbolic rational homology sphere, realizes exactly the square-closed c.e. sets. In dimensions $4$ and $5$ this also makes $d$-domination of a fixed target c.e.-complete for every $d\ge1$. (4) An obstruction: every target with a Heisenberg factor has square-closed degree sets. Peng's minor-squares encoding alone therefore cannot lower the dimension of a universal target, which is $9$ at present.

## Notation

$D(M,N)=\{\deg f\}$ for closed connected oriented $M,N$ of equal dimension. $Y_e$ is the principal circle bundle over $T^2$ with Euler number $e\ge1$, and $Y=Y_1$. We write $\mathcal H_e=\pi_1Y_e=\langle x,y,z\mid [x,y]=z^e,\ z\text{ central}\rangle$. $Q^n=S^1\times S^{n-1}$, and $Q=Q^3$. $\mathcal S(A)=\{0\}\cup\{k^2t:k\in\mathbb Z,t\in A\}$, $\pm\mathcal S(A)=\mathcal S(A)\cup-\mathcal S(A)$, and $\mathbb Z\cdot A=\{0\}\cup\{lt:l\in\mathbb Z,t\in A\}$. A set is *$\mathbb Z$-closed* if $B=\mathbb Z\cdot B$. A target $N$ is *universal* if $\{D(M,N)\}_M$ is exactly the family of c.e. sets containing $0$.

Two standard facts are used throughout.

* **Closure law.** $D(N,N)\cdot D(M,N)\subseteq D(M,N)$.
* **Wedge lemma.** If $N$ is aspherical, every map $M_1\#M_2\to N$ factors through the pinch to $M_1\vee M_2$ up to homotopy, and its degree is the sum of the two degrees. Maps $Q^n\to N$ factor through $S^1$ and contribute $0$. Hence $D(M\#kQ^n,N)=D(M,N)$ (as in Peng, Lemma 5.1).

## Results

| # | Statement | Status |
|---|---|---|
| **A** | If the family $\{D(M,N)\}$ of a closed $3$-manifold $N$ contains $\{0,1\}$ and some infinite set, then $D(N,N)\subseteq\{0,1\}$, $N$ is not prime, and $N=N_1\#\cdots\#N_r$ ($r\ge2$) with each $N_i$ of geometry $S^3,S^2\times\mathbb R,\mathbb E^3$, Nil, Sol or $\mathbb H^2\times\mathbb R$ and at least one $N_i$ aspherical. In particular no prime $3$-manifold is universal | PROVED modulo the cited finiteness theorems (Gromov, Brooks–Goldman, Derbez–Wang, Derbez–Sun–Wang), Sun–Wang–Wu–Zheng's self-degree computations and the Rong–Wang gluing lemma |
| **B** | $N=N_1\#\cdots\#N_r$, $n\ge3$, $r\ge2$, $\pi_1N$ residually finite, $b_1(N_i)\ge1$ for all $i$, some $N_i$ aspherical. Every self-map of nonzero degree is a $\pi_1$-automorphism and has degree $\pm1$. It has degree $+1$ if one aspherical summand has no degree $-1$ self-homotopy equivalence and is not homotopy equivalent to any other summand | PROVED (residual finiteness of $3$-manifold groups by Hempel and geometrization) |
| **B′** | $D(Y\#L(p,q),Y\#L(p,q))=\{0,1\}$ for every lens space. The lens-space targets in Peng's Lemma 5.1 are therefore inflexible and chiral | PROVED |
| **C** | One-handle inflexibilization, every $n\ge3$. If $N_0$ is closed aspherical with residually finite $\pi_1$ and $b_1(N_0)\ge1$, then $N=N_0\#Q^n$ has $D(N,N)\subseteq\{0,\pm1\}$, $\lVert N\rVert=\lVert N_0\rVert$, and every $D(M,N_0)$ equals some $D(M',N)$ | PROVED, gluing lemma cited |
| **D** | $N=Y_e\#Q$: $D(N,N)=\{0,1\}$, $\lVert N\rVert=0$. Its family contains every $\mathcal S(A)$ ($A$ c.e.) and also $\{0,1\}$ and $\{0,-1\}$, so it is strictly larger than the family of $Y_e$. For each $d\ge1$, $d$-domination of $N$ is c.e.-complete | PROVED modulo Peng, Thms 1.1 and 1.3 |
| **E** | Lifting criterion. For $\pi_1$-surjective $\psi:\pi_1M\to\pi_1X$ ($M,X$ closed oriented $3$-manifolds) a map $M\to X$ inducing $\psi$ exists iff $(B\psi)_*[M]\in c_*H_3(X)\subseteq H_3(K(\pi_1X,1))$. For $X=Y_e\#Q$ this gives an exact description of $D(M,X)$ by epimorphisms onto finite-index subgroups of $\mathcal H_e*\mathbb Z$ | PROVED (standard obstruction theory) |
| **F** | Dimension $4$. $D(P\times S^1,Y_e\times S^1)=\mathbb Z\cdot D(P,Y_e)$ for every closed $3$-manifold $P$. The family of $Y_e\times S^1$ is exactly the $\mathbb Z$-closed c.e. sets containing $0$. For each $d\ge1$, $d$-domination of $Y_e\times S^1$ is c.e.-complete, already among aspherical sources $P\times S^1$ with isomorphic cohomology rings | PROVED modulo Peng, Thms 1.1 and 1.3 |
| **G** | Dimension $5$. For $g\ge2$, $D(P\times\Sigma_g,Y_e\times\Sigma_g)=\pm D(P,Y_e)$. The family of $Y_e\times\Sigma_g$ is exactly the c.e. sets $B\ni0$ with $B=-B=\mathcal S(B)$. $d$-domination is c.e.-complete | PROVED modulo Peng |
| **H** | Dimension $6$. If $Z$ is a closed hyperbolic rational homology sphere with no orientation-reversing self-homotopy equivalence, the family of $Y_e\times Z$ is exactly the c.e. sets with $B=\mathcal S(B)$, and $D(N,N)$ is the set of squares | PROVED modulo Peng and the standard existence of such $Z$ |
| **O** | For every closed oriented $F$, every $D(M,Y_e\times F)$ is square-closed. So no product with a Heisenberg factor is universal. Universality needs a target that pins the reference frame of the encoding | PROVED (one line) |
| Q1 | Is $Y\#(S^1\times S^2)$ universal? Is $\{0,2\}$ in its family? Is $\mathbb Z_{\le1}$? | OPEN |

### Dimension ladder: what one fixed target can realize

| dim | best fixed target(s) known | family realized as the source varies | source |
|---|---|---|---|
| 2 | surfaces | all degree sets decidable | Kneser, Edmonds |
| 3 | $Y_e$ | exactly $\{\mathcal S(A)\}$ (all signs, square-closed) | Peng, Thm 1.3 |
| 3 | $Y_e\#(S^1\times S^2)$ | $\supsetneq\{\mathcal S(A)\}$, target inflexible and chiral; universality open | D, Q1 |
| 3 | any prime target | never universal | A |
| 4 | $Y_e\times S^1$ | exactly the $\mathbb Z$-closed c.e. sets | F |
| 4 | $(Y_e\times S^1)\#Q^4$ | $\supseteq$ all $\mathbb Z$-closed sets, target inflexible | C |
| 4 | $\mathbb{CP}^2$, $T^4$ | quadratic value sets (decidable); subgroups | FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori |
| 5 | $Y_e\times\Sigma_g$ | exactly the symmetric square-closed c.e. sets | G |
| 6 | $Y_e\times Z$ | exactly the square-closed c.e. sets, chiral target | H |
| 6 | $S^2\times S^2\times S^2$ | exactly the $\mathbb Z$-closed c.e. sets | AllMappingDegreeSetsForProductsOfTwoSpheres |
| 7 | one aspherical target | all symmetric c.e. sets containing $0$ | AllSymmetricMappingDegreeSetsInDimensionSeven |
| 8 | fixed targets | one-signed and symmetric c.e. sets | OneSignedComputablyEnumerableDegreeSets; Ganz 2612.00860, Thm 10.15 |
| 9 | one aspherical target | **all** c.e. sets containing $0$ | OneAsphericalNineManifoldRealizesAllMappingDegreeSets |
| 10 | one aspherical target | **all** c.e. sets containing $0$ | EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet |

The smallest dimension of a universal target is therefore in $\{3,\dots,9\}$. Dimension $3$ is still possible, but only through a connected sum (A, C, D).

---

## 1. Three-dimensional targets: necessary conditions (Theorem A)

**Theorem A.** Let $N$ be a closed oriented $3$-manifold whose family $\{D(M,N)\}_M$ contains $\{0,1\}$ and an infinite set $D(M_0,N)$. Then:

1. $D(N,N)\subseteq\{0,1\}$;
2. $N$ is not prime;
3. in the prime decomposition $N=N_1\#\cdots\#N_r$ every $N_i$ has one of the geometries $S^3$, $S^2\times\mathbb R$, $\mathbb E^3$, Nil, Sol, $\mathbb H^2\times\mathbb R$, and at least one $N_i$ is aspherical.

A universal target satisfies the hypothesis, so it satisfies 1–3.

*Proof.* (1) If $D(M_1,N)=\{0,1\}$, the closure law gives $D(N,N)\cdot\{0,1\}\subseteq\{0,1\}$.

(3, first part) The pinch $N\to N_i$ has degree one, so $D(M_0,N)\subseteq D(M_0,N_i)$ and every $D(M_0,N_i)$ is infinite. By geometrization a prime $N_i$ is $S^1\times S^2$, or geometric, or has a nontrivial JSJ decomposition. If $N_i$ has a hyperbolic JSJ piece, its simplicial volume is positive, and Gromov's inequality $|\deg f|\,\lVert N_i\rVert\le\lVert M_0\rVert$ bounds the degrees. If $N_i$ is an $\widetilde{SL_2}$-manifold (Brooks–Goldman) or a non-geometric graph manifold (Derbez–Wang), it has a finite cover with positive Seifert volume, which again bounds degrees. Derbez, Sun and Wang (arXiv 1010.1638, Thm 1.2) record the resulting criterion: some $D(M,N)$ is infinite iff every prime factor has infinite self-degree set. What is left are the six listed geometries.

(2) Suppose $N$ is prime. By (3) it has one of the six geometries. Each such manifold has a self-map of degree at least $2$, contradicting (1). For $S^3/G$ take the pinch $N\to N\vee S^3$, then the identity on $N$ and the universal covering on $S^3$. This has degree $1+|G|$. For $S^1\times S^2$ take $\mathrm{id}\times(\text{degree }2)$. For $\mathbb E^3$, Nil, Sol and $\mathbb H^2\times\mathbb R$, Sun–Wang–Wu–Zheng (arXiv 0810.1801) compute $D(N,N)$ and find it infinite. For example, on a torus bundle with monodromy $\varphi$ the map $(v,t)\mapsto(av,t)$ is well defined because $\varphi(av)=a\varphi(v)$, and it has degree $a^2$.

(3, second part) Suppose no summand is aspherical. Then every summand is $S^1\times S^2$ or a spherical space form $S^3/G_i$. Put $q=\prod|G_i|$. Each summand has a $\pi_1$-surjective self-map of degree $1+q$: the pinch construction above with $q/|G_i|$ copies of the covering degree, or $\mathrm{id}\times(\text{degree }1+q)$ on $S^1\times S^2$. The Rong–Wang gluing lemma (as Sun–Wang–Wu–Zheng, Lemma 3.8) glues $\pi_1$-surjective maps of equal degree between closed manifolds of dimension at least $3$ across connected sums. This gives a self-map of $N$ of degree $1+q\ge2$, contradicting (1). $\square$

Theorem A leaves room for connected sums with an aspherical summand. The next section shows that such targets really are inflexible.

## 2. Self-maps of connected sums (Theorems B, B′, C)

**Theorem B.** Let $n\ge3$ and $N=N_1\#\cdots\#N_r$ be closed oriented $n$-manifolds with $r\ge2$, $\pi_1N$ residually finite, $b_1(N_i)\ge1$ for every $i$, and at least one $N_i$ aspherical. Let $f:N\to N$ have degree $d\ne0$. Then $f_*$ is an automorphism of $\pi_1N$ and $d=\pm1$. If some aspherical summand $A$ has no degree $-1$ self-homotopy equivalence and is homotopy equivalent to no other summand, then $d=1$.

*Proof.* **Step 1 ($f_*$ is onto).** Let $\Gamma=f_*\pi_1N$. Since $d\neq0$, $\Gamma$ has finite index $m$, and $f$ lifts to a $\pi_1$-surjective map $\tilde f:N\to N_\Gamma$ to the corresponding $m$-sheeted cover. Model $N$ as $P\cup\bigcup_iN_i^\circ$, where $P$ is $S^n$ minus $r$ balls and $N_i^\circ$ is $N_i$ minus a ball, glued along $r$ spheres. Since $P$ and $S^{n-1}$ are simply connected ($n\ge3$), $N_\Gamma$ consists of $m$ copies of $P$ and $c_i\ge1$ components over each $N_i^\circ$, glued along $rm$ spheres. Each component over $N_i^\circ$ is a punctured finite cover $\tilde N_v$ of $N_i$. The dual graph has $m+\sum c_i$ vertices and $rm$ edges, so
$$N_\Gamma\cong\Big(\#_v\tilde N_v\Big)\#\,\beta\,Q^n,\qquad \beta=m(r-1)-\textstyle\sum_ic_i+1 .$$
Transfer gives $b_1(\tilde N_v)\ge b_1(N_i)$. Since $\tilde f$ is $\pi_1$-surjective, $H_1(N;\mathbb Q)\to H_1(N_\Gamma;\mathbb Q)$ is onto. Hence
$$\sum_ib_1(N_i)\ \ge\ \sum_ic_i\,b_1(N_i)+m(r-1)-\sum_ic_i+1=\sum_ic_i\big(b_1(N_i)-1\big)+m(r-1)+1 .$$
Using $b_1(N_i)-1\ge0$ and $c_i\ge1$, the right side is at least $\sum_ib_1(N_i)+(m-1)(r-1)$. So $(m-1)(r-1)\le0$, and $m=1$ because $r\ge2$.

**Step 2 (automorphism).** $\pi_1N$ is finitely generated and residually finite, hence Hopfian (Mal'cev). So the surjection $f_*$ is an automorphism $\phi$.

**Step 3 (degree).** Write $G=\pi_1N=*_i\pi_i$. Let $p:N\to K(G,1)=\bigvee_iK(\pi_i,1)$ be the classifying map (pinch to the wedge, then classify each summand). Since $H_n(K(G,1))=\bigoplus_iH_n(K(\pi_i,1))$, we get $p_*[N]=\sum_i\iota_i\,c_i$, where $c_i$ is the image of $[N_i]$. For aspherical $N_i$, $K(\pi_i,1)=N_i$ and $c_i=[N_i]$ generates a summand $\mathbb Z$. An aspherical closed manifold group with $n\ge2$ is one-ended, because $H^1(\pi_i;\mathbb Z\pi_i)\cong H_{n-1}(\tilde N_i)=0$. It is torsion-free, so by Stallings it is freely indecomposable, and it is not cyclic. By Kurosh, $\phi(\pi_i)$ lies in a conjugate $g\pi_jg^{-1}$, and $\phi^{-1}(\pi_j)$ lies in a conjugate of some $\pi_k$. In a free product, a factor contained in a conjugate of a factor is that factor itself, conjugated by one of its own elements. So $k=i$, $\phi(\pi_i)=g\pi_jg^{-1}$, and $\pi_i\cong\pi_j$ is induced by a homotopy equivalence $h_i:N_i\to N_j$ of degree $\pm1$. Inner automorphisms act trivially on the homology of $K(G,1)$. Now $p\circ f\simeq B\phi\circ p$, since both induce $\phi$ and the target is aspherical. Compare the $\mathbb Z$-coordinate of an aspherical $N_j$ on both sides. On the left it is $d[N_j]$. On the right it is $\deg(h_{i})[N_j]$, where $h_i$ maps onto $N_j$. Classes from non-aspherical summands contribute nothing to this coordinate: $H_n(K(\mathbb Z,1))=0$, and torsion classes map to torsion. So $d=\deg h_i=\pm1$. Under the extra hypothesis, $h_A:A\to A$ is a self-homotopy equivalence of $A$ and has degree $+1$. $\square$

Residual finiteness holds for all compact $3$-manifold groups (Hempel, with geometrization), and also for free products of residually finite groups.

**Proposition B′.** For every lens space $L=L(p,q)$, $D(Y\#L,Y\#L)=\{0,1\}$.

*Proof.* Here $b_1(L)=0$, so Theorem B does not apply directly. Run Step 1 with $c_1$ components over $Y^\circ$ and $c_2$ over $L^\circ$: $2\ge b_1(N_\Gamma)\ge2c_1+(m-c_1-c_2+1)$. So $c_2\ge c_1+m-1\ge m$. Since the cover degrees over $L$ sum to $m$, we get $c_2=m$, $c_1=1$, $\beta=0$, and every component over $L$ is a copy of $L$. Then $H_1(N_\Gamma)\supseteq H_1(\tilde Y)\oplus(\mathbb Z/p)^m$ with $b_1(\tilde Y)=2$. A surjection from $H_1(Y\#L)\otimes\mathbb Z/p=(\mathbb Z/p)^3$ forces $2+m\le3$, so $m=1$. Steps 2–3 apply verbatim with $K(G,1)=Y\vee K(\mathbb Z/p,1)$. Here $Y$ is the only aspherical summand, and its self-homotopy equivalences have degree $+1$ because $D(Y,Y)$ consists of squares (Sun–Wang–Wu–Zheng; Peng, eq. (self)). $\square$

**Theorem C (one-handle inflexibilization).** Let $n\ge3$, and let $N_0$ be a closed oriented aspherical $n$-manifold with residually finite $\pi_1$ and $b_1(N_0)\ge1$. Put $N=N_0\#Q^n$. Then $D(N,N)\subseteq\{0,\pm1\}$, with equality to $\{0,1\}$ if $N_0$ has no degree $-1$ self-homotopy equivalence. Simplicial volume is additive under connected sum for $n\ge3$, so $\lVert N\rVert=\lVert N_0\rVert$. For every closed $M$, if $\pi_1N_0$ has $g$ generators, then
$$D(M\#(g+1)Q^n,\ N)=D(M,N_0).$$

*Proof.* The self-degree statement is Theorem B with $N_1=N_0$ and $N_2=Q^n$ ($b_1=1$). For the last identity, "$\subseteq$" holds because the pinch $N\to N_0$ has degree one and the wedge lemma gives $D(M\#(g+1)Q^n,N_0)=D(M,N_0)$. For "$\supseteq$", let $0\ne d\in D(M,N_0)$ be realized by $f$. Extend $f$ over $M\#gQ^n$ by sending the $g$ circles to the generators. The result is a $\pi_1$-surjective map to $N_0$ of degree $d$. The map $\mathrm{id}\times(\text{degree }d)$ on $Q^n$ is $\pi_1$-surjective of degree $d$. Glue the two by the Rong–Wang lemma. $\square$

So the necessary condition "inflexible with zero simplicial volume" in FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori (Cor. 1 and question Q2′) can always be met by adding a handle. For example, $T^n\#Q^n$ ($n\ge3$) is inflexible, has $\lVert\cdot\rVert=0$ and receives every $c\mathbb Z$. Self-degrees alone therefore never decide universality for non-aspherical targets. What decides it are the lifting obstructions of §3.

## 3. The target $Y_e\#(S^1\times S^2)$ (Theorems D, E)

**Theorem D.** Let $N=Y_e\#Q$.

1. $D(N,N)=\{0,1\}$ and $\lVert N\rVert=0$.
2. For every c.e. $A\subseteq\mathbb Z$ there is $M$ with $D(M,N)=\mathcal S(A)$.
3. $D(N,N)=\{0,1\}$ and $D(-N,N)=\{0,-1\}$. Neither set is square-closed, so the family of $N$ strictly contains the family of $Y_e$.
4. For each $d\ge1$, deciding $d\in D(M,N)$ (and $\pm d$) is c.e.-complete.

*Proof.* (1) Apply Theorem B with $N_1=Y_e$, $N_2=Q$. The only aspherical summand is $Y_e$, whose self-degrees are squares, so its self-homotopy equivalences have degree $+1$. (2) Take Peng's $P$ with $D(P,Y_e)=\mathcal S(A)$ (Thm 1.3) and apply Theorem C with $g=2$. (3) follows from (1), since reversing the source orientation negates degrees. (4) Take Peng's family $M_n$ from Thm 1.1 and apply Theorem C. Then $D(M_n\#3Q,N)=D(M_n,Y_e)$ is $S_d$ or $S_d\setminus\{d\}$ according as $n\in K$. The sources still have isomorphic cohomology rings. $\square$

**Proposition E (lifting criterion).** Let $M,X$ be closed oriented $3$-manifolds, $K=K(\pi_1X,1)$, $c:X\to K$ the classifying map, and $\psi:\pi_1M\to\pi_1X$ surjective. A map $M\to X$ inducing $\psi$ exists iff $(B\psi)_*[M]\in c_*H_3(X)$. If $c_*$ is injective on $H_3$, the degree of such a map is the integer $\lambda$ with $(B\psi)_*[M]=\lambda\,c_*[X]$.

*Proof.* Build $K$ from $X$ by attaching cells of dimension at least $3$. Then $(K,X)$ is $2$-connected and $\pi_3(K,X)\cong\pi_2(X)$. The cellular chains $C_*(\tilde K,\tilde X)$ start in degree $3$, so $H_3(K,X)\cong H_3(\tilde K,\tilde X)_{\pi_1X}\cong\pi_2(X)_{\pi_1X}$. Realize $\psi$ on the $2$-skeleton of $M$ by a map to $X$. The primary obstruction to extending over the $3$-cells, after changing the map on $2$-cells, is a class $o\in H^3(M;\pi_2X)$ with twisted coefficients. Poincaré duality identifies $H^3(M;\pi_2X)$ with $H_0(M;\pi_2X)=\pi_2(X)_{\pi_1M}=\pi_2(X)_{\pi_1X}$, using surjectivity of $\psi$. On chains, the obstruction cochain is the composite of the lifted chain map $C_3(\tilde M)\to C_3(\tilde K,\tilde X)\to H_3(\tilde K,\tilde X)$. So $o\cap[M]$ is the image of $(B\psi)_*[M]$ in $H_3(K,X)$. By exactness of $H_3(X)\to H_3(K)\to H_3(K,X)$, it vanishes iff $(B\psi)_*[M]\in c_*H_3(X)$. The degree statement follows from $c\circ f\simeq B\psi$. $\square$

*Application to $X=Y_e\#Q$.* A map of nonzero degree $M\to X$ has image $\Gamma$ of some finite index $m$ in $G=\mathcal H_e*\mathbb Z$, and it lifts to the cover $X_\Gamma\cong(\#_v\tilde Y_v)\#\beta Q$, where the $\tilde Y_v$ are finite covers of $Y_e$. Then $K(\Gamma,1)=\bigvee_v\tilde Y_v\vee\bigvee S^1$ and $c_*[X_\Gamma]=\sum_v[\tilde Y_v]$. Proposition E gives:

> $0\ne d\in D(M,Y_e\#Q)$ iff for some finite-index $\Gamma\le\mathcal H_e*\mathbb Z$ of index $m$ there is an epimorphism $\psi:\pi_1M\twoheadrightarrow\Gamma$ whose degrees onto the summands $\tilde Y_v$ (all of them) are equal to $d/m$.

For $m=1$ the condition says that $\psi$ maps onto $\mathcal H_e*\mathbb Z$, and the degree is the degree of $\pi_1M\to\mathcal H_e$. So the arithmetic of Peng's encoding survives. The square closure fails only because an epimorphism onto a free product cannot be composed with a non-surjective endomorphism of $\mathcal H_e$. Two consequences: $D(Y\#Y,Y\#Q)=\{0,1\}$ (by the Betti count of Theorem B, $m=1$, and an epimorphism $\mathcal H*\mathcal H\twoheadrightarrow\mathcal H*\mathbb Z$ must be an isomorphism on one $\mathcal H$ factor), and the universality question becomes a question about epimorphism degrees (Q1).

## 4. Products with Peng's sources: dimensions 4, 5, 6 (Theorems F, G, H)

**Lemma 4.1 (pairs of rank at most one).** Let $P$ be a closed oriented $3$-manifold and $g_0:P\to Y_e$ a map whose pair $(a,b)$ is rationally dependent. Then $\deg g_0=0$. More generally, any map $W\to Y_e$ whose base map factors up to homotopy through $S^1$ factors through a $2$-torus up to homotopy, so it pulls back the top class to $0$.

*Proof.* $H^1(W;\mathbb Z)$ is free, so $a=\mu u$, $b=\nu u$ for some $u$. The base map factors through a loop of $T^2$. Over that loop the bundle is a $2$-torus, and a lift into it exists. By Lemma 2.1 of Peng (degree depends only on the pair) or directly by asphericity, every lift has the same pullback on $H^{\rm top}$, which is $0$. $\square$

**Theorem F (dimension 4).** For every closed oriented $3$-manifold $P$ and $e\ge1$,
$$D(P\times S^1,\ Y_e\times S^1)=\mathbb Z\cdot D(P,Y_e).$$
Consequently the family $\{D(M^4,Y_e\times S^1)\}$ is exactly the family of c.e. $\mathbb Z$-closed sets containing $0$.

*Proof.* Write $f=(g,h)$ with $g:P\times S^1\to Y_e$ and $h:P\times S^1\to S^1$. Let $\omega_Y,\omega_P$ be orientation classes and $\theta,\theta'$ the generators of $H^1$ of the target and source circles. Then $\deg f=\langle g^*\omega_Y\smile h^*\theta,[P\times S^1]\rangle$. By Künneth, $g^*\omega_Y=\delta\,\omega_P\otimes1+\beta\otimes\theta'$ with $\delta=\deg(g|_{P\times\mathrm{pt}})\in D(P,Y_e)$ and $\beta\in H^2(P)$, and $h^*\theta=c\otimes1+l\,(1\otimes\theta')$. So $\deg f=\delta l\pm\langle\beta\smile c,[P]\rangle$.

Let $K=g_*\pi_1P$ and $\gamma=g_*[S^1]$, which commute. In $\mathcal H_e$ the commutator of elements with base vectors $v,w$ is $z^{e\det(v,w)}$.

*Case 1: $K$ has base rank $2$.* Then the centralizer of $K$ is the center, so $\gamma=z^j$. Since $Y_e$ is aspherical, $g\simeq\mu\circ(j\,\mathrm{pr}_{S^1},g_0\,\mathrm{pr}_P)$, where $\mu$ is the principal circle action and $g_0=g|_P$. Now $\mu^*\omega_Y=1\times\omega_Y+\theta\times\iota$, where $\iota\in H^2(Y_e)$ evaluates a $2$-cycle $\sigma$ as the degree of its sweep along the fibres. The sweep factors through $\pi_*:H_2(Y_e)\to H_2(T^2)$, and $\pi_*$ vanishes because the Gysin map $H_2(T^2)\to H_0(T^2)$ is multiplication by $e\ne0$. So $\iota=0$, $\beta=0$, and $\deg f=\delta l$.

*Case 2: $K$ has base rank at most $1$.* Then $(a,b)$ is dependent, say $a=\mu u$, $b=\nu u$. The base classes of $g$ are $a'=a\otimes1+\alpha\theta'$ and $b'=b\otimes1+\beta'\theta'$. The lifting condition $e\,a'\smile b'=0$ has $H^1(P)\otimes H^1(S^1)$ component $\pm e(\beta'\mu-\alpha\nu)\,u\otimes\theta'$, which lies in a free summand. So $\beta'\mu=\alpha\nu$ (automatic if $u=0$), and $(a',b')$ is dependent. By Lemma 4.1, $g^*\omega_Y=0$ and $\deg f=0$.

Every $\delta l$ is realized by $g=g_0\circ\mathrm{pr}_P$ and $h$ the projection followed by a degree-$l$ map. This proves the formula.

For the family: $\mathrm{id}_{Y_e}\times(\text{degree }l)$ is a self-map of degree $l$, so every $D(M,Y_e\times S^1)$ is $\mathbb Z$-closed. It is c.e. (Löh–Uschold, or simplicial approximation) and contains $0$. Conversely, let $B\ni0$ be c.e. and $\mathbb Z$-closed. Take Peng's $P$ with $D(P,Y_e)=\mathcal S(B)$ (Thm 1.3, any $e$). Then $D(P\times S^1,Y_e\times S^1)=\mathbb Z\cdot\mathcal S(B)=B$. $\square$

**Corollary F′ ($d$-domination in dimension 4).** Fix $e,d\ge1$ and a c.e. set $K$. Peng's sources $M_n$ (Thm 1.1) give aspherical $4$-manifolds $M_n\times S^1$ with isomorphic cohomology rings, and $d\in D(M_n\times S^1,Y_e\times S^1)$ iff $n\in K$. The same holds for $-d$. *Proof.* $\mathbb Z\cdot S_d\ni d$. If $d=dj^2l$ with $j\ne\pm1$, then $j^2l=1$, which is impossible. $\square$

**Theorem G (dimension 5).** For $g\ge2$, every closed $3$-manifold $P$ and $e\ge1$,
$$D(P\times\Sigma_g,\ Y_e\times\Sigma_g)=\pm D(P,Y_e).$$
The family of $Y_e\times\Sigma_g$ is exactly the c.e. sets $B\ni0$ with $B=-B=\mathcal S(B)$.

*Proof.* Write $f=(f_1,h)$. Let $A=h_*\pi_1P$ and $C=h_*\pi_1\Sigma_g$, commuting subgroups of $\pi_1\Sigma_g$.

* If $C$ is non-cyclic, its centralizer is trivial, so $A=1$, $h\simeq h_1\circ\mathrm{pr}_\Sigma$, and $l=\deg h_1\in\{0,\pm1\}$ by Kneser. Cupping $f_1^*\omega_Y$ with $l(1\otimes\omega_\Sigma)$ kills every Künneth component except the one in $H^3(P)\otimes H^0$, which is $\delta\,\omega_P$ with $\delta=\deg f_1|_{P\times\mathrm{pt}}\in D(P,Y_e)$. So $\deg f=\pm l\delta$.
* If $C$ is cyclic and nontrivial, $A$ lies in its cyclic centralizer, so $h$ factors through $S^1$ and $\deg f=0$.
* If $C=1$, then $h\simeq h_0\circ\mathrm{pr}_P$ with $h_0:P\to\Sigma_g$. For a regular value $s_0$, the set $C_0=h_0^{-1}(s_0)$ is a closed $1$-manifold, and $\deg f$ is the degree of $f_1$ on $C_0\times\Sigma_g\to Y_e$. Every map $S^1\times\Sigma_g\to Y_e$ has degree $0$. In its pair $(a+\alpha\theta,\ b+\beta\theta)$, the lifting condition gives $a\smile b=0$ in $H^2(\Sigma_g)$ and $\beta a=\alpha b$. If $(\alpha,\beta)\ne0$, the pair is dependent and Lemma 4.1 applies. If $\alpha=\beta=0$, the map factors through $\mathrm{pr}_\Sigma^*$ of the trivial pulled-back bundle and covers a base map of degree $\langle a\smile b,[\Sigma_g]\rangle=0$. So $\deg f=0$.

Realization: $f=(g_0\circ\mathrm{pr}_P,\ \mathrm{id}\text{ or a reflection})$. For the family: $\delta_k\times\mathrm{id}$ (fibrewise power map covering $k\cdot I$, degree $k^2$) and $\mathrm{id}\times$reflection (degree $-1$) are self-maps, so every set is symmetric and square-closed. Conversely, given such a $B$, Peng's $P$ with $D(P,Y_e)=\mathcal S(B)=B$ gives $\pm B=B$. $\square$

$d$-domination of $Y_e\times\Sigma_g$ is c.e.-complete for each $d\ge1$, by the argument of F′ applied to $\pm S_d$ and $\pm(S_d\setminus\{d\})$.

**Theorem H (dimension 6, chiral).** Let $Z$ be a closed hyperbolic $3$-manifold with $H_1(Z;\mathbb Q)=0$ and no orientation-reversing self-homotopy equivalence. Then $D(Y_e\times Z,Y_e\times Z)$ is the set of squares, $D(P\times Z,Y_e\times Z)=D(P,Y_e)$ for every closed $3$-manifold $P$, and the family of $Y_e\times Z$ is exactly the c.e. sets with $B=\mathcal S(B)$.

*Proof.* Write $f=(f_1,f_2)$ and let $C=f_{2*}\pi_1Z$.

* If $C$ is non-elementary, $f_2\simeq h_1\circ\mathrm{pr}_Z$ with $\deg h_1\in D(Z,Z)=\{0,1\}$ (Gromov, Hopficity and Mostow), and $\deg f=\deg h_1\cdot\deg f_1|_{P\times\mathrm{pt}}$.
* If $C$ is cyclic and nontrivial, $f_2$ factors through $S^1$ and the degree is $0$.
* If $C=1$, then $f_2\simeq h_0\circ\mathrm{pr}_P$ and $\deg f=\pm\deg h_0\cdot\deg(f_1|_{\mathrm{pt}\times Z})$. Since $H^1(Z)=0$, every map $Z\to Y_e$ has pair $(0,0)$ and degree $0$.

With $P=Y_e$ the self-degrees are $D(Y_e,Y_e)\cdot\{0,1\}$, the squares. Realization and closure follow as in Theorem G. Such $Z$ exist: large Dehn fillings $p/q$ ($p\ne0$) of a chiral hyperbolic knot are hyperbolic (Thurston). The core geodesic is then the shortest, so every isometry preserves the knot complement, and an orientation-reversing one would make the knot amphichiral by Gordon–Luecke. $\square$

## 5. Why Peng's encoding alone does not lower the universal dimension (O)

**Proposition O.** For every closed oriented $F$ and every $M$, $D(M,Y_e\times F)$ is closed under multiplication by $k^2$.

*Proof.* $\delta_k\times\mathrm{id}_F$ is a self-map of degree $k^2$. Here $\delta_k$ is the bundle map of $Y_e$ covering $k\cdot I$ on $T^2$ with fibre degree $k$ (Peng, eq. (self)). Apply the closure law. $\square$

*Remark.* The same holds for $Y_e$-bundles whose monodromy acts by graded automorphisms of $\mathcal H_e$, with $k^4$ in place of $k^2$, since the dilation $\delta_k$ commutes with graded automorphisms. In Peng's construction the degree is $k^2t$, where $k$ is the determinant of the reference frame $(w_r,w_s)$, and $k$ is a free variable. Any target containing a Heisenberg fibre lets $\delta_k$ rescale the frame. The universal targets in dimensions $9$ and $10$ escape this by pinning the frame: there a rigid three-manifold subgroup, or monodromies with an arithmetic obstruction, force the analogue of $k$ to be $\pm1$. A universal target of dimension below $9$ needs a pin of this kind compatible with Peng's minor-squares bookkeeping. Theorem C shows that in dimension $3$ the only remaining candidates pin through $\pi_1$-epimorphisms onto free products (Proposition E), not through self-maps.

## Open questions

1. **Q1.** Is $Y\#(S^1\times S^2)$ a universal target? Equivalently, by Proposition E: for every c.e. $A\ni0$, is there $M$ such that the degrees $d/m$ of epimorphisms $\pi_1M\twoheadrightarrow\Gamma$ (with $\Gamma\le\mathcal H*\mathbb Z$ of index $m$ and equal summand degrees) are exactly $A$? Concretely: are $\{0,2\}$ and $\mathbb Z_{\le1}$ in its family?
2. Does $Y\#(S^1\times S^2)$ realize some **infinite** set that is not square-closed? Every set realized by a source of the form $M\#kQ$ ($k\ge3$) is square-closed. The rigidity must come from sources without free $\mathbb Z$ factors.
3. Extend Theorem B to summands with $b_1=0$ in general, for example $Y_e\#L(p,q)$ with $p\mid e$, or $Y\#(\text{Nil rational homology sphere})$.
4. Is there a universal target of dimension $4$, $5$ or $6$? By Proposition O it cannot have a Heisenberg product factor. A natural test case is $(Y\times S^1)\#Q^4$, which is inflexible by Theorem C and receives every $\mathbb Z$-closed set.
5. Dimension $4$, chiral: is there a fixed $4$-dimensional target whose family is exactly $\{\mathcal S(A)\}$, or exactly the sets closed under $\{N(\alpha)^2\}$ for norms from a real quadratic order (a $Y$-bundle over $S^1$ with hyperbolic monodromy)?

## Credits

* X. Peng, Hexagon 2612.03117v1: Theorems 1.1 and 1.3, Lemma 2.1, eq. (self), Lemma 5.1. These are used as cited results. Peng's Theorem 1.3 uses M. Bhargava and A. Burungale, *A Diophantine definition of $\mathbb Z$ in $\mathbb Q$*, arXiv 2611.16130.
* P. Derbez, H. Sun, S. Wang, arXiv 1010.1638 (Thm 1.2); P. Derbez, S. Wang (virtually positive Seifert volume of graph manifolds); R. Brooks, W. Goldman (Seifert volume of $\widetilde{SL_2}$-manifolds); M. Gromov (simplicial volume).
* H. Sun, S. Wang, J. Wu, H. Zheng, *Self-mapping degrees of 3-manifolds*, arXiv 0810.1801 (self-degree sets; Lemma 3.8, the gluing lemma of Y. Rong and S. Wang).
* J. Hempel and G. Perelman (residual finiteness, geometrization); A. Kurosh; J. Stallings; A. Mal'cev; G. Mostow; W. Thurston (hyperbolic Dehn surgery); C. Gordon, J. Luecke; H. Kneser and A. Edmonds (surface degrees); C. Löh, M. Uschold (degree sets are c.e.).
* D. Ganz, Hexagon 2612.00860v1 (Thm 10.15 and Question 10.21).
* Earlier MathProofs packages: EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet, OneAsphericalNineManifoldRealizesAllMappingDegreeSets, AllSymmetricMappingDegreeSetsInDimensionSeven, OneSignedComputablyEnumerableDegreeSets, AllMappingDegreeSetsForProductsOfTwoSpheres, FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori, DegreeSetUnionsOverAsphericalTargets, MappingDegreesOntoComplexProjectiveSpace.

No priority is claimed for the standard ingredients (closure law, wedge lemma, Kurosh/Hopf arguments, obstruction theory). We did not find Theorems B–D or F–H in the sources above.
