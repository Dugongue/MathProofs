# B3: Inert-Prime Algebraicity, p-adic (BEK) Lifting, and the Manin/Ganz Witness Box for the Explicit Weil Sixfolds and Eightfolds

**Slot:** B3 (arithmetic/effective route).
**Script:** `work/b3_padic_lifting_and_witness.py`. It uses exact finite-field and integer arithmetic plus sympy, runs in about 3 s and exits 0.
**Tags:** PROVED, PROVED-SKETCH (the argument is complete but uses standard inputs that are cited, not re-proved; it needs a referee check), VERIFIED BY SYMPY, LITERATURE, CONDITIONAL, OPEN, NO-GO.
**Objects:** $K=\mathbb{Q}(\omega)=\mathbb{Q}(\sqrt{-3})$. $A_6$ is the R22 Prym of $y^6=x^3(x-1)(x^2+1)^5(x^3+x+1)^2(x-2)^4$ (non-split, $d=-2$). $A_8^{\rm s}$ and $A_8^{\rm ns}$ are the R23 Pryms. A prime $p$ is **inert** in $K$ iff $p\equiv 2 \pmod 3$, i.e. $p\equiv5\pmod 6$ for $p\ge5$.

---

## 0. Verdict

1. **Algebraicity mod an inert prime is real, but it is automatic and uninformative.** At every good inert prime, the reduction of the Weil space of *any* Weil-type abelian variety lies in the span of products of $n$ divisor classes. This holds for split and non-split discriminant alike.
   - With $\mathbb{Q}_\ell$-coefficients it follows from Tate's theorem on divisors (PROVED).
   - With $\mathbb{Q}$-coefficients, at ordinary primes, it follows from a canonical-lift transport argument (PROVED-SKETCH).

   The mechanism in R23 is misidentified (see §1.4 for the corrections). R23's *numerical* claims check out independently: bad primes, ordinarity, and the first three power sums of $f_{+,25}$ (VERIFIED BY SYMPY).
2. **The BEK step goes through unconditionally** for every $\mathbb{Q}$-cycle in the projected Lefschetz space, at every ordinary good inert $p>d+6$. The $\mathrm{Fil}^r$ condition holds automatically along the PEL family. R23's $p=5$ for $A_8$ is **outside** BEK's range.
3. **What is left is exactly an algebraization problem of Hodge-conjecture strength.** The mod-$p$ cycle lifts *algebraically* to the Serre–Tate canonical lift $A^{\rm can}$. That is a CM point in the *same* non-split PEL component, where $W_K$ is Lefschetz. So the route proves: **HC for $W_K(A)$ ⇔ (p-adic) variational Hodge for one explicit Lefschetz cycle, transported from $A^{\rm can}$ to $A$** (CONDITIONAL/OPEN). This is a NO-GO for a "free" arithmetic proof. It does give B2 an explicit starting point: non-split CM points where $W_K$ is algebraic, with explicit cycles.
4. **Witness side.**
   - A single effective 3-cycle witness on $A_6$ needs $\deg_\omega\ge 12\sqrt{10D}$ (≥38 for $D=1$). A signed witness $A-B$ needs $\deg_\omega\ge 6\sqrt{10D}$ (≥19).
   - Even at that floor the Chow-form search has about $10^{1455}$ unknown coefficients. **It is infeasible.**
   - Finite-field dichotomy (PROVED): $W_K$ is algebraic ⇔ the minimal degree $B_p^W$ of a mod-$p$ witness is bounded along infinitely many $p$. So if $W_K$ is **not** algebraic, unboundedness enters *exactly* as $B_p^W\to\infty$ along the inert primes, where witnesses always exist.

---

## 1. Is the Weil class of the reduction algebraic at inert primes?

### 1.1 Mechanism (PROVED)

Let $A/\mathbb{Q}$ have good reduction at a prime $p$ inert in $K$. The $\mathcal{O}_K$-action is defined over $K$; over $\mathbb{F}_{p^2}$ we let $F$ be the $p$-Frobenius and $\pi=F^2$.

- Since $p$ is inert, $F$ is $K$-semilinear. It swaps $V_+=H^1_\chi$ and $V_-=H^1_{\bar\chi}$ (ℓ-adic or crystalline).
- Hence $\pi$ has the same characteristic polynomial $f_+$ on $V_+$ and on $V_-$, and $f_+=\bar f_+\in\mathbb{Z}[U]$.
- The Weil pairing makes $V_+$ isotropic and pairs it with $V_-$ with multiplier $q=p^2$. So the roots of $f_+$ are closed under $\alpha\mapsto q/\alpha$.
- For each eigenvalue $\alpha\ne\pm p$, pick bases $e_i$ of the $\alpha$-eigenspace in $V_+$ and $f_i$ of the $q/\alpha$-eigenspace in $V_+$. Then $e_i\wedge f_i\in\Lambda^2V_+\subset H^2$ is a **Tate class** (eigenvalue $q$), and
$$\textstyle\bigwedge^{2n}V_+=\pm\prod_{\text{pairs}}\prod_i (e_i\wedge f_i).$$
- By Tate (Invent. Math. 2 (1966)), every Tate class in $H^2$ of an abelian variety over a finite field is a $\mathbb{Q}_\ell$-combination of divisor classes. Therefore
$$W_K(A_0)\otimes\mathbb{Q}_\ell\subset \mathrm{Lef}^n(A_{0})\otimes\mathbb{Q}_\ell .$$
- The same argument works in crystalline cohomology, using the crystalline Tate theorem for divisors on abelian varieties over finite fields (Tate/de Jong).

At **split** primes, $F$ is $K$-linear and $f_+\in\mathbb{Z}[\omega][U]$ is not real. The partner $q/\alpha$ of an eigenvalue in $V_+$ lies in $V_-$, so $\Lambda^2V_+$ contains no Tate classes. This is the exotic case that R23 certified.

### 1.2 Verification on the explicit models (VERIFIED BY SYMPY; script Parts 1–4)

| Item | $A_6$ (R22) | $A_8^{\rm s}$, $A_8^{\rm ns}$ (R23) |
|---|---|---|
| genus, signature | 12, (3,3) | 17, (4,4) |
| bad primes | 2, 3, 5, 11, 31 (so 5 and 11 are bad, **R23 confirmed**) | 2, 3, 31, 59 |
| exact Cartier–Manin Prym $p$-rank at inert $p$ | 6/6 at $p=17,23,29,41,47,53,59$ | 8/8 at $p=5,11,17,23,29,41,47,53$ |

**Independent point counts** over $\mathbb{F}_{25},\mathbb{F}_{5^4},\mathbb{F}_{5^6}$ (character sums, including the unramified point at $\infty$):
- The traces of $\pi^m$ on $V_1$ and $V_5$ are *equal rational integers*, as the semilinearity predicts.
- They match R23's $f_{+,25}$ in its first three power sums: split $(3,-5,-273)$, non-split $(-7,21,-67)$.

**Structure of $f_{+,25}$:**
- It is $25$-palindromic and irreducible over $\mathbb{Q}$, so $A_{0}\sim B_4^2$ (Honda–Tate; **R23 confirmed**).
- It is **irreducible over $K$** (new). So $K\not\subset\mathbb{Q}(\pi)$, and $A_0$ has CM by the degree-16 field $L=\mathbb{Q}(\pi)K$.
- Its 5-adic Newton polygon is $(0^4,2^4)$.
- Its eight roots split into four pairs with $\alpha\alpha'=25$, and $\alpha'=\bar\alpha$.

### 1.3 $\mathbb{Q}$-rationality (PROVED-SKETCH)

$\mathbb{Q}_\ell$-span is weaker than "the specialised *rational* class $\mathrm{sp}(w)$ is a $\mathbb{Q}$-cycle". In general the gap is Milne's rationality conjecture (Milne, *Rational Tate classes*, Moscow Math. J. 2009).

Search summaries report a 2026 proof of Milne's conjecture. It uses Kisin–Zhou lifting and a "Weil classes reduce to Lefschetz-or-orthogonal" dichotomy. I could not verify it: LITERATURE, UNVERIFIED, and **not used here**.

At **ordinary** inert primes there is a direct argument:

1. **Algebraic projector.** Pick $a\in\mathcal{O}_K$ with $a/\bar a$ not a root of unity. The pull-back $a^*$ acts on $\Lambda^{2n}_{\mathbb{Q}}H^1$ with eigenvalues $\iota(a)^i\bar\iota(a)^{2n-i}$. The projector $P$ onto $\{i=0,2n\}$ is a polynomial in $a^*$ with $\mathbb{Q}$-coefficients, because the minimal polynomial $(x-a^{2n})(x-\bar a^{2n})\in\mathbb{Q}[x]$. So $P$ is an algebraic correspondence, defined over $\mathcal{O}_K[1/N]$, with $W_K=P(H^{2n})$ in every Weil cohomology. Hence $P(\mathrm{Lef}^n(A_0))$ is a $\mathbb{Q}$-form of $W_K(A_0)_\ell$.
2. **Canonical lift.** The ordinary PEL point $A_0$ has a Serre–Tate canonical lift $A^{\rm can}$ with $\mathcal{O}_K$-action and polarisation. Inputs: Moonen, *Serre–Tate theory for moduli spaces of PEL type* (Ann. Sci. ÉNS 2004). The integral model is smooth because $p$ is unramified in $K$ and the polarisation degree is prime to $p$ (Kottwitz 1992). Here $A_6\cap(\text{complement})\subset A[6]$, so the degree divides a power of 6.
3. **Paired CM type.** $A^{\rm can}$ is CM by $L$. By Shimura–Taniyama and ordinarity, exactly one of $\rho$ and $\rho c'$ is a $p$-adic unit, where $c'=c_{\mathbb{Q}(\pi)}\otimes\mathrm{id}_K\in\mathrm{Aut}(L)$. So for **every** embedding $\rho$, exactly one of $\rho,\rho c'$ lies in $\Phi_{\rm can}$. Each $e_\rho\wedge e_{\rho c'}$ is then a (1,1)-class fixed by the Mumford–Tate torus. Since $c'$ fixes $K$, the pairs $\{\rho,\rho c'\}$ partition the basis of $V_+$. Hence **$W_K(A^{\rm can})\subset\mathrm{Lef}^n(A^{\rm can})$ over $\mathbb{Q}$**: a $\mathbb{Q}$-subspace contained in $\mathrm{Lef}\otimes\mathbb{C}$ is contained in $\mathrm{Lef}$.
4. **Transport.** $A$ and $A^{\rm can}$ are $\overline{\mathbb{Q}}$-points of the same residue disc, hence of one geometric component of the PEL Shimura variety. The ℓ-adic local system is trivial on the strictly henselian disc. The monodromy of the Betti local system $W_K$ on a component acts through $\det_K(\Gamma)\subset\mu_6$, which is finite. So the two Betti $\mathbb{Q}$-structures specialise to the same $K$-line, up to $\mu_6\subset K^\times$. All divisors lift to $A^{\rm can}$, because Serre–Tate lifts every endomorphism and $\mathrm{NS}$ is the symmetric part of $\mathrm{End}$.

**Theorem 1.3.** At every good, ordinary, inert $p$ with $p\nmid 6\deg\lambda$, and for every $w\in W_K(A)_{\mathbb{Q}}$, $\mathrm{sp}_p(w)$ is the class, in all realisations, of a $\mathbb{Q}$-cycle $Z_0=P_*(\sum c_j D_{j1}D_{j2}\cdots D_{jn})$ with $D_{ji}$ divisors on $A_{0}$. Moreover $Z_0$ lifts algebraically to $A^{\rm can}$.
This applies to $A_6$ at $p\in\{17,\dots,59\}$ and to $A_8$ at $p\in\{5,\dots,53\}$.

**Corollary (new).** Every non-split Weil component that meets an ordinary inert reduction (e.g. through our $A_6$) contains explicit CM points where $W_K$ is Lefschetz, hence algebraic. The discriminant does not obstruct Lefschetz-ness at CM points.

### 1.4 Corrections to R23 (explicit)

- **(a) Wrong mechanism.** "$2\in N(K_5^\times)$ so the reduction splits" is irrelevant: every unit is a local norm at an unramified prime. The real mechanism is the semilinearity of $F$ (§1.1).
- **(b) Unjustified spanning claim.** "$W_K \bmod p$ is spanned by $\Delta_{B_4}$ and its $\mathbb{Z}[\omega]$-translates" has no justification. The correct spanning set is products of $n$ *paired* Tate divisor classes. Note also that $K\not\subset\mathbb{Q}(\pi)$, so $K$ does not act diagonally on $B\times B$.
- **(c) Missing caveat.** "Unconditionally algebraic" is true with $\mathbb{Q}_\ell$-coefficients by Tate (1966). The $\mathbb{Q}$-rational statement needs §1.3 or Milne's conjecture.
- **(d) Misleading contrast.** The inert/split contrast is real, but it says **nothing** about char-0 algebraicity. Inert-prime algebraicity holds for every Weil-type abelian variety, including those where HC is open.

---

## 2. p-adic lifting (Bloch–Esnault–Kerz)

### 2.1 The BEK theorem (LITERATURE)

Bloch–Esnault–Kerz, *p-adic deformation of algebraic cycle classes*, Invent. Math. 195 (2014). Setting: $X/W(k)$ smooth projective, $k$ perfect, $p>d+6$.

A class $Z\in\mathrm{CH}^r(X_1)_{\mathbb{Q}}$ lifts to a pro-class over the formal completion $\hat X$ (in continuous $K$-theory/Chow) **iff** $\mathrm{ch}_{\rm cris}(Z)\in \mathrm{Fil}^r H^{2r}_{\rm dR}(X_K)$.

The char-0 analogue is BEK, *Deformation of algebraic cycle classes in characteristic zero*, Algebraic Geometry 1 (2014).

### 2.2 The Fil condition holds (PROVED)

- On the whole PEL family, $W_K$ has Hodge type $(n,n)$. "$W_{K,\rm dR}\subset\mathrm{Fil}^n$" is a closed algebraic condition that holds on a dense set, so it holds at every point, including the $p$-adic point $A/W(\mathbb{F}_{p^2})$.
- $W_{K,\rm cris}=P(H_{\rm cris})$ is a horizontal sub-crystal.
- For $Z_0=P_*(\cdot)$ we get $\mathrm{cl}_{\rm cris}(Z_0)\in W_{K,\rm cris}\subset\mathrm{Fil}^n_A$.

This needs **no rationality conjecture**: it holds for *every* $\mathbb{Q}$-cycle in $P(\mathrm{Lef})$.

### 2.3 Which primes are admissible (VERIFIED BY SYMPY, Part 5)

| Variety | ordinary good inert primes with $p>d+6$ |
|---|---|
| $A_6$ ($p>12$) | 17, 23, 29, 41, 47, 53, 59 |
| $A_8$ ($p>14$) | 17, 23, 29, 41, 47, 53 |

**$p=5$ (R23) is not admissible.**

So BEK gives a formal pro-lift of $Z_0$ along $\hat A$ (LITERATURE + PROVED).

### 2.4 What remains: algebraization (OPEN)

Passing from a pro-class on $\hat A$ to a cycle on $A_{\mathbb{Q}_{p^2}}$ is the **p-adic variational Hodge conjecture** (Fontaine–Messing/Emerton form).

Known cases:
- **Divisors** ($r=1$: formal line bundles algebraize by Grothendieck existence, Berthelot–Ogus).
- Classes that are products of individually liftable divisors.

Our $Z_0$ is a *combination* of products of divisors that do **not** lift individually: their classes are not in $\mathrm{Fil}^1$ for $A$, since $\mathrm{NS}(A_{\bar{\mathbb Q}})=\mathbb{Z}$. I found no known case through 2026 covering non-Lefschetz classes on non-CM abelian schemes. The search was inconclusive; tag OPEN.

### 2.5 The route, end to end (CONDITIONAL / NO-GO for "free")

Algebraic mod inert $p$ (§1, done) + formal lift (§2.2–2.3, done) + algebraization (pVHC) ⇒ algebraic over $\overline{\mathbb{Q}}$.

The last step is **equivalent** to HC for $W_K$ on the PEL component:
- HC for $W_K$ ⇒ the lift exists.
- pVHC on the residue disc ⇒ HC at $A$.

By §1.3, the same holds for complex VHC from the CM point $A^{\rm can}$, where $W_K$ is Lefschetz, to $A$.

**Hand-off to B2.** Deform the explicit virtual cycle $Z^{\rm can}=P_*(\sum c_jD_{j1}D_{j2}D_{j3})$ on $A^{\rm can}$ (or a sheaf with that Chern character, in Markman's style) along the 9-dimensional non-split family.

The obstruction lives in R11's $h^1(N)\ge 12$ space for smooth representatives. The question becomes semiregularity or Buchweitz–Flenner. Note that the effective $D_1D_2D_3$ itself does **not** deform: its non-$W_K$ Lefschetz components stop being Hodge.

---

## 3. Manin/Ganz witness architecture

### 3.1 The Σ⁰₁ form (PROVED)

On Hodge-generic $A_6$ (R22 MTC), $\mathrm{Hdg}^3=\mathbb{Q}\omega^3\oplus W_K$.

Write an effective 3-cycle as $Z=\alpha\omega^3+w$. Then $\deg_\omega Z=720D\alpha$ and $\|w_Z\|^2=\deg_\omega(Z)^2/720D-Z\cdot Z$. Hence:
$$W_K\ \text{algebraic}\iff \exists\,\delta\ \exists\, Z\in \mathrm{Chow}_{3,\delta}(A_{6,\bar{\mathbb Q}})\ \text{effective with}\ \deg_\omega(Z)^2>720D\,(Z\cdot Z).$$

- **⇐:** $\|w_Z\|>0$ makes $w_Z$ algebraic and nonzero. Since $K$ acts by correspondences, all of $W_K$ is algebraic.
- **⇒:** take $Z=A$ in a realisation $A-B$ with $w_A\ne0$.

Intersection numbers on Chow points are computable, so this is a Σ⁰₁ sentence. It is the Manin/Ganz "∃ witness" form; R12 and R8 treat the Π⁰₂ status of the general statement.

### 3.2 Smallest box (VERIFIED BY SYMPY, Part 6)

The lattice $H^6(A,\mathbb{Z})$ is even, so $\|w\|^2\ge2$.

**Degree floors:**
- **Single witness:** $Z\cdot Z\ge0$ by translation gives $\deg_\omega\ge12\sqrt{5D}\|w\|\ge 12\sqrt{10D}$, i.e. **38** for $D=1$.
- **Signed witness:** R11 (re-derived) gives $\deg_\omega\ge 6\sqrt{10D}$, i.e. **19**.
- If one uses R11's normalisation $\|w\|^2=32\cdot27$, the signed floor rises to 395. That normalisation is unverified.

**Box size.** Embed by $3L$ (Lefschetz): $\mathbb{P}^{729D-1}$, with degree $27\delta$. A Chow form has $\binom{N+e}{e}^4$ coefficients:

| $D$ | signed floor | Chow-form coefficients |
|---|---|---|
| 1 | 19 | $\approx10^{1455}$ |
| 2 | 27 | $\approx10^{2411}$ |
| 9 | 57 | $\approx10^{6834}$ |

The Krick–Pardo–Sombra (KPS) / Bézout certificate degrees are doubly exponential on top of this. **Infeasible** by more than 1000 orders of magnitude, even at the floor. And there is no upper bound for δ at all: the box is a floor, not a box.

### 3.3 Structured sub-searches (NO-GO)

Images of $C^3$ under $\mathbb{Z}[\mu_6]$-combinations of Abel–Jacobi maps are useless. Their classes are Pontryagin products of $g_*[C]$, which are Lefschetz on $\mathrm{Jac}(C)$. On Hodge-generic $A_6$, $\mathrm{Lef}^3\cap W_K=0$, so the projection to $W_K$ is 0. This is consistent with R11's Pontryagin no-go.

### 3.4 Finite-field dichotomy: where Ganz-unboundedness must enter (PROVED; effective form CONDITIONAL on R9's KPS bookkeeping)

Define $B_p^W:=\min\{\deg_\omega Z : Z\subset A_{\bar{\mathbb F}_p}\ \text{effective},\ Z\cdot P_*Z\neq0\}$. Here $P$ is the algebraic Weil projector of §1.3, defined over $\mathcal{O}_K[1/N]$.

**Theorem 3.4.** $W_K(A_{\bar{\mathbb Q}})$ is algebraic ⇔ $B_p^W\le B$ for some fixed $B$ and infinitely many $p$ ⇔ $B_p^W$ is bounded for all good $p$.

*Proof.*
- The condition is open-closed on $\mathrm{Chow}_{\le B}(\mathcal{A}/\mathcal{O}_K[1/N])$, since intersection numbers are locally constant in flat families.
- If it has points in infinitely many fibres, then by Chevalley it has a $\overline{\mathbb{Q}}$-point $Z'$ with $P(Z')\neq0$. That point is algebraic, so $W_K$ is algebraic.
- Conversely, a char-0 witness specialises with the same degree. ∎

KPS turns "infinitely many" into "one $p>P_{\rm lift}(B)$", as in R9.

**Consequences:**
- At inert ordinary $p$, $B_p^W<\infty$ always (§1.3).
- If $W_K$ is **not** algebraic, then $B_p^W\to\infty$ along the inert primes. The cheap Lefschetz witnesses must get arbitrarily expensive, and we need $P_{\rm lift}(B_p^W)\ge p$.
  - The lower bound this forces is only iterated-logarithmic in $p$.
  - Heuristically the minimal "new" divisor degree grows polynomially in $p$; this is OPEN.
- In ZFC terms: the Σ⁰₁ statement "∃B, ∃ a char-0 witness" is equivalent to "∃B, ∀^∞ inert p: $B_p^W\le B$". Its failure is the Π⁰₂-shaped "∀B ∃P ∀p>P: $B_p^W>B$". This places the Post-Hodge Π⁰₂ dichotomy on a concrete arithmetic sequence.

**Caveats on prior rounds:**
- **R11.** R11's degree floor does **not** transfer to char $p$. The decomposition $[A]=\alpha\omega^3+w_A$ fails there because of extra Tate/Lefschetz classes, and there is no Hodge–Riemann sign.
- **R9.** R9's mod-$p$ criterion "$q_p(Z_p)>0$" is met at inert primes by Lefschetz junk, such as $D^3$ for a new ample $D$ (Khovanskii–Teissier). R9's lifting theorem stays logically valid only because those degrees grow with $p$. Use $Z\cdot P_*Z\ne0$ as the mod-$p$ criterion instead.

---

## 4. Summary

| Claim | Tag |
|---|---|
| Inert-prime semilinearity ⇒ $W_K(A_0)_\ell\subset\mathrm{Lef}\otimes\mathbb{Q}_\ell$ (any Weil type, any $d$) | PROVED (Tate 1966) |
| R22/R23 bad primes, ordinarity at inert $p$, $f_{+,25}$ power sums, irreducibility, $K\not\subset\mathbb{Q}(\pi)$ | VERIFIED BY SYMPY |
| $\mathbb{Q}$-rational $\mathrm{sp}(w)=[Z_0]$, $Z_0$ Lefschetz, lifting to $A^{\rm can}$; non-split CM points with Lefschetz $W_K$ | PROVED-SKETCH |
| Milne rationality conjecture proved (2026) | LITERATURE, UNVERIFIED (not used) |
| R23 mechanism ("$2\in N(K_5^\times)$", "$\Delta_{B_4}$ spans") | CORRECTED |
| BEK Fil condition for all of $P(\mathrm{Lef})$; formal lift at $p\ge17$ | PROVED + LITERATURE |
| R23's $p=5$ within BEK range | NO (corrected) |
| Algebraization (pVHC / VHC from $A^{\rm can}$) | OPEN; equivalent in strength to HC for $W_K$ (NO-GO for a free proof) |
| Witness floors 38 (single) / 19 (signed); Chow box ≥ $10^{1455}$ | VERIFIED BY SYMPY; infeasible |
| $W_K$ algebraic ⇔ $B_p^W$ bounded; non-algebraic ⇒ $B_p^W\to\infty$ on inert primes | PROVED (effective form CONDITIONAL on R9) |
