# Undecidability thresholds of fragment families: laws, a non-collapse theorem, and the table

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md). Informal mathematics. "BB" = assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q.

## 0. Definitions

A *graded problem* is a set of instances I with a yes-set P ⊆ I and a computable grading g : I → (Λ, ≤), where Λ is N or N^k with the product order. Its fragments are P_{≤λ} = P ∩ g^{-1}(↓λ).

- The *undecidability threshold* is θ(P, g) = the set of minimal λ with P_{≤λ} undecidable. For Λ = N this is a single number, ∞ if none exists.
- The *completeness threshold* is θ_1(P, g) = the set of minimal λ with P_{≤λ} Σ1-hard.
- A *template* is a fixed system with integer parameters substituted into its coefficients (GaloisSourcesOfUndecidability, Def. 0.3). The *template threshold* θ_T(P, g) is the least λ such that a single template whose instances all have grade ≤ λ has a Σ1-hard parameter set.
- The *known gap* of a family is the interval between the largest grade proved decidable and the smallest grade proved undecidable.

Always θ ≤ θ_1 ≤ θ_T (componentwise; ∞ allowed).

## 1. Laws

**Law 1 (monotonicity; PROVED, trivial).** If fragments are nested, P_{≤λ} ≤_m P_{≤μ} for λ ≤ μ: the identity on instances of grade ≤ λ, and a fixed no-instance for the other inputs (the grading is computable). Corrected: the original said "≤_1 via the inclusion", which is not a reduction of sets on the whole instance space; ≤_1 follows when P_{≤μ} is a cylinder, as for H10 over a domain. So the set of undecidable grades is an up-set, and so is the set of Σ1-hard grades.

**Law 2 (base dimension of germs is monotone; PROVED).** Let G_n(𝒞) be Hilbert's tenth problem for germs at 0 ∈ R^n of functions of class 𝒞 ∈ {C^0, C^k, C^∞, C^ω}. A system has coefficients in Z[x_1, …, x_n] and asks for germs y(x) with P(x, y(x)) = 0. The identity map on systems is a reduction G_n(𝒞) ≤_1 G_{n+1}(𝒞).

*Proof.* If y solves the system at 0 ∈ R^n, then y ∘ pr (pr the projection R^{n+1} → R^n) is a 𝒞-germ at 0 ∈ R^{n+1} solving the same system, whose coefficients do not involve x_{n+1}. Conversely, a solution at 0 ∈ R^{n+1} restricts to the slice x_{n+1} = 0 to a 𝒞-germ at 0 ∈ R^n, and the equations still hold. ∎

So the known facts "C^0 germs: n ≤ 2 decidable (ContinuousGermProblemsInThePlane), n ≥ 3 undecidable (RealFunctionRingsDimensionDichotomy)" form a sharp threshold θ = 3 with empty gap. It is the only sharp threshold on the list.

**Law 3 (fibre dimension is monotone; PROVED, trivial).** Over R = C[z], O(C) or any ring, adding a free unknown raises the generic fibre dimension of a system by exactly one without changing solvability. So the stratum "generic fibre dimension exactly m" 1-reduces to the stratum m + 1, and the undecidable strata form an up-set.

**Law 4 (collapse above the completeness threshold; KNOWN in substance, Myhill).** If P is c.e., all fragments P_{≤λ} with λ ≥ θ_1 that are c.e. are 1-complete, hence pairwise computably isomorphic and isomorphic to the halting set. In particular, for product systems, all H_n with n ≥ 99 are computably isomorphic (conditional on Sun's universal system, as in ProductThresholdSignSavings). There is no strict hierarchy above θ_1 in any reducibility coarser than computable isomorphism.

**Law 5 (template reduction is the right notion of "fragment-preserving"; PROVED).** "Is H_99 ≡ H_∞ by a product-count-preserving reduction?" A reduction r with count(r(x)) = count(x) maps H_∞ ∖ H_99 outside H_99, so the strict form is vacuous. The meaningful form is a template reduction: P ↦ U(code(P); x̄), with U a fixed system with ≤ 99 products and the instance code entering one coefficient. Sun's universal system (arXiv 2609.01594, §8, as used in ProductThresholdSignSavings, "input in one right-hand side") is such a template. So θ(H) ≤ θ_1(H) ≤ θ_T(H) ≤ 99 conditionally. The fragment dichotomy conjecture (§4) would give θ(H) = θ_1(H).

**Law 6 (transfer along linked models; PROVED).** Let S be a domain of characteristic 0 with a linked Diophantine model of Z, with domain arity k. Suppose each of the defining formulas (domain, equality, the graphs of + and ·, and the link) has at most w existential witnesses and degree at most e. Let U(a; x_1, …, x_ν) be a universal polynomial over Z with a straight-line program of s ring operations. Then the fragment of H10(S) with at most k(ν + s + 3) + w(ν + s + 4) unknowns and degree at most e is Σ1-hard, by a single template.

*Proof.* Represent each of the ν unknowns, each of the s intermediate results, the parameter a (via the link) and the constants 0 and 1 by k-tuples. That gives ν + s + 3 tuples. The conditions are: one domain condition per unknown (ν), one operation graph per program step (s), the link, the definitions of 0 and 1, and the final equality of the output with 0. That gives at most ν + s + 4 conditions, each with at most w witnesses. Conjunctions become systems, so the degree stays ≤ e. Each defining formula is assumed given as a single system (no disjunction); otherwise e must be replaced by the degree after the product trick. ∎

Corrected: the count originally omitted the constant 1, which a straight-line program for a polynomial with a nonzero constant term needs (it cannot be produced from a and the unknowns by ring operations); the bound was k(ν + s + 2) + w(ν + s + 3). The Q example below is unaffected because there the operations, the link and the constants are literal.

Example (BB). If Z = { x ∈ Q : ∃ y_1 … y_w, g(x, ȳ) = 0 } then k = 1, the operations are literal (no witnesses), and the link is literal. So H10(Q) is Σ1-hard already with 11(1 + w) unknowns: Sun's 11-unknown universal equation, each unknown carrying a copy of g. Using a sum of squares this is a single equation. Over Q one unknown is decidable (rational root test), and two unknowns (rational points on curves) is open. So the gap for Q is [2, 11 + 11w − 1].

**Law 7 (thresholds over fields measure uniformity; PROVED in GaloisSourcesOfUndecidability, Lemma 0.4).** For H10 of a field graded by (unknowns, degree): θ is finite iff H10 is uniformly undecidable. A linked arithmetic source gives θ_1 finite (ibid., Thm 1.1). Galois sources can have θ = ∞ with H10 undecidable, even 1-complete (ibid., Thms 2.5, 3.1).

## 2. Undecidability and completeness thresholds can differ, by any amount

**Theorem 2.1 (PROVED).** Let Y and X be subsets of N. There is a countable pseudo-finite field F = F_{X,Y} of characteristic 0 such that, for the grading by (unknowns v, degree d):

1. H10(F) ≡_T X ⊕ Y;
2. for every (v, d) with v ≥ 1 and d ≥ 2, H10_{v,d}(F) ≡_T Y. The fragments with d ≤ 1 are decidable.

Taking Y c.e. of intermediate degree (Friedberg–Muchnik) and X the halting set, we get θ = (1, 2) and θ_1 = ∞: every fragment of degree ≥ 2 is undecidable, no fragment is Σ1-hard, and the whole problem has degree 0′ with X ≤_1 H10(F). Above the undecidability threshold there is no collapse. The fragments sit at one intermediate degree, and completeness appears only in the limit.

*Proof.* Use the primes q_n, fields L_n and elements τ_n of GaloisSourcesOfUndecidability §2, choosing in addition q_n ≡ 3 mod 4 for all n (compatible with the CRT conditions). Choose distinct primes p_n ≡ 1 mod 4, disjoint from {2} ∪ {q_m}. Q(√p_n) is ramified only at p_n.

Let E″_n be the compositum of all finite Galois extensions of Q unramified at p_n. Then Q(√p_n) ∩ E″_n = Q, and L_m ⊆ E″_n (L_m is ramified only at 2 and q_m), and Q(√p_k) ⊆ E″_n for k ≠ n. Let ρ_n be the identity on E″_n and −1 on √p_n. The two prescriptions are compatible, so ρ_n is defined on E″_n(√p_n) and extended to Q̄ computably, as for τ_n: for a finite Galois M, the field M ∩ E″_n is the fixed field of the normal subgroup generated by the inertia groups above p_n. Moreover τ_m fixes Q(√p_n), since that field has degree 2, prime to q_m, so it lies in E′_m.

Let σ be the limit of the products of the τ_m (m ∉ X) and the ρ_n (n ∉ Y), in any fixed interleaved order. On a finite Galois M only finitely many factors act nontrivially: τ_m only if q_m divides [M : Q], ρ_n only if p_n ramifies in M. So the limit exists. On Q(√p_n) only ρ_n can act, so √p_n ∈ Q̄(σ) iff n ∈ Y. On L_m only τ_m can act, so x^{q_m} − 2 has a root in Q̄(σ) iff m ∈ X.

For deg f ≤ B, σ|M_f involves only the τ_m with q_m ≤ B and the ρ_n with p_n ramified in M_f, a finite set computable from f. Hence Root_{≤B}(Q̄(σ)) ≤_T Y, uniformly in B, given the finite set X ∩ { m : q_m ≤ B }. Let F be the pseudo-finite field of GaloisSourcesOfUndecidability Lemma 2.3 for this σ.

(1) H10(F) ≡_tt Root(F) ≡_T X ⊕ Y by the two codings and the computation just given.

(2) Upper bound: Lemma 2.4 of the same package decides H10_{v,d}(F) from Root_{≤N(v,d)}(F) ≤_T Y. Lower bound for d ≥ 2: n ∈ Y ⟺ ∃x (x² = p_n) holds in F. For d ≤ 1 the systems are linear, and solvability over a field is decidable by Gaussian elimination. The final sentence: Y <_T 0′ means no fragment is Σ1-hard, while X ≤_1 H10(F) via m ↦ ∃x(x^{q_m} = 2). ∎

**Corollary 2.2.** The pair (θ, θ_1) is not determined by the Turing degree of the whole problem (Z and F_{K,Y} both have degree 0′). It is not determined by θ either.

## 3. The table of known thresholds

"Dec." and "Undec." list the grades proved; "gap" is the unresolved range.

| Family and grading | Dec. | Undec. | Gap | Source / status |
|---|---|---|---|---|
| H10(Z), unknowns | v = 1 (all degrees) | v ≥ 11 (Sun, Sci. China Math. 2021); over N, v ≥ 9 (Matiyasevich, in Jones 1982). Audit note: Sun's later preprint arXiv 2609.01594 claims 9 unknowns over Z and 8 over N; not refereed, not used here | 2 … 10 | KNOWN |
| H10(Z), one equation, degree | d ≤ 2, any number of unknowns (Siegel 1972; Grunewald–Segal) | d ≥ 4 (DPRM + Skolem's reduction) | d = 3 | KNOWN |
| H10(Z), pairs (degree, unknowns) | (d, 1), (1, v), (2, v); (3, 2) for absolutely irreducible cubics (Baker–Coates, Poulakis) | over N: (4, 58), (8, 38), …, (1.6·10^45, 9) (Jones 1982); over Z: (8, 174), …, (d, 11) | the region between | KNOWN (survey: Gasarch, "Hilbert's tenth problem for fixed d and n") |
| Product systems H_n (constraints l·l′ = l″) | n ≤ 2 (project package TwoProductSystemsDecidable, not independently audited) | n ≥ 99 (project derivation from Sun's preprint; another project package derives 107; neither number is stated by Sun) | 3 … 98 | CONDITIONAL on Sun's system (ProductThresholdSignSavings); free H_3 decidable (FreeThreeProductSystemsDecidable). Unconditionally H_n is undecidable for some n (Jones + Skolem reduction) |
| Quadratic systems Q_k (k quadratic equations) | k = 1 | k ≥ 51 | 2 … 50 | CONDITIONAL on Sun |
| H10(Q), unknowns | v = 1 | v ≤ 11(1 + w_BB) (Law 6) | 2 … | BB; v = 2 is the rational-points-on-curves problem |
| H10(O_K), unknowns | v = 1 | finite (Law 6 with the Koymans–Pagano / Alpöge–Bhargava–Ho–Shnidman definitions) | explicit value not computed | KNOWN ingredients |
| C[z] with constant z, generic fibre dimension | ≤ 1 (CONDITIONAL on the hyperbolic-curve inputs of PolynomialSectionsOfHyperbolicCurveFamilies, PolynomialPointsOnTwistedTori) | ≥ 11; ≥ 9 conditional on Sun (ProductsOfPellToriOverPolynomialRings, PellExponentialLinksOverPolynomialRings) | 2 … 10 | as stated |
| O(C) (entire functions), fibre dimension | ≤ 1 (CONDITIONAL, same inputs) | all ≥ some m IF {(c, e^{cz})} is Diophantine | unknown | ExponentialsAndTorusFibresOverEntireFunctions |
| C^0 germs at 0 ∈ R^n, base dimension | n ≤ 2 | n ≥ 3 | none | sharp (Law 2) |
| C^0 germs at p ∈ X, local dimension | dim_p X ≤ 2 (any singularity) | ≥ 3 at nonsingular points | singular points of dim ≥ 3 | ContinuousGermProblemsOnSurfaceSingularities |
| C^k plane germs (k ≥ 1) | — | — | open | ContinuousGermProblemsInThePlane |
| H10(F_X), H10(K_X) (Galois source) | every (v, d) | only the union | ∞ (θ = ∞) | GaloisSourcesOfUndecidability |
| H10(F_{X,Y}) | d ≤ 1 | d ≥ 2 (degree Y); never Σ1-hard | θ_1 = ∞ | Theorem 2.1 |

## 4. Conjectures

- **Conjecture 4.1 (fragment dichotomy over Z).** For every (d, v), the problem HZ(d, v) is either decidable or 1-complete. The same holds for H_n and Q_k. Evidence: every known undecidable fragment of H10(Z) is proved Σ1-hard by a universal template, so θ = θ_1 = θ_T in every known case. Theorem 2.1 shows the conjecture is false for arbitrary fields, so any proof must use the arithmetic source. Falsifiable by one fragment of intermediate degree.
- **Conjecture 4.2 (thresholds of finitely generated rings coincide).** For every finitely generated ring R with undecidable H10, θ = θ_1 = θ_T for the (unknowns, degree) grading. This follows from Conjecture 6.1 of GaloisSourcesOfUndecidability together with linkedness, plus 4.1-type dichotomy.
- **Question 4.3.** Is the C[z] fibre-dimension threshold sharp at 2? That is, is two Pell tori over C[z] already undecidable? ProductsOfPellToriOverPolynomialRings shows the two-torus case is at least as hard as integer points on plane curves.
