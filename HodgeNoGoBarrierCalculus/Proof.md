# A barrier calculus for the Hodge conjecture on Weil classes — definitions, statements, proofs

Status line: written proof, not independently audited; the Hodge conjecture remains open.

Every statement carries one label: PROVED, CONDITIONAL on X, OPEN, KILLED. Every obstacle carries one type: GENUINE (it contradicts a theorem; the method class it names is dead forever), RELATIVIZED (to instrument I, escaped by J), ARTEFACT (its hypothesis never holds in the frontier case, or the inference drawn from it is wrong), REDUCED (to Y).

Throughout, "the repository" means the repository's hodge/ programme; reports are cited by file name.

---

## 0. Conventions

**0.1 Weil type.** $A$ is a complex abelian variety of dimension $g = 2n$, $n \ge 1$. $V := H^1(A,\mathbb{Q})$, so $H^k(A,\mathbb{Q}) = \wedge^k V$. $K = \mathbb{Q}(\sqrt{-d})$ acts by $\iota: K \to \mathrm{End}^0(A)$; fix an embedding $\psi: K \to \mathbb{C}$ and write $V_\mathbb{C} = V_\psi \oplus V_{\bar\psi}$ for the eigenspaces of $\iota(a)^*$ (eigenvalue $\psi(a)$, resp. $\overline{\psi(a)}$); $\dim V_\psi = \dim V_{\bar\psi} = 2n$. Weil type means $\dim V_\psi^{1,0} = \dim V_\psi^{0,1} = n$. A polarization $\omega \in H^2(A,\mathbb{Q})$ is K-compatible: $\omega(\iota(a)x,\iota(a)y) = \mathrm{Nm}(a)\,\omega(x,y)$. The **Weil classes** are the $\mathbb{Q}$-subspace $W_K(A) \subset H^{2n}(A,\mathbb{Q})$ with
$$W_K(A)\otimes\mathbb{C} = \wedge^{2n}V_\psi \;\oplus\; \wedge^{2n}V_{\bar\psi}.$$
They are Hodge classes (each summand has type $(n,n)$ because $V_\psi$ has $n$ classes of each type) [Weil 1977].

**0.2 The norm-one torus and charge.** $T := \ker(\mathrm{Nm}: R_{K/\mathbb{Q}}\mathbb{G}_m \to \mathbb{G}_m)$, a one-dimensional $\mathbb{Q}$-torus; $T(\mathbb{C}) = \mathbb{C}^\times$ acts on $V_\psi$ by $z$ and on $V_{\bar\psi}$ by $z^{-1}$, through $\iota$. $T(\mathbb{Q})$ (norm-one elements of $K$) is Zariski dense in $T$. $T$ acts on $H^*(A,\mathbb{Q}) = \wedge^\bullet V$ by $\wedge^\bullet$. The **charge** of a vector in $\wedge^iV_\psi \otimes \wedge^j V_{\bar\psi}$ is $i-j$. For $x \in H^*(A,\mathbb{C})$ write $x = \sum_c x_c$ (charge components), $\mathrm{supp}(x) = \{c : x_c \ne 0\}$, $\|x\| = \max_{c\in\mathrm{supp}(x)}|c|$. The charge-$\pm c$ parts together form a $\mathbb{Q}$-subspace (they are the isotypic pieces of a $\mathbb{Q}$-torus), so "the charge-$\pm 2n$ component of a rational class" is a rational class.

**0.3 Generic.** The Hodge group $\mathrm{Hg}(A) \subset \mathrm{U}(V,H)$, where $H$ is the K-Hermitian form attached to $\omega$. $A$ is **Weil-generic** if $\mathrm{Hg}(A) \supseteq \mathrm{SU}(V,H)$. The very general member of every family of polarized Weil-type abelian varieties is Weil-generic [Weil 1977; Moonen–Zarhin].

**0.4 Operations.** On $H^*(A,\mathbb{Q})$:
- (O1) cup product $\cup$;
- (O2) Pontryagin product $x * y = \mu_*(p_1^*x \cup p_2^*y)$, $\mu$ the addition map;
- (O3) the polarized Fourier transform $\mathcal{F}_\omega(x) = p_{2*}(p_1^*x \cup e^{\Omega})$, $\Omega = (1\times\phi_\omega)^*c_1(\mathcal{P}) \in H^1(A)\otimes H^1(A)$, i.e. Beauville's transform followed by pull-back along the polarization $\phi_\omega: A \to \hat A$;
- (O4) $a^*$ and $a_*$ for $a \in \mathrm{End}^0(A)$ commuting with $\iota(K)$ (for Weil-generic $A$ this is $K$ itself).

For a set $S \subset H^*(A,\mathbb{Q})$, $\mathcal{R}(S)$ denotes the smallest $\mathbb{Q}$-subspace containing $S \cup \{1\}$ and closed under (O1)–(O4).

---

## 1. The charge calculus

**Lemma 1.1 (equivariance; PROVED).** Each of (O1)–(O4) is $T$-equivariant. Consequently, for homogeneous-charge inputs, charge is additive under $\cup$ and $*$, and preserved by $\mathcal{F}_\omega$, $a^*$, $a_*$. For arbitrary inputs, $\mathrm{supp}(x\cup y), \mathrm{supp}(x*y) \subseteq \mathrm{supp}(x)+\mathrm{supp}(y)$ and $\mathrm{supp}(\mathcal{F}_\omega x), \mathrm{supp}(a^\pm x) \subseteq \mathrm{supp}(x)$.

*Proof.* Everything is linear algebra on $\wedge^\bullet V$; the elements $t \in T(\mathbb{Q})$ act through $\wedge^\bullet(\iota(t)^*)$, and it suffices to check equivariance for $t \in T(\mathbb{Q})$ by density.
(O1) $\wedge^\bullet(\iota(t)^*)$ is a ring automorphism of $\wedge^\bullet V$.
(O2) Under Poincaré duality $\mathrm{PD}: \wedge^kV \xrightarrow{\sim} \wedge^{2g-k}V^*$ (contraction with a generator of $\wedge^{2g}V^*$), the Pontryagin product is the wedge product on $\wedge^\bullet V^* = H_*(A,\mathbb{Q})$. $\mathrm{PD}$ is $\mathrm{SL}(V)$-equivariant, and $T \subset \mathrm{SL}(V)$ because $\det(t|V_\mathbb{C}) = z^{2n}z^{-2n} = 1$. Wedge on $\wedge^\bullet V^*$ is $\mathrm{GL}$-equivariant.
(O3) $p_1^*$, $\cup$ and integration over the first factor $p_{2*}$ are $\mathrm{SL}(V)$-equivariant for the diagonal action on $H^*(A\times A)$. The class $\Omega$ is the tensor in $V\otimes V$ corresponding to the bilinear form $\omega$; for $t \in T(\mathbb{Q})$, $\omega(tx,ty) = \mathrm{Nm}(t)\omega(x,y) = \omega(x,y)$, so $\Omega$ is $T$-invariant.
(O4) $K$ is commutative and $a$ commutes with $\iota(K)$, so $a^*$ commutes with $\iota(t)^*$; $a_* = \deg(a)\,(a^{-1})^*$ on rational cohomology for invertible $a$, and $a_*$ is the adjoint of $a^*$ under the ($T$-invariant) intersection pairing in general.
A $T$-equivariant bilinear map sends a pair of vectors of characters $z^{c_1}, z^{c_2}$ to a vector of character $z^{c_1+c_2}$; a $T$-equivariant linear map preserves characters. $\square$

**Lemma 1.2 (the Weil classes are the extreme charge; PROVED).** The charge-$\pm 2n$ part of all of $H^*(A,\mathbb{C})$ is exactly $W_K(A)\otimes\mathbb{C}$, and it sits in degree $2n$. The intersection pairing on $H^{2n}$ pairs charge $c$ only with charge $-c$.

*Proof.* $\wedge^iV_\psi\otimes\wedge^jV_{\bar\psi}$ is nonzero only for $0\le i,j\le 2n$; $|i-j| = 2n$ forces $(i,j)\in\{(2n,0),(0,2n)\}$, degree $2n$. The top class spans $\wedge^{2n}V_\psi\otimes\wedge^{2n}V_{\bar\psi}$, charge $0$; the pairing is $T$-equivariant into a charge-$0$ line. $\square$

**Theorem 1.3 (charge barrier; PROVED).** Let $A$ be any polarized Weil-type abelian $2n$-fold.
(a) If $S \subset H^*(A,\mathbb{Q})^T$ (all of charge $0$) then $\mathcal{R}(S) \subset H^*(A,\mathbb{Q})^T$. In particular $\mathcal{R}(S)\cap W_K(A) = 0$, and $\int_A z\cup w = 0$ for all $z \in \mathcal{R}(S)\cap H^{2n}$, $w \in W_K(A)$.
(b) (Budget form.) If $z = \Phi(x_1,\dots,x_r)$ for a word $\Phi$ in (O1)–(O4) that is multilinear in its inputs, and $\sum_i \|x_i\| < 2n$, then $z$ has zero charge-$\pm 2n$ component; hence $z \notin W_K(A)\setminus 0$ and $z \perp W_K(A)$.

*Proof.* (a) $H^*(A,\mathbb{Q})^T$ contains $1$ and is closed under (O1)–(O4) by Lemma 1.1. Then Lemma 1.2. (b) By Lemma 1.1, $\mathrm{supp}(z) \subseteq \sum_i \mathrm{supp}(x_i) \subseteq [-\sum\|x_i\|, \sum\|x_i\|]$, which misses $\pm 2n$. Then Lemma 1.2. $\square$

**Proposition 1.4 (off-middle Hodge classes are charge zero on the generic fibre; PROVED).** If $A$ is Weil-generic then $\mathrm{Hdg}^k(A) \subset H^{2k}(A,\mathbb{Q})^T$ for every $k \ne n$, and $\mathrm{Hdg}^n(A) = \mathrm{Hdg}^n(A)^T \oplus W_K(A)$.

*Proof.* Hodge classes are $\mathrm{Hg}(A)$-invariant, hence $\mathrm{SU}(V,H)$-invariant. Over $\mathbb{C}$, $\mathrm{SU}(V,H)_\mathbb{C} \cong \mathrm{SL}(U)$ with $U = V_\psi$ ($\dim U = 2n$), acting on $V_{\bar\psi} \cong U^*$ (the identification is given by $H$). So $\wedge^kV_\mathbb{C} = \bigoplus_{i+j=k}\wedge^iU\otimes\wedge^jU^* = \bigoplus \mathrm{Hom}(\wedge^jU,\wedge^iU)$. The $\wedge^iU$ ($0\le i\le 2n$) are irreducible and pairwise non-isomorphic except $\wedge^0U \cong \wedge^{2n}U$ (both trivial). By Schur, $\mathrm{SL}(U)$-invariants occur only for $i=j$ (charge $0$) or $\{i,j\}=\{0,2n\}$ (charge $\pm 2n$, degree $2n$). Hence invariants of nonzero charge exist only in degree $2n$ and span $W_K\otimes\mathbb{C}$, which consists of Hodge classes. $\square$

(The repository's stronger fact $\mathrm{Hdg}^k = \mathbb{Q}\omega^k$, $k\ne n$, is Weil's; only charge zero is needed below.)

**Corollary 1.5 (the functorial closure is blind on the generic fibre; PROVED).** If $A$ is Weil-generic, $\mathcal{R}(\mathrm{Hdg}^{\ne n}(A)) \perp W_K(A)$ and meets $W_K(A)$ only in $0$. In words: no class manufactured from the Hodge classes outside the middle degree by cup, Pontryagin, polarized Fourier transform and K-commuting isogenies has a Weil component. $\square$

This extends the repository's closure theorem for sixfolds (r17_a2_kerr_tayou_prym_ceresa_weil6, Thm 3.1, stated with $\mathbb{Q}[\omega]$) to every $n$, and the budget form 1.3(b) covers constructions that use odd-degree classes, which $\mathbb{Q}[\omega]$-arguments do not.

**Corollary 1.6 (repository no-gos as instances of the charge barrier; PROVED for (i)–(v), (vii); (vi) uses an extra level lemma, cited).** On a Weil-generic $A$ of dimension $2n$:
- (i) *Product No-Go, all $n$* (agent2_weil_cycles §4.1; c1r2 universal curve-product). If $Y_1\times Y_2 \dashrightarrow Y$ is dominant, $\dim Y_i = d_i \ge 1$, $d_1+d_2 = n$, and $f: Y \to A$, then the composite extends to a morphism $g = g_1 + g_2$ up to translation ($A$ contains no rational curves; Albanese property), $\deg\cdot f_*[Y] = g_{1*}[Y_1] * g_{2*}[Y_2]$, and $g_{i*}[Y_i] \in \mathrm{Hdg}^{2n-d_i}$ with $2n-d_i\ne n$. So $f_*[Y] \in \mathcal{R}(\mathrm{Hdg}^{\ne n})$ and $\int_Y f^*w = 0$.
- (ii) *Pontryagin factorization / Beauville weight* (r11_a3; r17_a2 Thm 3.1): directly Cor. 1.5.
- (iii) *Divisor-derived objects*: let $\mathcal{D}$ be the smallest class of objects of $D^b(A)$ containing line bundles and closed under $\otimes^L$, $\oplus$, shifts, cones, duals, pull-back and push-forward along K-commuting isogenies, and the Fourier–Mukai transform with kernel $(1\times\phi_\omega)^*\mathcal{P}$. By Grothendieck–Riemann–Roch ($\mathrm{td}(A)=1$) $\mathrm{ch}(\mathcal{D}) \subset \mathcal{R}(\mathrm{NS}(A)_\mathbb{Q})$, charge $0$. This covers: Fourier–Mukai invariance for divisor-derived bundles (r2_a2 §1.2), semihomogeneous and projectively flat bundles ($\mathrm{ch} = r\,e^{c_1/r}$; r9_a3, r5_a2 semihomogeneous gluing), finite complexes of $\theta$-line bundles and semihomogeneous bundles (c4r3 Cand. A), polarization twisting (r17_a2: $\mathrm{NS}_\mathbb{Q} = \mathbb{Q}\omega$).
- (iv) *Singular-branch and branched-cover constructions* (r8_a3 Thm 1.2 item 3): the divisor classes used have charge in $\{0,\pm1\}$, a triple product has $\|\cdot\| \le 3 < 6 = 2n$; Theorem 1.3(b).
- (v) *Leray-spread, items 1–2* (r18_a2 Thm 4.1): $W_K\cup\omega^k = 0$ for $k\ge1$ is Lemma 1.2 plus $\omega$ of charge $0$ landing in charge $\pm 2n$ in degree $>2n$, which is empty.
- (vi) *1D-fibre relative square* (r4_a1) and *Hodge-level-3 isotrivial normal functions* (r18_a2 Thm 3.1): the Künneth pieces $\phi_*(\pi^*\gamma)$ are images of level-1 Hodge structures, which on a Weil-generic sixfold lie in $\omega^4\cup H^1$ (charge $\pm1$) — this level statement is the repository's Thm 2.1 of r18_a2, not re-proved here; given it, a product of two has $\|\cdot\|\le 2 < 6$.
- (vii) Any construction whose output is a polynomial in fewer than $2n$ classes from $H^1$ and arbitrary charge-$0$ classes (e.g. Abel–Jacobi images of curves combined by sums and differences, $\mathrm{Sym}^k$ of curves for $k<n$ in combination with divisors).

**Proposition 1.7 (the charge barrier lifts at special points; PROVED).** Let $E$ have CM by $\mathcal{O}_K$, $S = E\times E$ with $\iota(a) = (a,\bar a)$, and $A_0 = S^n$ with a K-compatible product polarization of any prescribed discriminant. Then $\mathrm{Hdg}^1(A_0)$ contains classes of charge $\pm 2$, and $W_K(A_0) = K\cdot \prod_{i=1}^n \mathrm{pr}_i^* w_i$ with $w_i \in W_K(S) \subset \mathrm{Hdg}^1(S)$. In particular $W_K(A_0) \subset \mathcal{R}(\mathrm{Hdg}^1(A_0))$ and is algebraic.

*Proof.* $V_\psi(A_0) = \bigoplus_i V_\psi(S_i)$ with $\dim V_\psi(S_i)=2$, so $\wedge^{2n}V_\psi(A_0) = \bigotimes_i\wedge^2V_\psi(S_i)$, and likewise for $\bar\psi$. On the surface $S$ ($n=1$) the Weil classes lie in $H^2$, are Hodge (0.1) and charge $\pm2$, hence algebraic by Lefschetz $(1,1)$. Every signature-$(n,n)$ K-Hermitian form of given determinant is diagonalizable (Landherr), so every discriminant occurs; every Weil family contains points isogenous to such an $A_0$, and they are dense (Hecke orbit), as shown in a companion package of this programme. $\square$

**Interpretation.** The charge barrier is GENUINE inside its method class on the generic fibre (Cor. 1.5 is an impossibility theorem for that class) and RELATIVIZED overall: its instrument is $I_\chi$ = "the functorial closure of the off-middle Hodge data of the Weil-generic fibre". It is escaped by $J_\chi$ = construct at a special fibre where $\mathrm{Hdg}^{\ne n}$ has nonzero charge, using objects or operations that are not $T$-equivariant there, then transport along the Weil family. Markman's proof for sixfolds of discriminant $-1$ [2502.03415] is of exactly this shape: the secant sheaf lives on $X\times\hat X$, is produced by Orlov's equivalence (which realizes $\mathrm{Spin}(V\oplus V^*)$, not a K-symmetry), and is then deformed. So $J_\chi$ is not killed by any known theorem; what remains open in the frontier is the transport step (§3).

---

## 2. Transfer barriers: the relativization-style theorem and its exhaustion

**Definition 2.1.** A *domain* $\mathcal{D}$ is a class of pairs $(X,\alpha)$, $X$ a compact complex manifold, $\alpha \in H^*(X,R)$, $R\in\{\mathbb{Z},\mathbb{Q}\}$. A pair is *algebraic* if $\alpha$ is an $R$-combination of fundamental classes of closed analytic subvarieties (equivalently, for projective $X$ and $R = \mathbb{Q}$, of algebraic cycles). An *instrument* is a map $I$ on $\mathcal{D}$. A *certification method* $M$ on $\mathcal{D}$ is a rule that outputs "algebraic" on some pairs; it is *sound* if it outputs "algebraic" only on algebraic pairs, and *factors through* $I$ if its output on $(X,\alpha)$ depends only on $I(X,\alpha)$. A *uniform argument over $\mathcal{D}$* is a proof whose hypotheses are satisfied by every member of $\mathcal{D}$.

**Theorem 2.2 (barrier transfer; PROVED).** Let $M$ be sound on $\mathcal{D}$ and factor through $I$. If $(X,\alpha),(X',\alpha') \in \mathcal{D}$, $I(X,\alpha) = I(X',\alpha')$ and $(X',\alpha')$ is not algebraic, then $M$ does not certify $(X,\alpha)$. Equivalently: a uniform argument over $\mathcal{D}$ cannot prove "every member of $\mathcal{C}\subseteq\mathcal{D}$ is algebraic" if $\mathcal{D}$ contains a non-algebraic pair that the argument cannot tell apart from members of $\mathcal{C}$.

*Proof.* If $M$ certified $(X,\alpha)$ it would certify $(X',\alpha')$, contradicting soundness. $\square$

The theorem is elementary; its content is the catalogue of separating models, and the fact (2.3–2.4) that the catalogue is short.

**Theorem 2.3 (trichotomy of transfer barriers; PROVED).** Suppose an instrument $I$ certifies, as part of its value, that $X$ is projective and $\alpha$ is a rational Hodge class. Then any separating model in the sense of 2.2 with $X'$ projective, $R=\mathbb{Q}$ and $\alpha'$ Hodge is a counterexample to the Hodge conjecture. Hence every transfer barrier against rational HC on projective varieties uses a separating model of one of three kinds: (K) non-projective compact Kähler; (Z) integral coefficients; (N) a non-Hodge class (the instrument does not see Hodge type).

*Proof.* Immediate from the definitions. $\square$

**Theorem 2.4 (the polarization is the exact boundary for abelian varieties; PROVED, part (b) citing Voisin).**
(a) Let $I_{\mathrm{HS}}(X,\alpha)$ be the isomorphism class of the pair (rational Hodge structure $H^1(X,\mathbb{Q})$, the class $\alpha \in \wedge^\bullet H^1$). On abelian varieties, $I_{\mathrm{HS}}(A,\alpha) = I_{\mathrm{HS}}(A',\alpha')$ implies: $\alpha$ algebraic $\iff$ $\alpha'$ algebraic. So no transfer barrier from projective models exists against a method on abelian varieties that factors through $I_{\mathrm{HS}}$, unless HC fails for some abelian variety.
(b) On complex tori, $I_{\mathrm{HS}}$ is not complete: for $n=2$ there are non-projective 4-dimensional complex tori $T$ of Weil type for $K=\mathbb{Q}(i)$ whose Weil classes are Hodge but not in the $\mathbb{Q}$-algebra generated by Chern classes of coherent analytic sheaves [Voisin 2002]. Hence every uniform argument over "complex tori with a K-action of Weil type" that would produce coherent sheaves (or analytic cycles) representing Weil classes is KILLED.
(c) In every dimension $2n \ge 4$ there are non-projective Weil-type complex tori $X$ whose Weil classes are not in the $\mathbb{Q}$-span of Chern characters $\mathrm{ch}(\mathcal{F})$ of coherent analytic sheaves. PROVED modulo Grothendieck–Riemann–Roch in rational cohomology for the projection $T\times S'\to T$ with $S'$ projective, applied to coherent analytic sheaves, and multiplicativity $\mathrm{ch}(\mathcal{F}\otimes p^*G) = \mathrm{ch}(\mathcal{F})\,p^*\mathrm{ch}(G)$ for $G$ locally free (O'Brian–Toledo–Tong; Grivaux). Take $X = T\times S'$, $S' = S^{n-2}$ with $S$ as in 1.7.

*Proof.* (a) An isomorphism of rational Hodge structures $H^1(A',\mathbb{Q})\cong H^1(A,\mathbb{Q})$ is induced by a quasi-isogeny $f: A \to A'$ (the category of abelian varieties up to isogeny is equivalent to polarizable rational Hodge structures of type $\{(1,0),(0,1)\}$, Riemann). For an isogeny $f$, $f^*$ and $f_*$ send algebraic classes to algebraic classes and $f_*f^* = \deg f$, so $f^*$ is a bijection on rational algebraic classes. (b) is Voisin's theorem; the Weil classes of $T$ are Hodge by 0.1 (the argument there uses only the K-action and the Hodge filtration, not a polarization). (c) With the diagonal K-action (signature $(2,2)+(n-2,n-2)$), $W_K(X) = W_K(T)\otimes W_K(S')$ by the computation in 1.7; write $w_X = w_T\otimes w_{S'}$. The intersection pairing on $W_K(S')\otimes\mathbb{C}$ is perfect (it pairs $\wedge^{2(n-2)}V_\psi$ with $\wedge^{2(n-2)}V_{\bar\psi}$), $W_K(S')$ is algebraic (1.7), and on the projective $S'$ the Chern characters of locally free sheaves span all algebraic classes ($K_0(S')_\mathbb{Q}\cong \mathrm{CH}^*(S')_\mathbb{Q}$). So there is $\beta = \sum_j b_j\mathrm{ch}(G_j)$, $G_j$ locally free, with $\int_{S'} w_{S'}\cup\beta = 1$. Suppose $w_X = \sum_i c_i\,\mathrm{ch}(\mathcal{F}_i)$. Then
$$w_T = p_{T*}(w_X\cup p^*\beta) = \sum_{i,j}c_ib_j\,p_{T*}\mathrm{ch}(\mathcal{F}_i\otimes p^*G_j) = \sum_{i,j}c_ib_j\,\mathrm{ch}\big(Rp_{T*}(\mathcal{F}_i\otimes p^*G_j)\big)$$
(first equality: only the component of $\beta$ of complementary degree survives the fibre integral; last: GRR, $\mathrm{td}(S') = 1$). The right side lies in the algebra generated by Chern classes of coherent sheaves on $T$, contradicting (b). $\square$

**What 2.3–2.4 say about the repository.** No repository no-go exhibits a non-algebraic model; none is a transfer barrier in the sense of 2.2. The integral ones (Family F1 in §6) use models of kind (Z) and do not touch rational HC. The only transfer barrier of kind (K) relevant to the Weil frontier is Voisin's, and it kills exactly the polarization-free arguments (twistor/hyperholomorphic transport valid on all complex tori; constructions of holomorphic bundles that never use projectivity). By 2.4(a), **no genuine transfer barrier against polarization-using methods on abelian varieties can be proved without first disproving HC for some abelian variety.** Every other no-go is a range barrier (§1), an object barrier (§3), or a dimension count.

*Remark 2.5 (why Markman's method passes Voisin's barrier; observation, not proved here).* The Buchweitz–Flenner deformation is local and valid on compact complex manifolds; the method still uses projectivity because the deformed class $\kappa(E)$ contains polynomial terms in the polarization, which confine its Hodge locus to the polarized Weil locus, and because the globalization uses the countability of components of relative Douady/Hilbert spaces.

---

## 3. Object barriers and the transport step

**Proposition 3.1 (semiregularity is sufficient, not necessary; PROVED).** Let $L$ be a line bundle on an abelian surface $B$ and $E = L\oplus L$. Then $E$ is not semiregular, yet $E$ deforms over the whole locus of the deformation space of $B$ on which $c_1(L)$ stays of type $(1,1)$.

*Proof.* $\mathrm{Ext}^2(E,E) = M_2(H^2(\mathcal{O}_B))$ has dimension $4$. The Atiyah class is $\mathrm{at}_E = \mathrm{at}_L\otimes\mathrm{Id}_2$, so each component $\sigma_q(c) = \mathrm{tr}(\mathrm{at}_E^q\circ c)/q! = \mathrm{at}_L^q\cdot\mathrm{tr}(c)/q!$ of the semiregularity map factors through the trace; the traceless part (dimension $3$) lies in $\ker\sigma$. On the other hand $L$ deforms to $L_t$ wherever $c_1(L)$ remains $(1,1)$ (exponential sequence), and $L_t\oplus L_t$ deforms $E$. $\square$

**Consequence for Hard Semiregularity (agent3_secant_realization §4; MASTER_SYNTHESIS §B).** The formula $\mathrm{ext}^2_A(E,E) = 12 + \tfrac1{12}\int d^4 + \tfrac{sq}{3}\int d\cdot D'^3 + 2\,\mathrm{ext}^1_0$ was re-derived here (HRR on the threefold $S$: $\chi(\mathrm{End}_0V) = (s^2-1)\chi(\mathcal{O}_S) + s\int_S c_2(V)\cdot d$, with $\chi(\mathcal{O}_S) = -\int d^4/24$) and is correct, as is the dimension $28 = h^{0,2}+h^{1,3}+h^{2,4}$ of the target. What it proves is that the Buchweitz–Flenner criterion fails for every simple centered divisor sheaf with $q>0$. The inference "the centered-divisor ansatz is rigorously ruled out" is not justified by 3.1. Type: RELATIVIZED to "full semiregularity of a divisor-supported sheaf on $A$ itself"; escaped (for $n=3$, discriminant $-1$) by Markman's reflexive Orlov-transform sheaf, whose own form is not semiregular either, made semiregular by equivariant descent to a quotient $(X\times\hat X)/\bar G$ and passage to a $\mu_{8d}$-twisted sheaf [2502.03415, intro and §11]. The live obstruction is semiregularity for higher-genus secant-square objects, which Markman notes his proof does not cover beyond genus 3.

**Proposition 3.2 (smoothing no-gos are artefacts for rational HC; PROVED).** For every closed subvariety $Z\subset X$ and resolution $\mu:\tilde Z\to Z$, $[Z] = (i\circ\mu)_*[\tilde Z]$, and HC admits $\mathbb{Q}$-combinations of classes of arbitrary (singular, reducible) subvarieties. Hence an obstruction to smoothing a given cycle, to small resolutions of its singularities, or to finding a smooth representative never obstructs algebraicity of a class; and any auxiliary-variety criterion stated for smooth $Y$ applies to $\tilde Z$.

*Proof.* Hironaka, plus the definition of the cycle class. $\square$

**Proposition 3.3 (dimension counts relativize to direct construction; PROVED).** Let $\mathcal{M}$ be a connected family of polarized Weil $2n$-folds with Weil local system $\mathbb{W}$, and $B\to\mathcal{M}$ a non-dominant family on which a cycle $Z_b$ with nonzero Weil component is constructed. Then the Weil classes of the generic member of $\mathcal{M}$ are algebraic if and only if the flat section through $[Z_b]$ is the specialization of an algebraic class from the generic point of $\mathcal{M}$ (the variational Hodge statement for that section). In particular a no-go of the form "family $B$ does not dominate $\mathcal{M}$" is RELATIVIZED to direct construction on a dominating family and escaped by the transport step.

*Proof.* If the generic member has an algebraic Weil class, specialization of cycles in the smooth proper family (Fulton, Ch. 10) gives algebraic classes on every fibre equal to the parallel transport; algebraic Weil classes form a K-subspace (K acts by correspondences $a^*$), and $W_K$ is one-dimensional over $K$, so all Weil classes are algebraic everywhere. The converse is the definition. $\square$

This is the step that every object no-go (Family F6) and every dimension no-go (F5) lives in. Its reduction to uniform witness degrees on a dense set of special points is written up in a companion package of this programme and is not duplicated here.

---

## 4. The logic layer

**Definition 4.1 (witness search).** Over $\overline{\mathbb{Q}}$: on input $(X,\alpha)$ with $X$ smooth projective over $\overline{\mathbb{Q}}$ given by equations and $\alpha$ a rational class, the search $\mathsf{W}$ enumerates $(m,Z_+,Z_-)$, $m\ge1$, $Z_\pm$ effective cycles over $\overline{\mathbb{Q}}$ of bounded degree, increasing the bound, and halts when $m\alpha = [Z_+]-[Z_-]$. That this is a $\Sigma^0_1$ procedure is the repository's statement (agent4_logic_obstructions; Simpson 2008).

**Theorem 4.2 (simultaneous escape and pruning; PROVED, (c) as an audit result).**
(a) $\mathsf{W}$ is sound and complete for algebraicity on its domain; its analytic analogue (Barlet/Douady spaces) is sound and complete on compact Kähler manifolds. Hence no transfer barrier (2.2) applies to $\mathsf{W}$: on Voisin's tori it does not halt on Weil classes, which is the correct answer.
(b) Each range barrier of §1 specifies a set $\mathcal{S}_B$ of witness shapes (products, divisor-derived objects, low-budget words) that never certify a Weil class on the Weil-generic fibre. $\mathsf{W}$ restricted to the complement of $\bigcup_B\mathcal{S}_B$ is still complete. So range barriers prune $\mathsf{W}$; they do not obstruct it.
(c) No no-go in the repository constrains the termination of $\mathsf{W}$ on Weil classes: each quantifies over a proper structured subclass of witnesses or auxiliary data (§6), or concerns another instrument. The one statement about witness degrees (4.3) concerns presentations by computable complex numbers, not $\overline{\mathbb{Q}}$-equations.

*Proof.* (a) $\mathsf{W}$ halts iff a witness exists, which is the definition of algebraicity; Douady/Barlet spaces parametrize analytic cycles. (b) By Cor. 1.5 and Thm 1.3(b), witnesses in $\mathcal{S}_B$ have zero Weil component on the generic fibre; removing them removes no successful witness. (c) By inspection of the inventory in §6. $\square$

The price of escaping every barrier is that $\mathsf{W}$ carries no termination proof: HC on a class is the $\Pi^0_2$ statement that $\mathsf{W}$ halts on all its Hodge inputs.

**Proposition 4.3 (the uncomputable-witness-degree family is a presentation artefact; PROVED).** In the family $A'_e = E_i\times E'_e$, $E'_e = \mathbb{C}/(\mathbb{Z}+i\tau_e\mathbb{Z})$, $\tau_e\in\mathbb{Q}_{>0}$ (agent4_logic_obstructions §3), given $\tau_e$ exactly as a rational number the minimal isogeny degree $E_i\to E'_e$ is computable. Uncomputability arises only because $\tau_e$ is presented as a computable real from which the halting stage cannot be read.

*Proof.* Isogenies $E_i\to E'_e$ of degree $N$ correspond to integer matrices with $ad-bc = N$, $ac+bd = 0$, $N/(c^2+d^2) = \tau_e$; for fixed rational $\tau_e = p/q$ this is a finite search for each $N$, and an isogeny exists: $z\mapsto pz$ maps $\mathbb{Z}[i]$ into $\mathbb{Z}+i\tau_e\mathbb{Z}$ ($p\cdot1\in\mathbb{Z}$, $p\cdot i = q\cdot i\tau_e$). So the minimum is found by searching $N = 1,2,\dots$ up to the degree of that isogeny. $\square$

Type: RELATIVIZED to computable-period presentations; escaped by $\overline{\mathbb{Q}}$-presentations (the repository notes the same escape). Not an obstacle to HC.

**Shoenfield (repository: agent4_logic_obstructions; m3_revmath).** RHC over $\overline{\mathbb{Q}}$ is $\Pi^0_2$, hence absolute between transitive models with the same ordinals: GENUINE barrier, kills every forcing/inner-model independence route forever.

**Period instrument (r22_a4 Thm 1.4).** The repository states that no effective transcendence bound can separate an algebraic from a non-algebraic Weil class. Correction: its own Thm 1.3 shows the Grothendieck period conjecture for $A$ implies algebraicity of $W_K(A)$, so periods are not blind in principle. Correct statement: the period relations implied by Deligne's absolute-Hodge theorem hold whether or not $W_K$ is algebraic, so *theorem-level* transcendence results cannot separate. Type: RELATIVIZED to proven transcendence theory; the only known escape (the period conjecture) strictly implies the target, so it is a worsening, not an escape.

---

## 5. Which instruments are fine enough

**5.1.** By 2.4(a), the polarized (equivalently, for abelian varieties, the bare) rational Hodge structure on $H^1$ is complete on abelian varieties: no projective model separates it, and a separating projective model would be a counterexample to HC.

**5.2.** Absolute-Hodge and motivated data: every Weil class is absolute Hodge [Deligne 1982] and motivated [André 1996]. A separating model would be a non-algebraic Weil class, i.e. a counterexample to HC; none is known. But a method that factors only through absolute-Hodge data proves at most absolute-Hodgeness; its gap to algebraicity is precisely the transport step of 3.3 (Deligne's Principle B gives transport for absolute Hodge classes; the same transport for algebraic classes is the variational Hodge statement). Type: RELATIVIZED to absolute-Hodge data; escaped by $J^*$ = algebraic transport.

**5.3.** The witness search $\mathsf{W}$ is the only instrument that is complete on every model class (4.2(a)).

**Answer to the converse question (PROVED as stated).** Fine enough, with no known separating model: (i) the rational Hodge structure on abelian varieties (provably no projective separator without refuting HC); (ii) absolute-Hodge/motivated data on Weil classes (separator would refute HC). The $\Sigma^0_1$ witness search escapes every no-go simultaneously, trivially for transfer barriers and by pruning for range barriers; what it lacks is a termination proof, and no repository no-go bears on termination.

---

## 6. The barrier lattice

Ordering (by method class, coarse to fine): polarization-free or integral methods (dead) $\subset$ functorial closure $\mathcal{R}(\mathrm{Hdg}^{\ne n})$ on the generic fibre (dead there) $\subset$ fixed-shape hosts and fixed families (dimension/representation-limited) $\subset$ special-fibre construction + transport ($J_\chi$, open: transport) $\subset$ unrestricted witness search $\mathsf{W}$ (complete; open: termination).

Proof-check column: "checked" = re-derived here; "plausible" = statement and proof sketch read, not re-derived; "overstated" = correct computation, unjustified conclusion.

### F0 Classical

| Obstacle | Instrument it kills | Type | Erased by / status |
|---|---|---|---|
| Atiyah–Hirzebruch torsion; Kollár non-torsion; Benoist–Ottem; Engel–de Gaay Fortman–Schreieder ($\theta^{g-1}/(g-1)!$) | integral targets / integral topology, K-theory, cobordism | GENUINE (Z) | pass to $\mathbb{Q}$; never touches rational HC |
| Voisin 2002 (Kähler) | polarization-free arguments | GENUINE (K); Thm 2.4 extends to all $2n\ge4$ | use projectivity (Rem. 2.5) |
| Lefschetz (1,1) only in codimension 1 | — | boundary, not a barrier | — |
| Hodge ⇒ absolute Hodge open | transcendental-only methods | RELATIVIZED | known for Weil classes (Deligne) |
| Cattani–Deligne–Kaplan; Voisin $\overline{\mathbb{Q}}$; Baldi–Klingler–Ullmo | — | tools, not barriers | used in transport arguments |
| Shoenfield absoluteness | independence routes | GENUINE | — |

### F1 Integral / parity (instrument: exact integral Mukai vector or integral class)

| Repository no-go (report) | Check | Type | Eraser |
|---|---|---|---|
| Integral-Hodge parity / global existence for odd $m$ (r8_a2 Thm 3) | checked | GENUINE for integral $v$; ARTEFACT for the frontier: EdGFS needs a *very general* ppav, and Weil-type ppavs are not very general in $\mathcal{A}_g$; transport is only needed along the Weil locus | rational multiples $2v$; stay in Weil locus |
| Odd-rank parity for equivariant DT4 (w4_l3) | plausible | GENUINE for exact integral rank; ARTEFACT for rational HC | multiples; twisting |
| Topological K-theory no-go for odd $m$ in $D^b(X_4,\alpha)$ (r10_a2 Thm 1) | plausible | as above | multiples; other Brauer classes |
| Determinant-parity floor (r16_a2 Thm 1); hidden no-go 2 (w2_l3) | plausible | as above | as above |
| Torsion-orbit node sets (r10_a3) | plausible | RELATIVIZED (node configurations) | Prop. 3.2 (smoothness not needed) |

### F2 Charge / functorial closure (instrument $I_\chi$; escape $J_\chi$, §1)

| Repository no-go | Check | Type |
|---|---|---|
| Product No-Go (agent2 §4.1); universal curve-product (c1r2) | checked; generalized to all $n$ (1.6 i) | RELATIVIZED, GENUINE in class |
| Beauville FM–Pontryagin weight, $\mathcal{R}$-closure (r17_a2 Thm 3.1); Pontryagin factorization (r11_a3) | checked (1.5) | same |
| Polarization-twisting (r17_a2) | checked (trivial) | same |
| FM invariance for divisor-derived bundles (r2_a2 §1.2); semihomogeneous / projectively flat (r9_a3, r5_a2); line-bundle and semihomogeneous complexes (c4r3 A) | checked via 1.6 iii | same |
| Singular-branch complete intersection, branched covers, flat conic/quadric bundles (r8_a3) | checked (charge item) | same |
| 1D-fibre relative square (r4_a1) | checked | same (budget + level) |
| Leray-spread (r18_a2 Thm 4.1) | checked items 1–2 | same; item 3 reduces to F3 |
| Adams scaling trap; no global Frobenius descent (m4) | plausible | likely instance (Adams operations preserve $\mathcal{R}$) |
| Künneth inheritance for Orlov-factored objects (c1r3 Wall 2) | plausible | RELATIVIZED to factored objects; escaped by Markman's non-factored transform |

### F3 Hodge level (instrument: correspondences through Hodge structures of level $< n$)

| Repository no-go | Check | Type |
|---|---|---|
| Hodge-level-3 isotrivial normal function, all base dimensions (r18_a2 Thm 3.1); collapse of Prym–Ceresa pushforwards | plausible (uses its Thm 2.1) | RELATIVIZED; escape = codimension-$n$ correspondence from $Y$ with $h^{n,0}(Y)>0$, which the report itself notes is of the same depth as the target: REDUCED to an equal-strength reformulation |
| Normal-function double no-go (r19_a4); coniveau-1 channels (r9_a3, r21_a2) | plausible | same |

### F4 Group / representation / host (instrument: a host whose Hodge symmetry group contains a specified larger group)

| Repository no-go | Check | Type / eraser |
|---|---|---|
| $\mathrm{Spin}(6,6)$ signature (r11_a1 Thm 3.1) | arithmetic checked; hypothesis that the host polarization be $\mathrm{Spin}(q_h)$-invariant is extra | RELATIVIZED; a host polarization need only be $\mathrm{Hg}$-invariant |
| Kuga–Satake $\mathrm{U}(1,3)\subset\mathrm{SO}(2,6)$ double no-go (c3r3); Kuga–Satake for $B_2\times B_2$ (r14_a1) | plausible | RELATIVIZED to orthogonal hosts; $\mathrm{SU}(n,n)$ has no orthogonal isogeny for $n\ge3$ (genuine for that host type) |
| Deligne–Satake weight-1 (r10_a1); pure-spinor (r4_a2); Tannakian incommensurability GM5/EPW (r13_a1) | plausible | RELATIVIZED to the named hosts |
| Hyperholomorphic / twistor transport, $n\ge3$ (r3_a2, r11_a1, c1r3 Wall 3) | plausible | RELATIVIZED; also inside Voisin's barrier (twistor lines leave the projective locus) |
| Homogeneous Fano scan (r11_a2); 9D standard host (r20_a2); strict CY3 and product $\mathbb{P}^3$-fold (r19_a2); Ito–Zou non-transfer, Oberdieck GW (r20_a4); modular NL (r23_a4) | plausible | RELATIVIZED to the host class; escape: hosts with Hodge group of type $\mathrm{SU}(n,n)$ (Prym families, the Weil family itself) or derived symmetries |

### F5 Dimension counts (instrument: direct construction on a dominating family)

| Repository no-go | Type / eraser |
|---|---|
| Cyclic covers of $\mathbb{P}^1$ fail dimension (agent2 §4.2); reflection-only covers (r2_a1); exhaustive no-go for dominant non-split sixfolds from $G_{31},G_{32},G_{33}$ (r3_a1, r4_a1, r5_a1); cyclic-cover dominance (r14_a1); higher-genus base covers (w4_l1); hypersurface/CI period rank (r9_a2, r4_a3, m4r5) | GENUINE as counts; RELATIVIZED to direct construction; escaped by the transport step (Prop. 3.3) |
| Total $C_3$-cover splitness (r17_a2 Cor. 1) | criterion "no prime $\equiv 2 \bmod 3$ divides $|G|$" not proved in the report as read: unverified |

### F6 Object deformation (instrument: deformation of a fixed object class)

| Repository no-go | Check | Type / eraser |
|---|---|---|
| Hard Semiregularity (agent3 §4) | formula checked; conclusion overstated (3.1) | RELATIVIZED to full BF semiregularity of divisor sheaves on $A$; escaped by equivariant descent + twisting (Markman) |
| Micro-window closure, self-duality conservation law (r7_a2, r8_a2); Wall 1 $n=3\to4$ (c1r3); Massey smoothing (r5_a2); exact spectral-sequence Atiyah (c2r3); specialize-and-deform first-order obstructions (c3, c3r2); Schottky first-order (r8_a2); gerbe sign-lock, $HT^2$ cosections (r10_a2, r16_a2); equivariant Perry semiregularity (r15_a2); Brauer-twisted Markman cannot reach non-split (r6_a1); $n=3$ vs $n=4$ secant escapes (r6_a2); BLS screening (r3_a2); Poincaré-bundle extensions (c1r4) | plausible | RELATIVIZED to the object class; obstruction of an object is not an invariant of its class (3.1, Markman's non-semiregular vs descended sheaf); the class-level question is the transport step |

### F7 Local analytic / smoothing (instrument: smooth representatives)

| Repository no-go | Type |
|---|---|
| Universal birational Hartogs, triple-point Hilbert–Burch (r6_a3); small resolutions of nodes (r10_a3); smoothing the split-locus cycle (r8_a4); calibration rigidity, η-null (r6_a4, r7_a4); blowup realization (r3_a3); trace-obstruction blowup for codim-2 CIs (r2_a2) | ARTEFACT for rational HC (Prop. 3.2): correct local statements, irrelevant to algebraicity of classes |

### F8 Arithmetic / p-adic (instrument: characteristic-$p$ or $p$-adic data)

| Repository no-go | Type |
|---|---|
| Lifting route needs algebraization (b3); logical inertness of crystalline Frobenius (m4r4); Frobenius island (m4r3); bounded-degree $p$-adic lifting (r9_a4); non-uniform mod-$p$ (r14_a4); unit trap (r11_a4); Greenberg–Elkik–Rond cutoff (r9_a1) | REDUCED to an algebraization problem of HC strength (reformulation, not progress); no separating model known (Tate conjecture open), so not a transfer barrier |

### F9 Logic / complexity / period / other

| Repository no-go | Type |
|---|---|
| ZFC-independence ("Trojan horse") route (agent4) | GENUINE (Shoenfield) |
| Uncomputable witness degrees over computable $\mathbb{C}$ (agent4) | RELATIVIZED to computable-period presentations (Prop. 4.3) |
| Period-indistinguishability (r22_a4 Thm 1.4) | overstated; RELATIVIZED to theorem-level transcendence (§4) |
| Weihrauch continuity obstruction, bound-finding vs boundedness (r17_a4, m3) | RELATIVIZED to presentation type; no bearing on HC |
| Complexity-transfer guardrails (m1, m2 "anti-hardness-laundering", wire-count scope) | ARTEFACT as obstacles: no hypothesis of the transferred results applies to Hodge; correctly flagged by the repository as non-transfers |
| Structural blindness to RHC disproof (r10_a3) | GENUINE for that method (cohomological invariants cannot refute rational HC) |
| Bloch–Beilinson / Roitman barrier (r2_a3); R-equivalence and unramified cohomology decoupling (r4_a4) | ARTEFACT for cohomological HC (Chow-level or birational invariants blind to rational Hodge classes) |
| Fano-of-lines realization (agent3) | reformulation that worsens the problem (the report says so); not an obstacle |

---

## 7. Corrections to the programme's statements (found during the inventory)

1. MASTER_SYNTHESIS §1 says the centered-divisor secant ansatz is "rigorously ruled out". What is proved is failure of the Buchweitz–Flenner criterion for it (3.1).
2. r22_a4 Thm 1.4 (period-indistinguishability) is stated without the qualifier "theorem-level"; under the period conjecture periods separate (its own Thm 1.3).
3. r8_a2 Thm 3 is correct for very general ppavs but is used as if it obstructed transport along the Weil locus; Weil-type ppavs are not very general in $\mathcal{A}_g$.
4. The frontier is narrower than in MASTER_SYNTHESIS: HC is known for all abelian varieties of dimension $\le 5$ (Markman 2509.23403) and the $2n\to 2n+2$ compensation is Schoen's degeneration mechanism (Compositio 114, 1998, Prop. 10).

## References

A. Weil, Abelian varieties and the Hodge ring (1977). B. Moonen, Yu. Zarhin, Weil classes on abelian varieties (1998). C. Voisin, A counterexample to the Hodge conjecture extended to Kähler varieties, IMRN 2002. P. Deligne, Hodge cycles on abelian varieties (1982). Y. André, Pour une théorie inconditionnelle des motifs (1996). R.-O. Buchweitz, H. Flenner, A semiregularity map for modules and applications to deformations (2003). E. Markman, arXiv 2502.03415; arXiv 2509.23403. C. Schoen, Compositio 114 (1998). A. Beauville, Sur l'anneau de Chow d'une variété abélienne (1986). P. Engel, O. de Gaay Fortman, S. Schreieder, arXiv 2507.15704. M. Atiyah, F. Hirzebruch (1962). J. Kollár (1992). O. Benoist, J. C. Ottem (2020). C. Simpson, Algebraic cycles from a computational point of view, TCS 392 (2008). J. Grivaux, Chern classes in Deligne cohomology for coherent analytic sheaves (2010). N. O'Brian, D. Toledo, Y. Tong, Grothendieck–Riemann–Roch for complex manifolds (1981). W. Fulton, Intersection Theory, Ch. 10. H. Hironaka (1964). E. Cattani, P. Deligne, A. Kaplan (1995). G. Baldi, B. Klingler, E. Ullmo (2024). J. Shoenfield (1961).
