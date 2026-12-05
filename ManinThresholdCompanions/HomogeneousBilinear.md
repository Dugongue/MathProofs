# Homogeneous bilinear systems and finiteness of solution sets

**Status.** Written informal proofs, not independently audited. Undecidability statements in §§1–6 are conditional on Hilbert's tenth problem over the relevant field; the $\Sigma^0_2$-completeness statement in §7 is conditional on finite-fold Diophantine representations.

**Hypotheses used.**
- (H$_\mathbb Q$): Hilbert's tenth problem over $\mathbb Q$ is undecidable. Under (BB), the claim of Bhargava and Burungale that $\mathbb Z$ is Diophantine in $\mathbb Q$, it is $\Sigma^0_1$-complete.
- (H$_K$): $\mathbb Z$ is Diophantine in the number field $K$ (so $\mathrm{HTP}(K)$ is undecidable).
- (H$_{\mathrm{ff}}$): every c.e. set has a finite-fold Diophantine representation (Matiyasevich's open problem).

The inhomogeneous problem (Manin's Conjecture 7.2) is proved in [BilinearDiophantineUndecidability/PROOF.md](https://github.com/Dugongue/MathProofs/blob/main/BilinearDiophantineUndecidability/PROOF.md) and [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md): for every nonzero integral $B$, solvability of $\sum a_{ij}B(u_i,v_j)=c_q$ is $\Sigma^0_1$-complete, unconditionally. This file asks what happens when all right sides are $0$.

## 1. Definitions

Let $B:\mathbb Z^m\times\mathbb Z^n\to\mathbb Z^r$ be bilinear. A *homogeneous system* is a finite set of rows $\sum_kc_kB(x_{\alpha_k},y_{\beta_k})=0$ with $c_k\in\mathbb Z$; left unknowns $x_\alpha$ range over $\mathbb Z^m$, right unknowns $y_\beta$ over $\mathbb Z^n$.
- **$\mathrm{HB}(B)$** (designated version): input a homogeneous system and sets $D_L,D_R$ of designated unknowns. Is there a solution with $x_\alpha\neq0$ for $\alpha\in D_L$ and $y_\beta\neq0$ for $\beta\in D_R$?
- **$\mathrm{PB}(B)$** (biprojective version): input a homogeneous system. Is there a solution with the whole left tuple $(x_\alpha)\neq0$ and the whole right tuple $(y_\beta)\neq0$?
- $B$ is *isotropic* if $B(u,v)=0$ for some nonzero $u\in\mathbb Q^m$, $v\in\mathbb Q^n$, and *anisotropic* otherwise.
- For an order $\mathcal O$ in a finite-dimensional division algebra $D$ over $\mathbb Q$, $B_{\mathcal O}$ is multiplication $\mathcal O\times\mathcal O\to\mathcal O$, read as a $\mathbb Z$-bilinear map on $\mathbb Z^d$. This covers $B_K$ for $\mathcal O=\mathcal O_K$ and $I_1$ (multiplication on $\mathbb Z$) for $\mathcal O=\mathbb Z$.
- $\mathrm{HTP}_\mathbb Z(D)$: finite systems of noncommutative polynomial equations with $\mathbb Z$ coefficients having a solution in $D$. For a number field $K$, $\mathrm{HTP}_\mathbb Z(K)\equiv_m\mathrm{HTP}(K)$ with $\mathcal O_K$ coefficients: adjoin $\theta$ with $K=\mathbb Q(\theta)$ together with its minimal-polynomial equation; any root $\theta'\in K$ gives an automorphism $\theta\mapsto\theta'$, so solvability does not depend on the root.
- $\mathrm{PROJ}_\mathbb Z(K)$, $\mathrm{QPROJ}_\mathbb Z(K)$: finite systems of integral homogeneous polynomials, respectively quadratic forms, with a common nontrivial zero in $K$.

*Bihomogeneity.* Every row is bihomogeneous of bidegree $(1,1)$, so a solution over $\mathbb Q$, $K$ or $D$ can be scaled on the left by one integer and on the right by another until all unknowns are integral, without changing zero patterns. Hence every problem below may be read over $\mathbb Q$, $K$ or $D$.

## 2. Isotropic maps are trivial

**Proposition 1.** If $B$ is isotropic, every instance of $\mathrm{HB}(B)$ and of $\mathrm{PB}(B)$ is solvable.

*Proof.* Take nonzero integral $u,v$ with $B(u,v)=0$. Set every left unknown to $u$ and every right unknown to $v$. Each row becomes $(\sum c_k)B(u,v)=0$, and every unknown is nonzero. $\square$

**Corollary.** A scalar form $B(u,v)=u^TMv$ ($r=1$) is anisotropic iff $m=n=1$, that is $B=d\cdot I_1$. (If $m\ge2$, for any $v\neq0$ the functional $u\mapsto u^TMv$ has a nonzero kernel; $n\ge2$ is symmetric.) Moreover $\mathrm{HB}(dI_1)=\mathrm{HB}(I_1)$ and $\mathrm{PB}(dI_1)=\mathrm{PB}(I_1)$, since $d$ divides every row out.

So among scalar forms only $d\cdot I_1$ gives a nontrivial homogeneous problem; every other form, including every degenerate one, is trivial. The interesting maps are the anisotropic ones, those with $B_\mathbb Q$ free of zero divisors, and the main examples are multiplications of division algebras.

## 3. The designated version

**Theorem 2.** Let $\mathcal O$ be an order in a division algebra $D$ over $\mathbb Q$, with centre $F=Z(D)$.
1. $\mathrm{HB}(B_{\mathcal O})\equiv_m\mathrm{HTP}_\mathbb Z(D)$.
2. Every instance of $\mathrm{HTP}_\mathbb Z(D)$ maps to a system in which every row has at most three terms, every coefficient is $\pm1$, and only two unknowns, $x_0$ and $y_0$, are designated.
3. $\mathrm{HTP}_\mathbb Z(F)\le_m\mathrm{HB}(B_{\mathcal O})\le_m\mathrm{HTP}(\mathbb Q)$.

In particular $\mathrm{HB}(I_1)\equiv_m\mathrm{HTP}(\mathbb Q)$; $\mathrm{HB}(B_K)\equiv_m\mathrm{HTP}_\mathbb Z(K)$ for every number field $K$; and $\mathrm{HTP}(\mathbb Q)\le_m\mathrm{HB}(B_{\mathcal O})$ for an order in a quaternion division algebra over $\mathbb Q$.

**Status.** Proved. $\mathrm{HB}(I_1)$ and $\mathrm{HB}(B_K)$ are undecidable under (H$_\mathbb Q$), respectively (H$_K$), and $\mathrm{HB}(I_1)$ is $\Sigma^0_1$-complete under (BB). For $I_1$ the equivalence is close to a tautology, since designating a nonzero unknown amounts to choosing an affine chart.

*Proof of $\mathrm{HTP}_\mathbb Z(D)\le_m\mathrm{HB}(B_{\mathcal O})$.* Rewrite a system in gates over variables $X_r$: $X_c=X_a+X_b$; $X_c=X_aX_b$ (in this order); $X_a=1$; $X_a=X_b$. Subtraction is a sum gate read backwards, and integer constants are built from $1$; the rewriting is linear in size. Take left unknowns $x_0$ and $L_r$, right unknowns $y_0$ and $R_r$, one pair for each variable $r$; only $x_0,y_0$ are designated. Write $ab$ for $B_{\mathcal O}(a,b)$. The rows are:
- copy, one per $r$: $L_ry_0-x_0R_r=0$;
- sum gate: $L_cy_0-L_ay_0-L_by_0=0$;
- product gate: $L_aR_b-L_cy_0=0$;
- one gate: $L_ay_0-x_0y_0=0$;
- equality gate: $L_ay_0-L_by_0=0$.

*Soundness.* Take a solution over $D$ with $x_0,y_0\neq0$ and put $s_r=x_0^{-1}L_r$. The copy row gives $R_r=x_0^{-1}L_ry_0$. Product gate: $L_ax_0^{-1}L_by_0=L_cy_0$; cancel $y_0$ on the right to get $L_ax_0^{-1}L_b=L_c$, that is $x_0s_as_b=x_0s_c$, so $s_as_b=s_c$. Sum gate: $s_c=s_a+s_b$. One gate: $s_a=1$. Equality gate: $s_a=s_b$. Every cancellation uses only that $D$ has no zero divisors. So $(s_r)$ solves the gate system in $D$.

*Completeness.* Given a solution $s\in D$, choose an integer $N\ge1$ with $Ns_r\in\mathcal O$ for all $r$. Put $x_0=y_0=N$ and $L_r=R_r=Ns_r$. Since $N$ is central, every row reduces to $N^2$ times a gate identity.

*Proof of $\mathrm{HB}(B_{\mathcal O})\le_m\mathrm{HTP}_\mathbb Z(D)\le_m\mathrm{HTP}(\mathbb Q)$.* Read the system over $D$ by bihomogeneity; "$x_\alpha\neq0$" holds iff $\exists t$ with $tx_\alpha=1$. Write $D$ in coordinates over $\mathbb Q$; a $\mathbb Z$-coefficient system in $D$ becomes a $\mathbb Q$-system with $\mathbb Z$ coefficients after clearing denominators of the structure constants. Over $\mathbb Q$ a finite conjunction of equations is one sum of squares.

*Proof of $\mathrm{HTP}_\mathbb Z(F)\le_m\mathrm{HTP}_\mathbb Z(D)$.* Fix a $\mathbb Q$-basis $b_1=1,b_2,\dots,b_k$ of $D$ with structure constants $b_ib_j=\sum c_{ijl}b_l$. Add unknowns $e_1,\dots,e_k$ with the equations $Ne_ie_j=\sum Nc_{ijl}e_l$ and $e_1=1$, where $N$ clears denominators. Any solution defines a unital $\mathbb Q$-algebra map $D\to D$, $b_i\mapsto e_i$; $D$ is simple and the map is nonzero, so it is injective and, by dimension, an automorphism. Hence "$ze_i=e_iz$ for all $i$" says exactly that $z\in F$. Add these equations for each unknown of an $F$-system. For $K=\mathbb Q$, $\mathrm{HTP}_\mathbb Z(\mathbb Q)=\mathrm{HTP}(\mathbb Q)$; for a quaternion $D$ the centre is $\mathbb Q$. $\square$

## 4. The biprojective version

**Theorem 3.** Let $K$ be a number field.
1. $\mathrm{PB}(B_K)\equiv_m\mathrm{QPROJ}_\mathbb Z(K)\equiv_m\mathrm{PROJ}_\mathbb Z(K)$.
2. If $K$ has a real place, these are $\equiv_m\mathrm{HTP}_\mathbb Z(K)$. In particular $\mathrm{PB}(I_1)\equiv_m\mathrm{HTP}(\mathbb Q)$.
3. If $K$ is totally imaginary, the same equivalence holds, by a different device that is not proved here.

**Status.** (1) and (2) proved; (2) uses Siegel's four-square theorem for totally positive elements when $K\neq\mathbb Q$ (not reread in the source). (3) by citation: [HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md](https://github.com/Dugongue/MathProofs/blob/main/HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md), §1 (every global field of characteristic $\neq2$), and Poonen, J. Eur. Math. Soc. 11 (2009); not rechecked here. An earlier version of this file listed (3) as open; that was an oversight.

*Proof of $\mathrm{QPROJ}_\mathbb Z(K)\le_m\mathrm{PB}(B_K)$.* Let $Q_1,\dots,Q_s$ be quadratic forms in $X_0,\dots,X_N$. Take left unknowns $x_0,\dots,x_N$ and right unknowns $y_0,\dots,y_N$ in $\mathcal O_K$, with rows
- proportionality: $x_\alpha y_\beta-x_\beta y_\alpha=0$ for all $\alpha<\beta$ (two terms, $\pm1$);
- for each $l$: $\sum_{\alpha\le\beta}q^l_{\alpha\beta}x_\alpha y_\beta=0$.

If $x\neq0$ and $y\neq0$, the proportionality rows say $x\wedge y=0$, so $y=\mu x$ with $\mu\in K^*$, and the $l$-th row equals $\mu Q_l(x)$. So solutions are exactly the nontrivial common zeros; for the converse take $y=x$.

*Proof of $\mathrm{PB}(B_K)\le_m\mathrm{QPROJ}_\mathbb Z(K)$.* Apply the Segre map $w_{\alpha\beta}=x_\alpha y_\beta$. Its image is cut out by the binomial quadrics $w_{\alpha\beta}w_{\gamma\delta}-w_{\alpha\delta}w_{\gamma\beta}$, and the rows become linear in $w$. A nonzero $K$-point of the Segre cone has the form $x\otimes y$ with $x,y\neq0$, since the Segre map is an isomorphism onto its image defined over $\mathbb Q$, as with the Veronese map in Lemma 1.2 of [ProjectivePointsAndFiniteness.md](ProjectivePointsAndFiniteness.md). Then, as in the last step of that lemma, solve the linear forms over $\mathbb Q$ (the kernel over $K$ of an integral matrix is the $\mathbb Q$-kernel tensored with $K$) and substitute an integral basis.

$\mathrm{PROJ}_\mathbb Z(K)\equiv_m\mathrm{QPROJ}_\mathbb Z(K)$ follows from Lemma 1.2 of [ProjectivePointsAndFiniteness.md](ProjectivePointsAndFiniteness.md), which works verbatim over any field given the observation on kernels. $\mathrm{PROJ}_\mathbb Z(K)\le_m\mathrm{HTP}_\mathbb Z(K)$: "some coordinate is $1$" is a finite disjunction, and over a field a finite disjunction is a product equation in disjoint variables.

*Proof of (2): $\mathrm{HTP}_\mathbb Z(K)\le_m\mathrm{PROJ}_\mathbb Z(K)$ when $K$ has a real place.* This is Lemma 1.1 of [ProjectivePointsAndFiniteness.md](ProjectivePointsAndFiniteness.md) carried over to $K$.
- Reduce a system to one equation $f=0$, $f\in\mathbb Z[x_1,\dots,x_n]$. Over a field with a real place the sum of squares works, because $\sum g_i^2=0$ forces every $g_i=0$ at the real embedding.
- Pick a prime $c$ with $\sqrt c\notin K$. One exists since $K$ has finitely many quadratic subfields, and it is computable by testing whether $X^2-c$ factors over $K$.
- Let $V$ be defined by (E1) $F(a,1-cz^2)=0$ and (E2) $\sum a_i^2+z^2+\sum_{k\le4}s_k^2=1$, where $F(a,b)=b^Df(a/b)$.
- If $(a,z,s)\in V(K)$, then $b=1-cz^2\neq0$ because $\sqrt c\notin K$, so $f(a/b)=0$.
- Conversely let $f(x)=0$ with $x\in K^n$. Choose a rational $z$ near $1/\sqrt c$ with $z^2<3/4$ and $0<|b|<(2\max_\sigma|\sigma(x)|+1)^{-1}$, $\sigma$ running over the real embeddings, and put $a=bx$. Then $1-\sum a_i^2-z^2$ is totally positive, hence a sum of four squares in $K$ by Siegel's theorem (Siegel 1921, the Hilbert–Landau problem; not reread in the source). So the $s_k$ exist.
- Homogenise with $X_0$. If $X_0=0$, (E2) gives $\sum a^2+z^2+\sum s^2=0$ in $K$, which at a real embedding forces every coordinate to be $0$. So the nontrivial zeros of the homogenised pair are exactly $V(K)$ up to scaling. This is the only use of the real place.

*(3).* Over a totally imaginary $K$ every quadratic form in at least $5$ variables is isotropic: there is no real place, and $p$-adic forms in at least $5$ variables are isotropic (Hasse–Minkowski). So the bounding-quadric device of (2) has no globally anisotropic form to use. The cited reduction instead uses a quaternary form anisotropic at one chosen place together with a denominator kept small at finitely many places. $\square$

*Tests* ($\mathrm{PB}(I_1)$, quadric encoding of (1)).
- $x^2+y^2=0$: rows $x_0y_1-x_1y_0=0$, $x_0y_0+x_1y_1=0$. Then $y=\mu x$ and $\mu(x_0^2+x_1^2)=0$, forcing $x=0$. Unsolvable, correctly.
- $x^2+y^2=3z^2$: unsolvable; a primitive integer zero gives $3\mid x^2+y^2$, hence $3\mid x,y$, then $3\mid z$. This matches the absence of rational points on the conic.
- $x^2+y^2=2z^2$: solvable, $x=y=(1,1,1)$.
- The single row $x_1y_1=0$ with $x_1,y_1$ designated is unsolvable because $I_1$ is anisotropic; for the inner product on $\mathbb Z^2$ it is solvable via $u=(1,0)$, $v=(0,1)$, matching Proposition 1.

## 5. Two terms are decidable

**Theorem 4.** For $B_K$, including $I_1$, the problems $\mathrm{HB}$ and $\mathrm{PB}$ restricted to rows with at most two terms are decidable, for arbitrary integer coefficients.

*Proof.*
1. Combine like terms and work over $K$ by bihomogeneity.
2. Guess the zero set $Z$ of unknowns (finitely many choices, subject to the designation or nonzero-tuple constraint). Under $Z$: a one-term row $c\,xy=0$ needs $x\in Z$ or $y\in Z$; a two-term row with exactly one product vanishing is violated, since $K$ is a domain; a two-term row with both products vanishing holds.
3. Each remaining row $c_1x_ay_b+c_2x_cy_d=0$, with all four unknowns nonzero, is the multiplicative equation $x_ay_bx_c^{-1}y_d^{-1}=-c_2/c_1\in\mathbb Q^*$.
4. Writing $K^*$ additively, the system is $Au=\gamma$ with $A\in\mathbb Z^{J\times M}$, $u\in(K^*)^M$, $\gamma\in(\mathbb Q^*)^J$.
5. Take the Smith form $A=P\,\mathrm{diag}(d_1,\dots,d_k,0,\dots)\,Q$ with $P,Q$ unimodular. Since $Q$ permutes $(K^*)^M$, solvability is equivalent to: $(P^{-1}\gamma)_j$ is a $d_j$-th power in $K$ for $j\le k$, and $(P^{-1}\gamma)_j=1$ for $j>k$.
6. Testing $d$-th powers in $K$ is decidable by factoring $X^d-g$ over $K$. $\square$

## 6. The contrast with the inhomogeneous problem

| | inhomogeneous (Manin's Q-BLIN) | homogeneous $\mathrm{HB}(B)$ |
|---|---|---|
| arithmetic | of the type of $\mathrm{HTP}(\mathbb Z)$: $\Sigma^0_1$-complete whenever the value module is infinite (unconditional, via Koymans–Pagano) | of the type of $\mathrm{HTP}$ over a field: $\equiv\mathrm{HTP}_\mathbb Z(K)$ for $B_K$ (Theorem 2); at least $\mathrm{HTP}_\mathbb Z(Z(D))$ for division algebras |
| decidable side | finite value module; one term per row for $I_1$ | every isotropic $B$ (trivially "yes", Proposition 1); two-term systems for $B_K$ (Theorem 4) |
| undecidability | unconditional | conditional on (H$_\mathbb Q$), or on (H$_K$) |

Term thresholds: for the homogeneous problem two terms are decidable (Theorem 4) and three terms with coefficients $\pm1$ are $\equiv\mathrm{HTP}_\mathbb Z(K)$ (Theorem 2). For the inhomogeneous problem with $I_1$, one term is decidable (an elementary remark, also in the unpublished companion manuscript) and two terms with coefficients $\pm1$ are already $\Sigma^0_1$-complete ([PortfolioTop30/ManinExtensions.md](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/ManinExtensions.md), §3). The homogeneous threshold sits exactly one term higher: $(2,3)$ against $(1,2)$.

**General anisotropic $B$ (sketch, not a result).** $B_\mathbb Q$ is then a nonsingular bilinear map without zero divisors. A homogeneous frame $(x_0,y_0)$ can be normalised only up to similitudes $B(Au,Dv)=\phi(B(u,v))$, not up to the isometry group, so frame rigidity does not transfer. The expected answer is that $\mathrm{HB}(B)$ is $\equiv_m$ a finite disjunction of $\mathrm{HTP}_\mathbb Z(L)$ over the residue fields $L$ of $C(B)\otimes\mathbb Q$, twisted by the Galois action induced by the similitudes. Proved bounds for every $B$: $\mathrm{HB}(B)\le_m\mathrm{HTP}(\mathbb Q)$ (coordinates, as in Theorem 2); $\mathrm{HB}(B)$ is trivial if $B$ is isotropic; Theorem 2 applies when $B$ is the multiplication of an order in a division algebra.

---

## 7. Finiteness of the solution set

**Setting.** For nonzero $B:\mathbb Z^m\times\mathbb Z^n\to\mathbb Z^p$, a *raw system* is a finite set of rows $\sum_ka_kB(x_{\alpha_k},y_{\beta_k})=c$ with integer coefficients, integer vector right sides and declared unknowns $x_1,\dots,x_N\in\mathbb Z^m$, $y_1,\dots,y_{N'}\in\mathbb Z^n$. $\mathrm{FIN}(B)$ is the set of raw systems with finitely many integral solutions (unsolvable systems included), and $\mathrm{FIN}_\mathbb Z$ the set of finite systems of integer polynomial equations with finitely many integer solutions. The isometry group is
$$\mathrm{Aut}(B)=\{(A,D)\in GL(U)\times GL(V):B(Au,Dv)=B(u,v)\ \forall u,v\},$$
which acts on the solutions of every raw system. $C(B)$ is the centre of the adjoint ring $\{(L,R):B(Lu,v)=B(u,Rv)\}$, as in Step 3 of [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md).

**Theorem 5.**
(a) Suppose $B$ is degenerate, or nondegenerate with $\mathrm{Aut}(B)$ infinite. Then a raw system $S$ has finitely many solutions iff $S$ is unsolvable, or $S$ has no unknowns and all its rows read $0=0$. Consequently $\mathrm{FIN}(B)$ is $\Pi^0_1$-complete.
(b) Suppose $B$ is nondegenerate, $\mathrm{Aut}(B)$ is finite, and there is a ring homomorphism $C(B)\to\mathbb Z$ (a condition decidable from $B$; this decidability is an input from the unpublished companion manuscript). Then $\mathrm{FIN}(B)\equiv_m\mathrm{FIN}_\mathbb Z$.
(c) If $B$ is nondegenerate with $\mathrm{Aut}(B)$ finite, then $C(B)$ is reduced, every residue field of $C(B)_\mathbb Q$ is $\mathbb Q$ or imaginary quadratic, and $\mathrm{FIN}(B)\le_m\mathrm{FIN}_\mathbb Z$.

**Status.** (a), (b), (c) proved as stated. (a) uses the inhomogeneous undecidability theorem, hence Koymans–Pagano in general; for forms ($p=1$), and whenever $C(B)\to\mathbb Z$ exists, only the Davis–Putnam–Robinson–Matiyasevich theorem is needed. $\Sigma^0_2$-completeness of $\mathrm{FIN}_\mathbb Z$, hence of $\mathrm{FIN}(B)$ in case (b), is conditional on (H$_{\mathrm{ff}}$); unconditionally $\mathrm{FIN}_\mathbb Z$ is $\Pi^0_1$-hard and lies in $\Sigma^0_2$. In case (c) without a residue field $\mathbb Q$, $\Sigma^0_2$-hardness would need in addition a finite-fold Diophantine definition of $\mathbb Z$ in $\mathcal O_F$ for $F$ imaginary quadratic, open as far as we know.

*Proof of (a).* The problem is in $\Pi^0_1$ by the criterion, because solvability is c.e. It is $\Pi^0_1$-hard because the systems $S_n$ of the inhomogeneous theorem have unknowns, and $n$ lies in the halting set iff $S_n$ is solvable iff $S_n\notin\mathrm{FIN}(B)$.

Criterion, "if": clear. "Only if": let $S$ be solvable with at least one declared unknown. If $S$ has no left unknowns, then it has no terms, so its right unknowns appear in no row and are free ($n\ge1$ since $B\neq0$), giving infinitely many solutions; likewise with the sides exchanged. So assume both kinds occur, and let $\sigma=(x_i,y_j)$ be a solution. Put $X=\mathrm{span}(x_i)$, $Y=\mathrm{span}(y_j)$, $Y^\perp=\{u:B(u,Y)=0\}$, $X^\perp=\{v:B(X,v)=0\}$.
- (i) If $Y^\perp\neq0$, pick $u\neq0$ in it. Then $(x_1+tu,x_2,\dots,y)$ is a solution for every $t\in\mathbb Z$, since every row changes by $\sum_ka_kB(tu,y_{\beta(k)})=0$, and these are pairwise distinct. $X^\perp\neq0$ is symmetric. This covers degenerate $B$, since the radicals lie in $Y^\perp$ and $X^\perp$.
- (ii) Let $B$ be nondegenerate with $Y^\perp=0=X^\perp$, and let $(A,D)\in\mathrm{Aut}(B)$ fix $\sigma$. For any $u$ and any $y\in Y$, $B(Au-u,y)=B(Au,Dy)-B(u,y)=0$, so $Au-u\in Y^\perp=0$ and $A=1$; likewise $D=1$. So the stabiliser of $\sigma$ is trivial. Since $(A,D)\cdot\sigma$ is again a solution (each row is preserved termwise), the orbit of $\sigma$ is in bijection with the infinite group $\mathrm{Aut}(B)$. $\square$

*Proof of (b).* $\mathrm{FIN}(B)\le_m\mathrm{FIN}_\mathbb Z$: write each unknown in coordinates, which gives a polynomial system with the same solution set. For $\mathrm{FIN}_\mathbb Z\le_m\mathrm{FIN}(B)$ we need a reduction that is finite-to-one in a controlled way.
1. A polynomial system goes to a gate system over $(\mathbb Z,\{1\})$ whose auxiliary variables are uniquely determined, so solutions correspond bijectively. (The gate lemma with unique auxiliaries is an input from the companion manuscript.)
2. *Units of $C=C(B)$.* If $(P,Q)\in C$ is invertible, then $(P,Q^{-1})\in\mathrm{Aut}(B)$, because $B(Pu,Q^{-1}v)=B(u,QQ^{-1}v)$. So $C^\times$ embeds in $\mathrm{Aut}(B)$ and is finite. If $C$ had a nonzero nilpotent $\nu$, then $1+\nu$ would have infinite order in characteristic $0$. So $C$ is reduced, and $C_\mathbb Q=\mathbb Q\times C'$ for the factor singled out by $\phi:C\to\mathbb Z$. Let $e$ be the idempotent of the $\mathbb Q$ factor, and $N\ge1$ with $Ne\in C$. Then $\Lambda:=C\cap eC_\mathbb Q$ has rank one, $\Lambda=\mathbb Z\lambda$ with $\lambda=qe$, $q\in\mathbb Q_{>0}$; since $\lambda^2=q\lambda\in\Lambda$, $q$ is a positive integer.
3. *Encoding $\mathbb Z$ in $C$.* Represent $z$ by $Z_z:=z\lambda$. Membership $X\in\Lambda$ is the gate system $X\cdot(Ne)=N\cdot X$ ($N$-fold addition). The relations $z_c=z_a+z_b$ and $z_c=z_az_b$ become $Z_c=Z_a+Z_b$ and $q\cdot Z_c=Z_aZ_b$, and the constant $1$ becomes $X=\lambda$. Put $\lambda$ and $Ne$ into the generating set $\mathcal G$. All auxiliary variables are again unique (sums are unique, and $N$-fold additions are chains of sums). So the integer solutions of step 1 correspond bijectively to the $C$-solutions of a gate system $\Gamma$ over $(C,\mathcal G)$.
4. *Compile.* Compile $\Gamma$ into a raw system $\Gamma^\flat$ by the frame-and-centre construction (Steps 1–3 of [TopThirtyExtensions/Manin.md](https://github.com/Dugongue/MathProofs/blob/main/TopThirtyExtensions/Manin.md); the bookkeeping that every non-frame unknown is determined by the centre values is an input from the companion manuscript's compiler). Fix a solution of $\Gamma^\flat$. Its frame $(a,b)$ equals $(Ae,Df)$ for a unique $(A,D)\in\mathrm{Aut}(B)$: existence is the frame lemma, uniqueness holds because $e$ generates $U$. Applying $(A,D)^{-1}$ normalises the frame, and then all remaining unknowns are determined by the values $X_k\in C$. Hence $\#\mathrm{sol}(\Gamma^\flat)=|\mathrm{Aut}(B)|\cdot\#\mathrm{sol}(\Gamma)$, which is finite iff $\#\mathrm{sol}(\Gamma)$ is. $\square$

*Proof of (c).* Reducedness and finiteness of $C^\times$ were shown in (b). A reduced order with finite unit group has every residue field equal to $\mathbb Q$ or imaginary quadratic (Dirichlet's unit theorem). $\mathrm{FIN}(B)\le_m\mathrm{FIN}_\mathbb Z$ as in (b). $\square$

*Examples.*
- $p=1$, rank one ($B=d\,xy$): $\mathrm{Aut}=\{\pm1\}$, $C=\mathbb Z$; case (b), $\mathrm{FIN}(B)\equiv_m\mathrm{FIN}_\mathbb Z$.
- $p=1$, rank $k\ge2$, nondegenerate $D=\mathrm{diag}(d_1,\dots,d_k)$: $\mathrm{Aut}(B)$ contains $(A,D^{-1}A^{-T}D)$ for every $A\equiv I\bmod d_k$, an infinite congruence subgroup; case (a).
- $B_K$ with unit rank at least $1$: $\mathrm{Aut}$ contains $(\varepsilon,\varepsilon^{-1})$ for units $\varepsilon$; case (a).
- Degenerate $B$: case (a) through the radical. (Solutions are counted in $\mathbb Z^m\times\mathbb Z^n$, not in the radical quotient; this is why degenerate maps fall under (a).)

So for most bilinear maps (forms of rank at least two, all $B_K$ with $K$ neither $\mathbb Q$ nor imaginary quadratic, all degenerate maps) finiteness collapses to co-solvability, while for rank-one forms it is the full Diophantine finiteness problem.

---

## 8. Minor remarks

- **Pathwidth on the finite side.** The trichotomy (value module zero / finite nonzero / infinite gives trivial / NP-complete / undecidable) is already in [Top10CrossoverProofs/BilinearComplexityTrichotomy.md](https://github.com/Dugongue/MathProofs/blob/main/Top10CrossoverProofs/BilinearComplexityTrichotomy.md); one can add that on the finite nonzero side, for each fixed $w$, systems whose primal graph has pathwidth at most $w$ are solvable in polynomial time (dynamic programming over a path decomposition, found in linear time by Bodlaender's algorithm), whereas on the infinite side bounded pathwidth does not help.
- **One term per row.** With a single term $\pm B(x,y)=c$ per row, the problem is $\Sigma^0_1$-complete for scalar forms of rank at least $3$ with arbitrary invariant factors (extending Shitov's rank-$3$ integer matrix completion, arXiv:1611.01559), and decidable for multiplication on $\mathcal O_K$ and for rank-one forms.
