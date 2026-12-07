# Hilbert's tenth problem over finitely generated rings and fields: the complete picture

Status: written proof, not independently audited. Informal mathematics. "Assuming BB" means assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q.

## 0. Two conventions

For a ring R we use two problems.

- H10(R): systems with coefficients in R, where an element of R is given as a polynomial in fixed generators. This is the convention of the literature on finitely generated rings.
- H10_Z(R): systems with integer coefficients only (parameter-free).

They can differ sharply (Section 3). A ring is finitely generated if it is a quotient of Z[x_1, …, x_n]. Every such ring is finitely presented (Hilbert basis theorem), and ideal membership in Z[x̄] is decidable (Gröbner bases over Z). So R is a computable ring, and H10(R) and H10_Z(R) are c.e.

## 1. Every infinite finitely generated commutative ring: H10 is 1-complete

**Theorem 1.1.** For every infinite finitely generated commutative ring R, H10(R) is 1-complete, hence computably isomorphic to H10(Z).

Undecidability is due to Koymans–Pagano (arXiv 2412.01768, Thm 1.1; expository account arXiv 2602.04468, Thm 1.1). They prove that Z is Diophantine over O_K for every number field K (their Thm 1.2, a conjecture of Denef–Lipshitz), and invoke Eisenträger's thesis (Berkeley 2003) for the reduction from finitely generated rings to rings of integers (maximal orders). Alpöge–Bhargava–Ho–Shnidman (arXiv 2501.18774) and Zywina (arXiv 2505.16960) proved Thm 1.2 independently. Mazur–Rubin had it assuming finiteness of Sha. KNOWN.

1-completeness (rather than mere undecidability) is not stated in these sources. Below is a self-contained reduction from the cited inputs that shows the undecidability always comes from a positive-existential model of (N, +, ·), and therefore gives a many-one reduction.

**Lemma 1.2.** If R is an infinite finitely generated commutative ring, there is a prime 𝔮 with A = R/𝔮 an infinite domain of Krull dimension 1.

*Proof.* The nilradical 𝔫 is nilpotent, and each 𝔫^i/𝔫^{i+1} is a finitely generated R/𝔫-module. So if R/𝔫 were finite, R would be finite. R/𝔫 embeds in the product of the R/𝔭 over the finitely many minimal primes, so some B = R/𝔭 is an infinite domain. A finitely generated domain of dimension 0 is a field finitely generated as a ring, hence finite (Nullstellensatz over Z). So dim B ≥ 1. B is Noetherian, so the set of non-maximal primes of B has a maximal element 𝔮̄. Every prime above 𝔮̄ is maximal, so dim B/𝔮̄ = 1, and B/𝔮̄ is not a field, hence infinite. ∎

**Lemma 1.3 (nonzero is Diophantine).** In an infinite finitely generated domain A of dimension 1, the set A ∖ {0} is Diophantine with parameters.

*Proof.* A is a Jacobson ring with Jacobson radical 0. If it had only finitely many maximal ideals, their intersection would contain their product, which is nonzero in a domain that is not a field. So A has infinitely many maximal ideals. Pick a nonzero non-unit a. Since dim A = 1, the primes minimal over aA are maximal, and there are finitely many of them, 𝔪_1, …, 𝔪_k. By prime avoidance pick b in a maximal ideal 𝔪 with b ∉ 𝔪_1 ∪ … ∪ 𝔪_k; then aA + bA = A, and b is a nonzero non-unit.

Claim: x ≠ 0 ⟺ ∃y, u, v: xy = (au − 1)(bv − 1).

(⇐) au ≠ 1 and bv ≠ 1 because a and b are non-units; A is a domain, so the right side is nonzero, and therefore x ≠ 0.

(⇒) xA has a primary decomposition with components at finitely many maximal ideals. Group them into J_1 (at maximal ideals not containing a) and J_2 (at those containing a, which do not contain b). Then xA = J_1 ∩ J_2. In the Artinian ring A/J_1, a is a unit, so au ≡ 1 mod J_1 for some u. Likewise bv ≡ 1 mod J_2. So (au − 1)(bv − 1) ∈ J_1 J_2 ⊆ xA. ∎

Consequently the fraction field F of A is positive-existentially interpretable in A (pairs with nonzero second entry), and A is interpretable in R (residues modulo the finitely generated ideal 𝔮). So H10(F) ≤_m H10(R), with coefficients in F encoded through A.

**Characteristic 0.** By the dimension formula, dim A = 1 + tr.deg_Q F, so F = L is a number field. The integral closure Ã of A is a finite A-module (Z is excellent), and Ã = O_{L,S} for a finite set S of primes of O_L. Hence

  O_L = Ã ∩ ⋂_{𝔭 ∈ S} O_𝔭,

where O_𝔭 is the valuation ring at 𝔭.

- Ã is Diophantine in L with parameters: its elements are the A-combinations of a fixed module basis.
- Each O_𝔭 is Diophantine in L. This is classical, via quadratic forms and the Hasse–Minkowski theorem: J. Robinson's argument for Z_(p) ∩ Q (Kim–Roush, Prop. 3.1, as quoted in Poonen's 2003 notes, Prop. 15.1), extended to number fields in Shlapentokh's monograph *Hilbert's Tenth Problem: Diophantine Classes and Extensions to Global Fields* (2007).
- Z is Diophantine in O_L (Koymans–Pagano Thm 1.2).

So (Z, +, ·) has a positive-existential model in L, hence in A, hence in R, and H10(Z) ≤_m H10(R).

**Characteristic p.** Here dim A = tr.deg_{F_p} F, so F is a global function field. H10(F) with coefficients is undecidable: Pheidas (F_q(t), q odd), Videla (F_q(t), characteristic 2), Shlapentokh (global function fields, odd characteristic), Eisenträger (characteristic 2). In each case the proof gives a positive-existential interpretation of (N_{>0}, +, |_p), where n |_p m means m = p^s n. (Over a field, existential formulas are positive-existential, since x ≠ 0 ⟺ ∃y xy = 1.) Pheidas (1987) defines multiplication positive-existentially in (N_{>0}, +, |_p). So H10(N) ≤_m H10(F) ≤_m H10(R).

**Conclusion.** H10(R) is c.e. and many-one hard for the 1-complete set H10(N). Every m-complete c.e. set is creative, hence 1-complete (Myhill), and computably isomorphic to H10(Z). ∎

**Weakest step.** The global-function-field inputs are cited for the positive-existential form of their interpretations; we read secondary statements (Daans, arXiv 2509.02290, Section 5 and Theorem 1.2), not the original papers. The characteristic-0 chain uses only the cited Diophantine definitions.

## 2. Finitely generated fields: exactly which cases are open

**Theorem 2.1 (assembled; KNOWN inputs).** Let K be a finitely generated infinite field.

(a) Characteristic p > 0, any transcendence degree ≥ 1. H10(K), with coefficients, is undecidable. Transcendence degree 1 is covered by the global function field results above. In general, K is a function field in one variable over a field of constants that contains no algebraically closed subfield: Eisenträger–Shlapentokh (arXiv 1306.2669, J. Eur. Math. Soc. 2017), with Daans (arXiv 2509.02290, Thm 1.4) covering all characteristics with coefficients from Z[t]. These proofs interpret the positive-existential theory of (N, +, |_p), so H10(K) is 1-complete by the argument of 1.1.

(b) Characteristic 0, transcendence degree ≥ 1. H10(K) is undecidable: Denef (1978) for K(t) with K formally real, which covers Q(t); Eisenträger (J. Algebra 310 (2007), arXiv math/0610132) for function fields of varieties of dimension ≥ 1 over any subfield of a p-adic field of odd residue characteristic, in particular over every number field (building on Moret-Bailly). 1-completeness holds if those proofs give a positive-existential model of Z. They proceed by Diophantine models of the integers through elliptic curves; we did not re-read this, so "1-complete" is VERIFIED-MODULO that reading.

(c) Characteristic 0, transcendence degree 0 (number fields). For Q, H10 is 1-complete assuming BB, and open unconditionally. For every other number field H10 is OPEN (claims for Q(√2), Q(√3), Q(√6) by Sun; conditional on abc by Pasten–Vidaux). Going down gives H10(K) ≤_m H10(Q) (Weil restriction), so assuming BB, H10(K) ≤_1 a 1-complete set; the lower bound is the open part.

**So, with coefficients, the finitely generated rings and fields whose H10 is not known to be 1-complete are exactly the number fields** (all of them unconditionally, all except Q assuming BB).

Parameter-free version for fields. For K = Q(V) with a smooth rational point, H10_Z(K) is 1-complete assuming BB (HilbertTenthResidueCores, item 11). It is open when V has no smooth rational point; the simplest case is the pointless conic x² + y² + 1 = 0. In characteristic p, H10_Z(F_p(t)) is open (Daans, Question 1.1).

## 3. Parameter-free H10 of finitely generated rings

**Theorem 3.1 (PROVED).**
(a) If R is a finitely generated domain of characteristic 0 whose fraction field L is a number field, then H10_Z(R) is 1-complete.
(b) If R admits a ring homomorphism to a subring B ⊆ R that is the identity on B (a retraction), then H10_Z(R) = H10_Z(B). For example H10_Z(Z[t]) = H10(Z), which is 1-complete.
(c) Characteristic p. If R contains a finite field F_q and has a homomorphism onto it fixing F_q (for example F_p[t] and F_p[t, 1/t]), then H10_Z(R) = H10(F_q) is decidable, while H10(R) with coefficients is 1-complete (Section 1). So for infinite finitely generated rings the parameter convention can move H10 from decidable to 1-complete.

*Proof.* (b), (c): a solution in R maps to a solution in B by the retraction, and conversely B ⊆ R. Finite fields are decidable.

(a) Rigid-root lemma. By Section 1 there is a positive-existential model M(ā) of (Z, +, ·) in R with parameters ā ∈ R. Let γ ∈ R be a primitive element of L and f its minimal polynomial. Write each a_j = g_j(γ)/N_j with g_j ∈ Z[x] and N_j ∈ Z_{>0}, so the parameters are the unique solutions of N_j z_j = g_j(γ). Let c_1 = γ, c_2, …, c_k be the roots of f in R. Each is τ_i(γ) for an automorphism τ_i of L. Let T_i be the set of positive-existential formulas with integer coefficients true of c_i.

Claim: if T_i ⊇ T_1 then τ_i(R) = R. Every r ∈ R has the form h(γ)/N, and "∃z Nz = h(y)" ∈ T_1, so τ_i(r) = h(c_i)/N ∈ R. Since τ_i has finite order, τ_i(R) ⊆ R forces equality.

Then τ_i is an automorphism of R, so M(τ_i ā) ≅ M(ā) ≅ Z, and T_i = T_1. For each i with T_i ⊉ T_1, choose χ_i ∈ T_1 ∖ T_i, and let χ be their conjugation. The roots satisfying f(y) = 0 ∧ χ(y) are exactly those with T_i ⊇ T_1. The reduction

  P ↦ ∃y (f(y) = 0 ∧ χ(y) ∧ "P is solvable in the model M with parameters derived from y")

is computable, uses integer coefficients only, and is correct. So H10(Z) ≤_m H10_Z(R), and H10_Z(R) is c.e. ∎

**Open (parameter-free).** (i) Characteristic 0 and transcendence degree ≥ 1 without a retraction onto a ring of algebraic numbers. Test case: R = Z[x, y]/(x² + y² + 1). H10(Z) ⊆ H10_Z(R) ⊆ H10_Z(Z[i]), and every endomorphism of R is injective, but we found no parameter-free model of Z. (ii) Characteristic p without such a retraction, for example the coordinate ring of an affine curve over F_p with no F_p-point. This is the ring analogue of Daans' question for F_p(t).

## 4. The no-intermediate-degrees conjecture

**Corollary 4.1.** With coefficients, the conjecture "H10 of every infinite finitely generated ring or field is decidable or 1-complete" holds for all commutative rings (all are 1-complete) and for all fields except number fields other than Q (and Q itself unconditionally). For a number field K ≠ Q, assuming BB, the conjecture says "H10(K) is decidable or 1-complete". Going down gives H10(K) ≤_m H10(Q), but nothing proved excludes an intermediate degree. Parameter-free: it holds in every settled case: (a) and (b) are 1-complete, (c) is decidable.

**Fragment level (FD_fg), PROVED parts.** For an infinite finitely generated commutative ring R, with coefficients:
- the one-unknown fragment is decidable: factor over Frac(R) and test membership of the roots;
- linear systems are decidable: module membership over a finitely presented Z-algebra;
- some bounded fragment H10_{v,d}(R) is 1-complete: translate a universal Diophantine template through the model of Section 1, and put the element representing the input a in as a coefficient, which is computable from a.

So FD_fg is open exactly for the intermediate shapes, already for Z. For F_q[t] the 1-complete bounded fragment comes from Denef's Pell-equation model with coefficient t (Denef 1979).

**Non-commutative and finite type over a field (remarks).**
- If R is finitely generated and module-finite over an infinite center Z(R), then Z(R) is finitely generated (Artin–Tate) and positive-existentially definable with parameters (the commutant of the generators). So H10(R) is 1-complete.
- In the free algebra F_p⟨x, y⟩ the centralizer of x is F_p[x] (Bergman), positive-existentially definable with parameter x, so H10 is 1-complete (Denef, positive characteristic).
- Finitely generated non-commutative rings that are not finitely presented form a continuum. Since a parameter-free equation a = b already decides the word problem, H10 can be non-c.e.; the conjecture must be restricted to finitely presented rings, and there it is open, e.g. for infinite finitely presented rings with finite center and no commutative Diophantine subring.
- A ring of finite type of Krull dimension 0 over a field k: Weil restriction gives H10(R) ≡_m Th∃(k, parameters). For dimension ≥ 1 in characteristic 0, Denef's theorem gives 1-completeness for k[t] (constant t). Affine curves over arbitrary k are not settled here.

## 5. Self-check

- Quantifiers: every model is positive-existential, and parameters are allowed in Sections 1, 2 and 4. Section 3 is parameter-free, and the rigid-root lemma uses only integer coefficients.
- Presentation: H10(R) depends on the presentation only up to computable isomorphism, since finitely generated rings are computably presented and any two presentations are computably isomorphic.
- What is new here: 1-completeness (not only undecidability) for all infinite finitely generated rings; the exact open list among finitely generated fields; Theorem 3.1. The Section 1 argument is assembled from cited inputs. Lemma 1.3 is elementary and standard in spirit (cf. Shlapentokh's "nonzero is Diophantine" results for rings of S-integers, quoted in Poonen's notes from [Shl94, Thm 4.2]).
