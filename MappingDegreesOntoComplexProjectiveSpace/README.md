# Mapping degrees onto complex projective space: realization, a decidability threshold, and non-universality

**Status:** informal, for review; not independently audited. The case n = 3 is open.

## Headline

For every $n\ge3$, the mapping-degree sets $D(M,\mathbb{CP}^n)$, where $M$ runs over closed simply connected smooth $2n$-manifolds, are **exactly** the value sets of integral symmetric $n$-linear forms (Theorem A). Consequently, deciding whether a closed simply connected $2n$-manifold admits a **degree-one map onto $\mathbb{CP}^n$** is c.e.-complete for every $n\ge4$ (dimension $\ge8$) and decidable for $n\le2$, where in dimension four the family consists of exactly twelve explicit sets. The case $n=3$ is equivalent to representing integers by integral cubic forms and remains open (Theorem B). In contrast with the universal aspherical nine-dimensional target of the repository note OneAsphericalNineManifoldRealizesAllMappingDegreeSets, the fixed simply connected target $\mathbb{CP}^n$ is not universal. For even $n$, no closed oriented $M$ has $D(M,\mathbb{CP}^n)=\{\pm k^n\}$, even though this set satisfies every closure property forced by the target (Theorem C).


## Results

| # | Statement | Status |
|---|---|---|
| A | For $n\ge3$: $\{D(M,\mathbb{CP}^n)\}$ over closed simply connected smooth (equivalently, over all closed oriented) $2n$-manifolds $=\{V(T)\}$, the value sets of integral symmetric $n$-tensors. For $n=1$ the family is $\{\mathbb Z\}$, and for $n=2$ it consists of exactly 12 explicit sets. | PROVED |
| B | Degree-one maps to $\mathbb{CP}^n$ (and membership $d\in D(M,\mathbb{CP}^n)$): decidable for $n\le 2$, c.e.-complete for every $n\ge4$, both for tensors and for triangulated closed simply connected PL or smooth input. $n=3$ is equivalent to representation of integers by integral symmetric cubic forms. | PROVED ($n\le2$, $n\ge4$); OPEN ($n=3$) |
| C | Line lemma: $V(T)$ contains the values of a degree-$n$ polynomial through any two of its elements. Hence for even $n$ no $M$ has $D(M,\mathbb{CP}^n)=\{\pm k^n:k\in\mathbb Z\}$, although this set is c.e., contains $0$ and is closed under multiplication by $n$-th powers. | PROVED |

Conventions. All manifolds are closed, connected and oriented. $D(M,N)$ is the set of degrees of continuous maps $M\to N$. $\mathbb{CP}^n$ carries its complex orientation, and $u\in H^2(\mathbb{CP}^n;\mathbb Z)$ is the generator with $\langle u^n,[\mathbb{CP}^n]\rangle=1$. An **integral symmetric $n$-tensor** on $\mathbb Z^k$ is a symmetric multilinear map $T:(\mathbb Z^k)^n\to\mathbb Z$. Its **value set** is $V(T)=\{T(y,\dots,y):y\in\mathbb Z^k\}$. For $k=0$ this is $V(T)=\{0\}$. A form $F\in\mathbb Z[y_1,\dots,y_k]$ homogeneous of degree $n$ is **$T$-integral** if $F(y)=T(y,\dots,y)$ for an integral symmetric $T$. Equivalently, for each exponent vector $\alpha$ with $|\alpha|=n$, the coefficient of $y^\alpha$ is divisible by the multinomial coefficient $\binom{n}{\alpha}$. In particular every form all of whose coefficients are divisible by $n!$ is $T$-integral.

---

## Theorem A (realization)

**Theorem A.** Let $n\ge1$.

1. For every closed oriented $2n$-manifold $M$ (any fundamental group, topological manifolds admitting a CW structure included), $D(M,\mathbb{CP}^n)=V(T_M)$. Here $T_M(x_1,\dots,x_n)=\langle x_1\cdots x_n,[M]\rangle$ on the free group $H^2(M;\mathbb Z)/\mathrm{torsion}$.
2. If $n\ge3$, then for every integral symmetric $n$-tensor $T$ there is a closed simply connected smooth $2n$-manifold $W$ with $T_W\cong T$, and hence $D(W,\mathbb{CP}^n)=V(T)$.
3. $n=1$: $D(\Sigma,\mathbb{CP}^1)=\mathbb Z$ for every closed oriented surface.
4. $n=2$, smooth: the sets $D(M,\mathbb{CP}^2)$, as $M$ runs over closed oriented smooth 4-manifolds (simply connected or not), are exactly the following twelve:
   $\{0\}$; $\pm\{k^2\}$; $\pm\{\text{sums of two squares}\}$; $\pm\{\text{sums of three squares}\}$; $\pm\mathbb N$; $\mathbb Z\setminus(2+4\mathbb Z)$; $2\mathbb Z$; $\mathbb Z$.

Thus for $n\ge3$:
$$\{D(M,\mathbb{CP}^n): M \text{ simply connected smooth}\}=\{D(M,\mathbb{CP}^n): M\text{ any}\}=\{V(T): T\text{ integral symmetric } n\text{-tensor}\}.$$

**Proof of 1.** $\mathbb{CP}^\infty=K(\mathbb Z,2)$, so $[M,\mathbb{CP}^\infty]\cong H^2(M;\mathbb Z)$ via $f\mapsto f^*u$. The $(2n+1)$-skeleton of the standard CW structure of $\mathbb{CP}^\infty$ is $\mathbb{CP}^n$. Since $M$ has a CW structure of dimension $2n$, cellular approximation shows that every map $M\to\mathbb{CP}^\infty$ is homotopic to a map into $\mathbb{CP}^n$. It also shows that two maps into $\mathbb{CP}^n$ that are homotopic in $\mathbb{CP}^\infty$ have the same pullback of $u$. The degree of $f:M\to\mathbb{CP}^n$ is $\langle f^*(u^n),[M]\rangle=\langle x^n,[M]\rangle$ with $x=f^*u$. Every $x\in H^2(M;\mathbb Z)$ occurs. If $\tau$ is torsion, every term of $(x+\tau)^n-x^n$ contains a factor $\tau$, so it is a torsion element of $H^{2n}(M;\mathbb Z)\cong\mathbb Z$ and hence zero. Even-degree classes commute, so $T_M$ is symmetric. $\square$

**Proof of 2.** Let $T$ be on $\mathbb Z^k$ and put $X=(\mathbb{CP}^n)^k$. Let $h_i$ be the pullback of $u$ from the $i$-th factor. For $\alpha\in\mathbb N^k$ with $|\alpha|=n$, let $P_\alpha=\mathbb{CP}^{\alpha_1}\times\dots\times\mathbb{CP}^{\alpha_k}\subset X$ be a product of linear subspaces, a closed complex submanifold of real dimension $2n$. For $|\beta|=n$ we have $\langle h^\beta,[P_\alpha]\rangle=\delta_{\alpha\beta}$, because $h_i^{\beta_i}$ restricts to zero on $\mathbb{CP}^{\alpha_i}$ when $\beta_i>\alpha_i$. Write $T_\alpha=T(e_1^{\alpha_1},\dots,e_k^{\alpha_k})$ for $T$ evaluated on $\alpha_1$ copies of $e_1$, and so on. Put
$$c=\sum_{|\alpha|=n}T_\alpha\,[P_\alpha]\in H_{2n}(X;\mathbb Z).$$
For $y\in\mathbb Z^k$ the multinomial expansion gives
$$\Big\langle\big(\textstyle\sum_i y_ih_i\big)^n,c\Big\rangle=\sum_{|\alpha|=n}\binom{n}{\alpha}T_\alpha y^\alpha=T(y,\dots,y). \tag{A1}$$

*A singular manifold representing $c$.* Let $W_0$ be the disjoint union, over $\alpha$, of $|T_\alpha|$ copies of $P_\alpha$ with the orientation of sign $T_\alpha$, each mapped to $X$ by inclusion. Add two copies of $S^2\times S^{2n-2}$ with opposite orientations, mapped by projection onto a line $\mathbb{CP}^1$ of each factor; these contribute $0$ to $c$. Also add $S^{2n}$ mapped to a point. Form the connected sum of all components. The map extends over the connecting tubes because $X$ is connected, and the result $g_0:W_0\to X$ is bordant to the disjoint union. Hence $g_{0*}[W_0]=c$. By construction $g_{0*}:H_2(W_0)\to H_2(X)=\mathbb Z^k$ is onto, using the $S^2\times S^{2n-2}$ summands.

*Surgery below the middle dimension.* Let $B=X\times BSO\to BO$, the map being projection followed by the canonical map. The pair $(g_0,\text{oriented stable normal Gauss map})$ is a normal $B$-structure $\bar\nu_0:W_0\to B$. The space $B$ is simply connected and has finite skeleta. By [M. Kreck, *Surgery and duality*, Ann. of Math. 149 (1999), Proposition 4], finitely many surgeries produce a $B$-bordant normal $B$-structure $\bar\nu:W\to B$ that is an $n$-equivalence. The dimension condition there is $2n\ge4$.

For the computability in Theorem B, here is the elementary version actually needed. Only surgeries on $1$- and $2$-spheres are used.

- First kill $\pi_1(W_0)$, which is finitely presented, by surgery on disjoint embedded circles representing normal generators. Every circle has trivial normal bundle, and the $B$-structure extends over the trace because $\pi_1(X)=\pi_1(BSO)=0$.
- Then $\pi_2(W)=H_2(W)$ is finitely generated. Kill the kernel of $\pi_2(W)\to\pi_2(B)=\mathbb Z^k\oplus\mathbb Z/2$ by surgery on embedded $2$-spheres. Embeddings exist since $2\cdot2<2n$. Since the class maps to zero in $\pi_2(BSO)$, $w_2$ of the normal bundle vanishes. A rank-$(2n-2)\ge4$ bundle over $S^2$ with $w_2=0$ is trivial.
- Surgery on $S^i$ for $i\le2$ in dimension $2n\ge6$ does not create new $\pi_1$ or $\pi_2$. The complement of a sphere of codimension $\ge4$ has the same $\pi_1,\pi_2$, and the attached $D^{i+1}\times S^{2n-i-1}$ has $2n-i-1\ge3$. It also does not destroy surjectivity of $\pi_2\to\pi_2(X)$.

The result $W$ is simply connected, and $\pi_2(W)=H_2(W)$ injects into $\mathbb Z^k\oplus\mathbb Z/2$ and maps onto $\mathbb Z^k=H_2(X)$. Hence $g^*:H^2(X;\mathbb Z)\to H^2(W;\mathbb Z)=\mathrm{Hom}(H_2W,\mathbb Z)$ is an isomorphism. Bordism invariance gives $g_*[W]=c$. Therefore, for $x=g^*(\sum y_ih_i)$, which runs over all of $H^2(W)$,
$$\langle x^n,[W]\rangle=\Big\langle\big(\textstyle\sum y_ih_i\big)^n,g_*[W]\Big\rangle=T(y,\dots,y)$$
by (A1). So $T_W\cong T$, and part 1 gives $D(W,\mathbb{CP}^n)=V(T)$. The hypothesis $n\ge3$ was used only so that $2$-spheres embed with trivial normal bundles in codimension at least $4$. $\square$

**Proof of 3.** $H^2(\Sigma)=\mathbb Z$ and $x\mapsto\langle x,[\Sigma]\rangle$ is onto. $\square$

**Proof of 4.** By part 1, $D(M,\mathbb{CP}^2)$ is the value set of the intersection form on $H^2(M)/\mathrm{torsion}$, which is unimodular by Poincaré duality. By Donaldson's theorem, a definite form of a closed oriented smooth 4-manifold is diagonal; this holds for every fundamental group [S. Donaldson, J. Differential Geom. 26 (1987)]. By the classification of indefinite unimodular forms (Serre, *A Course in Arithmetic*, Ch. V), an odd indefinite form is $a\langle1\rangle\oplus b\langle-1\rangle$ with $a,b\ge1$, and an even indefinite form is $pE_8\oplus qH$ with $q\ge1$. The value sets are as follows.

- Rank $0$: $\{0\}$.
- $a\langle1\rangle$: the squares, sums of two squares and sums of three squares for $a=1,2,3$, and $\mathbb N$ for $a\ge4$ by Lagrange.
- The negatives of these.
- $\langle1\rangle\oplus\langle-1\rangle$: $x^2-y^2$ represents exactly the integers $\not\equiv2\pmod4$.
- $a+b\ge3$: all of $\mathbb Z$. By symmetry it suffices to treat $\langle1,1,-1\rangle$. Odd numbers and multiples of $4$ are $x^2-y^2$, and $m\equiv2\pmod 4$ is $1^2+(x^2-y^2)$ with $m-1$ odd.
- Even indefinite: contained in $2\mathbb Z$, and containing $2\mathbb Z$ via $2xy$ on $H$.

All twelve sets occur, already for simply connected $M$: $S^4$; $\#^a\mathbb{CP}^2$ for $a=1,2,3,4$ and their orientation reverses; $\mathbb{CP}^2\#\overline{\mathbb{CP}^2}$; $2\mathbb{CP}^2\#\overline{\mathbb{CP}^2}$; and $S^2\times S^2$. $\square$

*Remark.* Topological 4-manifolds add further sets by Freedman, for example $V(E_8)=2\mathbb N$. In dimension $2n\ge6$ there is no unimodularity or any other constraint on $T$.

---

## Theorem B (decidability threshold)

Let $\mathrm{DEG}_n$ be the problem: given an integral symmetric $n$-tensor $T$ and $d\in\mathbb Z$, decide whether $d\in V(T)$. Let $\mathrm{ONE}_n$ be the special case $d=1$. By Theorem A, these are the problems "$d\in D(M,\mathbb{CP}^n)$?" and "does $M$ admit a degree-one map to $\mathbb{CP}^n$?".

**Theorem B.**

1. $\mathrm{DEG}_1$ and $\mathrm{DEG}_2$ are decidable. In particular, from a triangulated closed 4-manifold one can decide whether it has a degree-$d$ map onto $\mathbb{CP}^2$.
2. For every $n\ge4$, $\mathrm{ONE}_n$ is c.e.-complete under many-one reductions. Moreover, the tensors can be taken on $\mathbb Z^k$ for a fixed $k$.
3. For every $n\ge4$ there is no algorithm that, given a finite triangulation of a closed simply connected PL $2n$-manifold, decides whether it admits a degree-one map onto $\mathbb{CP}^n$. The same holds with inputs restricted to triangulations of smooth manifolds. Both problems are c.e.
4. ($n=3$) $\mathrm{DEG}_3$ is decidable if and only if representation of integers by $T$-integral cubic forms is decidable. This is OPEN.

**Proof of 1.** $n=1$: $V(T)=g\mathbb Z$ with $g=\gcd$ of the coefficients. $n=2$: representation of an integer by an integral quadratic form in any number of variables is decidable [C. L. Siegel, *Zur Theorie der quadratischen Formen*, Nachr. Akad. Wiss. Göttingen 1972; F. Grunewald and D. Segal, *Some general algorithms II*, J. Algebra 1981]. For triangulated input, compute the cup-product form by simplicial cochains. $\square$

**Lemma B1 (homogenized Skolem reduction).** Let $q_1,\dots,q_r\in\mathbb Z[y_1,\dots,y_v]$ have degree $\le2$, and let $q_i^h(y,t)=t^2q_i(y/t)$. Let $n\ge4$ and $L=n!$. Put
$$F(y,t)=\begin{cases}t^n+\sum_i\big(L\,t^{(n-4)/2}q_i^h(y,t)\big)^2,& n\text{ even},\\[3pt] t^n+t\sum_i\big(L\,t^{(n-5)/2}q_i^h(y,t)\big)^2,&n\text{ odd}.\end{cases}$$
Then $F$ is a $T$-integral form of degree $n$, and $1\in F(\mathbb Z^{v+1})$ if and only if the system $q_1=\dots=q_r=0$ has an integer solution.

*Proof.* The degrees are $2((n-4)/2+2)=n$ and $1+2((n-5)/2+2)=n$. Every coefficient other than that of $t^n$ is divisible by $L^2$. The coefficient of $t^n$ is $1+L^2m$ for some integer $m$, and $\binom{n}{n e_t}=1$. So $F$ is $T$-integral.

*Even $n$.* All terms are $\ge0$. If $|t|\ge2$ then $F\ge2^n>1$. If $t=0$, then $F=0$ for $n>4$, and $F=L^2\sum_iq_{i,2}(y)^2\in L^2\mathbb Z$, which is $\ne1$, for $n=4$; here $q_{i,2}$ is the quadratic part. If $t=\pm1$, then $F=1+L^2\sum_iq_i(\pm y)^2$, because $q_i^h(y,-1)=q_i(-y)$. This equals $1$ iff $\pm y$ is a solution.

*Odd $n$.* If $t\le0$ then $F\le0$. If $t\ge2$ then $F\ge2^n$. If $t=1$ then $F=1+L^2\sum q_i(y)^2$. $\square$

**Proof of 2.** Solvability of systems of integer equations of degree $\le2$ is c.e.-complete by MRDP and Skolem's substitution, which introduces a new variable for each product. One may fix a universal system with one parameter $a$ entering linearly, so the number of variables $k=v+1$ is fixed. Lemma B1 is a computable many-one reduction to $\mathrm{ONE}_n$, and $\mathrm{ONE}_n$ is c.e. by enumeration. $\square$

**Proof of 3.** The problem is c.e.: enumerate $x\in H^2$ and evaluate $\langle x^n,[M]\rangle$ simplicially, or apply Theorem A.1. For hardness we reduce $\mathrm{ONE}_n$ to it, computably producing from $T$ a triangulation $K$ of a closed simply connected manifold with $T_K\cong T$.

*PL input.* Enumerate finite simplicial complexes $K$ together with three certificates:
- (i) every vertex link is bistellarly equivalent to $\partial\Delta^{2n}$, which characterizes PL spheres by Pachner, so $K$ is a closed PL manifold;
- (ii) the edge-path presentation of $\pi_1(K)$ is trivial, certified by derivations;
- (iii) a matrix in $GL_k(\mathbb Z)$ identifying the simplicially computed cup-product tensor $T_K$ with $T$.

Each certificate is checkable, and Theorem A.2 together with Whitehead's smooth triangulation guarantees that a valid triple exists, so the search halts. Theorem A.1 gives $D(K,\mathbb{CP}^n)=V(T)$.

*Smooth input.* Restrict the search to "surgery programs". Start from fixed triangulations of the pieces $P_\alpha$, $S^2\times S^{2n-2}$ and $S^{2n}$. Form connected sums. Perform PL surgeries along subcomplexes certified PL-isomorphic to $S^i\times D^{2n-i}$ with $i\in\{1,2\}$. Every output is PL homeomorphic to a smooth manifold. In dimension $2n\ge8$, a PL embedding of $S^i$ with $i\le2$ is PL ambient isotopic to a smooth one, by unknotting in the range $2i+2\le 2n$ (Zeeman, Hudson). PL framings of its normal block bundle agree with smooth framings, since $\pi_i(PL/O)=0$ for $i\le6$ (Cerf, Kervaire–Milnor, Kirby–Siebenmann). So PL surgery agrees with smooth surgery up to PL homeomorphism. The proof of Theorem A.2 uses only steps of this form, so the restricted search also halts, now outputting triangulations of smooth manifolds. A decision procedure for either input class would decide $\mathrm{ONE}_n$. $\square$

**Proof of 4.** By Theorem A.2, for $n=3$ every $T$ occurs, so $\mathrm{DEG}_3$ is literally the representation problem for $T$-integral cubic forms. Its decidability is not known; even Hilbert's tenth problem for cubic equations is open. Lemma B1 needs squares of quadratic equations and cannot reach degree $3$. $\square$

---

## Theorem C (non-universality of the simply connected target)

**Lemma C1 (line lemma).** Let $F$ be a form of degree $n$ and let $p,p'\in\mathbb Z^k$. Then $P(\lambda)=F(p+\lambda p')$ is a polynomial with $P(0)=F(p)$, of degree exactly $n$ with leading coefficient $F(p')$ whenever $F(p')\neq0$, and $P(\mathbb Z)\subseteq V(F)$.

*Proof.* Expand by multilinearity of the associated tensor. $\square$

**Necessary closure properties.** Every $S=D(M,\mathbb{CP}^n)$ is c.e., contains $0$, and satisfies $k^nS\subseteq S$, since $F(ky)=k^nF(y)$. For odd $n$ it also satisfies $S=-S$.

**Theorem C.** Let $n\ge2$ be even. The set $S_n=\{\pm k^n:k\in\mathbb Z\}$ is c.e., contains $0$ and is closed under multiplication by $n$-th powers. Nevertheless there is no closed oriented $2n$-manifold $M$ with $D(M,\mathbb{CP}^n)=S_n$. Equivalently, $S_n$ is not the value set of any integral form of degree $n$. In particular the family $\{D(M,\mathbb{CP}^n)\}$ is not closed under unions: $\{k^n\}$ and $\{-k^n\}$ belong to it, realized by $\mathbb{CP}^n$ and $\overline{\mathbb{CP}^n}$, but their union does not.

*Proof.* Suppose $V(F)=S_n$. Choose $p,p'$ with $F(p)=1$ and $F(p')=-1$. By Lemma C1, $P(\lambda)=F(p+\lambda p')$ has degree $n$, leading coefficient $-1$, $P(0)=1$, and $P(\mathbb Z)\subseteq S_n$. Put $R=-P$, a monic polynomial of degree $n$ with $R(0)=-1$.

For all large $\lambda$ we have $P(\lambda)<0$, so $R(\lambda)=u_\lambda^n$ with $u_\lambda\ge0$ an integer. Write $R(\lambda)=\lambda^n+a_1\lambda^{n-1}+\dots$. Then
$$u_\lambda=R(\lambda)^{1/n}=\lambda+\frac{a_1}{n}+O(1/\lambda).$$
Thus the integers $u_\lambda-\lambda$ converge to $a_1/n$, so they are eventually equal to an integer $\beta=a_1/n$. Hence $R(\lambda)=(\lambda+\beta)^n$ for all large $\lambda$, so identically. Then $R(0)=\beta^n\ge0$ because $n$ is even, contradicting $R(0)=-1$. Theorem A.1 translates this to manifolds of every fundamental group. $\square$

*Contrast.* By the repository note OneAsphericalNineManifoldRealizesAllMappingDegreeSets, a fixed aspherical target in dimension nine realizes every c.e. set containing $0$. By the repository note SimplyConnectedStronglyInflexibleManifolds and its update, there are simply connected targets in every even dimension $\ge36$ with **finite** $D(M,N)$ for every source. Theorems A–C place the classical simply connected target $\mathbb{CP}^n$ strictly between these. Its degree sets have c.e.-complete membership from dimension $8$ on, yet they form a proper, rigid subfamily: they are closed under polynomial interpolation along lines, and so they omit sets as simple as $\{\pm k^n\}$.

---

## What is new relative to the sources

- **A.** The classical identification $[M,\mathbb{CP}^n]=H^2(M)$ and the degree formula $\langle x^n,[M]\rangle$ are standard. Realization of cup-product forms is known in special cases: Wall and Jupp for 6-manifolds, and Sullivan for triple products on $H^1$ of 3-manifolds. New here: realization of **every** integral symmetric $n$-tensor on $H^2$ by a simply connected $2n$-manifold for all $n\ge3$, via Kreck's surgery below the middle dimension. With it come the exact description of the degree-set family for $\mathbb{CP}^n$, and the twelve-set list in dimension four via Donaldson.
- **B.** Closest known results: F. Manin's undecidability of the map-extension problem for simply connected targets that are not rational H-spaces (*Rational homotopy type and computability*). That concerns extension of a given map on a subcomplex, not degrees of maps between closed manifolds. Undecidability results of Nabutovsky–Weinberger type all use the fundamental group. New here: a **fixed classical simply connected target with simply connected sources**, for which the existence of a degree-one map is c.e.-complete in every dimension $\ge8$, together with the decidable range $\dim\le4$. Lemma B1 itself is an elementary homogenization of Skolem's reduction, and we claim no novelty for it.
- **C.** The aspherical universal-target theorem in the repository note OneAsphericalNineManifoldRealizesAllMappingDegreeSets has no simply connected analogue for $\mathbb{CP}^n$. New here: the line-lemma obstruction and the explicit non-realizable set $\{\pm k^n\}$. We know of no prior statement.

No step of the four source notes was found to be wrong. The present results use from them only the question and the contrast; the proofs are independent.

## Enumeration-only data

`fourdim_values.cpp`, kept beside this report, compares the value sets of $\langle1\rangle^{a}$ for $a\le4$, $\langle1,-1\rangle$, $\langle1,1,-1\rangle$ and $H$ on $[-150,150]$ with the predicted sets in Theorem A.4. These are: squares, sums of two squares, the Legendre criterion for sums of three squares, $\mathbb N$, integers $\not\equiv2\pmod4$, $\mathbb Z$ and $2\mathbb Z$. There were 0 mismatches. This is a sanity check only.

## Open questions

1. **The cubic case.** Is representation of integers by $T$-integral cubic forms $T(y,y,y)$ decidable? Equivalently, is "$d\in D(M,\mathbb{CP}^3)$" decidable for simply connected 6-manifolds $M$?
2. **Fixed source.** Is there a single closed $2n$-manifold $M$ such that $D(M,\mathbb{CP}^n)$ is not recursive? Equivalently, is there an integral form whose value set is not recursive?
3. **Simply connected universality.** Is there a fixed simply connected closed manifold $N$ such that $\{D(M,N)\}$ is the family of all c.e. sets containing $0$?
4. **Exact description.** Characterize the c.e. sets that are value sets of degree-$n$ forms, beyond the line lemma. For odd $n$, is $\{k^n\}\cup\{2k^n\}$ (closed under negation) a value set? A Siegel–LeVeque argument suggests not.
5. **Recognizing inflexibility.** Is strong inflexibility of a simply connected closed manifold decidable from a triangulation? The differential criterion of the repository note SimplyConnectedStronglyInflexibleManifolds is sufficient and decidable; its necessity is open.

## Credits

Kreck (surgery below the middle dimension); Donaldson (definite forms); Serre and Milnor–Husemoller (indefinite unimodular forms); Lagrange and Legendre–Gauss (sums of squares); Siegel and Grunewald–Segal (algorithms for quadratic forms); Matiyasevich, Robinson, Davis, Putnam (MRDP) and Skolem (degree reduction); Pachner (bistellar moves); Whitehead (smooth triangulations); Zeeman and Hudson (PL unknotting); Cerf, Kervaire–Milnor, Kirby–Siebenmann ($PL/O$); Freedman (topological 4-manifolds); F. Manin (map extension); Wall, Jupp and Sullivan (cup-product realization in low dimensions). Repository notes OneAsphericalNineManifoldRealizesAllMappingDegreeSets and SimplyConnectedStronglyInflexibleManifolds (D. Ganz; Costoya–Muñoz–Viruel and Crowley–Löh for the inflexible models) for the question and the contrast.
