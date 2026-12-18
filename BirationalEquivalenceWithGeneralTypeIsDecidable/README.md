# Birational equivalence with a variety of general type is decidable; curves reduce to genus-one rational points

**Status:** informal, for review; not independently audited. Item 1 is best read as folklore made precise. The headline question (undecidability of birational or derived equivalence over Q) remains OPEN.

## Headline

Birational equivalence is **decidable** whenever one of the two varieties is of general type. This holds over any number field and over $\overline{\mathbb Q}$, with no promise on the second variety. The algorithm halts exactly when the first variety is of general type. It uses the pluricanonical map and needs neither finite generation of the canonical ring nor minimal models (Theorem 1). Consequently derived equivalence with a canonically polarized variety, or with a surface of general type, is decidable (Theorem 2). In dimension one the whole problem comes down to one arithmetic question. Over a number field, birational equivalence of curves and derived equivalence of curves are each Turing-equivalent to deciding whether a genus-one curve has a rational point. Both problems are therefore decidable if Tate–Shafarevich groups are finite, and their hardness persists in every dimension (Theorem 3).

So any undecidability of birational or derived equivalence (Direction 2) has to live in Kodaira dimension $<\dim X$. In dimension one it is exactly the genus-one rational-point problem.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over a computable field $k$ of characteristic 0 with a factorization algorithm (number fields, $\overline{\mathbb Q}$), there is an algorithm taking smooth projective geometrically integral $X,Y$ that halts iff $X$ is of general type. When it halts it decides whether $X\sim_{\rm bir}Y$ over $k$ and lists all $k$-birational maps $Y\dashrightarrow X$. | PROVED |
| 2a | If $K_X$ is ample then $D^b(X)\simeq D^b(Y)$ ($k$-linear) iff $X\cong Y$, and this is decidable over $k$ as in 1. | PROVED (field-generality of Bondal–Orlov cited) |
| 2b | Over $\overline{\mathbb Q}$: if $X$ is a surface of general type, $D^b(X)\simeq D^b(Y)$ iff $X\cong Y$, and this is decidable. | PROVED |
| 2c | Over $\overline{\mathbb Q}$: if $-K_X$ is ample, D-equivalence with $X$ is decidable. | PROVED |
| 2d | Over $\overline{\mathbb Q}$, $X$ of general type, any dimension: "$D^b(X)\simeq D^b(Y)$" implies a decidable condition (K-equivalence), and is equivalent to it under the Bondal–Orlov–Kawamata DK conjecture. | CONDITIONAL (DK conjecture) |
| 3 | Over a number field $k$: birational equivalence of curves and derived equivalence of curves are each Turing-equivalent to $\mathrm{RP}_1(k)=\{C\text{ genus one}: C(k)\neq\emptyset\}$. Birational equivalence of $n$-folds is $\ge_T\mathrm{RP}_1(k)$ for every $n\ge1$, via $C\times\mathbb P^{n-1}$. | PROVED |
| 3' | Hence both curve problems are decidable if $\text{Ш}(E/k)$ is finite for every elliptic curve $E/k$. | CONDITIONAL (finiteness of Ш) |

Throughout, varieties are given by homogeneous equations with coefficients in $k$, and "smooth projective variety" means smooth, projective and geometrically integral. We use these standard effective tools without further comment:

- (E1) Gröbner-basis elimination: images, dimensions, ideal containment and equality, and degrees of dominant rational maps $[k(X):k(Z)]$.
- (E2) Computation of $H^0(X,\omega_X^{\otimes r})$ with a $k$-basis, since coherent cohomology of explicitly given sheaves on projective schemes is computable (for example G. G. Smith, *Computing global extension modules*, J. Symbolic Comput. 29 (2000); Decker–Eisenbud, *Sheaf algorithms using the exterior algebra*, 2002). Here $\omega_X=\mathcal{E}xt^{M-n}(\mathcal O_X,\omega_{\mathbb P^M})$.
- (E3) For a zero-dimensional $k$-scheme given by equations, one can decide whether it has a $k$-point and list the $k$-points. This uses primary decomposition and factorization over $k$. Over $\overline{\mathbb Q}$, nonemptiness is the Nullstellensatz test $1\notin I$.

---

### Theorem 1 (birational equivalence with a general-type side is decidable)

**Statement.** Let $k$ be as above. There is an algorithm with the following behaviour on input two smooth projective varieties $X,Y$ over $k$. It halts iff $X$ is of general type. In that case it outputs the finite set $\mathrm{Bir}_k(Y,X)$ of $k$-birational maps, as explicit rational maps, and in particular decides whether $X\sim_{\rm bir} Y$ over $k$.

**Proof.** Write $n=\dim X$. For $r\ge1$ let $V_r=H^0(X,rK_X)$ and let $\varphi_r:X\dashrightarrow\mathbb P(V_r^\vee)\cong\mathbb P^{N_r}$ be the pluricanonical map, with closed image $Z_r$. A $k$-basis of $V_r$ is used to identify $\mathbb P(V_r^\vee)\cong\mathbb P^{N_r}$.

*Step 1 (search).* For $r=1,2,\dots$ compute $V_r$ (E2), $\varphi_r$ and $Z_r$ (E1). Then test whether $\dim Z_r=n$ and $[k(X):k(Z_r)]=1$, i.e. whether $\varphi_r$ is birational onto its image. Stop at the first such $r$. Such an $r$ exists iff $K_X$ is big, i.e. iff $X$ is of general type (Iitaka; e.g. Lazarsfeld, *Positivity I*, Lemma 2.2.3 and Cor. 2.1.38: $\kappa(X)=n$ iff $\varphi_m$ is birational onto its image for some $m$). So Step 1 halts iff $X$ is of general type. Fix this $r$ and write $Z_X=Z_r$, $N=N_r$.

*Step 2 (the same on $Y$).* Compute $W=H^0(Y,rK_Y)$. If $\dim Y\ne n$ or $\dim W\ne N+1$, output "not birational". This is correct because plurigenera are birational invariants. Otherwise compute $\varphi^Y:Y\dashrightarrow\mathbb P^N$ in a $k$-basis of $W$, with image $Z_Y$. If $\varphi^Y$ is not birational onto $Z_Y$, output "not birational".

*Step 3 (projective equivalence).* Let $S\subset\mathrm{PGL}_{N+1}$ be the set of $g$ with $g(Z_X)=Z_Y$. Fix generators $f_1,\dots,f_s$ of $I(Z_Y)$ of degrees $d_j$. The condition $g(Z_X)\subseteq Z_Y$ says that $f_j\circ g\in I(Z_X)_{d_j}$ for all $j$. This is a linear-algebra membership in a computed finite-dimensional space, so it is the vanishing of explicit minors, which are polynomials in the entries of $g$. Add $\det(g)\,t=1$. Since $Z_X,Z_Y$ are irreducible of the same dimension $n$, $g(Z_X)\subseteq Z_Y$ forces equality. So $S$ is a $k$-scheme given by computable equations.

*Claim A: $S(k)\neq\emptyset$ iff $X\sim_{\rm bir}Y$ over $k$, and $g\mapsto\psi_g:=\varphi_X^{-1}\circ g^{-1}\circ\varphi^Y$ is a bijection $S(k)\to\mathrm{Bir}_k(Y,X)$.*
For $g\in S(k)$, $\psi_g$ is a composite of $k$-birational maps $Y\dashrightarrow Z_Y\to Z_X\dashrightarrow X$.
Conversely, let $\psi:Y\dashrightarrow X$ be $k$-birational. Pullback of pluricanonical forms $\psi^*:H^0(X,rK_X)\to H^0(Y,rK_Y)$ is a $k$-linear isomorphism. This is the birational invariance of plurigenera: pluricanonical forms extend across the indeterminacy locus, which has codimension $\ge2$ on the smooth $Y$, and the same holds for $\psi^{-1}$. If $s_0,\dots,s_N$ is the chosen basis of $V_r$, then $(\psi^*s_i)$ is a basis of $W$ and $\varphi^Y$ in that basis equals $\varphi_X\circ\psi$. Changing to the computed basis of $W$ is a matrix $g\in\mathrm{PGL}_{N+1}(k)$ with $\varphi^Y=g\circ\varphi_X\circ\psi$. Thus $g(Z_X)=Z_Y$ and $\psi=\psi_g$.
For injectivity, suppose $\psi_g=\psi_h$. Then $g^{-1}$ and $h^{-1}$ agree on a dense subset of $Z_Y$. Now $Z_Y$ is irreducible and nondegenerate, because it is the image of a complete linear system. So it contains $N+2$ points in linear general position, and a projective transformation is determined by its values there. Hence $g=h$.

*Claim B: $S$ is finite.* The same construction over $\bar k$ embeds $S(\bar k)$ into $\mathrm{Bir}(Y_{\bar k},X_{\bar k})$. This set is empty or a torsor under $\mathrm{Bir}(X_{\bar k})$, which is finite for $X$ of general type (Matsumura; Kobayashi–Ochiai, *Meromorphic mappings onto compact complex spaces of general type*, Invent. Math. 31 (1975)). The finiteness argument is in fact the same one: $\mathrm{Bir}(X)$ embeds into the stabilizer of $Z_X$ in $\mathrm{PGL}$, an algebraic group whose identity component acts trivially on the general-type variety $Z_X$.

*Step 4.* $S$ is zero-dimensional by Claim B, so (E3) lists $S(k)$, and Claim A converts the list into $\mathrm{Bir}_k(Y,X)$. $\square$

**Remarks.** (i) No minimal model program, no finite generation of the canonical ring (Birkar–Cascini–Hacon–McKernan) and no resolution of singularities is used. (ii) The set of general-type varieties is computably enumerable by Step 1. Whether it is decidable is open (see Q2). (iii) This contrasts with two repository results, which stay true but cannot carry over to birational equivalence among varieties of general type:
- In ManinGanzOrdinaryIsomorphism, isomorphism is c.e.-complete, but all fibres there are birational to one fixed variety of Kodaira dimension $0$.
- In ComputablyEnumerableSetsAreImagesOfCanonicallyPolarizedVarieties, rational-point existence is c.e.-complete inside one family of canonically polarized varieties.

So on canonically polarized varieties $k$-points can be undecidable while $k$-birational equivalence is decidable.

---

### Theorem 2 (derived equivalence with a rigid side)

Here $D^b(X)\simeq D^b(Y)$ means an equivalence of $k$-linear triangulated categories of bounded complexes of coherent sheaves.

**2a. Statement.** Let $k$ be as in Theorem 1, and let $X,Y$ be smooth projective with $K_X$ ample. Then $D^b(X)\simeq D^b(Y)$ iff $X\cong Y$. There is an algorithm, halting whenever $X$ is of general type and in particular whenever $K_X$ is ample, that decides $X\cong_k Y$.

*Proof.* The equivalence is Bondal–Orlov, *Reconstruction of a variety from the derived category and groups of autoequivalences*, Compositio Math. 125 (2001), Thm. 2.5. Their reconstruction uses only the Serre functor and the intrinsically defined point objects and invertible objects, so it works $k$-linearly over any field. This field generality is the one point we take from the literature without re-proving it; over $\overline{\mathbb Q}$ it is classical, see Huybrechts, *Fourier–Mukai transforms in algebraic geometry*, Prop. 4.11.

For the decision, every isomorphism is a birational map, so $X\cong_kY$ iff some $\psi\in\mathrm{Bir}_k(Y,X)$ is biregular. Theorem 1 lists this finite set. For each $\psi$, compute the closure $\Gamma\subset Y\times X$ of its graph and test whether both projections are finite, i.e. have no positive-dimensional fibre (E1). A finite birational morphism onto a normal variety is an isomorphism by Zariski's Main Theorem, so this decides biregularity. $\square$

**2b. Statement.** Let $k=\overline{\mathbb Q}$ and let $X$ be a surface of general type. Then $D^b(X)\simeq D^b(Y)$ iff $X\cong Y$, and this is decidable.

*Proof.* By Kawamata, *D-equivalence and K-equivalence*, J. Differential Geom. 61 (2002), Thm. 1.4, D-equivalence with $K_X$ big implies K-equivalence. Here K-equivalence means a smooth projective $Z$ with birational morphisms $p:Z\to X$ and $q:Z\to Y$ such that $p^*K_X\sim_{\mathbb Q}q^*K_Y$. Kawamata works over $\mathbb C$. An equivalence over $\overline{\mathbb Q}$ base-changes to $\mathbb C$, being given by a Fourier–Mukai kernel by Orlov's theorem. Conversely an isomorphism over $\mathbb C$ descends to $\overline{\mathbb Q}$, since the Isom-scheme is of finite type over $\overline{\mathbb Q}$.

*K-equivalent smooth projective surfaces are isomorphic.* Write $K_Z=p^*K_X+E_p=q^*K_Y+E_q$, where $E_p$ and $E_q$ are effective with supports exactly $\mathrm{Exc}(p)$ and $\mathrm{Exc}(q)$. Every $p$-exceptional prime divisor over a smooth surface has discrepancy $\ge1$. K-equivalence gives $E_p=E_q$, so $\mathrm{Exc}(p)=\mathrm{Exc}(q)$. Choose $Z$ to be the minimal resolution of the induced birational map $X\dashrightarrow Y$. If $\mathrm{Exc}(p)\ne\emptyset$, it contains a $(-1)$-curve $E$ (Castelnuovo; the last blown-up curve in a factorization of $p$ into point blowups). Then $E$ is contracted by both $p$ and $q$, so both factor through the contraction of $E$, contradicting minimality. Hence $p$ is an isomorphism, and similarly $q$, so $X\cong Y$.

Decidability then follows from 2a's procedure, which only needs $X$ of general type. $\square$

**2c. Statement.** Let $k=\overline{\mathbb Q}$ and let $-K_X$ be ample. Then D-equivalence with $X$ is decidable.

*Proof.* By Bondal–Orlov (loc. cit.), D-equivalence is isomorphism. Search for $r$ with $-rK_X$ very ample. To certify this, check that $\varphi_{|-rK_X|}$ is a closed embedding: it is base-point-free, finite onto its image and birational onto a normal image (E1). An $r$ exists, so the search halts. Compute $Z_X$.

If $Y\cong X$, then $-rK_Y$ is very ample with $h^0$ equal to $N+1$, and $Z_Y=g(Z_X)$ for some $g\in\mathrm{PGL}_{N+1}$. Conversely, if $\varphi_{|-rK_Y|}$ is a closed embedding and $g(Z_X)=Z_Y$ for some $g$, then $Y\cong Z_Y\cong Z_X\cong X$.

Both conditions are decidable. For the second, the existence of $g$ is the nonemptiness of the $\overline{\mathbb Q}$-scheme $S$ of Step 3 above. Here $S$ may be positive-dimensional, but nonemptiness is still the Nullstellensatz test (E3). $\square$

**2d. Statement (CONDITIONAL on the DK conjecture).** Let $k=\overline{\mathbb Q}$ and let $X$ be of general type. Then $D^b(X)\simeq D^b(Y)$ implies that $X$ and $Y$ are K-equivalent, and K-equivalence with $X$ is decidable. If the DK conjecture holds (K-equivalent smooth projective varieties are D-equivalent: Bondal–Orlov, Kawamata, *D-equivalence and K-equivalence*, Conj. 1.2), then D-equivalence with $X$ is decidable.

*Proof.* The first implication is Kawamata's Thm. 1.4. K-equivalence requires a birational map. Theorem 1 lists the finite set $\mathrm{Bir}(Y,X)$. For each $\psi$, resolve the graph closure by constructive resolution of singularities (Villamayor; Bierstone–Milman, *Canonical desingularization in characteristic zero*, Invent. Math. 128 (1997), which is algorithmic) to obtain $p:Z\to X$ and $q:Z\to Y$.

Then compare the relative canonical divisors $K_{Z/X}$ and $K_{Z/Y}$. They are the divisors of the Jacobian determinants of $p$ and $q$, so they are computable, and K-equivalence via $\psi$ is exactly $K_{Z/X}=K_{Z/Y}$. This criterion does not depend on the choice of resolution, since pulling back to a further blowup preserves the equality. $\square$

---

### Theorem 3 (dimension one: everything is the genus-one point problem)

**Definitions.** Let $k$ be a number field. Define:
- $\mathrm{RP}_1(k)$: the set of genus-one curves $C/k$ (given by equations) with $C(k)\ne\emptyset$;
- $\mathrm{BIR}_n(k)$: the set of pairs of smooth projective $n$-folds over $k$ that are $k$-birational;
- $\mathrm{DEQ}_1(k)$: the set of pairs of smooth projective curves with $D^b(C)\simeq D^b(D)$ as $k$-linear triangulated categories.

**Statement.**
(i) $\mathrm{BIR}_1(k)\equiv_T\mathrm{RP}_1(k)$.
(ii) $\mathrm{DEQ}_1(k)\equiv_T\mathrm{RP}_1(k)$. In fact $\mathrm{RP}_1\le_m\mathrm{DEQ}_1$ and $\mathrm{RP}_1\le_m\mathrm{BIR}_1$.
(iii) $\mathrm{RP}_1(k)\le_m\mathrm{BIR}_n(k)$ for every $n\ge1$.
(iv) (CONDITIONAL) If $\text{Ш}(E/k)$ is finite for every elliptic curve $E/k$, then $\mathrm{RP}_1(k)$, and hence $\mathrm{BIR}_1(k)$ and $\mathrm{DEQ}_1(k)$, are decidable.

**Effective inputs for genus one.** Let $C$ be a genus-one curve over $k$ with Jacobian $E=\mathrm{Pic}^0_C$. The following are computable.
- (G1) A model of $E$. Compute $j(C)\in k$. Then $E$ is the twist of a fixed curve with that $j$ determined by the Galois module $\mathrm{Pic}^0(C_{\bar k})[m]\cong E[m]$ for a suitable $m\ge3$; this module is computable from divisors on $C_{\bar k}$, and quadratic, quartic or sextic twists act on $E[m]$ by distinct characters.
- (G2) The curves $\mathrm{Pic}^d_C$ for each $d$. They are quotients of $\mathrm{Sym}^dC$ by linear equivalence for $d\ge1$. As $E$-torsors, $[\mathrm{Pic}^d_C]=d[C]$ in $H^1(k,E)$.
- (G3) For genus-one curves $C,D$ with Jacobians identified with $E$, the scheme $\mathrm{Isom}(C,D)$. It is a closed and open part of the Hilbert scheme of graphs of the fixed bidegree in $C\times D$. Geometrically it is a finite disjoint union of $E$-torsors, permuted by Galois.

Also, $C\cong D$ as curves over $k$ iff some Galois-stable geometric component of $\mathrm{Isom}(C,D)$ has a $k$-point. Components that are not Galois-stable carry no $k$-points, since distinct components are disjoint. Each Galois-stable component is a genus-one curve over $k$.

**Proof of (i).**
- Upper bound. Smooth projective curves are birational iff isomorphic. Compute the genera. In genus $0$, isomorphism is decidable: each such curve is a conic, and conics are compared by Hilbert symbols, i.e. by Hasse–Minkowski. In genus $\ge2$ the curves are of general type, so Theorem 1 decides. In genus $1$, first compare Jacobians by (G1); isomorphism of elliptic curves is decidable via $j$ and twist data. If they agree, apply (G3) and ask the $\mathrm{RP}_1$ oracle about each of the finitely many Galois-stable components.
- Lower bound. $C\in\mathrm{RP}_1$ iff $C\cong\mathrm{Jac}(C)$, because $\mathrm{Jac}(C)$ has the rational point $O$, and conversely $C(k)\ni P$ gives $C\cong E$. The map $C\mapsto(C,\mathrm{Jac}(C))$ is computable by (G1). $\square$

**Proof of (ii).** We use Antieau–Krashen–Ward, *Derived categories of torsors for abelian schemes* (arXiv 1409.2580), Thm. 1.1. If genus-one curves $X,Y$ over a field $k$ have $D^b(X)\simeq D^b(Y)$, then $\mathrm{Jac}X\cong\mathrm{Jac}Y=:E$. For $E$-torsors $X,Y$, $D^b(X)\simeq D^b(Y)$ iff $[X]=\phi_*\,d[Y]$ in $H^1(k,E)$ for some $\phi\in\mathrm{Aut}(E)$ and some $d$ prime to the order of $[Y]$.

Curves of genus $\ne1$ have $K$ ample or anti-ample. For these, Bondal–Orlov gives D-equivalence iff isomorphism, which is decidable by (i) with no oracle in genus $\ne1$. Genus is a derived invariant, via the Serre functor and $\dim HH_\bullet$. So assume both curves have genus one.

- Upper bound. Compare Jacobians; if they are not isomorphic, answer "no". Otherwise fix $E$-torsor structures on $X$ and $Y$.
  - Compute the period $n=\mathrm{per}(Y)$, the order of $[Y]$, as the least $n\ge1$ with $\mathrm{Pic}^n_Y(k)\ne\emptyset$. Each test is one oracle query by (G2), and the search terminates since $H^1(k,E)$ is torsion.
  - For each $\phi\in\mathrm{Aut}(E)$ (at most six elements) and each $d\in(\mathbb Z/n)^\times$, form the torsor $T=\phi_*\mathrm{Pic}^d_Y$.
  - Test $[X]=[T]$. The scheme of $E$-equivariant isomorphisms $T\to X$ is a genus-one curve representing $[X]-[T]$, computable as a component of $\mathrm{Isom}(T,X)$ by (G3). Ask the oracle whether it has a $k$-point.
- Lower bound. $C\in\mathrm{RP}_1$ iff $D^b(C)\simeq D^b(E)$ with $E=\mathrm{Jac}C$. The forward direction holds because $C\cong E$. Conversely, Antieau–Krashen–Ward applied to the pair $(E,C)$ gives $0=[E]=\phi_*d[C]$ with $\gcd(d,\mathrm{per}\,C)=1$. Hence $d[C]=0$, so $[C]=0$ and $C(k)\ne\emptyset$. $\square$

**Proof of (iii).** Map $C\mapsto(C\times\mathbb P^{n-1},\ \mathrm{Jac}(C)\times\mathbb P^{n-1})$. It suffices to show that for curves $C,D$ of genus $\ge1$, $C\times\mathbb P^{n-1}\sim_{\rm bir}D\times\mathbb P^{n-1}$ over $k$ iff $C\cong D$.

Let $f$ be a $k$-birational map between them. Consider $\mathrm{pr}_D\circ f$ restricted to a general fibre $\{c\}\times\mathbb P^{n-1}$. This is a rational map $\mathbb P^{n-1}\dashrightarrow D$. Its restriction to a general line extends to a morphism $\mathbb P^1\to D$, which is constant because $g(D)\ge1$. Any two general points lie on such a line, so the map is constant.

Hence $\mathrm{pr}_D\circ f=h\circ\mathrm{pr}_C$ for a rational map $h:C\dashrightarrow D$. Here $h$ is defined over $k$: restrict to $C\times\{x\}$ for a general $x\in\mathbb P^{n-1}(k)$, which exists since $\mathbb P^{n-1}(k)$ is Zariski dense. The map $h$ is dominant, since $f$ is. The same argument for $f^{-1}$ gives $h'$, and $h'\circ h=\mathrm{id}$. So $C\cong D$. Combine with the lower bound in (i). $\square$

**Proof of (iv) (CONDITIONAL).** $\mathrm{RP}_1(k)$ is c.e. by point search. For the complement, $C(k)=\emptyset$ iff either $C$ fails to be everywhere locally soluble, which is decidable, or $0\ne[C]\in\text{Ш}(E/k)$.

If $\text{Ш}(E/k)$ is finite, the Cassels–Tate pairing on it is nondegenerate (Cassels; Poonen–Stoll, *The Cassels–Tate pairing on polarized abelian varieties*, Ann. of Math. 150 (1999), Thm. 8). So $[C]\neq0$ is certified by an everywhere locally soluble genus-one $B$ with Jacobian $E$ and $\langle[C],[B]\rangle\ne0$.

The pairing of two explicitly given elements of $\text{Ш}$ is computable by Cassels' definition. Lift to $H^1(k,E)$, choose local points, and evaluate a finite set of local Hilbert-symbol-type invariants. Searching over $B$ therefore semi-decides the complement. $\square$

---

## What is new relative to the literature and our earlier packages

- **1:** We found no statement of decidability of birational equivalence with a general-type side in the literature we checked (Kobayashi–Ochiai, Bondal–Orlov, Kawamata, Antieau–Krashen–Ward), nor any in our repository. The ingredients are classical, so it should be regarded as folklore made precise. It is new as the boundary result for Direction 2, and it is the decidable counterpart to ManinGanzOrdinaryIsomorphism and ComputablyEnumerableSetsAreImagesOfCanonicallyPolarizedVarieties.
- **2a–2c:** These are direct consequences of Bondal–Orlov and Kawamata plus Theorem 1. The novelty is only the decidability packaging, including the surface case via the K-equivalence-implies-isomorphism lemma.
- **2d:** This turns the DK conjecture into a decidability statement. It is new as a statement, not as mathematics.
- **3:** This uses Antieau–Krashen–Ward's criterion as a decision procedure. The Turing-equivalence of curve birationality and curve D-equivalence with the genus-one rational-point problem is, to our knowledge, not stated elsewhere. Part (iii) shows that the difficulty propagates to uniruled varieties of every dimension.

## Enumeration-only data

None. No computation was run.

## Open questions

- **Q1 (main target, OPEN).** Is $\mathrm{BIR}_n(\mathbb Q)$ undecidable for some $n$? By Theorem 1, a proof must use varieties with $\kappa<n$.
  - *Uniruled side.* Lang–Nishimura makes "having a $k$-point" a birational invariant, and point existence is undecidable for smooth projective varieties. Poonen, *Existence of rational points on smooth projective varieties*, arXiv 0712.1782, Thm. 1.3, combined with the established undecidability of Hilbert's tenth problem over $\mathbb Q$, which follows from $\mathbb Z$ being Diophantine in $\mathbb Q$ (Bhargava–Burungale, arXiv 2611.16130). But only one direction transfers. What is missing is a computable $V\mapsto(X_V,Y_V)$ with $Y_V(k)\ne\emptyset$ such that a $k$-point of $V$ produces a birational map $X_V\dashrightarrow Y_V$.
  - *A concrete subproblem.* For $V$ not uniruled and $C$ a pointless conic, we showed in passing that $V\times C\sim_{\rm bir}V\times\mathbb P^1$ iff $[C]\in\ker(\mathrm{Br}\,k\to\mathrm{Br}\,k(V))$. The proof uses the MRC fibration, which is birationally canonical. Is membership in this relative Brauer group undecidable as $V$ ranges over a computable family?
- **Q2.** Is the set of smooth projective varieties of general type decidable? Equivalently, is "$\kappa(X)<\dim X$" computably enumerable?
- **Q3.** Is D-equivalence decidable for $K$-trivial varieties? Two cases:
  - Abelian varieties over $\overline{\mathbb Q}$ (Orlov: $D^b(A)\simeq D^b(B)$ iff $A\times\hat A\cong B\times\hat B$ isometrically). This plausibly reduces to an orbit problem for arithmetic groups (Grunewald–Segal), but we did not verify this.
  - K3 surfaces (Mukai–Orlov: Hodge isometry of transcendental lattices).
- **Q4.** For Fano $X$ over $\mathbb Q$, is D-equivalence (that is, isomorphism) decidable? This amounts to deciding $k$-points on torsors under the possibly non-reductive linear group $\mathrm{Aut}(X)$.
- **Q5.** Relate L-equivalence in $K_0(\mathrm{Var}_k)$ for genus-one curves (Shinder–Zhykhovich; and see GrothendieckRingNotReduced for nilpotents) to $\mathrm{RP}_1(k)$. Is L-equivalence of genus-one curves over a number field also Turing-equivalent to $\mathrm{RP}_1(k)$?
