# Degrees into the Heisenberg manifold are helicity forms: an audit of Peng's theorems, decidable sources, and the rational-points core

Status: Informal, for review.

## Summary

X. Peng (Hexagon [2612.03117](https://hexagonmath.org/2612.03117v1)) proved that the mapping degree sets $D(M,Y_e)$ of closed 3-manifolds into the circle bundle $Y_e$ of Euler number $e$ over $T^2$ are exactly the c.e. sets closed under multiplication by squares, and that "$d\in D(M,Y_e)$" is c.e.-complete for every $d>0$ (Wang's $d$-domination question). We check every step of that paper and find no gap that affects a stated theorem; a few places are clarified below. We then prove a normal form: for every closed oriented $M$ there is a rational quadratic form $Q_M$ on the kernel $E_M$ of the cup product $\Lambda^2H^1(M;\mathbb Q)\to H^2(M;\mathbb Q)$, the *helicity form*, such that $D(M,Y_e)=e\cdot Q_M(\{a\wedge b\}\cap E_e)$, where $E_e$ is an explicit sublattice. Peng's degree formula is the special case in which $Q_M$ is a signed sum of squares of Plücker coordinates. From the normal form we get the decidable side. The problem is decidable for $b_1(M)\le 3$ (in P for $b_1\le 2$) and for $b_1=4$ with nonzero triple cup form. For $b_1=4$ with zero triple form it is equivalent to a biquadratic representation problem (BQ4). For Seifert fibred sources there is a closed formula, and for connected sums of non-hyperbolic geometric manifolds the degree set is the value set of a diagonal quadratic form. So among prime geometric sources only the hyperbolic ones give undecidability. Finally, "some nonzero degree exists" is many-one equivalent to Hilbert's tenth problem over $\mathbb Q$, unconditionally. Its undecidability (Peng, via Bhargava–Burungale) is therefore exactly as strong as that theorem. It is decidable in polynomial time for $b_1\le 5$.

## Results

| # | Statement | Status |
|---|---|---|
| A | Audit of Peng 2612.03117, Lemmas 2.1–6.1, Props 3.2, 4.3, Thms 1.1–1.3, Corollary: every step checked; no gap affecting a stated result; clarifications A.1–A.8 | CHECKED (modulo results Peng cites) |
| 1 | **Normal form.** $D(M,Y_e)=e\cdot Q_M(\mathrm{Dec}\cap E_e)$ with $Q_M$ a rational quadratic form on $E_M$, independent of $e$ | PROVED |
| 1.1 | Corollaries: closure under squares; $D(M,Y_e)=e\,D(M,Y)$ for torsion-free $H_1$; Peng's formulas (self) and (output) recovered; $D$ is determined by the cup-product data together with $Q_M$ | PROVED |
| 2 | $Q_M$ is computable from a triangulation (polynomial time) | PROVED modulo the polynomial-form de Rham theorem |
| 3 | $b_1(M)\le 3$: "$d\in D(M,Y_e)$" decidable uniformly in $(M,d,e)$; in P for $b_1\le 2$. $b_1=4$ with nonzero triple form: decidable | PROVED modulo Siegel |
| 4 | $b_1=4$, zero triple form, torsion-free, $e=1$: the degree problem is decidable iff BQ4 ("does $q(a\wedge b)=d$ have $a,b\in\mathbb Z^4$?") is decidable | PROVED (equivalence); decidability OPEN, CONJECTURED decidable |
| 5 | **Seifert sources.** $D(M,Y_e)=\{0\}$ unless the base is orientable of genus $g\ge1$ and $e(M)\ne0$; then $D(M,Y_e)=\{e s^2/e(M): s\in\mathbb Z,\ \tau_M\mid es\}$ ($\tau_M$ = order of the regular fibre in $H_1$) | PROVED |
| 6 | Connected sums of Seifert fibred and Sol manifolds (all non-hyperbolic geometric pieces): $D(M,Y_e)$ is the value set of a diagonal integral quadratic form; decidable. Hyperbolic sources: c.e.-complete (Peng) | PROVED modulo Siegel and geometrisation algorithms |
| 7 | "$D(M,Y_e)\ne\{0\}$" is many-one equivalent to Hilbert's tenth problem over $\mathbb Q$ | PROVED (undecidable by Bhargava–Burungale) |
| 7.1 | "$D(M,Y_e)\ne\{0\}$" is decidable in polynomial time for $b_1(M)\le 5$ | PROVED |
| 8 | Complexity: $b_1\le2$ and Seifert sources in P; $b_1=3$ with definite $Q_M$ in NP; $b_1=3$ in NP in general modulo a small-solution bound; NP-hardness in a surgery-data input model conditional on ERH; triangulation-model hardness OPEN | see §8 |

Thresholds. Let $\beta$ be the least $b$ such that the degree problem restricted to $b_1(M)=b$ is undecidable. Then $4\le\beta<\infty$: the upper bound is Peng's construction with one fixed universal system (Theorem 1.3 holds with first homology held fixed). For "$D\ne\{0\}$" the corresponding threshold $\beta'$ satisfies $6\le\beta'<\infty$.

---

## Notation

$M$ closed connected oriented 3-manifold, $V=H^1(M;\mathbb Z)\cong\mathbb Z^b$, $b=b_1(M)$. The integral cup product of degree-one classes is alternating ($a\smile a$ is pulled back from $S^1$), so it factors as a homomorphism $c\colon\Lambda^2V\to H^2(M;\mathbb Z)$. The triple form is $\Phi=t_M\in\Lambda^3V^*$, $t_M(a,b,c)=\langle a\smile b\smile c,[M]\rangle$. Put

$$E_M=\{\omega\in\Lambda^2V_{\mathbb Q}:\ \iota_\omega\Phi=0\}=\ker(c\otimes\mathbb Q),\qquad E_e=\{\omega\in\Lambda^2V:\ e\,c(\omega)=0\},$$

and $\mathrm{Dec}=\{a\wedge b: a,b\in V\}$. An integral $\omega$ is decomposable iff it has rank $\le2$ as an alternating matrix: the alternating Smith form gives $\omega=d_1f_1\wedge f_2$ in a suitable basis. By Peng's Lemma 2.1 a pair $(a,b)$ occurs for $Y_e$ iff $a\wedge b\in E_e$, and its degree $\delta_M(a,b)$ depends only on the pair.

## A. Audit of Peng, Hexagon 2612.03117

Every lemma, proposition and theorem was checked line by line. Verdicts:

- **Lemma 2.1** (pairs; degree depends only on the pair). Correct. $g^*\Omega$ is exact over $\mathbb R$ because $e\,a\smile b=0$ makes $a\smile b$ torsion. Theorem 1 below gives a second proof.
- **(self)** $\delta_{Y_e}(a,b)=[x,y]^2$. Correct, including $k=0$ and $k<0$: fibre degree $k$, base degree $k$.
- **Lemma 2.2** (hyperbolic replacement). Correct given the cited existence (Cochran–Masters Prop. 1.3; Auckly–Kim–Melvin–Ruberman Thm A), which we did not re-check. Degree one and the cohomology isomorphism carry the lifting criterion both ways.
- **(test)**. Correct: $t_P(a,b,-)=0$ iff $\mathrm{PD}(a\smile b)$ is torsion.
- **Lemma 3.1** (surgery). Correct. The surjectivity of $H_2(W)\to H_2(W,Q)$ uses only that the attaching classes extend to a basis of $\bar H_1(P)$. The product statement follows from $\partial((a\smile b)\frown[W,\partial W])\mapsto0$ in $H_1(W)$. The fibre exponents $m_j$ are well defined because $z$ is central and $\pi_1(S^1)\to\pi_1(Y_e)$ is injective.
- **Prop. 3.2**. Correct. The attaching classes $\ell_i'+\ell_i$, $x_j-u_j$, $y_j-v_j$ each have a private coordinate with coefficient $\pm1$, so Lemma 3.1 applies. On $-B$ the class $-a$ gives $t_{-B}(-a,-b,-c)=t_B(a,b,c)$, so $t_P=2\Phi$. Ring invariance: the torsion component of $a\smile b$ is $\sum_j\epsilon_j\det(w_{u_j},w_{v_j})\,z_j$ (up to a universal sign), which depends on $u_j,v_j$ only mod $e$.
- **Lemma 4.1**. Correct. See A.1.
- **Theorem 1.1**. Correct. If $|J|=1$ then $k\ne0$; $J\in(k/g)\mathbb Z$ and $g^2\mid k$ force $g=1$ and $|k|=1$. Then $|1+3e(t-n)|=1$ forces $t=n$. Any $c\equiv0\pmod e$ with $|c|\ge3$ works.
- **Prop. 4.3**. Correct: $v_\ell(k^2/g)\ge 2a-\lfloor a/2\rfloor\ge2$.
- **Lemma 5.1**. Correct, given the gluing lemma of Sun–Wang–Wu–Zheng (Lemma 3.8), which we did not open. A.4 gives an independent argument for the case used.
- **Theorem 1.2**. Correct. From $b=\lfloor d/2p_i\rfloor\ge p_i\ge2$, Bertrand gives $b<q<2b$, so $d/2<p_i(b+1)\le m\le p_i(2b-1)<d$. The Turing-degree claim is correct.
- **Lemma 6.1**. Correct: $H=1+\sum b_i^2>0$ over $\mathbb Q$, and over $\mathbb Z$ any positive common denominator is $1$ plus a sum of four squares.
- **Theorem 1.3** and the **Corollary**. Correct. In Thm 1.3 three $S^1\times S^2$ summands are needed for $e\ge2$, since $x,y$ generate only an index-$e$ subgroup.

Clarifications (none changes a statement):

- **A.1** Lemma 4.1 speaks of *restrictions* to $L_0$. An occurring pair on $L=L_0\oplus\bigoplus\mathbb Z z_\alpha$ must also satisfy $\Phi(a,b,c)=0$ for $c\in L_0^*$, and these conditions involve the $z_\alpha$-columns. Extension by zero shows that every admissible restriction occurs. The degree depends only on the $L_0$-columns because every $u_j,v_j$ lies in $L_0$. So the degree set is as claimed.
- **A.2** Lemma 2.1 uses smooth forms. Triangulated 3-manifolds are smoothable (Moise), and the degree is a homotopy invariant.
- **A.3** In Prop. 3.2 the isomorphism $H_1(P)\cong L\oplus(\mathbb Z/e)^m$ depends on the surgery. The ring statement is about isomorphism type, and that is what Theorem 1.1 uses.
- **A.4** Gluing lemma, independent argument. Let $f_i\colon M_i\to N_i$ be $\pi_1$-surjective maps of degree $j\neq0$, in dimension $\ge3$. Homotope $f_i$ so that the preimage of a small ball $B_i$ is a finite set of balls, each mapped homeomorphically. Join them by arcs. By $\pi_1$-surjectivity each arc can be altered by a loop so that its image closes up to a null-homotopic loop. The arc's image is then homotopic rel endpoints into $B_i$. A regular neighbourhood $D_i$ of balls and arcs is a ball with $f_i^{-1}(\mathrm{int}B_i)\subseteq D_i$, and $f_i|\partial D_i\colon S^2\to\partial B_i$ has degree $j$. Two degree-$j$ self-maps of $S^2$ are homotopic, so the restrictions $M_i\setminus D_i\to N_i\setminus B_i$ glue through a collar into a degree-$j$ map $M_1\# M_2\to N_1\# N_2$.
- **A.5** Theorem 1.1, reduction to naturals: replacing each natural variable by a sum of four squares keeps both integral and rational solution projections. The rational part only matters through Lemma 4.1(2), which uses denominators of *all* variables, auxiliary ones included.
- **A.6** Theorem 1.3: only the constant term of the parameter equation depends on $n$. So $\Phi$ depends on $n$ but $L$ does not, and the claim about fixed first homology is correct.
- **A.7** Theorem 1 below shows that the cohomology ring alone never determines $D(M,Y_e)$. The missing invariant is $Q_M$. Peng's Theorem 1.1 family has fixed ring and varying $Q_M$.
- **A.8** The introduction's example ("some nonzero degree") depends on Bhargava–Burungale. Theorem 7 shows this dependence cannot be removed: the problem is equivalent to Hilbert's tenth problem over $\mathbb Q$.

## 1. The helicity normal form

**Theorem 1.** For every closed oriented 3-manifold $M$ there is a quadratic form $Q_M$ on $E_M$ with rational coefficients, depending only on $M$, such that for every $e\ge1$ and every pair $(a,b)$ with $a\wedge b\in E_e$,

$$\delta^{Y_e}_M(a,b)=e\,Q_M(a\wedge b).$$

Hence $D(M,Y_e)=\{e\,Q_M(\omega):\ \omega\in\mathrm{Dec}\cap E_e\}$.

*Proof.* (i) *Degree as an integral.* On $Y_e$ take coordinates $u,v$ on $T^2=\mathbb R^2/\mathbb Z^2$, $\alpha_0=\pi^*du$, $\beta_0=\pi^*dv$, and a connection form $\theta$ with fibre integral $1$. Then $d\theta=\sigma e\,\alpha_0\wedge\beta_0$ for a universal sign $\sigma$ (curvature represents the Euler class), and $\int_{Y_e}\alpha_0\wedge\beta_0\wedge\theta=1$ by fibre integration. For a smooth $F\colon M\to Y_e$ with pair $(a,b)$ put $\alpha=F^*\alpha_0$, $\beta=F^*\beta_0$, $\gamma=F^*\theta/(\sigma e)$. Then $\alpha,\beta$ are closed forms representing $a,b$ in $H^1(M;\mathbb R)$, $d\gamma=\alpha\wedge\beta$, and

$$\deg F=\int_M F^*(\alpha_0\wedge\beta_0\wedge\theta)=\sigma e\int_M\alpha\wedge\beta\wedge\gamma .$$

(ii) *Independence of choices.* For closed 1-forms $\alpha,\beta$ with $\alpha\wedge\beta$ exact and $d\gamma=\alpha\wedge\beta$, put $I(\alpha,\beta,\gamma)=\int\alpha\wedge\beta\wedge\gamma$. Changing $\gamma$ by a closed form $\kappa$ changes $I$ by $t_M(a,b,[\kappa])=0$, since $a\smile b$ is torsion. Replacing $\beta$ by $\beta+dg$ gives $\alpha\wedge(\beta+dg)=\alpha\wedge\beta-d(g\alpha)$, so one may take $\gamma'=\gamma-g\alpha$. Then

$$I'-I=-\!\int\alpha\wedge\beta\wedge g\alpha+\int\alpha\wedge dg\wedge\gamma-\int\alpha\wedge dg\wedge g\alpha .$$

The first and third integrands contain $\alpha\wedge\alpha=0$. For the middle term, $\alpha\wedge dg=-d(g\alpha)$, and Stokes gives $\int d(g\alpha)\wedge\gamma=\int g\alpha\wedge d\gamma=\int g\,\alpha\wedge\alpha\wedge\beta=0$. The case of $\alpha$ is symmetric. So $I_M(a,b)$ depends only on the real classes $a,b$. This reproves Peng's Lemma 2.1: $\deg F=\sigma e\,I_M(a,b)$.

(iii) *Quadratic in Plücker coordinates.* Fix closed forms $\alpha_1,\dots,\alpha_b$ representing a basis of $V$. For $\omega=\sum\omega_{ij}e_i\wedge e_j\in\Lambda^2V_{\mathbb R}$ put $\hat\omega=\sum\omega_{ij}\alpha_i\wedge\alpha_j$. It is exact exactly when $\omega\in E_M\otimes\mathbb R$. Choose a linear right inverse $P$ of $d$ on exact 2-forms, and set $Q_M(\omega)=\sigma\int\hat\omega\wedge P\hat\omega$. This is a quadratic form on $E_M\otimes\mathbb R$. For $\omega=a\wedge b$ we have $\hat\omega=\alpha\wedge\beta$ with $\alpha=\sum a_i\alpha_i$, $\beta=\sum b_j\alpha_j$, so $\sigma I_M(a,b)=Q_M(a\wedge b)$. It is independent of $P$: two primitives of an exact form differ by a closed form, which integrates to zero against the exact form $\hat\omega$.

(iv) *Rationality.* Steps (ii) and (iii) use only graded commutativity, Stokes, and the vanishing of $\int$ on exact top forms. They therefore hold verbatim in Sullivan's algebra $A_{PL}(M;\mathbb Q)$ of rational polynomial forms on a triangulation. That algebra and smooth forms both map, compatibly with integration, to piecewise-smooth forms, and these maps are quasi-isomorphisms. The quantity $I$ is preserved by integration-compatible maps of commutative differential graded algebras. Computed in $A_{PL}(M;\mathbb Q)$ with rational $\omega$, it is rational. ∎

**Corollary 1.1.**
(a) $D(M,Y_e)$ is closed under multiplication by squares: $(ka,b)$ has Plücker vector $k\omega\in E_e$ and value $k^2Q_M(\omega)$. This gives a second proof, without self-maps.
(b) If $H_1(M)$ is torsion-free then $E_e=E_1$ for all $e$, so $D(M,Y_e)=e\,D(M,Y)$. This is Peng's Corollary.
(c) $D(Y_e,Y_e)$: here $V=\langle u,v\rangle$, $E_e=\Lambda^2V$, and $Q_{Y_e}(k\,u\wedge v)=k^2/e$, giving the squares (Peng's (self)).
(d) Peng's manifolds $P$ of Prop. 3.2 have $Q_P(\omega)=\sum_j\epsilon_j\,\omega(u_j\wedge v_j)^2$: the two copies of $B$ contribute $Q_B-Q_B$.
(e) $D(M,Y_e)$ is determined by the triple $(\Phi,\ c\bmod$ torsion data$,\ Q_M)$. The cohomology ring fixes the first two and leaves $Q_M$ free: compare A.7.

*Remark (linking form).* Let $C$ be a regular level set of the base map $M\to T^2$, with the push-off $C^+$ given by a nearby level set. Comparing the trivialisations of the pulled-back bundle over $C$ and over its complement gives, up to a universal sign, $\delta^{Y_e}_M(a,b)=e\cdot\mathrm{lk}_{\mathbb Q}(C,C^+)$. So $Q_M$ is the framed rational self-linking of level curves. Its denominators divide the exponent of $\mathrm{Tor}\,H_1(M)$. We give this only as an interpretation. Nothing below uses it.

## 2. Computing $Q_M$

**Proposition 2.** From a triangulation of $M$ one can compute $V$, $\Phi$, $E_M$, $E_e$ and $Q_M$ in time polynomial in the number of tetrahedra.

*Proof sketch.* $V$, $c$ and $\Phi$ come from simplicial cochains and Smith normal form. For $Q_M$, use the finite-dimensional complexes of piecewise-polynomial forms of bounded degree $\mathcal P_r\Lambda^k$ (Whitney forms for $r=1$, and higher degrees, with tangential continuity across faces). These are subcomplexes of $A_{PL}(M;\mathbb Q)$ that compute $H^*(M;\mathbb Q)$ (the de Rham theorem for these complexes: Whitney; Arnold–Falk–Winther). Take Whitney 1-forms $\alpha_i$ representing a basis. For $\omega$ in a basis of $E_M$, the products $\hat\omega$ lie in $\mathcal P_2\Lambda^2$ and are exact there, so a primitive in $\mathcal P_3\Lambda^1$ exists and can be found by rational linear algebra. Integrating gives the Gram matrix of $Q_M$. All dimensions are linear in the number of simplices. ∎ (Status: PROVED modulo the de Rham theorem for the polynomial-form complexes.)

## 3. Small first Betti number

**Theorem 3.** (a) If $b_1(M)\le1$ then $D(M,Y_e)=\{0\}$.
(b) If $b_1(M)=2$ then $D(M,Y_e)=\{c\,j^2: j\in\mathbb Z\}$ for an integer $c$ computable in polynomial time. In particular "$d\in D$" is in P.
(c) If $b_1(M)=3$ then $D(M,Y_e)$ is the value set of the integer-valued quadratic form $eQ_M$ on the lattice $E_e$, of rank $\le3$. "$d\in D(M,Y_e)$" is decidable uniformly in $(M,d,e)$.
(d) If $b_1(M)=4$ and $\Phi\neq0$, write $\Phi=\mathrm{vol}(\varphi,\cdot,\cdot,\cdot)$ with $\varphi_0$ the primitive vector on the line of $\varphi$. Then $D(M,Y_e)=\{eQ_M(\varphi_0\wedge c): c\in V,\ \varphi_0\wedge c\in E_e\}$, the value set of a quadratic form on a lattice of rank $\le3$. It is decidable.

*Proof.* (a) $\Lambda^2V=0$. (b) $\Lambda^2V=\mathbb Z\,u\wedge v$ and every element is decomposable. $E_e=\mu\mathbb Z\,u\wedge v$ for a computable $\mu\ge0$ (zero if $u\smile v$ is rationally nonzero), so $c=eQ_M(u\wedge v)\mu^2$. (c) For $b\le3$ every integral 2-vector is decomposable: for $b=3$ every $v\in\mathbb Z^3$ is a cross product, as in the lemma of [CupProductGatesOnThreeManifolds](../CupProductGatesOnThreeManifolds/). So $D=eQ_M(E_e)$. Its values are degrees, hence integers. After choosing a basis of $E_e$, deciding $eQ_M(x)=d$ is one quadratic equation in $\le3$ integer unknowns. This is decidable by Siegel's algorithm, or by Theorem A of [QuadraticSystemsInThreeUnknownsAreDecidable](../QuadraticSystemsInThreeUnknownsAreDecidable/). (d) For $b=4$, $\Phi(a,b,\cdot)=0$ iff $\varphi\wedge a\wedge b=0$, iff $\varphi\in\mathrm{span}(a,b)$ when $a\wedge b\neq0$. The lattice $\Pi=\mathrm{span}_{\mathbb Q}(a,b)\cap\mathbb Z^4$ contains $\varphi_0$, which is primitive in $\Pi$. Completing to a basis $(\varphi_0,c_0)$ gives $a\wedge b=\varphi_0\wedge(\lambda c_0)$. The map $c\mapsto\varphi_0\wedge c$ is linear, so we are back to one quadratic equation in at most four unknowns, degenerate along $\varphi_0$, with a linear congruence. Siegel applies. ∎

## 4. The first open case: $b_1=4$ with zero triple form

**BQ4.** Given an integral quadratic form $q$ on $\Lambda^2\mathbb Z^4\cong\mathbb Z^6$ and $d\in\mathbb Z$, are there $a,b\in\mathbb Z^4$ with $q(a\wedge b)=d$? Equivalently: does the system $\mathrm{Pf}(\omega)=0$, $q(\omega)=d$ (two quadratic equations in six unknowns, one of them the Klein quadric $p_{12}p_{34}-p_{13}p_{24}+p_{14}p_{23}$) have an integral solution?

**Theorem 4.** Restricted to sources with $H_1(M)\cong\mathbb Z^4$ and $\Phi=0$, and target $Y$, the degree problem is many-one equivalent to BQ4. Hence the degree problem for torsion-free sources with $b_1=4$ is decidable iff BQ4 is.

*Proof.* (⇒) $\Phi=0$ and $H_2$ free give $E_1=\Lambda^2V$. By Theorem 1, $d\in D$ iff $NQ_M(a\wedge b)=Nd$ for some $a,b$, where $N$ clears the denominators of $Q_M$ (Proposition 2).

(⇐) *Realisation.* Take $B=\#^4(S^1\times S^2)$ and $P_0=B\#\epsilon_1Y\#\cdots\#\epsilon_mY$. Perform Peng's single surgery identifying $x_j,y_j$ with $u_j,v_j\in H_1(B)=\mathbb Z^4$. Lemma 3.1 of Peng applies: each attaching class has a private coordinate. The result $P$ has $H_1=\mathbb Z^4$ and $\Phi=0$. Every pair occurs, since $H_2$ is free and the fibre classes vanish in $H_1(Y)$. As in Prop. 3.2, $D(P,Y)=\{\sum_j\epsilon_j\,\omega(u_j\wedge v_j)^2:\omega\in\mathrm{Dec}\}$.

*Which forms are realised.* On $\mathrm{Dec}$, forms are taken modulo $\mathbb Q\,\mathrm{Pf}$. With $\ell_{u\wedge v}(\omega)=\omega(u\wedge v)$:
- $p_{kl}^2$ comes from $(e_k,e_l)$.
- $2p_{kl}p_{km}$ comes from $\ell_{e_k\wedge(e_l+e_m)}^2-p_{kl}^2-p_{km}^2$.
- $(e_1+e_2)\wedge(e_3+e_4)$ gives $X=2(m_2+m_3)$ plus realised terms, where $m_1=p_{12}p_{34}$, $m_2=p_{13}p_{24}$, $m_3=p_{14}p_{23}$.
- $(e_1+e_3)\wedge(e_2+e_4)$ gives $Y'=2(m_1-m_3)$.

Modulo $\mathrm{Pf}=m_1-m_2+m_3$ we have $X-Y'\equiv6m_3$ and $2X+Y'\equiv6m_2$, hence $6m_1\equiv6m_2-6m_3$. So for every integral $q$, the form $6q$ agrees on $\mathrm{Dec}$ with a realised $Q_P$. Map $(q,d)\mapsto(P_{6q},6d)$. ∎

**Conjecture 4.1.** BQ4 is decidable. Heuristic: $\{\mathrm{Pf}=0,\ q=d\}$ fibres over $\mathbb P^3$ (the $\alpha$-planes $a\wedge V$) with fibres affine ternary quadrics. Integral points on each fibre are governed by the Brauer–Manin obstruction (Colliot-Thélène–Xu), and a fibration argument should make the union effective.

The congruence version (torsion sources, or $e\ge2$) is the same problem with $(a,b)$ restricted to residue classes.

## 5. Seifert fibred sources

**Theorem 5.** Let $M$ be closed, oriented and Seifert fibred.
(a) If the base orbifold is non-orientable, or $e(M)=0$, or the base has genus $0$, then $D(M,Y_e)=\{0\}$.
(b) Otherwise let $g\ge1$ be the base genus, $e(M)\in\mathbb Q^\times$ the rational Euler number, normalised so that $e(Y_n)=n$, and $\tau_M$ the order of a regular fibre in $H_1(M)$. Then

$$D(M,Y_e)=\Big\{\frac{e\,s^2}{e(M)}:\ s\in\mathbb Z,\ \tau_M\mid es\Big\}.$$

In particular, for the circle bundle $M_{g,n}$ of Euler number $n\neq0$ over $\Sigma_g$ ($g\ge1$), $D(M_{g,n},Y_e)=\dfrac{en}{\gcd(e,n)^2}\{j^2:j\in\mathbb Z\}$. Examples: $D(Y_n,Y_e)=\mathrm{lcm}(e,n)/\gcd(e,n)\cdot\{j^2\}$, which gives squares for $n=e$ and $e\cdot\{j^2\}$ for $Y\to Y_e$.

*Proof.* (b) Since $e(M)\neq0$, $h$ is torsion in $H_1$. Cone-point generators are torsion too, so $H^1(M;\mathbb Z)=H^1(|B|;\mathbb Z)$ via the projection $\pi\colon M\to|B|$. For $a=\pi^*a'$ and $b=\pi^*b'$ we have $a\smile b=\sigma(a',b')\,\pi^*[\mathrm{pt}]^*$, where $\sigma$ is the intersection form of $|B|$ and $\mathrm{PD}(\pi^*[\mathrm{pt}]^*)=[h]$. So $a\wedge b\in E_e$ iff $\tau_M\mid e\,\sigma(a',b')$.

For $Q_M$, take an $S^1$-invariant connection form $\theta$ with regular-fibre integral $1$ and $d\theta=\pi^*\kappa$, where $\kappa$ is an orbifold 2-form with $\int_B\kappa=-e(M)$ (orbifold Chern–Weil). We may take $\kappa=-e(M)\mathrm{vol}_B$ with $\int_B\mathrm{vol}_B=1$. Represent $a,b$ by basic forms $\pi^*\alpha',\pi^*\beta'$ and write $\alpha'\wedge\beta'=\sigma\,\mathrm{vol}_B+d\mu$. Then $\gamma=-(\sigma/e(M))\theta+\pi^*\mu$ satisfies $d\gamma=\alpha\wedge\beta$. Expanding $\int\alpha\wedge\beta\wedge\gamma$: pulled-back 3-forms from $B$ vanish, and $\int\pi^*d\mu\wedge\theta=\int d(\pi^*\mu\wedge\theta)=0$, since $\pi^*\mu\wedge d\theta=\pi^*(\mu\wedge\kappa)=0$. This leaves $-\sigma^2/e(M)$. Normalising the sign with $M=Y_e$ (Cor. 1.1(c)) gives $Q_M(a\wedge b)=\sigma(a',b')^2/e(M)$. As $g\ge1$, $\sigma$ takes every integer value on decomposables, and Theorem 1 gives the formula. For $M_{g,n}$: $\tau=|n|$, so $s=(n/\gcd(n,e))j$.

(a) If $e(M)=0$ and the base is orientable, $M$ is finitely covered by $\Sigma_h\times S^1$ (or by $T^3$, or $S^2\times S^1$, where $b_1\le1$ or the case is $h=1$). A nonzero-degree map $M\to Y_e$ would give one from the cover. For $\Sigma_h\times S^1$ write $a=a'+\alpha\phi$, $b=b'+\beta\phi$ with $\phi$ dual to the fibre. Since $H^2$ is free, the lifting condition $a\smile b=0$ reads $\sigma(a',b')=0$ and $\beta a'-\alpha b'=0$. If $(\alpha,\beta)\neq0$ then $b$ is a multiple of $a$, so $a\wedge b=0$. Otherwise $a,b$ come from $\Sigma_h$, $\alpha\wedge\beta=\pi^*d\mu$ with $\gamma=\pi^*\mu$, and $I=\int\pi^*(\alpha'\wedge\beta'\wedge\mu)=0$. If the base is non-orientable, an orientation-reversing loop $x$ satisfies $xhx^{-1}=h^{-1}$. In the torsion-free nilpotent group $\pi_1(Y_e)$ an element conjugate to its inverse is trivial (induct along the upper central series), so $h\mapsto1$. The map then factors up to homotopy through $K(\pi_1^{orb}B,1)$, whose rational cohomology vanishes in degree 3 (the group is virtually a surface group). So the degree is $0$. Genus $0$ with $e(M)\neq0$ gives $H^1=0$. ∎

These formulas agree with, and for these targets may already follow from, the circle-bundle computations of Neofytidis–Sun–Tian–Wang–Wang (arXiv 2505.16285) and the self-degree theorem of Sun–Wang–Wu–Zheng (arXiv 0810.1801). The proof here is independent and covers all maps.

## 6. Geometric sources: hyperbolic pieces are the only source of undecidability

**Theorem 6.** Let $M=M_1\#\cdots\# M_r$, where each $M_i$ is Seifert fibred or a Sol manifold. Then $D(M,Y_e)=\{\sum_i C_ij_i^2: j_i\in\mathbb Z\}$ with computable integers $C_i$. "$d\in D(M,Y_e)$" is decidable uniformly; it is in P when $r=1$.

*Proof.* $Y_e$ is aspherical, so maps from a connected sum factor up to homotopy through the wedge, and $D(\#M_i,Y_e)=\sum_iD(M_i,Y_e)$ (as in Peng's Lemma 5.1). Sol manifolds have $b_1\le1$: for a torus bundle with Anosov monodromy $A$, $b_1=1+\dim\ker(A-I)=1$, and Sol semi-bundles have $b_1=0$. So they contribute $\{0\}$. Seifert summands contribute $\{C_ij^2\}$ by Theorem 5. The prime decomposition, the geometric type and the Seifert invariants are computable (normal surface theory; the recognition algorithms recorded by Kuperberg, arXiv 1508.06720). Representation of $d$ by a diagonal integral quadratic form is decidable (Siegel). ∎

Combined with Peng's Theorem 1.3 (closed hyperbolic sources realise every square-closed c.e. set): **among prime geometric sources, the degree problem into $Y_e$ is decidable for every non-hyperbolic geometry and c.e.-complete for hyperbolic sources.** Graph manifolds (non-geometric, with Seifert pieces) remain open. By Theorem 3, hyperbolic sources with $b_1\le3$ are still decidable. So undecidability needs both hyperbolicity (or surgery) and large $b_1$.

## 7. Existence of a nonzero degree is Hilbert's tenth problem over $\mathbb Q$

**Theorem 7.** The set $\{M: D(M,Y_e)\neq\{0\}\}$, for any fixed $e\ge1$ and also restricted to closed hyperbolic $M$, is many-one equivalent to the set of polynomial systems over $\mathbb Z$ that have a rational solution.

*Proof.* (≤) By Theorem 1, $D\neq\{0\}$ iff there are $a,b\in V$ with $a\wedge b\in E_e$ and $Q_M(a\wedge b)\neq0$. Over $\mathbb Q$ this is the existential sentence $\exists a,b\in\mathbb Q^{b_1},w\in\mathbb Q:\ \iota_{a\wedge b}\Phi=0\wedge wQ_M(a\wedge b)=1$. A rational solution scaled by $N$ (a common denominator times the exponent of $\mathrm{Tor}\,H^2$) gives an integral pair in $E_e$ with value $N^2Q_M\neq0$. The data $\Phi,Q_M$ are computable (Prop. 2).

(≥) Put a system over $\mathbb Q$ into Peng's normal form, which preserves rational solvability. Apply his Lemma 4.1 and Prop. 3.2 with the single pair $(r,s)$, sign $+$; the degree is $k^2$. A nonzero degree forces $k\neq0$, and Lemma 4.1(2) then gives a rational solution. Conversely, from a rational solution $t$ with common denominator $g$, the columns $w_r=(g,0)$, $w_s=(0,g)$, $w_{p_i}=t_iw_r$, $w_{q_i}=t_iw_s$ are integral and satisfy (axes), (linear) and (mult) with $k=g^2$. So $g^4\in D$. Peng's Lemma 2.2 makes the source hyperbolic. ∎

So the undecidability of "$D(M,Y)\neq\{0\}$" holds by Bhargava–Burungale ($\mathbb Z$ is Diophantine in $\mathbb Q$, arXiv 2611.16130), and any proof of it would also prove that theorem's consequence that H10($\mathbb Q$) is undecidable. Peng's classical DPRM constructions (Theorems 1.1, 1.2) cannot reach this question, because they see only squarefree or unit degrees.

**Theorem 7.1.** For $b_1(M)\le5$, "$D(M,Y_e)\neq\{0\}$" is decidable in polynomial time.

*Proof.* Only the rational variety $Z_M=\{\omega\in\mathrm{Dec}_{\mathbb Q}:\iota_\omega\Phi=0\}$ matters. The question is whether the quadratic $Q_M$ vanishes on $Z_M(\mathbb Q)$. It suffices to show that every irreducible component of $Z_M$ is rational with dense rational points; then the test is ideal membership in a fixed number of variables.
- $b\le3$: $Z_M$ is $\Lambda^2$ or $0$.
- $b=4$: $Z_M$ is the Klein quadric cone (rational) if $\Phi=0$, and the linear space $\varphi_0\wedge V$ otherwise.
- $b=5$: write $\Phi(x,y,z)=\mathrm{vol}(\varphi\wedge x\wedge y\wedge z)$ with $\varphi\in\Lambda^2\mathbb Q^5$. Over $\mathbb Q$, $\varphi$ is determined up to $GL_5(\mathbb Q)$ by its rank $0$, $2$ or $4$.
  - Rank $0$: $Z_M$ is the cone over $G(2,5)$.
  - Rank $2$, $\varphi=f_1\wedge f_2$: $Z_M=\{\Pi:\Pi\cap\langle f_1,f_2\rangle\neq0\}$, an irreducible rational Schubert variety.
  - Rank $4$ with support $W$: write $V=W\oplus\mathbb Qf_5$. A plane not contained in $W$ has a basis $a\in W$, $b=b_W+\beta f_5$. The $\Lambda^3W\wedge f_5$-component of $\varphi\wedge a\wedge b$ is $\beta\,\varphi\wedge a\wedge f_5$, and $\varphi\wedge\cdot\colon W\to\Lambda^3W$ is injective (Lefschetz), so $\beta=0$. Hence $Z_M$ is the cone over the Lagrangian Grassmannian of the symplectic form $s(a,b)=\varphi\wedge a\wedge b$ on $W$, a smooth quadric threefold with rational points. ∎

## 8. Complexity

- **8.1** $b_1\le2$ and Seifert sources: P (Theorem 3(b), Theorem 5, Prop. 2; for Seifert sources, given the Seifert invariants).
- **8.2** $b_1=3$: the problem is representation of $d$ by an integral ternary form on a finite-index sublattice. If $eQ_M$ is definite, a witness has $|x|^2\le d/\lambda_{\min}$, so the problem is in NP. If indefinite of rank 3, it is in NP modulo the polynomial small-solution bound for inhomogeneous quadratic equations in $\ge3$ variables (Dietmann, Proc. LMS 2003, as we recall the statement). If of rank $\le2$, it is in NP by Lagarias' succinct certificates for binary quadratic equations.
- **8.3** *Hardness in a surgery-data model.* Present sources by Peng-type surgery data in binary: $(L,\Phi,(\epsilon_j,e_j',u_j,v_j))$, with summands $\pm Y_{e_j'}$ imposing the congruences $e_j'\mid\omega(u_j\wedge v_j)$ for target $Y$, and paired $\pm Y_{e_j'}$ summands cancelling their contribution to $Q$. In this model $b_1=3$ realises every definite ternary form on every finite-index sublattice. The problem SUM OF TWO SQUARES WITH RESIDUES ($n=x^2+y^2$, $x\equiv r_1$, $y\equiv r_2\bmod 2^k$) maps to the lattice $\{(x,y,z):x\equiv r_1z,\ y\equiv r_2z\bmod 2^k\}$ with form $x^2+y^2+Nz^2$ and target $n+N$, where $N\ge n$ and $N\equiv1-n\pmod{4^k}$. This forces $z=\pm1$. Hence the $b_1=3$ problem in this model is NP-complete under Las Vegas reductions. Status: CONDITIONAL on ERH, through Result 1 of [BinaryQuadraticEquationsNPHardForEveryDiscriminantType](../BinaryQuadraticEquationsNPHardForEveryDiscriminantType/).
- **8.4** *Triangulation model.* Peng's construction is polynomial in the unary size of the coefficients. Realising large coefficients or large torsion by polynomial-size triangulations with fixed $b_1$ is OPEN, so NP-hardness for fixed $b_1$ in the triangulation model is OPEN. For unbounded $b_1$ the problem is c.e.-complete (Peng) and in particular NP-hard.

## Open questions

1. Is BQ4 decidable? Equivalently (Theorem 4): is the degree problem into $Y$ decidable for torsion-free sources with $b_1=4$? This would place $\beta$ at $\ge5$.
2. Find $\beta$ exactly, and $\beta'$ (first $b_1$ at which "$D\ne\{0\}$" is undecidable). For $b_1=6,7,8$ the 3-forms have finitely many orbits over $\mathbb C$, and over $\mathbb Q$ they are classified by étale algebras. We conjecture that "$D\ne\{0\}$" is decidable for $b_1\le8$. An explicit upper bound for $\beta'$ follows from a fixed polynomial defining $\mathbb Z$ in $\mathbb Q$ through Peng's count $b_1=2+2\nu+(\text{number of equations})$. Compare [UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns](../UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns/) for small rational universal families.
3. Graph-manifold sources: is the degree problem decidable? Which pairs $(\Phi,Q_M)$ occur?
4. NP-hardness for fixed $b_1=3$ with triangulation input (8.4).
5. In Peng's paper: no gaps found. The two cited inputs we did not re-check are the hyperbolic homology-cobordism existence (Cochran–Masters, Auckly–Kim–Melvin–Ruberman) and the gluing lemma of Sun–Wang–Wu–Zheng. A.4 gives an independent argument for the latter.

## Credits

- X. Peng, *Mapping degrees to the Heisenberg manifold and undecidability of three-manifold domination*, Hexagon [2612.03117](https://hexagonmath.org/2612.03117v1) (CC BY 4.0). All of Peng's theorems, lemmas and constructions are his. They are used here as cited.
- M. Bhargava, A. Burungale, *A Diophantine definition of $\mathbb Z$ in $\mathbb Q$*, arXiv 2611.16130.
- C. L. Siegel (decidability of single quadratic Diophantine equations); F. Grunewald, D. Segal.
- D. Sullivan (realisation of triple forms; rational PL forms); H. Whitney; D. Arnold, R. Falk, R. Winther (polynomial-form complexes).
- J.-L. Colliot-Thélène, F. Xu (integral points on quadrics, cited for a heuristic only).
- R. Dietmann (small solutions of quadratic equations); J. Lagarias (succinct certificates for binary quadratic equations); K. Manders, L. Adleman.
- H. Sun, S. Wang, J. Wu, H. Zheng (self-mapping degrees, gluing lemma); C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang (circle bundles); P. Derbez, H. Sun, S. Wang; Y. Liu; S. Wang; G. Kuperberg; E. Moise; T. Cochran, J. Masters; D. Auckly, H. J. Kim, P. Melvin, D. Ruberman.
- Related MathProofs packages: [CupProductGatesOnThreeManifolds](../CupProductGatesOnThreeManifolds/), [QuadraticSystemsInThreeUnknownsAreDecidable](../QuadraticSystemsInThreeUnknownsAreDecidable/), [QuadraticSystemsInFourUnknownsThreeHardCores](../QuadraticSystemsInFourUnknownsThreeHardCores/), [NilmanifoldTargetsAndTheDegreeSetZLeqOne](../NilmanifoldTargetsAndTheDegreeSetZLeqOne/) (the analogous polynomial-in-matrix degree formula for free nilpotent sources), [HeisenbergThreeManifoldSurjection](../HeisenbergThreeManifoldSurjection/) (the same cup-form reduction mod $p$), [FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori](../FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori/), [BinaryQuadraticEquationsNPHardForEveryDiscriminantType](../BinaryQuadraticEquationsNPHardForEveryDiscriminantType/), [UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns](../UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns/).

We did not find Theorem 1 (the helicity normal form) stated in the literature we consulted. It may be known to specialists in some form.
