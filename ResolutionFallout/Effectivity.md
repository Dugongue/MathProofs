# Effectivity and computability of resolution in positive characteristic

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.

Companion file: StatementAudit.md (exact-statement table). Line numbers "OV l.N" refer to a text extraction of
overview.pdf; the PDFs are unverified against the Lean.

Ranked by value.

---

## 1. Effective resolution in characteristic p by certificate search — PROVED-MOD-RES

**Theorem 1.1.** There is an algorithm which, given a reduced finitely generated F_q-algebra A (by generators and
relations), halts and outputs g_1, …, g_m ∈ A such that, for J = (g_1, …, g_m) and X = Spec A, the blowup
π: Bl_J X → X is a strict log resolution of (X, Sing X): V(J) ⊆ Sing X, π proper, Bl_J X regular,
π⁻¹(Sing X) snc, π an isomorphism over Reg X.

Uses: Theorem C, row "perfect field of char p" (`logResolutionOverQuasiExcellent`, `resolutionOver`, OV l.997-1027),
equivalently Theorem B(i) (`resolutionTheorem`, OV l.969-971, 988) applied to X (Noetherian, quasi-excellent, residue
fields finitely generated over F_q hence F-finite). Also the blowup foundations (existence, properness, charts:
`blowupExistenceTheorem`, `blowupProperTheorem`, `blowupChartsTheorem`, OV l.1436-1467). No other input.

The Lean proofs are classical and their "rules" are non-constructive (OV l.345-348). The theorem says this does not
matter: existence plus a decidable certificate gives an algorithm, with no bound on running time.

*Standard computability facts used* (Gröbner bases over F_q; Seidenberg 1974, Gianni–Trager–Zacharias 1988): for
ideals of F_q[x_1..x_n] one can compute radicals, minimal primes, sums, intersections, saturations, heights/Krull
dimensions, and decide membership.

**Lemma 1.2 (singular locus is computable).** For a reduced finitely generated F_q-algebra R = F_q[x]/I one can
compute an ideal J_R with Sing(Spec R) = V(J_R).

*Proof.* Compute the minimal primes P_1, …, P_s of I and d_j = dim F_q[x]/P_j. If O_{R,Q} is regular it is a domain,
so Q contains exactly one P_j, and O_{R,Q} = (F_q[x]/P_j)_Q. Conversely if Q contains exactly one P_j then
O_{R,Q} = (F_q[x]/P_j)_Q because R is reduced. For the domain R_j = F_q[x]/P_j over the perfect field F_q, the
Jacobian criterion (Eisenbud, Commutative Algebra, Thm 16.19/Cor 16.20) says (R_j)_Q is regular iff the Jacobian
matrix of a generating set of P_j has rank n − d_j modulo Q, i.e. iff Q does not contain the ideal M_j of
(n − d_j)-minors. Hence Sing = ⋃_{i<j} V(P_i + P_j) ∪ ⋃_j V(P_j + M_j), and J_R = ∏_{i<j}(P_i + P_j) · ∏_j (P_j + M_j)
works. Every ingredient is computable. ∎

**Lemma 1.3 (charts are computable).** For A as above and J = (g_1..g_m), Bl_J Spec A is covered by Spec A_i,
A_i = A[g_1/g_i, …, g_m/g_i] ⊆ A_{g_i} (OV Prop 3.1.3), and A_i ≅ A[T_1..T_m] / K_i with
K_i = ((g_i T_j − g_j)_j, T_i − 1) : g_i^∞, computable by saturation.

*Proof.* The kernel of A[T] → A_{g_i}, T_j ↦ g_j/g_i, contains the displayed generators. An element h(T) of the kernel
satisfies g_i^N h(T) ∈ ((g_i T_j − g_j), T_i − 1) for large N: substitute T_j = g_j/g_i and clear denominators. So the
kernel is the saturation. The image is A[g/g_i]. ∎

Each A_i is reduced, as a subring of the localization A_{g_i} of a reduced ring.

**Lemma 1.4 (snc is decidable).** Let R be a regular finitely generated F_q-algebra and b ⊆ R an ideal, B = V(b).
Then B is snc at every point (OV Def 2.1.2 applied to I_B = rad b) iff:
(i) every minimal prime Q_1, …, Q_r of rad b has height 1; and
(ii) for every nonempty S ⊆ {1..r}, either Q_S := Σ_{j∈S} Q_j = R, or R/Q_S is reduced and regular (Lemma 1.2 shows
J_{R/Q_S} = (1)) and every minimal prime of Q_S has height |S|.
Both conditions are decidable.

*Proof.* (⇒) Fix y ∈ B. Near y, I_B = (∏_{i∈S_0} f_i) with f_i part of a regular system of parameters of R_y. Each
R_y/(f_i) is regular, so (f_i) is prime of height 1. Hence the minimal primes of rad b through y are exactly the
(f_i), giving (i). For S ⊆ S_0, Q_S R_y = (f_i : i ∈ S), and R_y/Q_S is regular of dimension dim R_y − |S|. Primes
Q_j not through y do not affect R_y. This gives (ii) at y, and y was arbitrary.
(⇐) Fix y and let S_0 = {j : Q_j ⊆ m_y}. R_y is a UFD (regular local), so each height-one prime Q_j R_y is principal,
say (f_j). By (ii), R_y/(f_j : j ∈ S_0) is regular of dimension dim R_y − |S_0|. In a regular local ring of dimension
d, a quotient by s elements that is regular of dimension d − s means the elements are part of a regular system of
parameters. The f_j are therefore pairwise non-associate primes, and rad(b)_y = ⋂_{j∈S_0} (f_j) = (∏ f_j). Extend
(f_j)_{j∈S_0} to a full regular system of parameters, and spread representatives to an affine neighbourhood on which
the product identity of ideals still holds (finitely many equalities of finitely generated ideals spread out). This is
snc at y in the sense of Def 2.1.2. If y ∉ B then S_0 = ∅, and snc holds with the empty product since R is regular. ∎

**Proof of Theorem 1.1.** Enumerate all finite tuples (g_1..g_m) of elements of A, as polynomials. For each tuple:
(C1) Test J_A ⊆ rad(g_1..g_m), i.e. V(J) ⊆ Sing X (Lemma 1.2, radical membership).
(C2) For each i, compute A_i (Lemma 1.3) and test J_{A_i} = (1) (Lemma 1.2), i.e. Bl_J X is regular.
(C3) For each i, test whether V(J_A A_i) is snc on Spec A_i (Lemma 1.4).
Output the first tuple that passes.

*Correctness.* Suppose a tuple passes. π is proper (Prop 3.1.2). W = ⋃ Spec A_i is regular by (C2). π⁻¹(Sing X) =
V(J_A O_W) is snc by (C3); snc is local and the charts cover W. On X ∖ V(J), J is the unit ideal, so π is an
isomorphism there, hence over Reg X by (C1). The snc locus of B = Sing X is Reg X: points of Sing X have non-regular
local rings, hence are not snc. So π is iso over the snc locus, and J_x is generated by the unit at its points. Thus π
is a strict log resolution of (X, Sing X).

*Termination.* By Theorem C (or B(i)), there is an ideal J_0 ⊆ A with the properties above. A is Noetherian, so J_0 is
finitely generated, and some tuple in the enumeration generates it. That tuple passes (C1) because V(J_0) ⊆ Sing X;
passes (C2) because Bl_{J_0} X is regular; passes (C3) by Lemma 1.4 (⇒). Hence the search halts. ∎

**Corollary 1.5 (computable complexity bound) — PROVED-MOD-RES.** There is a total computable function F such that
every reduced F_q-algebra presentation of bit-size ≤ s has a resolving centre generated by ≤ F(s) polynomials of
degree ≤ F(s).
*Proof.* There are finitely many presentations of size ≤ s. Run the algorithm on each and take the maximum size of
the outputs. ∎
Whether F can be taken primitive recursive is **OPEN**: nothing in the PDFs bounds the Lean constructions. In
characteristic 0, primitive-recursive bounds for Hironaka-type algorithms are known from the literature
(Bierstone–Grigoriev–Milman–Włodarczyk; from memory, not re-read).

**Theorem 1.6 (the same for the other one-blowup / finite-certificate statements) — PROVED-MOD-RES.** Over F_q, the
same certificate search computes:
(a) the principalizing blowup of J(i) (`WeakFactorizationAndEmbedded.principalization`, OV l.1153-1156);
(b) one-blowup embedded resolution J(ii) (`.embeddedResolution`, OV l.1158-1162);
(c) Theorem M with boundary (`logResolutionOfFiniteFrobenius`, OV l.1228-1243), for integral affine X and closed D;
(d) the locally monomial principalization K(ii) (`locallyMonomialPrincipalizationPerfectField`, OV l.1205-1213, 5316-5322);
(e) a weak factorization J(iv) (`WeakFactorizationAndEmbedded.weakFactorization`, OV l.1167-1177).

*Proof.* In each case the existence theorem supplies a certificate in a recursively enumerable class: finitely many
ideals of finitely generated F_q-algebras. Each defining condition is decidable from Lemmas 1.2-1.4. Monomiality
"I O_{W,w} = (u ∏ z_i^{e_i})" in (a) and (d) is equivalent, given W regular and V(I O_W) contained in an snc divisor,
to: I O_W invertible and V(I O_W) snc. This is the UFD argument of OV l.993-994. Invertibility of an ideal I of a
Noetherian ring is decidable: Fitt_1(I) = R and Fitt_0(I) = 0 (locally free of rank 1), plus I containing a
nonzerodivisor, which follows here because R is reduced and I is nonzero on every component. Both are Gröbner
computations. The clauses about strict transforms in (b) are reduced-ideal identities on charts. The isomorphism
locus in (c), "π iso over V iff V ⊆ G_D", is not needed for search; only "iso over G_D" is, and that holds when J is
the unit ideal on G_D, which is decidable once G_D is computed by Lemma 1.4. For (e) the certificate is
(J_0..J_l; C_0..C_{l−1}; directions):
- V_i = Bl_{J_i} Y is computable (Lemma 1.3), and "V_i integral regular" is decidable.
- "V_0 = X over Y": two blowups of Y are isomorphic over Y iff each ideal becomes invertible on the other blowup
  (universal property both ways). This is decidable.
- "V_{i+1} → V_i over Y exists": iff J_i O_{V_{i+1}} is invertible. This is decidable, and the map is unique.
- "it is Bl_{C_i} V_i": iff C_i O_{V_{i+1}} is invertible and J_{i+1} O_{Bl_{C_i} V_i} is invertible.
- "V(C_i) regular and lying over V(I)": decidable by Lemma 1.2 and radical membership.
Existence of a passing certificate is J(iv). ∎

**Scope limits.**
- Over F-finite imperfect fields F_q(t_1..t_r): the same search works provided regularity of finite-type algebras is
  decidable there. The absolute Jacobian criterion with a p-basis (Nagata; Matsumura, *Commutative Ring Theory* §30;
  used by the project itself, OV l.252-256, 280) gives this. **CONDITIONAL** on that criterion, which was cited, not
  re-derived here.
- Over Z and O_K: the search needs a decision procedure for regularity of finite-type Z-schemes. That reduces to the
  points x over p with p ∈ m_x²: there O_{X,x} is regular iff edim(O_{X,x}/p) = dim(O_{X,x}/p) + 1. I did not settle
  computability of this locus. **CONDITIONAL**.
- **KILLED: computing a functorial rule (Theorem I, H) by search.** Search returns some tower for each input, not one
  compatible with all smooth morphisms. Canonicity is not a decidable property of a single certificate.

**Exchange rate.** Decidability.md (decision procedures): "resolution exists" can be used inside algorithms over F_q, F_q(t) (mod
CONDITIONAL) and F_p[[t]]-models of finite type, as a halting subroutine. Denef–Schoutens-type procedures that only
need some resolution, found effectively, get an unconditional algorithm in this sense. Decidability.md must still check the exact
form of resolution they need against the audit table. MotivicFallout.md: motivic statements that need effective resolution (e.g.
computing motivic zeta functions from an embedded resolution) become computable in char p by search, with no
complexity bound.

---

## 2. The large-characteristic bound p₀(d) is a computable function — PROVED-MOD-RES (interface caveat)

**Theorem 2.1.** There is a computable function d ↦ p₀(d) such that the conclusions of Section 1 Theorems A-D
(`resolutionAllFieldsLargeCharacteristic`, `principalisationAllFieldsLargeCharacteristic`,
`equivariantPrincipalisationAllFieldsLargeCharacteristic`, `resolutionExcellentLargeCharacteristic`; OV l.517-563)
hold for all primes p ≥ p₀(d).

Uses, beyond the top statements, the internal interface as the PDF describes it. OV l.739-742: `Descent.exists_stageInvariant`
needs "only that a fixed gauge on d+2 letters is good for p". OV l.773-774: `Descent.stageInvariant` "builds a stage
invariant from a gauge g on d+2 letters that is good for p". OV l.614: "large means exactly: the gauge on d+2 letters
is good for p". The top-level Lean statement asserts only ∃p₀ (OV l.523). So the theorem is PROVED-MOD-RES **provided
the internal declaration accepts an arbitrary good gauge**, as the PDF says.

*Proof.* By OV l.587-596, a gauge on N letters is a strictly decreasing family c_0 > … > c_{N−1} > 0 of Q-linearly
independent reals. Goodness for p consists of p ≥ 20c_0/(N c_{N−1}) and the recursive ConditionG: for n ≥ 2 letters,
c_0/c_1 ≥ 8^n M(n, c_1/c_{n−1}) and p ≥ B(n, c_1/c_{n−1}), and recursively for the tail. Here M, B, L_n are explicit
closed-form functions built from rational constants, powers and products (C_0 = 1000, L_n = 100·200^{n²}, …; the
text at l.593-596 is partly garbled by extraction, but every displayed function is a finite composition of arithmetic
operations and exponentials with explicit constants). The existence proof (`gaugeFacts_exists`, l.606-614) builds the
gauge by prepending, at each stage, a new largest coefficient exceeding an explicit bound and lying outside the Q-span
of the previous ones. The PDF calls the latter "by countability, the only non-explicit step".

Make it explicit. Let q_0 < q_1 < … be the primes. The square roots √q_i are Q-linearly independent (Besicovitch
1940), so any family r_i √q_i with r_i ∈ Q_{>0} is Q-linearly independent. Build the gauge from the tail upward:
c_{N−1} = r_{N−1} √q_{N−1}, and then c_{i} = r_i √q_i with r_i the least positive integer for which c_i exceeds the
explicit bound required at that stage, a computable real number. Strict decrease and each inequality hold by choice.
Comparing a computable real with r √q is semi-decidable, and the bound can be exceeded with margin. Choosing r_i
"least integer with r_i √q_i > bound + 1" is therefore computable using rational upper approximations of the bound.
Linear independence holds by Besicovitch. Then p₀(d) := ⌈max(20 c_0/(N c_{N−1}), B along all tails)⌉ with N = d+2 is
a computable integer, and the gauge is good for every p ≥ p₀(d). By the interface statement, Theorems A-D hold for
these p. ∎

If the displayed functions are as they appear (exponentials of polynomials), p₀ is bounded by an elementary function
of d. The PDF itself estimates "doubly exponential" (l.616-619, not a Lean statement). **CONDITIONAL** on reading
l.593-596 correctly.

**KILLED: p₀(d) transfers uniformity to our finite-type base-ring results.**
1. Our finite-image dichotomy (ManinExtensions §1) is already uniform in p: it holds for every finite-type
   commutative R, any characteristic, and there is no p-threshold to remove.
2. The transfer principle of Section 1 (`limitLemmaTransfer`, OV l.834-838) concerns solvability over algebraically
   closed fields. There existential (indeed full first-order) theories are decidable uniformly in p by quantifier
   elimination for ACF_p, so there is nothing undecidable to transfer.
3. Our undecidability is about points over non-closed rings, which resolution does not touch (§3).
Exchange rate for Decidability.md: p₀(d) is relevant only for non-F-finite imperfect residue fields (OV l.150-152). For F_p[[t]],
F_p((t)) and F_q(t), Theorem C already applies with no threshold, since those are F-finite. Ax–Kochen-style uniformity
gains nothing from p₀(d) except in non-F-finite settings.

---

## 3. Resolution is decision-inert for integral points — PROVED (no Resolution input), with kills

**Proposition 3.1 (H10 on schemes smooth over Z; folklore-level).** For f ∈ Z[x_1..x_n] let X_f = D(1 + f²) ⊆ A^n_Z,
the principal open where 1 + f(x)² is invertible. Then X_f is smooth over Spec Z, and X_f(Z) ≠ ∅ iff f has an integer
zero. Hence it is undecidable whether an affine scheme smooth over Z (a principal open of affine space) has a Z-point.

*Proof.* X_f is open in A^n_Z, hence smooth over Z. A Z-point is x ∈ Z^n with 1 + f(x)² ∈ Z^× = {±1}. Since
1 + f(x)² ≥ 1, this means f(x) = 0. Conversely an integer zero gives a Z-point. Undecidability follows from the
DPRM theorem. ∎

**Proposition 3.2 (lifting over Dedekind bases).** Let O be a Dedekind domain with fraction field K, X a separated
O-scheme of finite type, U ⊆ X open, and π: W → X proper and an isomorphism over U. Then π induces a bijection
{τ ∈ W(O) : τ(η) ∈ π⁻¹U} → {σ ∈ X(O) : σ(η) ∈ U}, where η is the generic point of Spec O.

*Proof.* Given σ with σ(η) ∈ U, the K-point lifts uniquely to W because π is an isomorphism over U. The base change
W_σ = W ×_{X,σ} Spec O is proper over Spec O, and it has a K-point. For a Dedekind base, a K-point of a proper scheme
extends uniquely to an O-section. Extension holds at each closed point by the valuative criterion of properness for the
DVR O_𝔭, and the local extensions glue because each is unique, by the valuative criterion of separatedness, and the
morphisms agree on the dense open where they are already defined. Composing with W_σ → W gives τ with πτ and σ
agreeing at η. Spec O is reduced and X is separated, so πτ = σ. Uniqueness: two lifts agree at η, and W → X is
separated. Injectivity on the left-hand set is the same argument. ∎

**Corollary 3.3.** Let X be reduced, separated, of finite type over Z, with X_Q regular at the generic points of all
its Z-points. For every resolution π: W → X that is an isomorphism over Reg X, in particular those of Theorem C row
"Z" (`resolutionOver`, OV l.997-1027) and of `strictNormalCrossingsModelRingOfIntegers`, W(Z) ≅ X(Z). The existence of
W is PROVED-MOD-RES; the bijection is PROVED. With Proposition 3.1, "W(Z) ≠ ∅?" is undecidable, and on the hard
instances W = X already, since D(1+f²) is regular.

**KILLED — "resolve, then decide".** No decision problem about integral (or O-integral, O Dedekind) points becomes
easier after resolving singularities.
- On the regular-generic part, points are unchanged (Prop 3.2).
- Hilbert-10-hard inputs are already smooth over Z (Prop 3.1).
- Non-reduced inputs are harmless, since a reduced Spec O factors through X_red (relevant to the audit limit "nothing
  for non-reduced schemes").

**KILLED as reformulations (record only).**
- "∃ integer parameter t such that the fibre X_t of a fixed-shape family is singular" (e.g. xy = P(t)). This is H10,
  or the Manin system, verbatim.
- "The resolution of Theorem C/M fails to be an isomorphism over some integral point". By the exact-isomorphism-locus
  clause (Theorem M last sentence, OV l.1236-1237), this is "Sing X has an integral point". Take
  X = X_f × Spec Z[u,v,w]/(uv − w²): then Sing X = X_f × {0}, which is H10.

**Warning for base rings of dimension ≥ 2 (PROVED).** Prop 3.2 fails for R = F_p[s,t] or Z[t]. The identity point of
A² over F_p[s,t] does not lift to Bl_0 A². A section would have closed irreducible 2-dimensional image, equal to the
irreducible surface Bl_0 A². Then π would be bijective, but its fibre over 0 is P¹. Exchange rate for Decidability.md: the
finite-image dichotomy covers such R (ManinExtensions §1), and there R-points of an incidence scheme and of its
resolution genuinely differ.

**OPEN.** For each fixed nonzero integral bilinear B: are there Manin-hard instance families whose incidence schemes
are smooth over Z, or at least over Q at all integral points? Partial: over Q the incidence scheme is
G_β × (normalized slice), where G_β = {(A,D) : β(A·,D·) = β} is a closed subgroup scheme of GL(U) × GL(V)^op. It is a
group because the frame equations force invertibility over every Q-algebra via the left inverse of Φ, so it is smooth
by Cartier. The slice is the Weil restriction along C_Q/Q of the centre system. The unit gadget of Prop 3.1 fails
because C may have infinitely many units.

---

## 4. KMW and toric weak factorization as combinatorics — PROVED (classical inputs), kills

**Proposition 4.1.** Given a finite rational cone complex with heights (input of Theorem G, OV l.1098-1112,
3936-3951), the least c ≥ 1 for which height-c unimodular, face-compatible, regular triangulations exist is computable,
together with a witness.

*Proof.* Fix c. In each cone σ_i the height h_i is positive on the generators, hence on σ_i ∖ 0. So
{x ∈ σ_i : h_i(x) = c} is a bounded polytope with finitely many lattice points. Candidate families T_i are finite
sets of simplices on these points, so there are finitely many. For each candidate the following are decidable:
- covering and the intersection property: rational linear algebra and LP;
- unimodularity at height c: a determinant/Smith normal form computation of the sublattice
  {x ∈ Z^{r_i} : c | h_i(x)} ∩ Q·s versus Z·s;
- compatibility with the face maps;
- existence of strictly convex PL support functions ψ_i compatible across faces: feasibility of a finite system of
  strict linear inequalities over Q, which is an LP after homogenization.
Search c = 1, 2, …. Theorem G (`RationalConeComplexes.knudsenMumfordWaterman`), or the classical KKMS Ch. III theorem
it formalizes, guarantees that some c succeeds. The first success is minimal. ∎

**Proposition 4.2.** For regular fans Σ, Σ_0 with Σ a projective regular refinement of Σ_0, the minimal length of a
weak factorization chain (OV l.5212-5224) is computable, with a chain.

*Proof.* Consider the graph whose vertices are regular fans refining Σ_0 and projective over it. Projectivity over
Σ_0 is LP-decidable. Edges are single star subdivisions in either direction. The graph is locally finite and
computable:
- the star subdivisions of F are indexed by its finitely many cones τ with dim τ ≥ 2;
- F is a star subdivision of F′ only if F′ arises from F by removing a ray ρ that is the sum of the primitive
  generators of some cone τ′ of F′, and merging the star of ρ. There are finitely many rays ρ, and each merge is a
  finite check.
By toric weak factorization (`Fans.toric_weak_factorization`, or classically Morelli 1996, Włodarczyk 1997,
Abramovich–Matsuki–Rashid), Σ and Σ_0 lie in one component. Breadth-first search finds a shortest chain. ∎

**KILLED.** "Toric weak factorization reachability is undecidable / encodes Manin systems": the answer is always yes.
Also, for regular fans with equal support, projectivity is not needed classically (Morelli–Włodarczyk). Variants with
bounded numbers of rays are finite graphs. Constrained variants (forbidden cones, bounded multiplicity) are decidable
by the same BFS whenever the constraint keeps the graph finite. No chain-form encoding was found.

**KILLED.** "The Lean KMW/toric WF give new combinatorics for us." Both are classical (KKMS 1973; Morelli/Włodarczyk).
The project's value is formal availability only. Note also that the second, renamed KMW statement in the project is
unproved (OV l.1355-1356, 4000-4001).

**Contrast with witness sizes (PROVED, trivial).** For every fixed nonzero integral B, no computable function bounds
the size of a least integral solution of a solvable Manin instance in terms of instance size. Otherwise bounded search
would decide the master theorem's problem. Resolution certificates, KMW dilations and toric chains all have computable
bounds (Cor 1.5, Props 4.1-4.2). Hence no many-one reduction of Manin solvability to "∃ resolution / triangulation /
factorization with decidable property P" can exist when such objects always exist. Undecidability can only enter
through arithmetic (points), never through the geometry of a single resolution.

**OPEN.** Is the minimal KMW dilation c bounded uniformly for chain-like (bounded-pathwidth) cone complexes of fixed
dimension, independently of length? Face compatibility makes this a real question. KMW's index-reduction proof
(OV l.3980-3998) multiplies dilation factors per marking, so its bound grows with the number of simplices.

---

## 5. Foliations (Section 13) × H10 for entire functions and differential back ends — kills

**KILLED: computing a foliation reduction by search.** Def 13.2.1 (OV l.5786-5811) allows W to be an arbitrary proper
modification. It is not asserted to be a blowup, projective or smooth (l.5832-5835). A finite certificate would be
gluing data for W plus charts. (c1)-(c5) are decidable over Q̄, but properness of an abstractly glued finite-type
scheme is not obviously decidable. Restricting to projective W is not licensed by the statement. Chow's lemma replaces
W by W′ → X projective but destroys the chart clauses. Status of computability: OPEN.

**KILLED: resolution or foliation reduction supplies the smooth case of H10 for entire functions.** In
`EntireFunctionsHilbertTenth/Proof.md`, Theorem A with S smooth affine is OPEN. The construction needs a reduced affine
(Stein) S_G of complex dimension 4 with the homotopy type built in §3, and with H^k(S_G, A) = 0 for k ≥ 5, which is
used in criterion 2.6.
- A resolution W → S_G (Theorem H, char 0) is not affine or Stein when there are compact exceptional fibres.
- It changes the homotopy type: new classes in H² from exceptional divisors could give spurious solutions z.
- As a 4-dimensional complex manifold, W has cohomology up to degree 8, so criterion 2.6 is lost.
- Jouanolou's affine bundle J(W) → W is smooth affine but ≃ W, not ≃ S_G.
- Foliation reductions give only abelian quotient singularities (OV l.5832-5835), not smooth sources.
- Stein neighbourhoods of S_G in C^M are smooth and ≃ S_G, but not algebraic, hence not finite inputs.
All six routes are dead for the reason stated.

**KILLED: foliation reduction as a decision procedure for differential-algebraic back ends.** The Section 13
theorems are existence statements over algebraically closed fields of characteristic 0. There the existential
differential theory (of differentially closed fields) is already decidable by quantifier elimination (Blum/Robinson;
background, from memory). The undecidable differential problems relevant to us live in non-closed rings (Z[t] with
d/dt, O(C^n)), where the theorems say nothing. `ExistsSimpleModel` (Cano-type codimension one) is only stated, not
proved (OV l.5993-5998), so it is not usable.

---

## 6. Decision and complexity status, collected

| Problem (char p unless noted) | Status | Source |
|---|---|---|
| Regularity / Sing X for X finite type over F_q (or any finite field / perfect computable field with Gröbner and factorization) | decidable | Lemma 1.2 (PROVED, textbook) |
| Same over F-finite F_q(t_1..t_r) | decidable | CONDITIONAL on the absolute Jacobian criterion with p-basis |
| Same over Z, O_K | not settled here | CONDITIONAL (§1 scope) |
| snc of a closed subset of a regular F_q-scheme | decidable | Lemma 1.4 (PROVED) |
| Compute a strict log resolution / principalization / embedded resolution / weak factorization over F_q | computable, no complexity bound | Thms 1.1, 1.6 (PROVED-MOD-RES) |
| Same over Z, O_K | computable if regularity is decidable | CONDITIONAL |
| Computable bound on centre size | yes (total recursive); primitive recursive OPEN | Cor 1.5 |
| Compute a functorial rule (Thm I) | not by search | KILLED |
| p₀(d) | computable; elementary if l.593-596 read right | Thm 2.1 (PROVED-MOD-RES, interface caveat) |
| Integral points on resolutions vs on X | identical on the regular-generic part over Dedekind bases; undecidable | Props 3.1-3.2 (PROVED) |
| KMW minimal c; toric WF minimal chain | computable | Props 4.1-4.2 (PROVED, classical inputs) |
| Foliation reduction computable | OPEN (certificate class not decidable as stated) | §5 |
| Algorithmic resolution in char p before this project: curves (normalization), surfaces (Cossart–Jannsen–Saito canonical), threefolds (CP08, not algorithmic) | background only, from memory, not re-read | — |

---

## 7. How the statements could enter our Lean tree (read-only inspection; nothing built)

  lakefile.toml, pinned in lake-manifest.json to `db584cd6d46c92f209a44c0f1c829460d327499d` (commit date 2026-08-10).
  Theirs: v4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` (OV l.27-29). That commit object is not in our
  local Mathlib clone, so ancestry is unknown. Patch-level toolchain difference: oleans are not interchangeable.
  Source-level import would need the code, which returned 403, and a Mathlib rebase.
- **Our Mathlib already has the vocabulary the statements use:** `Scheme.IdealSheafData` with `support`, `radical`
  (IdealSheaf/Basic.lean) and `comap` (IdealSheaf/Functorial.lean); `IsRegularLocalRing` (RingTheory/RegularLocalRing);
  `IsProper`, `Smooth`, `Etale` morphism classes; `PerfectField`. It lacks blowups, effective Cartier ideal sheaves,
  scheme-level regular/singular loci and (quasi-)excellence. The project defines all of these itself (IsBlowup by
  universal property, OV l.895-901; quasi-excellence, l.923-931).
- **Recommended route.** Write a bridge
  module in our Lean tree:
  1. Self-contained definitions mirroring the PDF: IsEffectiveCartier, IsBlowup (universal property), IsSncAt
     (Def 2.1.2), SingSet, IsQuasiExcellentRing, HasFFiniteResidueFieldAt, IsStrictLogResolution.
  2. `def …Statement : Prop` for each theorem actually needed: StrictLogResolutionStatement (Thm A),
     ResolutionOverFFiniteFieldStatement (Thm C row), SemistableReductionStatement (Thm D), WeakFactorizationStatement
     (J(iv)), KMWStatement (G), LargeCharStatement (Section 1 A).
  3. Use them only as explicit hypotheses `(h : StrictLogResolutionStatement)`, never as `axiom`. The statements are
     transcribed from unverified LLM PDFs, so a mistranscription must stay visible in every downstream signature.
  4. Record per statement the PDF line and the Lean name it claims to mirror.
  Risks:
  - definitional drift, e.g. our snc with ideal equality vs the project's set-theoretic generization clause (Thm M);
    the PDF says they are equivalent for reduced ideals (2b Remark 2.11);
  - universe levels (12-A: "k and X live in one universe", OV l.5464);
  - `type_of%` statements whose content is only fixed downstream (OV l.1386-1391).
- **Do not** state `StrongResolutionOfSingularitiesCharZero` (unrestricted smooth functoriality) as a hypothesis
  sourced to the project: it is not proved there (OV l.5453-5457).

---

## 8. Audit findings that further work must not miss (detail in StatementAudit.md §5)

1. The detailed PDFs print the main theorems as conditional on PF, SC (Parts 1a, 1b) and PFF, SCF (2b, 2a, 2c). The
   overview says these inputs are closed Lean theorems and that the project has no axiom or sorry (OV l.873; 2b
   l.2831-2835). Cite as PROVED-MOD-RES (Lean). The written proofs of the inputs ("well over a hundred pages") exist
   nowhere, and 2b also leaves parts of §14 unprinted (2b l.99-111).
2. 2a cites its residue-characteristic-0 input I₀ from Temkin, "match… remains to be confirmed". The Lean uses the
   project's own characteristic-0 algorithm instead (OV l.173-175, 1318-1319).
3. J(iii) is not one blowup. The one-blowup statement in the §9 development is an implication never applied (OV
   l.4135-4142). Use Theorem C or M for one blowup.
4. 1a Theorem 1.3 claims V(a) = Sing X. Theorem M / 2b Thm 1.1 do not; V(a) = Sing X is asserted only for D = ∅ (2b
   l.146-147).
5. Do not cite: the unproved second KMW copy, `ExistsSimpleModel`, the unrestricted char-0 functorial form, or
   `FiniteTypeQuasiExcellentGeneralTheorem`.

---

## Exchange-rate summary

- **Decidability.md:** effective resolution by search (§1) for algorithms; p₀(d) matters only for non-F-finite fields (§2); R-points
  do not lift to resolutions when dim R ≥ 2 (§3 warning); resolve-then-decide is dead for integral points over
  Dedekind bases (§3).
- **ArithmeticGeometry.md:** regular snc models over O_K exist (Theorem C) and preserve O_K-points on the regular-generic part (Prop 3.2).
  They cannot change local-global integral decision problems. F₁ non-reduced: use (F₁)_red only, and points are
  unaffected.
- **MotivicFallout.md:** char-p motivic invariants defined via resolution become computable (no bound) through Thm 1.6. K₀/stable
  birationality decision problems get nothing from KMW or toric WF, which are classical and decidable.
- **All:** cite with the audit table's NOT-asserted column. The conditional-in-print / closed-in-Lean distinction
  (§8.1) must appear in any status label.
