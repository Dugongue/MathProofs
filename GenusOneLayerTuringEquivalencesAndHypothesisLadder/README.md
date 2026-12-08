# The genus-one layer: Turing equivalences and the hypothesis ladder

**Status: Theorems 1, 2, 4, 5 and 6 are unconditional. Theorem 3 lists conditional statements, each naming its hypothesis (finiteness of Sha[p^∞], weak BSD, the parity conjecture, abc in any form). The density statements in Theorem 4(c) are quoted from the literature. Informal, not independently audited.**

Under effective abc, every open decision problem of the Manin programme that is not a surface problem reduces to one oracle: rational points on genus-one curves over Q (ManinDecidabilityMapUnderEffectiveAbc `7c6bb1b`, AbcCoreLawForDiophantineDecision `ad51da3`). This package pins that oracle down. It is Turing-equivalent to computing ranks of elliptic curves, to computing Mordell–Weil generators, to the same question with congruence conditions, to each fixed-degree version (binary quartics, ternary cubics, pairs of quaternary quadratic forms), and to homogeneous quadratic systems in four unknowns. None of these equivalences needs finiteness of Sha. We then list which standard hypotheses make the layer decidable, and correct two statements made earlier about it.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| 1 | G1 ≡_T G1⁽²⁾ ≡_T G1⁽³⁾ ≡_T G1⁽⁴⁾ ≡_T G1^loc ≡_T HomQS(4) ≡_T RANK ≡_T MW. The reductions of RANK to each G1⁽ⁿ⁾ are truth-table reductions | none | proved (folklore ingredients: descent, n-coverings, saturation) |
| 2 | "Sha[2^∞] = Sha[2^B]" data, the rank and a generator set are Turing-equivalent per curve. Closing the QS(4) genus-one core is equivalent to computability of ranks, not to finiteness of Sha | none | proved; corrects two earlier statements |
| 3 | Ladder: (i) if for every E some Sha(E)[p^∞] is finite, G1 is decidable; (ii) weak BSD ⇒ G1 decidable; (iii) the parity conjecture adds no decided instances, only earlier stopping; (iv) no form of abc changes the degree of G1; (v) GRH changes complexity only | as named per item | proved conditionally |
| 4 | Unconditional decided region: every genus-one curve whose Jacobian has analytic rank ≤ 1 is decided, and membership in that region is semi-decidable. Quoted densities: a majority of elliptic curves by height | none (densities quoted) | proved / quoted |
| 5 | Placement: HomQS(4), ternary cubic forms and binary quartics are each complete for the layer; QS(4) ≥_T G1 and D₂(Q) ≥_T G1 unconditionally | none | proved |
| 6 | If G1 is Σ⁰₁-complete, then weak BSD fails and some elliptic curve has infinite Sha[p^∞] for every prime p | none | proved |

## 0. The problems

All curves are over Q and given by explicit equations.

- **G1**: given a smooth projective genus-one curve C, is C(Q) ≠ ∅?
- **G1⁽ⁿ⁾**: G1 restricted to genus-one normal curves of degree n: double covers y² = f(x, z) of P¹ by a binary quartic (n = 2), plane cubics (n = 3), smooth intersections of two quadrics in P³ (n = 4).
- **G1^loc**: given C, a finite set S of places, clopen subsets U_v ⊂ C(Q_v) for v ∈ S (given by congruences or sign conditions) and a finite set F ⊂ C(Q̄), is there P ∈ C(Q) \ F with P ∈ U_v for all v ∈ S?
- **RANK**: E ↦ rank E(Q). **MW**: E ↦ a generating set of E(Q). **POSRANK**: is rank E(Q) ≥ 1?
- **HomQS(4)**: given integral quadratic forms Q₁, …, Q_k in four variables, is there a common nonzero integral zero?

Per curve, every one of these questions is trivially decidable (the answer is one bit or one finite list). The content is uniformity: one algorithm for all inputs. All problems are c.e. or limit-computable: G1 is Σ⁰₁ (search for a point), "rank ≥ k" is Σ⁰₁, so RANK ≤_T 0′.

## 1. The equivalences

**Theorem 1.** G1, G1⁽²⁾, G1⁽³⁾, G1⁽⁴⁾, G1^loc, HomQS(4), RANK and MW are Turing-equivalent. RANK ≤_tt G1⁽ⁿ⁾ for n = 2, 3, 4.

*Proof.* (a) **MW ≤_T RANK.** Ask for r = rank E(Q). Search points of E(Q) in order of height. Linear dependence of finitely many points modulo torsion is decidable: a relation Σ nᵢPᵢ ∈ E(Q)_tors is found by search if it exists, and independence is certified by a positive lower bound for the height regulator computed in interval arithmetic (canonical heights are computable reals). Run both. The search reaches r independent points P₁, …, P_r. The subgroup Λ = ⟨P₁, …, P_r⟩ + E(Q)_tors has finite index, and [E(Q) : Λ]² = Reg(Λ)/Reg(E(Q)). A computable lower bound μ > 0 for ĥ on non-torsion points (via the computable bound |ĥ − h| ≤ c(E) and a finite search) gives Reg(E(Q)) ≥ (μ/γ_r)^r by Hermite's inequality. This bounds the index, and ℓ-saturation for each prime ℓ below the bound is a finite check of ℓ-divisibility of finitely many points (Siksek's saturation method). The output generates E(Q).

(b) **RANK ≤_tt G1⁽ⁿ⁾, n = 2, 3, 4.** The n-Selmer group Sel⁽ⁿ⁾(E) is finite and computable. Every element is represented by a locally soluble n-covering that is a genus-one normal curve of degree n over Q: a double cover of P¹ given by a binary quartic for n = 2, a plane cubic for n = 3, an intersection of two quadrics in P³ for n = 4 (Cassels; Cremona–Fisher–O'Neil–Simon–Stoll: the obstruction to such a model vanishes on Selmer elements). An element s lies in the image of E(Q)/nE(Q) exactly when its covering curve C_s has a rational point. So #(E(Q)/nE(Q)) = #{s : C_s(Q) ≠ ∅}, and rank E(Q) = log_n of that number minus the contribution of E(Q)[n], which is computable. The queries C_s are computed before any is asked.

(c) **G1 ≤_T MW.** Given C, test local solubility at the finitely many relevant places and at ∞; if it fails, answer NO. Otherwise compute a rational divisor D of degree n ≥ 1 (pull back a hyperplane of the given embedding); if n = 1 the support gives a point. Compute E = Jac(C) and the n-covering π: C → E, P ↦ [nP − D]. Its class s ∈ H¹(Q, E[n]) lies in Sel⁽ⁿ⁾(E) because C is locally soluble, and it maps to [C] ∈ H¹(Q, E). Now C(Q) ≠ ∅ ⟺ [C] = 0 ⟺ s ∈ δ(E(Q)/nE(Q)). With generators of E(Q), δ(E(Q)/nE(Q)) is an explicit subgroup of the finite computable group H¹(Q, E[n]; S), so membership is decidable. Ask MW once for Jac(C).

(d) **G1^loc ≤_T MW.** If (c) says C(Q) ≠ ∅, search a point; it exists, so the search stops, and it gives C ≅ E over Q. Each clopen U_v is a finite union of cosets of an open subgroup V_v of finite index in E(Q_v) (for v = ∞, a union of components). The map E(Q) → ∏_{v∈S} E(Q_v)/V_v lands in a finite computable group, and the images of the generators are computable. The points of E(Q) in ∏U_v form a finite union of cosets of a finite-index subgroup of E(Q). Whether one of them contains a point outside the finite set F is decidable: if the rank is positive every nonempty coset is infinite, and if it is zero the set is finite and listed.

(e) **HomQS(4).** (≤) Let X ⊂ P³ be the common zero locus. Compute its components over Q̄ with their Galois action (decidable). Zero-dimensional pieces are finite sets of algebraic points, and rationality is a finite check. Surface components of an intersection of quadrics are quadrics or planes, decided by Hasse–Minkowski. Curve components have degree ≤ 4. A geometrically rational one is decided by Hasse–Minkowski for its conic model, or has a rational singular point. The only curves of positive geometric genus are smooth complete intersections of two quadrics, of genus one, and are sent to G1⁽⁴⁾. Nonzero integral zeros correspond to rational points of X. (≥) G1⁽⁴⁾ is the case k = 2 of HomQS(4).

Chain: MW ≤_T RANK ≤_tt G1⁽ⁿ⁾ ≤_m G1 ≤_T MW. For G1^loc and HomQS(4): G1 ≤ G1^loc ≤_T MW, and G1⁽⁴⁾ ≤_m HomQS(4) ≤_T G1. ∎

The ingredients are classical. As far as we know the full list of equivalences is folklore and has not been written in one place. Its use here is to fix the target: the genus-one layer is the single problem "compute ranks", whatever model the programme uses.

## 2. What Sha has to do with it

**Theorem 2.** (i) Let B(E) be the least B with Sha(E)[2^∞] = Sha(E)[2^B], when this group is finite. From B(E) one computes rank E(Q) and a generator set. The converse fails: rank and generators do not determine B(E), and B(E) need not exist. So G1 can be decidable on a family of curves without any information about Sha. (ii) Deciding G1 for all inputs (equivalently, closing the QS(4) genus-one core Γ for all inputs) is equivalent to computability of RANK. It follows from weak BSD (Theorem 3(ii)), which says nothing about Sha.

*Proof.* (i) With B known, the image of Sel⁽2^{B+1}⁾(E) in Sel⁽²⁾(E) under multiplication by 2^B equals δ(E(Q)/2E(Q)), because the 2^B-multiples of Sha[2^{B+1}] vanish. This gives r. Then (a) of Theorem 1 gives generators. (ii) is Theorem 1. ∎

**Correction.** The package GammaCoreTorsorDescentAndMinimalShaInput states that closing Γ for all inputs is *equivalent* to uniform effective finiteness of Sha(J)[2^∞], and that the integer B is "strictly weaker" than effective Mordell–Weil. As statements about computability both need correcting. The "if" direction is right. The "only if" direction is not established: closing Γ is equivalent to computing ranks (Theorem 1), and that follows from weak BSD, from finiteness of Sha[p^∞] for any single prime p, or from any other way of computing ranks. B, the rank and a generator set are Turing-equivalent per curve (Theorem 2(i)). "Strictly weaker" is right only for a priori height bounds, a complexity statement: B gives no bound on the height of generators.

## 3. The hypothesis ladder

**Theorem 3.**
(i) *(Hypothesis: for every elliptic curve E/Q there is a prime p with Sha(E)[p^∞] finite.)* RANK is computable, hence G1 is decidable. This holds in particular if Sha(E)[p^∞] is finite for one fixed p and all E, or if Sha is finite.
(ii) *(Hypothesis: weak BSD, rank E(Q) = ord_{s=1} L(E, s) for all E.)* RANK is computable.
(iii) *(Hypothesis: the parity conjecture, rank E(Q) ≡ ord_{s=1} L(E, s) mod 2.)* Parity adds no decided instances. Descent plus the root number decides E exactly when some Sha(E)[p^∞] is finite, the same set as in (i). Parity only lets the descent stop one step early, when its gap is 1.
(iv) *(Any form of abc: explicit, effective, ineffective, uniform over number fields.)* No change to the degree of G1. Under abc and full BSD, generators have height polynomial in the conductor (SzpiroFreyAndTheAnnouncedArithmeticStatementsUnderABC `b358e25`), which bounds the running time but adds no decidability.
(v) *(GRH.)* Selmer computations become faster (conditional class-group and unit computations). No change to decidability.

*Proof.* (i) For each prime p and each k, compute Sel⁽p^k⁾(E) (finite computations in étale algebras over Q). Let u_{p,k} be the F_p-dimension of the image of Sel⁽p^k⁾(E) → Sel⁽p⁾(E) (multiplication by p^{k−1} on coefficients), minus dim E(Q)[p]. Then u_{p,k} ≥ r, and u_{p,k} − r is the dimension of p^{k−1}Sha[p^k] ∩ Sha[p], which is 0 once p^{k−1} kills Sha[p^∞]. In parallel, search points; the number ℓ of independent points found increases to r. Dovetail over all (p, k). Stop when some u_{p,k} = ℓ. If some Sha(E)[p^∞] is finite this happens, and then r = ℓ.
(ii) L(E, s) is computable with error bounds (modularity; rapidly convergent series), so L^{(j)}(E, 1) ≠ 0 can be certified when true. Search points (lower bound ℓ) and certify nonvanishing of derivatives. Stop when L^{(ℓ)}(E, 1) ≠ 0 is certified. Then ord ≤ ℓ ≤ rank = ord, so rank = ℓ. Weak BSD makes this event happen at ℓ = rank. This is Manin's conditional algorithm (1971).
(iii) Root numbers are computable. As k grows, u_{p,k} decreases to r + δ_p, where δ_p is the corank of the divisible part of Sha(E)[p^∞], and ℓ increases to r. The p-parity theorem (Dokchitser–Dokchitser, unconditional over Q) gives r + δ_p ≡ ord_{s=1} L(E, s) mod 2. Under the parity conjecture, δ_p is therefore even. If δ_p = 0 for some p, (i) already decides E, and parity lets the run stop as soon as the gap is 1. If δ_p ≥ 2 for every p, the gap is always ≥ 2 and parity gives nothing.
(iv) Genus-one curves are abc-inert: for every map C → P¹ the orbifold base has Σ(1 − 1/m) ≤ 2 (AbcCore Theorem B(i), `ad51da3`). Over C(t), abc holds with ε = 0 and Sha can be infinite (`b358e25`, `b578bdc`), so no argument from the abc inequality alone bounds Sha. Abc does give the Szpiro lower bound ĥ(P) ≫ log |Δ_E| (Hindry–Silverman), which is what turns the BSD formula into a height bound.
(v) Standard. ∎

**Turing degree of G1 under each hypothesis.**

| Hypothesis | Degree of G1 (= degree of RANK) |
|---|---|
| none | a c.e. degree in [0, 0′], unknown |
| abc, any form | unchanged |
| parity conjecture | unchanged (same decided set as descent) |
| GRH | unchanged |
| for every E some Sha(E)[p^∞] finite | 0 |
| weak BSD | 0 |
| Sha finite | 0 |
| full BSD + abc | 0, with generator heights polynomial in the conductor |

## 4. What is already decided unconditionally

**Theorem 4.** (a) Let C be a genus-one curve whose Jacobian E has analytic rank ≤ 1. Then C(Q) ≠ ∅ is decided by the algorithm of Theorem 1(c), and the condition "analytic rank ≤ 1" is semi-decidable: either the root number is +1 and L(E, 1) ≠ 0 is certified, or it is −1 and L′(E, 1) ≠ 0 is certified.
(b) More generally, C is decided whenever some Sha(Jac C)[p^∞] is finite. This includes the families covered by Kato's divisibility and Skinner–Urban-type converse theorems, for example the analytic-rank-two subfamily of the companion package GammaCoreDecidableInAnalyticRankTwoViaKatoIwasawa.
(c) *(Quoted.)* Bhargava–Skinner–Zhang: a majority of elliptic curves over Q ordered by naive height (lower density above 66%) have analytic rank ≤ 1. So the genus-one layer is unconditionally decided for every torsor of a majority of Jacobians. Bhargava–Shankar: Sel⁽ⁿ⁾ has average size σ(n) for n ≤ 5, so the number of locally soluble n-covering instances per Jacobian is bounded on average.

*Proof.* (a) Gross–Zagier and Kolyvagin give rank E(Q) = analytic rank and Sha(E) finite. Theorem 3(i) applies unconditionally to E, so RANK and MW are computed and Theorem 1(c) decides C. (b) Same, with Theorem 3(i) for one curve. ∎

The curves left undecided unconditionally are those whose Jacobian has analytic rank ≥ 2 and no p for which finiteness of Sha[p^∞] is known. Conjecturally this set has density zero. Provably, by (c), its upper density is at most about 34%.

## 5. Placement in the programme

**Theorem 5.** (i) HomQS(4) (homogeneous quadratic systems in four unknowns), zeros of ternary cubic forms (G1⁽³⁾ with singular cases, which are decidable), and solvability of y² = binary quartic are each Turing-complete for the genus-one layer. (ii) QS(4) ≥_T G1, D₂(Q) ≥_T G1, and H10(Q) ≥_T G1, unconditionally. (iii) The QS(4) genus-one core Γ (rational points on a genus-one quartic in P³ in prescribed residue classes) is ≤_T G1. It is ≡_T G1 as soon as its instances include all smooth intersections of two quadrics with trivial congruence data, which is the case for the homogeneous systems. (iv) Curve closing loci of genus one are ≤_T G1.

*Proof.* (i) Theorem 1 and the singular case analysis in its part (e). For ternary cubics: a singular plane cubic either has a rational singular point, or splits into a line and a conic or into three lines, and each case is a finite check. (ii) HomQS(4) is a subproblem of QS(4), plane curves are instances of D₂(Q), and G1⁽³⁾ is a subproblem of H10(Q). (iii) G1^loc ≤_T G1 by Theorem 1(d). (iv) A genus-one curve with a given model is a G1 instance. ∎

Under effective abc over Q, D₂(Q) ≡_tt G1 and QS(4) ≡_tt Γ ⊕ Δ (`7c6bb1b`), so both become, on their curve part, the problem of computing ranks.

## 6. A contrapositive

**Theorem 6.** If G1 is Σ⁰₁-complete, then weak BSD is false, and there is an elliptic curve E/Q such that Sha(E)[p^∞] is infinite for every prime p.

*Proof.* If weak BSD held, or if every E had some finite Sha(E)[p^∞], Theorem 3 would make G1 decidable, and a decidable set is not Σ⁰₁-complete. ∎

So a proof that H10(Q) is undecidable which made G1 itself Σ⁰₁-complete would refute weak BSD and would give a single curve with infinite p-primary Sha at every p. The known elliptic-curve approaches to Diophantine definability over Q do not go this way. They use Mordell–Weil groups of positive rank as a channel, not the existence question for rational points on genus-one curves.

## 7. Open questions

1. Is POSRANK ≡_T RANK? POSRANK ≤_T RANK is clear. The descent in Theorem 1(b) asks G1 about torsors without points, not about positivity of rank of other curves.
2. Is G1 restricted to a thin family complete for the layer? Candidates: quadratic twists of a single curve, or the cuboid-face family of the companion package. The CM sub-layer is treated in EuclideanSignaturesAndTheCMGenusOneLayer.
3. Is the reduction G1 ≤_T RANK a truth-table reduction? Our reduction asks one question and then searches, and the search stops only when the answer is correct.
4. Unconditionally, is the set of Jacobians not covered by Theorem 4 of density zero? Bhargava–Skinner–Zhang plus later work give over 66% covered. 100% would follow from the minimalist conjecture together with p-converse theorems in analytic rank ≤ 1.

## 8. Credits

Cassels (descent, n-coverings, the Cassels–Tate pairing, period and index for Sha); Birch and Swinnerton-Dyer (2-descent); Manin (conditional algorithm for ranks, 1971; Brauer–Manin obstruction on genus-one curves); Cremona, Fisher, O'Neil, Simon and Stoll (explicit n-descent and models of n-coverings); Schaefer and Stoll; Siksek (saturation); Cremona, Prickett and Siksek (height bounds); Gross and Zagier; Kolyvagin; Kato; Skinner and Urban; Dokchitser and Dokchitser (p-parity); Bhargava and Shankar (average Selmer sizes); Bhargava, Skinner and Zhang (a majority of curves satisfy BSD in rank ≤ 1); Hindry and Silverman (Szpiro implies lower bounds for heights). Repository packages cited by commit or name are earlier informal, unaudited work. What is new here is the single list of equivalences applied to the programme's rows, the per-hypothesis degree table, the two corrections, and the contrapositive Theorem 6.
