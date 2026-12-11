# SexticConiveauVersusWeilFrontier: proofs

Status: informal, not independently audited. The generalized Hodge conjecture (GHC) for general even sextic fourfolds remains open, and nothing here proves it.

## 0. Setting, notation, credits

$X=\{F=0\}\subset\mathbb P^5$ is a smooth sextic with $F$ even in $Y=(Y_0,Y_1,Y_2)$, $\tau[X:Y]=[X:-Y]$, and $Q=X/\tau$. Write $H=H^4(X,\mathbb Q)^\tau=H^4(Q,\mathbb Q)$ and $H_{\rm prim}$ for its primitive part. Its Hodge numbers are $(h^{3,1},h^{2,2},h^{1,3})=(208,866,208)$, so $\operatorname{rk}H_{\rm prim}=1282$. Voisin observed that $H$ has Hodge coniveau $1$. GHC predicts geometric coniveau $1$, meaning $H$ is supported on a divisor. $\mathcal B$ is the smooth locus in $\mathbb P^{235}=\mathbb P(S_6^+)$. "Very general" means outside a countable union of proper closed subsets of $\mathcal B$.

**Results from others that we use, by name.**
- The hodge.computer sextics project (repository `hodge-computer/sextics`):
  - the dimension table (§4.1);
  - the generic support criterion (§4.4), which says a polarizable sub-variation over a dominant base change is $0$ or everything, and which proves $\sum_i h^{2,0}(E_i)\ge208$;
  - the sector table (§4.4);
  - the obstructions in §4.6;
  - the split theorem (3A.1–3A.3);
  - the polarized-split decomposition and the exterior-power criterion (3A.4–3A.6).
- Diamond (arXiv 2603.29157): the certificate reformulation. It is not used below.
- Voisin: the coniveau observation, the GHC/Bloch philosophy for symmetric complete intersections, and the conjecture on K3 surfaces.
- Markman (arXiv 2509.23403, 2502.03415): HC for abelian varieties of dimension $\le5$ and for split Weil sixfolds.
- Bolognesi–Laterveer (arXiv 2310.11981): algebraic Kuga–Satake for order-three K3 surfaces.
- Morrison: Shioda–Inose structures on K3 surfaces with $\rho\ge19$.
- Standard inputs from Deligne (Weil I/II monodromy lemma; semisimplicity), André (algebraic monodromy is normal in $\mathrm{MT}^{\rm der}$), Bloch–Srinivas, and Lefschetz theory (SGA 7).

**What is ours.** Theorems 1, 2, 3, 6, 7 and 10, Propositions 4, 5, 8, 9 and 11, the classification tables in §5–§6, and the ranked list of routes.

---

## 1. Monodromy of the invariant variation

### Lemma 1.1 (fixed-point nodes are anti-invariant)
Suppose $F\in S_6^+$ has an ordinary node at a point $p$ of a fixed plane $\Pi_X=\{Y=0\}$ or $\Pi_Y=\{X=0\}$. Then the vanishing cycle $\delta$ satisfies $\tau_*\delta=-\delta$, and the Picard–Lefschetz transformation $T_\delta$ acts trivially on $H$.

*Proof.* Take $p\in\Pi_X$ and the affine chart $X_0=1$, with local coordinates $(x_1,x_2,y_0,y_1,y_2)$ centred at $p$. There $\tau=\operatorname{diag}(1,1,-1,-1,-1)$. Evenness forbids monomials of odd $y$-degree, so the quadratic part of the local equation is $q_1(x)+q_2(y)$ with no mixed terms. A node means $q_1$ and $q_2$ are nondegenerate. Diagonalize each block separately, so that $q=\sum z_i^2$ with $\tau$ still diagonal with entries $(+,+,-,-,-)$. The vanishing sphere is the real sphere $\{z\in\mathbb R^5:\sum z_i^2=\varepsilon\}$. On it $\tau$ is a linear map of determinant $-1$, so it has degree $-1$, giving $\tau_*\delta=-\delta$.

For $p\in\Pi_Y$, use the chart $Y_0=1$. There $\tau$ is $[X:Y]\mapsto[-X:Y]$, i.e. $\operatorname{diag}(-1,-1,-1,+1,+1)$, again of determinant $-1$.

For $x\in H$ we get $x\cdot\delta=\tau x\cdot\tau\delta=-x\cdot\delta$, so $x\cdot\delta=0$ and $T_\delta x=x\pm(x\cdot\delta)\delta=x$. ∎

### Lemma 1.2 (free double nodes give reflections)
Let $p\notin\Pi_X\cup\Pi_Y$. The even sextics singular at $p$, and hence at $\tau p$, form an irreducible divisor $D_{\rm free}\subset\mathbb P^{235}$. A general member has exactly two singular points, $p$ and $\tau p$, and both are ordinary nodes. Let $\delta,\delta'=\tau_*\delta$ be the vanishing cycles and put $e=\delta+\delta'$. Then $e\in H_{\rm prim}$, $e^2=4$, and on $H$ the local monodromy is the reflection $s_e(x)=x-\tfrac{2(x\cdot e)}{e\cdot e}e$.

*Proof.* Even sextics realize every 2-jet at a free point $p$. Given a target jet, choose a sextic $g$ with that 2-jet at $p$ that vanishes to order $3$ at $\tau p$. Then $g+\tau^*g$ is even and has the same 2-jet at $p$. So the condition "singular at $p$" is $6$ independent linear conditions, and the incidence variety $\{(F,p)\}$ is a projective bundle over the irreducible 5-dimensional set of free points. Its image has codimension $1$ and is irreducible.

Full jet freedom at $p$ together with Bertini away from the base locus $\{p,\tau p\}$ shows that a general member has ordinary nodes at $p,\tau p$ and nowhere else.

In dimension $4$ we have $\delta^2=2$ and $\delta\cdot\delta'=0$, so $e^2=4$. The local monodromy is $T_\delta T_{\delta'}$ with $T_\delta x=x-(x\cdot\delta)\delta$. For $\tau$-invariant $x$ we have $x\cdot\delta=x\cdot\delta'=:a$, so $T_\delta T_{\delta'}x=x-ae$. Since $x\cdot e=2a$ and $e\cdot e=4$, this is $s_e(x)$. ∎

### Theorem 1 (full orthogonal monodromy)
Let $\Gamma\subset O(H_{\rm prim})$ be the monodromy of $R^4\pi_*\mathbb Q^\tau$ over $\mathcal B$. Its Zariski closure is $O(H_{\rm prim})$, an orthogonal group of rank $1282$ and signature $(866,416)$.

*Proof.* Take a general line $L\subset\mathbb P^{235}$. It meets the discriminant transversally, at general points of its three components: $D_{\rm free}$, $D_X$ (a node on $\Pi_X$) and $D_Y$ (a node on $\Pi_Y$). By the Zariski–Lefschetz theorem, $\pi_1(L\setminus\text{discriminant})\to\pi_1(\mathcal B)$ is surjective and the source is generated by meridians. By Lemma 1.1 the meridians around $D_X$ and $D_Y$ act trivially on $H$. By Lemma 1.2 those around $D_{\rm free}$ act as the reflections $s_e$. So $\Gamma$ is generated by the reflections $s_e$, $e\in E$, where $E$ is the set of classes from Lemma 1.2.

$E$ is a single $\Gamma$-orbit up to sign. This is the standard conjugacy of vanishing cycles attached to an irreducible discriminant component (SGA 7 XVIII; Voisin, *Hodge Theory II*, Ch. 3), applied to $D_{\rm free}$.

$E$ spans $H_{\rm prim}$. The even linear system is the pullback of a very ample system on the quotient $P=\mathbb P^5/\tau$, which has only quotient singularities. The pencil $L$ is a Lefschetz pencil of hyperplane sections $Q_t=X_t/\tau$ of $P$. Lefschetz theory with $\mathbb Q$-coefficients holds on a variety with quotient singularities, where rational cohomology satisfies Poincaré duality. It says the vanishing cycles span $\ker(H^4(Q_t)\to H^6(P))=H^4(Q_t)_{\rm prim}=H_{\rm prim}$. The vanishing cycles at the $D_X$ and $D_Y$ points are zero in $H$ by Lemma 1.1. The vanishing cycle at a $D_{\rm free}$ point is the image of $\delta$ in $H^4(Q)$, which is $\tfrac12e$. So $E$ spans.

Deligne's lemma (Weil I, §5, and Weil II, 4.4.1–4.4.2, orthogonal case) then applies. A group generated by reflections in a spanning set of vectors of fixed nonzero square that forms one orbit acts irreducibly, and its Zariski closure is either finite or the full orthogonal group.

Finite monodromy would make the period map locally constant. It is not: §4.4 of hodge.computer shows the Higgs field at the Fermat member is nonzero, since the multiplication $R_6^+\otimes R_6^-\to R_{12}^-$ is surjective. So the closure is $O(H_{\rm prim})$.

The signature comes from Hodge–Riemann. On primitive $H^{p,q}$ of a fourfold, $i^{p-q}Q(x,\bar x)>0$, so the cup product is negative on $(H^{3,1}\oplus H^{1,3})_{\mathbb R}$ (dimension $416$) and positive on $H^{2,2}_{\mathbb R}$ (dimension $866$). ∎

*Inputs taken as standard:* Lefschetz theory on the quotient $P$ with rational coefficients; conjugacy of vanishing cycles for an irreducible discriminant component; and Deligne's reflection lemma. Lemmas 1.1 and 1.2 are fully proved above.

---

## 2. Mumford–Tate group at the very general point

### Theorem 2
For very general $X\in\mathcal B$:
1. $\mathrm{MT}(H_{\rm prim})^{\rm der}=SO(H_{\rm prim})$;
2. $\operatorname{End}_{\rm HS}(H_{\rm prim})=\mathbb Q$, $H_{\rm prim}$ is an irreducible Hodge structure, and $H_{\rm prim}\cap H^{2,2}=0$ (no Hodge classes);
3. $H_{\rm prim}$ is **not of abelian type**: it is not in the Tannakian category generated by $H^1$ of abelian varieties and Tate twists.

*Proof.* (1) By André (Compositio 82, 1992), at a very general point the identity component of the algebraic monodromy group is a normal subgroup of $\mathrm{MT}^{\rm der}$. By Theorem 1 that identity component is $SO(H_{\rm prim})$. The Mumford–Tate group preserves the polarization up to scalar, so $\mathrm{MT}^{\rm der}\subseteq SO(H_{\rm prim})$, and equality follows.

(2) $SO$ of a quadratic space of dimension $\ge3$ acts absolutely irreducibly, so its commutant is the scalars. It also has no invariant vectors.

(3) For a Hodge structure $V$ of abelian type, $\mathrm{MT}(V)$ is a quotient of the Mumford–Tate group of a sum of $H^1(A_i)$. The Hodge cocharacter of that group acts on its Lie algebra with weights in $\{-1,0,1\}$, so $\operatorname{Lie}\mathrm{MT}(V)_{\mathbb C}$ has only the types $(-1,1),(0,0),(1,-1)$.

Here $\operatorname{Lie}\mathrm{MT}\supseteq\mathfrak{so}(H_{\rm prim})\cong\Lambda^2H_{\rm prim}(4)$. This contains $\Lambda^2H^{3,1}$, of type $(6,2)-(4,4)=(2,-2)$ and dimension $\binom{208}{2}=21528\neq0$. ∎

*Remark.* The same argument shows the period domain of the variation is not Hermitian symmetric. A weight-2 orthogonal domain with $h^{2,0}=208\ge2$ is not of Hermitian type. So the variation is not a Shimura-type family and carries no Hecke correspondences.

### Corollary 3 (abelian-type no-go)
Let $X$ be very general, and let $M$ be a Hodge structure of abelian type. This includes:
- $H^*$ of abelian varieties of any dimension, Weil-type or not;
- curves and products of curves;
- K3 surfaces through Kuga–Satake;
- cubic fourfolds;
- hyper-Kähler varieties of $K3^{[n]}$ or generalized-Kummer type;
- level-one threefolds, in particular Fano threefolds, through their intermediate Jacobians;
- sub-quotients and tensor constructions of all of these.

Then every morphism of Hodge structures $M\to H_{\rm prim}(k)$ is zero. In particular, no correspondence from such a variety reaches any nonzero class of $H_{\rm prim}$. Markman's theorems, Kuga–Satake algebraicity, and the Weil-frontier reductions (U) and (M4) of WeilFrontierObstacleErasure therefore give no information about $H$ at a very general even sextic.

*Proof.* The image of a nonzero morphism would be a nonzero sub-Hodge structure of $H_{\rm prim}$ of abelian type. By Theorem 2(2) it would be all of $H_{\rm prim}$, contradicting Theorem 2(3). ∎

### Proposition 4 (a single support component carries everything)
Suppose $Z\subset X$ is a divisor supporting $H_{\rm prim}$ at a very general $X$, and let $\tilde Z_i$ be resolutions of its components. Then a single component $\tilde Z_{i_0}$ already has $P\circ\mathrm{Gysin}:H^2(\tilde Z_{i_0})(-1)\twoheadrightarrow H_{\rm prim}$, where $P$ is the $\tau$-averaged primitive projection. Consequently:
- $h^{2,0}(\tilde Z_{i_0})\ge208$;
- $h^{1,1}(\tilde Z_{i_0})\ge866$;
- $H^2(\tilde Z_{i_0})$ is not of abelian type.

This sharpens the bound $\sum_ih^{2,0}(E_i)\ge208$ in hodge.computer §4.4.

*Proof.* Each $P\circ\mathrm{Gysin}_i$ is a morphism of Hodge structures, and its image is $0$ or $H_{\rm prim}$. The second alternative follows from irreducibility, which already holds at the very general point by the §4.4 criterion: Hodge sub-structures at a very general point are monodromy-stable. The sum of the images is $H_{\rm prim}$, so some image is all of it. Strictness gives the Hodge-number bounds. Non-abelian type follows from Corollary 3. ∎

The same holds verbatim for the curve-family corollary of §4.4. The parameter surface must itself satisfy $p_g\ge208$, and its $H^2$ must not be of abelian type. This excludes symmetric squares of curves, Fano surfaces of lines on cubic threefolds, abelian surfaces, and products of curves.

---

## 3. Where the known families sit: the abelian-type locus

Let $\mathrm{AbT}\subset\mathcal B$ be the set of $X$ with $H_{\rm prim}$ of abelian type. It is a union of Mumford–Tate loci, hence a countable union of closed algebraic subvarieties (Cattani–Deligne–Kaplan). By Theorem 2 it is a proper subset.

### Proposition 5 (split sextics are of abelian type)
For smooth $F=f(X)+g(Y)$, $H$ is of abelian type.

*Proof.* We use the notation of hodge.computer 3A.

**Step 1: $U_f$ is of abelian type.** $U_f=[V_f\otimes H^1(E)]^{\mu_3}\cong H^3(T_f\times E)^{\mu_3}$. It is a summand of $H^3$ of a resolution of the Fano threefold $W_f$, modulo exceptional classes. A resolution of a Fano threefold with terminal quotient singularities is rationally connected, so $h^{3,0}=0$. Hence $U_f$ has level one, and is $H^1$ of an abelian variety up to twist.

**Step 2: $V_f(-1)\subset U_f\otimes H^1(E)$.** Let $\theta\in H^1(E)\otimes H^1(E)$ be the polarization class, $\theta=\theta_{\zeta,\zeta^2}+\theta_{\zeta^2,\zeta}$ in eigencomponents. Then
$$V_f\otimes\theta=V_{f,\zeta}\otimes\theta_{\zeta^2,\zeta}+V_{f,\zeta^2}\otimes\theta_{\zeta,\zeta^2}.$$
In each term the first two tensor factors are $\mu_3$-invariant together. So $V_f\otimes\theta\subset U_f\otimes H^1(E)$. Both sides are rational sub-Hodge structures, and $V_f\otimes\theta\cong V_f(-1)$. So $V_f$ is of abelian type, and likewise $V_g$.

**Step 3: conclusion.** By 3A.3, $H^4(X)^\tau$ is the sum of Tate classes and $[V_f\otimes V_g]^{\mu_3}$, through the birational model $(T_f\times T_g)/\mu_3$ of $Q$ and blow-up formulas whose added summands are Tate or of lower weight. ∎

### Proposition 6 (the polarized family is of abelian type)
For $F_f=f(X+Y)+f(X-Y)$, every summand in the decomposition table of 3A.5 is of abelian type:
- the sixth-root and third-root pairs, via Fano companions as in Proposition 5;
- the joining term $\Lambda^2H^1(C)(-1)$;
- the K3 term $\Lambda^2V_2$, where $V_2\subset H^2(S_f)$ is of abelian type by the Kuga–Satake construction, as a Hodge-theoretic statement.

So the polarized family lies in $\mathrm{AbT}$.

### Classification of the hodge.computer mechanisms

| Mechanism (location in hodge.computer) | What its cohomological input is | Abelian-type filter | Symmetry filter | Can it reach the very general $X$? |
|---|---|---|---|---|
| Fano elliptic companion, contraction (3A.2–3A.3) | $H^3$ of Fano threefolds $\otimes H^1(E)$ | abelian type (Prop. 5) | needs $f(X)+g(Y)$ | **No** (two independent reasons) |
| Second elliptic companion $W_{23,f}$ (3A.5) | $H^3$ of a Fano threefold | abelian type | polarized family | **No** |
| Kuga–Satake exterior power (3A.6) | KS abelian variety | abelian type | polarized family | **No** |
| Moving lines on a cubic threefold (3B.11) | Fano surface of lines, $H^2=\Lambda^2H^3$ | abelian type | residual sectors only | **No** |
| Level-one sectors of weighted CY threefolds (3B.1, 3D.4: Hodge $(48,48)$, $(33,33)$) | $H^3$ sector with no $(3,0)$ part | abelian type (level one) | reflection or order-three | **No** |
| Reflection quotients / Fano quotients (3.3, 3B) | Bloch–Srinivas on rationally connected quotients | **passes** (coniveau from $\mathrm{CH}_0$, no abelian constraint) | needs reflections | **No** (symmetry, Thm 7) |
| Quadratic-net pair correspondence (3C) | weighted Fano quotient and a family of Fano threefolds | the Fano-threefold part is abelian type; not decided for the whole mechanism | composition through a net (127 of 235) | **No** (not dominant) |
| Deck/exchange descent, cyclic-six, cyclic-seven (§4.2–4.3) | finite quotients | passes | needs $\mu_6$, $\mu_7$ | **No** (Thm 7) |
| Hodge loci of surface sections (3D, 3D.8) | divisor classes on moving surfaces | passes | paired signs / exchanges | **No** as constructed; the dimension count of §4.6 is negative for complete-intersection surfaces |
| Generic criterion with dominating curve families (§4.4) | parameter surface $T$ | passes only if $H^2(T)$ is not of abelian type (Prop. 4) | dominance required | **Open**: the live route |
| Bloch–Srinivas on $Q$ itself (§6.2) | $\mathrm{CH}_0(Q)$ | passes | none | **Open**: equivalent in strength |

"Abelian type" in the third column is proved for the split and polarized families (Propositions 5 and 6). For 3B.11 and the level-one sectors it is immediate from the cohomology named in the second column. The quadratic-net row is left undecided on purpose.

---

## 4. Symmetry and charge

### Theorem 7 (symmetry confinement)
At a very general $X$, every automorphism of $X$ acts on $H_{\rm prim}$ by $\pm1$. The set of $X$ admitting an automorphism that acts on $H_{\rm prim}$ by anything other than $\pm1$ is contained in a countable union of proper closed subsets.

Hence every method that splits $H$ into characters of an extra finite symmetry produces nothing at the very general point. This covers reflections, paired signs, cyclic-six, order-three and cyclic-seven. All of these are confined to proper closed loci; by the §4.1 table the largest is the one-reflection locus, of dimension $161$ of $235$.

*Proof.* An automorphism preserves the polarization and acts on $H_{\rm prim}$ as an automorphism of Hodge structures, i.e. an element of $\operatorname{End}_{\rm HS}(H_{\rm prim})^\times\cap O=\{\pm1\}$ by Theorem 2(2). The exceptional set lies in the complement of the very general locus. ∎

### Proposition 8 (charge collapses to parity)
In the barrier calculus of HodgeNoGoBarrierCalculus, the charge comes from a torus in the centralizer of the Mumford–Tate group (for Weil classes, the norm-one torus of $K$). For the very general even sextic:
- the centralizer of $\mathrm{MT}(H_{\rm prim})$ in $GL(H_{\rm prim})$ is $\mathbb G_m$;
- on $H^4_{\rm prim}(X)=H_{\rm prim}\oplus H^-_{\rm prim}$ the only extra charge is the $\tau$-grading, a finite $\mu_2$.

So the charge calculus here is exactly the parity rule of hodge.computer §4.4: even deformations have even numerators, $\delta_C(B|_C)=0$ for $B\in S_6^+$, and there is the injective-block-projection example. The charge calculus has two halves:
- its Weil-blindness half (Cor. 1.5 there: "functorial closure of charge-0 data has no Weil component") has as sextic analogue "the closure of $\tau$-even data has no component in $H$". This is precisely the §4.4 restriction test $E_C^-\subseteq E_C^+\Rightarrow$ pairing $=0$;
- the continuous-charge half has no analogue. No $U(1)$ charge exists, so there is no charge barrier against methods that use odd data.

*Proof.* The centralizer statement is Theorem 2(2). So any charge operator that commutes with the Hodge structure acts on $H_{\rm prim}$ by a scalar, and the only scalar grading is the weight, which carries no information. Inside $H^4_{\rm prim}(X)$ the piece $H_{\rm prim}$ is cut out by $\tau$. It has $h^{4,0}=0$ while $H^-_{\rm prim}$ has $h^{4,0}=1$, so the two pieces are not isomorphic and the $\tau$-grading is canonical. Whatever endomorphisms $H^-$ may have do not act on $H$. ∎

---

## 5. The obstructions of hodge.computer §4.6 against the barrier inventory

The verdicts use the typing of HodgeNoGoBarrierCalculus §6: GENUINE, RELATIVIZED or ARTEFACT.

| hodge.computer obstruction (§4.6 unless stated) | Our barrier family | Verdict | Escape |
|---|---|---|---|
| Averaging ideal: changing a residue representative inside a fixed quotient cannot enlarge the image (§3.1, §4.6 intro) | charge (finite, $\mu_2$ and symmetry characters) | RELATIVIZED | a new correspondence, as they say |
| Paired-sign symmetries give 86 of 236 affine dimensions | symmetry confinement (Thm 7) | GENUINE for symmetric methods | none inside symmetric methods |
| Surface fibres $p_g$: $20\to2\to0$; nontrivial order-three characters keep holomorphic forms | host/representation | GENUINE for the fibration-with-algebraic-fibres method | another fibration |
| Natural cubic cover: $V_{\rm std}$, uniruled quotients of the $S_3$-closure cannot serve it | host/representation | GENUINE for uniruled intermediate quotients of that closure | non-uniruled hosts (they note this) |
| Fano-extension density test: $647<6503$ and $632<6596$; moving weighted Fano: $40<70$, $70<196$ | dimension count (our Prop. 3.3: these relativize to direct construction) | RELATIVIZED | excess loci, independent cycles. Unlike the Weil case, there is **no transport escape**: no Hecke correspondences (Remark after Thm 2) |
| Surface sections: motions minus invariant 2-forms $<0$ for $e_i\le4$ | dimension count | RELATIVIZED | excess or non-complete-intersection surfaces |
| (new) curves on $X$: $\chi(N_{C/X})=1-g$ (Prop. 9) | dimension count | RELATIVIZED | obstructed (super-abundant) curve families |
| (new) abelian-type no-go (Cor. 3) | host/representation | **GENUINE, unconditional** at the very general point | none for abelian-type hosts |
| (new) single-component bound (Prop. 4) | range barrier | GENUINE (it prunes) | none needed: it is a constraint, not a kill |

**Answer to (c).** The §4.6 obstructions are all instances of three of our families: charge, host/representation and dimension count. None is new to the inventory as a type. Two of our results are genuinely new for this problem:
- the abelian-type no-go, which is unconditional and applies to all hosts of abelian type at once;
- the absence of a transport escape. The Weil frontier lives on Shimura varieties with Hecke-dense known-algebraic special loci (WeilFrontierObstacleErasure, Thm 5). The sextic frontier lives on a non-Hermitian orthogonal variation, so "build at special points and transport" has no structural support.

### Proposition 9 (curves on the Calabi–Yau fourfold)
For a smooth curve $C$ of genus $g$ on $X$, $\chi(N_{C/X})=1-g$. A family of curves moving in a fixed $X$ in two dimensions therefore needs $h^1(N_{C/X})\ge g+1$.

*Proof.* $K_X=0$, so $\deg N_{C/X}=-\deg T_C=2g-2$. Riemann–Roch for a rank-3 bundle gives $\chi=2g-2+3(1-g)=1-g$. ∎

Unobstructed curve families on $X$ have dimension $\le1$. The two motions required by the curve-family corollary of §4.4 must come from super-abundant families. This complements the §4.6 count for complete-intersection surfaces.

---

## 6. Crossovers

### 6.1 The polarized family is the Weil/Kuga–Satake corner

**Theorem 10.** Let $S_f=\{w^2=f\}$ and $F_f=f(X+Y)+f(X-Y)$.

(a) If the Kuga–Satake correspondence of $S_f$ is algebraic, then all of $H^4(F_f)^\tau$ is divisor-supported. This is the 3A.6 criterion of hodge.computer, restated.

(b) The literature records algebraic Kuga–Satake for:
- order-three non-symplectic K3 surfaces with a fixed curve (Bolognesi–Laterveer, used by hodge.computer);
- K3 surfaces with a Shioda–Inose structure, in particular $\rho\ge19$ (Morrison), where $T(S)$ is algebraically Hodge-isometric up to scale to $T(A)\subset H^2(A)$ of an abelian surface $A$.

So the support theorem extends to every smooth plane sextic $f$ with $\rho(S_f)\ge19$, including members outside the order-three family. *Status: PROVED modulo the cited algebraicity, whose source was not re-read here.*

(c) The locus $\{f:\rho(S_f)\ge19\}$ is Zariski dense in the space of smooth plane sextics. The period map of sextic double planes is an open map to the 19-dimensional orthogonal Shimura variety of type $SO(2,19)$, where points with $\rho\ge19$ are analytically dense.

Combine this with the bounded-witness closedness of HodgeSandwichAndUniformWitnessReductions, Theorem B (support or certificates of degree $\le B$ is a Zariski-closed condition over the family). Then GHC for $H$ on the whole polarized family is equivalent to a uniform certificate-degree bound on the $\rho\ge19$ locus. *Status: REDUCED.*

*Proof.* (a) is 3A.5–3A.6, since all other summands are unconditional. (b) is the citation. (c): a degree-$\le B$ support at a dense set of points gives one everywhere by closedness. Conversely, support over the generic point spreads with bounded degree to an open set, and Noetherian induction covers its complement. ∎

**Answer to (a), in four points.**
1. The frontier does **not** reduce to Weil-type or Kuga–Satake abelian varieties (Corollary 3).
2. The only place where Markman-type or Kuga–Satake inputs act is the abelian-type locus $\mathrm{AbT}$. Inside it, the polarized family is where the remainder is exactly $\Lambda^2T(S_f)$, the cohomological shadow of Voisin's K3 conjecture. That piece is of abelian type and has Hodge coniveau $1$ because $\Lambda^2H^{2,0}=0$.
3. There our uniform-bound reduction transfers verbatim, because the base is Shimura.
4. Markman's HC in dimension $\le5$ enters only if $T(S_f)$ embeds algebraically into $H^2$ of an abelian variety of dimension $\le5$. That is the Shioda–Inose case ($\dim A=2$). For $\rho=16$, Kuga–Satake is a power of a Weil-type abelian fourfold (van Geemen), but the algebraicity of the embedding $T\hookrightarrow H^2(B)$ is a Hodge class on $S\times B$. HC for abelian varieties does not cover it. *Status: CONJECTURAL route.*

### 6.2 Bloch–Srinivas route (credited to Voisin's philosophy)

**Proposition 11.** If $\mathrm{CH}_0(Q)_{\mathbb Q}$ is supported on a divisor $W\subset Q$, then $H$ has geometric coniveau $\ge1$.

*Proof.* Bloch–Srinivas gives $m\Delta_Q=Z_1+Z_2$ with $Z_1\subset Q\times W$ and $Z_2\subset D\times Q$ for a divisor $D$.
- $Z_{1*}$ has image supported on $W$.
- $Z_{2*}\alpha$ depends only on $\alpha|_{\tilde D}\in H^4(\tilde D)$. On the threefold $\tilde D$, hard Lefschetz writes $H^4(\tilde D)=h\cup H^2(\tilde D)$, which is supported on a hyperplane surface. A correspondence $\tilde D\to Q$ of dimension $4$ maps such classes to classes supported on the image of a threefold.

Hence every class of $H^4(Q)=H$ is supported on a divisor. ∎

The hypothesis is the generalized Bloch conjecture for $Q$, which has $h^{4,0}(Q)=0$. Voisin's work on symmetric complete intersections (cited in the hodge.computer overview) relates the two. We claim only the elementary direction. This route passes every filter above. It is a reformulation, not a reduction in difficulty.

### 6.3 H10 over $\mathbb C(t)$, Picard numbers, $K_0(\mathrm{Var})$

- **Polarized family.** Membership in the support locus of Theorem 10(b) is decidable for $f$ over $\overline{\mathbb Q}$. The order-three condition is algebraic, and $\rho(S_f)$ is computable for K3 surfaces over number fields (Charles). This is the same Picard-number mechanism as in HilbertTenthForCurvesOverCtAndPicardNumbers.
- **General even sextic.** By Theorem 2(2) the very general $H$ has no Hodge classes and no endomorphisms. So no discrete Picard-type invariant governs it, and the H10/Picard crossover does not extend past the abelian-type locus. *Status: KILLED for the general case.*
- **$K_0(\mathrm{Var})$.** Hodge coniveau is already visible in the E-polynomial. Relations in $K_0(\mathrm{Var})$ do not produce correspondences: the map to Chow motives exists, but cut-and-paste identities give no cycle supporting a given class. No route. *Status: KILLED.*

---

## 7. Ranked surviving routes to the general even sextic

1. **A dominating, super-abundant, non-abelian-type curve or surface family** (the §4.4 corollary).
   - Requirements: a single parameter surface (Prop. 4) with $p_g\ge208$, $H^2$ not of abelian type, monodromy containing an $O(1282)$ piece, and curves with $h^1(N)\ge g+1$ (Prop. 9).
   - It must use $\tau$-odd data: $C\cap\tau C\ne\emptyset$, or failure of degree-6 interpolation.
   - It survives every filter. This is the only route that is constructive in the hodge.computer sense.
2. **Excess-dimensional Hodge loci of non-complete-intersection surfaces in $X$.** This is the escape left open by the §4.6 count. Abelian-type hosts are excluded, so the surfaces must be built from $X$ itself.
3. **Bloch–Srinivas / generalized Bloch for $Q$** (Prop. 11). It is unconstrained by every barrier here, but it is equivalent in strength.
4. **Uniform witness bound on a Zariski-dense supported set** (Theorem B). It needs a new dense source of supported members. The known supported locus is a finite union of proper closed sets, and Hecke density is unavailable (Remark after Thm 2; that Mumford–Tate special points are not dense is CONJECTURAL, in the spirit of Baldi–Klingler–Ullmo).
5. **Polarized-family completion through Kuga–Satake/Weil** (Thm 10). It is tractable and reduced to a uniform bound on a Shimura-dense locus, but it does **not** reach the frontier: the general case implies Voisin's K3 statement, not conversely.

**Killed for the general case:**
- every abelian-type host (Cor. 3);
- every extra-symmetry method (Thm 7);
- degeneration and specialization from the proved families. Support specializes but does not generize, and the proved loci are not dense;
- H10, Picard and $K_0$ crossovers (§6.3).
