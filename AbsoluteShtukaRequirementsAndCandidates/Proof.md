# What an "absolute shtuka" has to be: requirements, kills, and a candidate definition

Status: speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited.

Source: L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz.
The announcement lists, among consequences of one common proof, "a plausible candidate notion of absolute shtuki",
says the key was finding "the right definition", and says the ERH proof goes "via Stepanov". The released Lean
files contain statements only. None of them mentions shtuki, Witt vectors, lambda-rings or prisms; every derivation
in them is relative (over a field or over the base ring) and serves only to define canonical forms. So the
definition is not visible; only its consequences are. This note asks what the definition must do, tests the known
candidates against that, and proposes the most constrained candidate.

Labels: KNOWN (with citation), KNOWN-IMPLICATION, PROVED (argued here, elementary), RECONSTRUCTION (speculation,
with confidence), KILLED (a candidate mechanism shown not to work, with reason).

---

## 1. The two jobs, read off the statements

### 1.1 Job (ii): a Kodaira–Spencer map over Spec O_F

The arithmetic Bogomolov–Miyaoka–Yau statement is a Parshin-type inequality on a stable model X -> Spec O_E of a
curve of genus g >= 2 over a number field F (base-changed to E). Writing kappa for the difference of the arithmetic
determinant degrees of H^0(omega^2) and H^0(omega) (an arithmetic Hilbert–Samuel proxy for omega^2) and delta for the
weighted number of nodes, it asserts, with computable A = A(g, d, eps):

    kappa <= (2g - 2 + eps) log|D_F| + (1 + eps) sum_l min(2g - 2, 3 nu_l) log N(l) + A,
    delta <= (4g + 2 + eps) (log|D_F| + sum_{bad l} log N(l)) + A,

plus refinements with local terms tau_l built from rho(g, s).

Comparison (KNOWN, Szpiro 1979–81; see also Tan 1995): for a non-isotrivial semistable fibration X -> B over a curve
of genus q over a field of characteristic 0 with s singular fibres,

    omega_{X/B}^2 <= (2g - 2)(2q - 2 + s),       and for g = 1:  deg Delta_min <= 6 (2q - 2 + s).

Under the dictionary deg Omega_B = 2q - 2  <->  log|D_F| (the Arakelov degree of the canonical bundle of Spec O_F
is log|D_F|, the norm of the different; KNOWN) and s <-> sum over bad primes of log N(l), the leading constants
coincide exactly: 2g - 2, and 4g + 2 which equals Szpiro's 6 at g = 1. The Szpiro statement (6 + 1/(m+1), tame
conductor plus log|D_F|/d) and abc (1 + eps in front of radical plus log|D_F|/d) have the same shape.

KNOWN-IMPLICATION. The function-field proofs of these inequalities with these constants all go through a
non-vanishing Kodaira–Spencer map T_B(-log S) -> R^1 f_* T_{X/B}, i.e. a derivation along the base with log poles at
the bad fibres (Szpiro; Vojta's tangential-height argument; Miyaoka–Yau on X). The exact match of constants, and the
appearance of log|D_F| with the same coefficient as the conductor, says the arithmetic proof is that argument
transported, with log|D_F| = deg Omega_{O_F/"F_1"}. So the definition must supply:

  (ii) a "derivation of Spec O_F in the absolute direction", with log poles at bad primes, whose canonical bundle
       has degree log|D_F|, and a Kodaira–Spencer map for stable curves over O_F that is non-zero unless the curve
       is "isotrivial".

### 1.2 Job (i): a Frobenius on a self-product, for Stepanov

Bombieri's form of Stepanov's method (KNOWN, Bombieri 1973) for a curve C over F_q: build an auxiliary function
h = sum_i g_i (f_i o Frob) = sum_i g_i f_i^q in a Riemann–Roch space, make it vanish to order K at every F_q-point
(a fixed point of Frob), and compare degrees. The step that makes high-order vanishing cheap is

    d(f^q) = 0,   more precisely D^(k)(f^q g) = f^q D^(k) g  for Hasse derivatives with k < q,

i.e. Frobenius pull-backs are constants for the derivation (Cartier: in K = F_q(C), ker d = K^p). The lower bound
comes from applying the upper bound to Galois covers and twists.

So the definition must supply:

  (i) a Frobenius of every degree x on a self-product "Spec O_F x Spec O_F" with a diagonal, whose fixed points on
      the diagonal are the primes of norm about x weighted by log N(p), together with a derivation for which
      Frobenius pull-backs are (approximately) constants.

The point of this note is that (i) and (ii) are the SAME requirement: a Frobenius and a derivation linked by a
Cartier-type relation.

### 1.3 Further constraints

- Effectivity and explicit tower constants (2^2^((d+3)!^160 (n+2)^2) etc.): no Thue–Siegel non-vanishing step;
  constants come from Riemann–Roch dimension counts, as in function-field proofs. RECONSTRUCTION, 0.7.
- No exceptional sets: abc is stated for all x not in {0, 1}. In function fields the exceptions are the constants
  (and, in characteristic p, Frobenius pull-backs). So the constants of the absolute derivation must be "F_1",
  i.e. only 0 and roots of unity. RECONSTRUCTION, 0.7.
- "Scholze and collaborators were there first" with item 6: the object should restrict, at each p, to something in
  the Fargues–Scholze / Bhatt–Scholze / Bhatt–Lurie world.

---

## 2. Structural facts that constrain any definition

**F1 (KNOWN, elementary).** Every additive derivation Z -> M or O_F -> M (M torsion-free) vanishes: it is Z-linear,
so it kills 1 and hence Z, and an O_F-derivation kills every element integral over Z with separable minimal
polynomial. So an "absolute derivative" of integers cannot be additive. If its additivity defect is a universal
polynomial, the standard classification gives Buium's p-derivations: delta(a + b) = delta a + delta b + C_p(a, b),
C_p(a, b) = (a^p + b^p - (a + b)^p)/p, delta(ab) = a^p delta b + b^p delta a + p delta a delta b, equivalently a
Frobenius lift phi(x) = x^p + p delta(x) (Joyal 1985; Buium 1996, 2005). So **the absolute derivative is forced to
be a Frobenius in disguise**. This is the first reason (i) and (ii) cannot be separated.

**F2 (KNOWN).** A perfect ring of characteristic p has no non-zero derivations (Omega = 0), and a characteristic-one
semifield (R_max) has Frobenii x -> x^lambda for all real lambda > 0 but no subtraction, hence no derivation.
So Frobenius-rich perfect settings (perfectoid spaces, Fargues–Fontaine curves, the Connes–Consani scaling site)
satisfy (i) but not (ii). The right object is "imperfect of degree one": Frobenius image of "index q" with a rank-one
module of differentials relative to it, exactly as for K/K^p in a function field.

**F3 (PROVED). The lambda-structure of Z alone is degenerate.** On Z every Frobenius lift is the identity, so
delta_p(n) = (n - n^p)/p is the Fermat quotient. Mason's argument needs the Wronskian W = a b' - a' b. With b' =
delta_p(b):

    a delta_p(b) - b delta_p(a) = (a(b - b^p) - b(a - a^p))/p = ab(a^{p-1} - b^{p-1})/p.

This carries no information beyond Fermat's little theorem, has height about p times that of a, b, and lowers
valuation only at the single prime p (for p^e || n with e >= 1, v_p(delta_p n) = e - 1; for l | n, l != p, no drop).
KILLED: Borger's lambda-structure on Spec Z itself as the source of (ii); and since phi_p = id fixes every point, also
as the source of (i). Whatever moves must live on a bigger object.

**F4 (KNOWN). The naive self-products collapse.** Z is the initial lambda-ring, so in Borger's F_1-geometry
Spec Z x_{F_1} Spec Z = Spec Z; Durov's generalized rings give Z (x)_{F_1} Z = Z as well (Durov 2007). KILLED as the
two-dimensional surface needed for (i).

**F5 (PROVED). The q-deformation of integers is the lambda-structure, read as a Taylor expansion.** With q = 1 + t,

    [n]_q = (q^n - 1)/(q - 1) = ((1 + t)^n - 1)/t = sum_{k >= 0} C(n, k+1) t^k.

The Taylor coefficients at q = 1 are the lambda-operations lambda^{k+1}(n) = C(n, k+1) of Z. In particular the
"q-direction derivative" of the integer n is n' := (d/dq)[n]_q at q = 1, equal to C(n, 2) = -delta_2(n), and
(m + n)' = m' + n' + mn: the non-additivity of F1, made visible. So the "absolute direction" of Spec Z is the
q-direction of Spec Z[q], i.e. of Spec Z x_{F_1} G_m in Borger's sense (Z[q^{+-1}] with Adams operations
psi_m(q) = q^m is the canonical F_1-model of G_m), completed at q = 1 or at all roots of unity (the Habiro ring).

**F6 (KNOWN identity, read geometrically).** For n > 1, Phi_n(1) = p if n = p^k and 1 otherwise; so
log Phi_n(1) = Lambda(n). On the arithmetic surface Spec Z[q], let Delta = {q = 1} (a copy of Spec Z) and
C_n = {Phi_n(q) = 0} (a copy of Spec Z[zeta_n]). Then the arithmetic intersection number is
(Delta . C_n) = log #Z[q]/(q - 1, Phi_n(q)) = log Phi_n(1) = Lambda(n), and

    psi(x) = sum_{1 < n <= x} (Delta . C_n) = log lcm(1, ..., x) = log of the value at q = 1 of lcm_{m <= x} [m]_q.

The curves C_n are the components of F_m^{-1}(Delta) for the Adams Frobenius F_m: q -> q^m (the points with
F_m(z) = F_m(1)). So on this surface, "Frobenius preimages of the diagonal, meeting the diagonal" counts prime powers
with the von Mangoldt weight: the shape Stepanov needs. (Honest limit: summing over n is put in by hand; the
G_m-model is genus 0 and gives no RH content by itself.)

**F7 (PROVED). One relation covers Cartier, Fontaine and Connes.** Let theta = q d/dq and F_m^* f(q) = f(q^m). Then

    theta o F_m^* = m F_m^* o theta,       and more generally theta^k o F_m^* = m^k F_m^* o theta^k.

(Chain rule.) The q-difference version also holds: D_q(f(x^m)) = [m]_q x^{m-1} (D_{q^m} f)(x^m), with [m]_q
vanishing exactly on F_m^{-1}(Delta) \ Delta. Read in three places:
- characteristic p with m = q = p^r: the relation becomes d o F^* = 0, Cartier, the engine of Bombieri–Stepanov;
- p-adically, it is Fontaine's relation N phi = p phi N for (phi, N)-modules (KNOWN, Fontaine);
- archimedeanly, with lambda real, D o Frob_lambda = lambda Frob_lambda o D for the generator D of the scaling
  action, the relation underlying Connes' and Deninger's pictures (KNOWN form).
So the Stepanov vanishing mechanism becomes "derivatives of F_m-pull-backs are divisible by m^k": Archimedean/
non-archimedean size saving k log m per derivative, in place of exact vanishing. This is the precise sense in which
one structure serves both (i) and (ii). RECONSTRUCTION, 0.6, that this relation is the heart of the definition.

**F8 (KNOWN). At each p, prismatization already has both jobs.** Bhatt–Lurie (Absolute prismatic cohomology, 2022;
also Drinfeld): the prismatization Z_p^Prism carries a Frobenius F; its Hodge–Tate divisor is BG_m^sharp, and the
resulting Sen operator Theta is a derivation-like endomorphism along the leg. Geometric Sen theory (Rodríguez
Camargo; L. Pan) identifies the Sen operator of a family with its Higgs field / Kodaira–Spencer map. So "Frobenius +
derivation-on-the-leg" exists at every finite prime; and q-de Rham / Habiro theory (Scholze 2025, analytic Habiro
stack; Garoufalidis–Scholze–Wheeler–Zagier) glues the primes (q = zeta_p, Frobenius q -> q^p) with q = 1 (de Rham,
Gauss–Manin connection = Kodaira–Spencer).

**F9 (KNOWN). Arithmetic Kodaira–Spencer vanishes exactly on Frobenius-liftable objects.** Buium's arithmetic
Kodaira–Spencer class (delta-modular form f^1) of an elliptic curve over W(k-bar) vanishes iff it is the Serre–Tate
canonical lift, i.e. admits a Frobenius lift. Function-field analogue: KS = 0 iff isotrivial (or, in characteristic
p, a Frobenius pull-back). Dictionary: "isotrivial" = "descends to F_1" = "admits compatible Frobenius lifts at all p".
KNOWN-IMPLICATION: no curve of genus >= 1 over Z has good reduction everywhere (Abrashkin, Fontaine), and genus >= 1
curves admit no global lambda-structure; so the non-isotriviality hypothesis of Szpiro's theorem is automatic over
number fields. This predicts statements without exceptional families, as released.

**F10 (PROVED, a kill). Height/degree mismatch on the q-line.** [n]_q has degree n - 1 in q but n has height log n.
Transporting Mason's proof to Spec Z[q] multiplies heights exponentially. KILLED: Mason/Szpiro transported along
the Habiro line alone. The same scale is harmless for counting (Stepanov needs Frobenius of degree x with x
points), so the q-line can serve (i) but (ii) needs the derivation to act at logarithmic scale, i.e. on the leg
(Sen/Higgs direction), not by moving along q.

---

## 3. Candidates tested

| candidate | (i) Frobenius on self-product | (ii) absolute KS | verdict |
|---|---|---|---|
| Borger lambda-rings on Spec Z | phi_p = id (F3); product collapses (F4) | Fermat quotients, one prime, degenerate (F3) | KILLED alone |
| Buium p-derivations / p-jets | local only | yes at one p; KS class = canonical-lift obstruction (F9) | partial; no gluing, no infinity |
| Durov generalized rings | Z (x)_{F_1} Z = Z (F4) | none | KILLED for the surface |
| Connes–Consani arithmetic / scaling site, absolute curve (2606.06604) | yes: Frob_lambda, orbits of length log p, Weil-group torsors | no: characteristic one is perfect (F2) | half |
| Fargues–Fontaine / Fargues–Scholze local shtukas | yes: Frob_S on Y_S = "Spec Z_p x S" | no: perfectoid base (F2) | half, local |
| Drinfeld / V. Lafforgue shtukas | template: legs, Frobenius twist on base S | over F_q only | template |
| Bhatt–Lurie prismatization + Sen operator | yes at p | yes at p, on the leg (F8) | both, local |
| Scholze analytic Habiro stack / q-de Rham | Adams Frobenius, cyclotomic curves give Lambda(n) (F6) | q-connection -> Gauss–Manin at q = 1 (F8) | both, global, best |
| Deninger foliated dynamical system | conjectural flow | leaf direction | not constructed |

---

## 4. Proposed definition (RECONSTRUCTION, overall confidence 0.35 for the shape, lower for details)

Let S = Spec O_F. Write X_abs for an analytic stack playing "S x_{F_1} S", modelled on Scholze's analytic Habiro
stack of O_F, with:

- a structure map to S and a diagonal leg Delta: S -> X_abs (the locus q = 1, where de Rham/Hodge data live);
- Frobenius endomorphisms F_m for all positive integers m (Adams operations), F_m F_n = F_mn, of "degree m",
  whose p-adic completions recover the Frobenius of the prismatization of O_F tensor Z_p, with Delta becoming the
  Hodge–Tate divisor;
- a derivation N (the q-connection / Sen operator along Delta) satisfying N F_m = m F_m N (F7);
- an archimedean component: a hermitian structure along Delta (Hodge metric), so that pull-backs to Delta of vector
  bundles have Arakelov degrees, and deg Delta^* Omega = log|D_F|.

**Definition.** An absolute shtuka over O_F with legs in a finite set of primes-and-Delta is a vector bundle E on
X_abs with isomorphisms phi_m: F_m^* E -> E away from the F_m-translates of the legs, satisfying phi_mn = phi_m o
F_m^* phi_n, and a log-connection N_E lifting N with N_E phi_m = m phi_m N_E, such that the restriction to Delta is a
filtered metrized vector bundle over S. The motive-type example: E = H^1 of a stable curve X/O_F, with phi the
crystalline Frobenii, the filtration the Hodge filtration, the metric the Hodge metric; the residue of N_E along
Delta is the absolute Kodaira–Spencer map

    KS_X : omega_{X/S} -> omega_{X/S}^{-1} tensor Omega_{S/F_1}(log bad primes).

**Interface axioms** (what the Diophantine and L-function proofs would consume; each is where the new definition is
load-bearing):

- (A1, trace) sum_{n <= x} (Delta . F_n^{-1} Delta)_{E = O} = psi_F(x) + (archimedean terms) (F6 is the toy over
  G_m).
- (A2, Riemann–Roch) dimension bounds for sections of O(a Delta + b Gamma_{F_x}) on X_abs with Arakelov-controlled
  heights, enough to build Bombieri's auxiliary function.
- (A3, Cartier) N^k o F_m^* = m^k F_m^* o N^k with sup-norm control; this replaces D^(k)(f^q g) = f^q D^(k) g.
- (A4, Kodaira–Spencer) KS_X is non-zero for every stable curve of genus >= 1 over O_F (F9), and its degree
  satisfies the function-field bound, giving omega^2 <= (2g - 2 + eps)(log|D_F| + sum_{bad} log N(l)) + A, i.e. the
  released arithmetic BMY statement.

## 5. Core argument transported (sketch, Szpiro side)

Function field (KNOWN, Szpiro): KS gives a non-zero map f^* T_B(-log S) -> T_{X/B}-twisted; for a section P,
restriction gives h_omega(P) <= (2g - 2)(2q - 2 + s) + O(1)-type bounds; integrating over the fibration with the
Miyaoka–Yau (or Bogomolov) inequality gives omega^2 <= (2g - 2)(2q - 2 + s) and Noether's formula gives the node
bound with 4g + 2.

Arithmetic, under (A4): replace T_B(-log S) by the dual of Delta^* Omega(log bad), of degree -(log|D_F| +
sum_{bad} log N l); KS_X non-zero; the same degree count gives the released kappa bound; Faltings–Noether
(12 deg det H^0(omega) = omega^2 + delta + archimedean terms; Faltings 1984, Moret-Bailly) gives the delta bound with
4g + 2; Parshin's and Vojta's KNOWN implications give Szpiro, then abc (via Frey curves / Belyi), then Mordell and
Roth. The single non-classical step is the existence and non-vanishing of KS_X with the stated degree: (A4).

Stepanov side (sketch): build h = sum_i g_i F_x^* f_i on X_abs using (A2); force N^k h to be divisible by x^k on
F_x^{-1}(Delta) using (A3); compare the height of h with the vanishing along Delta . F_x^{-1}Delta to get psi_F(x)
<= x + O(x^{1/2} log^2 x); apply to Galois covers and twists (Artin formalism) for the lower bound. That this route
naturally yields ERH, Artin holomorphy and Dedekind together (rather than full GRH) is consistent with the
announcement; details belong to the L-function analysis.

## 6. Forensics and predictions

Matches: leading constants exactly function-field (2g - 2, 4g + 2, 6, 1); log|D_F| with the conductor's
coefficient; stable models and nodes (Kodaira–Spencer with log poles at nodes); no exceptional families; effective
explicit constants; ERH + Artin + Dedekind as a package; "Scholze et al. first" (prismatization, Habiro stack).

Predictions not in the announced list (falsifiable):
1. An arithmetic Ax–Schanuel (Ax's proof is a derivation argument) as the engine for effective Zilber–Pink; hence
   effective André–Oort in every mixed Shimura variety.
2. Effective Szpiro-type bounds for abelian varieties via KS of the period map; effective Shafarevich for abelian
   varieties with explicit constants.
3. A local "inseparability" correction term appears nowhere over number fields (because F9 makes everything
   non-isotrivial), but the proof specialised to F_q(t) must reproduce Szpiro's characteristic-p inequality with
   the Frobenius-height term: a consistency test.
4. Effective lower bounds for class numbers (no Siegel zeros, from ERH) with explicit constants.
5. A trace formula (A1) for non-trivial E: an "absolute Lefschetz formula" whose E = H^1(X) case is the explicit
   formula for L(X, s); this is where "a line towards RH for motives" would start, and E/Q being the first case is
   consistent with H^1 of an elliptic curve being the simplest non-Artin E.

## 7. Ranking of reconstructions of the definition

1. Habiro/prismatic F-gauge with Adams Frobenii and a log-connection satisfying N F_m = m F_m N, legs at q = 1,
   archimedean Hodge metric (Section 4): 0.40.
2. Global delta-geometry: compatible p-derivations for all p plus an archimedean derivation, glued by the product
   formula, with Buium's KS class as (A4): 0.20.
3. Connes–Consani absolute curve with characteristic-one Frobenii, supplemented by the scaling generator as
   derivation (must overcome F2): 0.15.
4. Deninger-type foliated space: 0.10.
5. Something else: 0.15.

## 8. What is not checked

No literature claim of an F_1-Riemann–Roch strong enough for (A2) exists to my knowledge; (A3) with sup-norm control
is the analytic heart and is unverified; the identification of the released kappa with omega^2 up to O(1) is assumed
(arithmetic Hilbert–Samuel, Gillet–Soulé), not checked for the exact normalisation; the Durov collapse is cited from
memory.

## References

Alpöge and coauthor (announcement and statements, Dec 2026). Bhatt–Lurie, Absolute prismatic cohomology (2022).
Bhatt–Scholze, Prisms and prismatic cohomology (2022). Bombieri, Counting points on curves over finite fields (1973).
Borger, Lambda-rings and the field with one element (2009). Buium, Arithmetic Differential Equations (2005).
Connes–Consani, On the absolute geometry of Spec Z, arXiv 2606.06604. Aoki, Berkovich 2-motives and normed ring
stacks, arXiv 2603.01877. Deninger, Number theory and dynamical systems on foliated spaces (2001). Durov, New
approach to Arakelov geometry (2007). Faltings, Calculus on arithmetic surfaces (1984). Fargues–Scholze,
Geometrization of the local Langlands correspondence (2021). Fontaine, Représentations p-adiques semi-stables
(1994). Joyal, delta-anneaux et vecteurs de Witt (1985). Parshin, On the application of ramified coverings in the
theory of Diophantine equations (1990). Scholze, Habiro cohomology / analytic Habiro stack (2025, lectures).
Szpiro, Propriétés numériques du faisceau dualisant relatif (1990; Séminaire 1979–81). Tan, Height inequality of
algebraic points on curves over functional fields (1995). Vojta, Diophantine inequalities and Arakelov theory (1988);
On algebraic points on curves (1991).
