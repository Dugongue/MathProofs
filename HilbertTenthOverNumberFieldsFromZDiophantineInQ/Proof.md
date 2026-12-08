# Hilbert's tenth problem over number fields from "ℤ is Diophantine in ℚ": proofs

**Status: written proof, not independently audited.**

Conventions. K is a number field of degree n. "Diophantine over K" means parameter-free: the set is the projection of the K-points of a system with integer coefficients. Such sets are closed under finite unions (take products of equations), finite intersections, and projections. The relation x ≠ 0 is Diophantine (∃w, xw = 1). H10(K) is the set of integer polynomial systems that are solvable in K.

**BB** is the statement that ℤ is a Diophantine subset of ℚ (Bhargava–Burungale, arXiv 2611.16130v2, Theorem A, read at source). We cite the following theorem as unconditional.

**KP.** For every number field K, ℤ is Diophantine over O_K. This is Koymans–Pagano (J. Amer. Math. Soc. 40 (2027)) and independently Alpöge–Bhargava–Ho–Shnidman (Invent. Math. 243 (2026)). Used as cited.

## 1. Sources

**BB.** We read v2 (Bhargava–Burungale, 19 Nov 2026) and v1 (Burungale, 12 Nov 2026). Theorem A concerns ℚ only. Corollary 1.2 records its consequences for ℚ: DPRM, quartics, relative algebraic closedness of fields elementarily equivalent to ℚ, and smooth projective varieties. Nothing is claimed for other number fields. v2, Lemma 2.2 reads as follows. If (1 − c)(s⁴ − c²)(t⁴ − c²) = z² has a rational solution, then c has a square denominator. Conversely, there is a rational solution if c has a square denominator, 0 < c < 1, v₂(c) ≥ 3 and sqf(c) ≡ 7 (mod 8).

**Pasten–Vidaux (arXiv 2611.24748v1).** Theorem 1.1: let K be a number field, assume abc over K, and assume there is an E/ℚ with 0 < rank E(ℚ) = rank E(K). Then ℤ is Diophantine in K. Corollary 1.2 covers quadratic K, using Zywina's preprint arXiv 2505.16960 to supply E. The proof shows that ℚ is Diophantine in K and then applies BB. Their Theorem 3.1 says every number field has a Pheidas predicate, and its proof cites "Definition 3.1 and Proposition 3.14" of BB. That is the numbering of v1. The v2 text no longer contains that predicate; it has Lemma 2.2 with the restricted converse above. We checked v1, Proposition 3.2. Its valuation argument works in any discretely valued field with odd residue characteristic, so (Ph2) holds over K with S equal to the primes above v1's set S₁. The (Ph1) half rests on v1's Proposition 3.14.

**Sun (arXiv 2611.25002v4).** Theorems 1.1 and 1.2 treat K = ℚ(√d), d ∈ {2, 3, 6}: HTP₃₈(K) is undecidable, and ℤ has a 19-unknown Diophantine definition over K. The introduction lists the inputs. They include "the pointwise 2-converse/finiteness implication [23]", where [23] is OpenAI's preprint on a pointwise 2-converse for elliptic curves with rational two-torsion. In §15 this input is used to show that Ш(E_d/ℚ) is finite, and Sun writes that "this use of the pointwise input is essential." Bhargava–Burungale say explicitly that their proof avoids that announced result. So Sun's theorem does not follow from BB plus established results.

**Literature check (December 2026).** We found no source that proves ℤ, or ℚ, Diophantine in any number field K ≠ ℚ unconditionally, or from BB alone. Park (Math. Res. Lett. 20 (2013)) shows that K \ O_K is Diophantine, so O_K has a universal definition. That does not give an existential definition of O_K.

## 2. What is unconditional

**Proposition 2.1.** (a) H10(O_K) is Σ1-complete for every K. (b) H10(K) is c.e., and H10(K) ≤_m H10(ℚ).

*Proof.* (a) Compose KP with DPRM. (b) Write K = ℚ(θ) with θ an algebraic integer whose minimal polynomial is f. Weil restriction replaces a system over K by a system over ℚ in n times as many unknowns, adjoining one unknown θ′ with f(θ′) = 0. This uses the known reduction H10(K(α)) ≤ H10(K), applied with K = ℚ. ∎

## 3. Equivalences

**Theorem 3.1 (unconditional).** For a number field K the following are equivalent.
- (a) ℤ is Diophantine over K.
- (b) O_K is Diophantine over K.
- (c) Every c.e. subset A ⊆ K^r that is invariant under Aut(K) is Diophantine over K. Here K is presented by coordinate vectors in ℚ^n with respect to 1, θ, …, θ^{n−1}, for a fixed primitive algebraic integer θ.

*Proof.* (a) ⇒ (c). Let A′ ⊆ ℚ^{nr} be the c.e. set of coordinate vectors of A. Encode each rational number as a/b with a, b ∈ ℤ and b ≠ 0. By DPRM, the set of integer tuples encoding A′ is Diophantine over ℤ. Using (a), replace each integer unknown by a K-unknown constrained to ℤ. The result is a Diophantine definition over K of the coordinate set A′ ⊆ ℚ^{nr} ⊆ K^{nr}. Now define

x ∈ A ⟺ ∃θ′ ∃q ( f(θ′) = 0 ∧ q ∈ A′ ∧ x = Σ_i q_i θ′^i ),

where the equation for x is taken componentwise. Take θ′ = θ: every x ∈ A satisfies the formula. Conversely, suppose θ′ ∈ K is any root of f. Then θ ↦ θ′ extends to an embedding σ: K → K, and σ is an automorphism because K has finite degree. The formula with this θ′ defines σ(A), and σ(A) = A by invariance. So the formula defines exactly A.

(c) ⇒ (b). O_K is c.e. and Aut(K)-invariant.

(b) ⇒ (a). By KP, ℤ = {x ∈ O_K : ∃y ∈ O_K^m, P(x, y) = 0}. Constrain every unknown to O_K using (b). ∎

**Theorem 3.2 (assuming BB).** The conditions of Theorem 3.1 are also equivalent to each of the following.
- (d) ℚ is Diophantine over K.
- (e) There is a Diophantine set S ⊆ K with ℤ ⊆ S ⊆ ℚ.
- (f) There is a Diophantine set X ⊆ K such that ℤ \ X and X \ ℚ are finite.

Each of these makes H10(K) Σ1-complete.

*Proof.* (a) ⇒ (d): ℚ = {a/b : a, b ∈ ℤ, b ≠ 0}. (d) ⇒ (e): take S = ℚ. (e) ⇒ (f): take X = S. (d) ⇒ (a): compose BB, which uses rational unknowns, with (d).

(f) ⇒ (e). Let B = X \ ℚ, a finite set of irrational elements. Let m ∈ ℤ[T] be the product of their minimal polynomials over ℚ. Each factor has degree at least 2 and is irreducible, so m has no rational root. Then X′ = {x ∈ X : ∃w, m(x)w = 1} = X ∩ {x : m(x) ≠ 0} is Diophantine, and X ∩ ℚ ⊆ X′ ⊆ ℚ. The finite set F = ℤ \ X is Diophantine, as the zero set of ∏_{k∈F}(x − k). Put S = X′ ∪ F. Then ℤ ⊆ S ⊆ ℚ.

Hardness: (a) and DPRM give H10(ℤ) ≤_m H10(K). ∎

The (f) ⇒ (d) step is the last step of Pasten–Vidaux's proof; we include it for completeness. **Consequence.** Under BB, undecidability of H10(K) by definability is exactly the problem of finding a Diophantine subset of K squeezed between ℤ and ℚ, up to finite error. Weaker objects are not enough. For example, A = {λ(U)/λ(V) : U, V ∈ mE(K)} \ {∞}, built from an E/ℚ with E(K) commensurable with E(ℚ), is Diophantine, contained in ℚ, and p-adically dense near every integer (Pasten–Vidaux, Lemma 4.1). It is not known to contain ℤ.

**Proposition 3.3 (standard; unconditional).** If K ⊆ L are number fields and ℤ is Diophantine over L, then ℤ is Diophantine over K.

*Proof.* Choose a basis β₁, …, β_d of L over K. Write each L-unknown as Σ_j y_j β_j with y_j ∈ K. Then P(x, Σ y β) = 0, for x ∈ K, becomes a system over K whose coefficients are the structure constants c ∈ K^N of the K-algebra L. The system has the form Q(c; x, y) = 0 with Q ∈ ℤ[C, X, Y], and it defines ℤ over K.

To remove the parameters, write c = g(θ) with g ∈ ℚ[T]^N and θ a primitive element of K with minimal polynomial f. Replace c by g(θ′) and quantify ∃θ′ (f(θ′) = 0), clearing denominators. Suppose θ′ ∈ K is a root of f, with σ: θ ↦ θ′ the resulting automorphism of K. The K-algebra with structure constants σ(c) is L ⊗_{K,σ} K. As a ring it is isomorphic to L by an isomorphism τ that is σ on K. Transporting along τ, the formula with σ(c) defines σ(ℤ) = ℤ. ∎

So under BB, the number fields with Diophantine ℤ (equivalently, with Diophantine ℚ) form a class closed under subfields. If Sun's three fields belong to it, so does every subfield of a field in it. This adds nothing new, since the proper subfields of those three fields are just ℚ.

## 4. The square-denominator ingredient over K

**Proposition 4.1 (unconditional).** Let c ∈ K^× and suppose (1 − c)(s⁴ − c²)(t⁴ − c²) = z² has a solution s, t, z ∈ K. Then no prime 𝔭 of K has v_𝔭(c) negative and odd.

*Proof.* This is BB v2, Lemma 2.2, with the valuation normalised on K. Suppose v_𝔭(c) = −e with e odd and positive. Then v_𝔭(1 − c) = −e. If v_𝔭(s⁴ − c²) were odd, the two terms would have to share their valuation, which forces 4v(s) = −2e, that is, e = 2v(s), which is impossible. So v(s⁴ − c²) = min(4v(s), −2e) is even, and likewise for t. The left side then has odd valuation, while z² has even valuation. Nothing about residue characteristic or ramification is used. ∎

The converse over K is only what BB give over ℚ: every rational c in their class (0 < c < 1, square denominator, v₂(c) ≥ 3, sqf(c) ≡ 7 mod 8) satisfies the predicate with rational witnesses.

**Killed route (rescaling).** To widen the converse to every square-denominator rational, one can try Φ(b) :⟺ b = 0 ∨ ⋁_{μ∈M} ∃y ≠ 0, Ψ(μby²), where Ψ is the predicate of Proposition 4.1 and M is a finite set of integers. Then (Ph1) holds over ℚ for a suitable M. But (Ph2) fails already over ℚ. Take b = 1/p with p an odd prime, so b has an odd pole at p. Take y = 4p/N with N odd, large and coprime to 2p. Then μby² = 16μp/N² has a square denominator, lies in (0, 1), and has v₂ ≥ 3. Choose μ ∈ M with sqf(μp) ≡ 7 (mod 8). So Φ(1/p) holds. The square factor y² cancels the pole. Any repair has to multiply by a factor that is a unit at almost every prime, which is what v1's construction with U and H achieves. That construction is in v1 only.

## 5. The Pasten–Vidaux argument with the abc input isolated

**Proposition 5.1 (assuming BB, a Pheidas predicate for K, and an E/ℚ with 0 < rank E(ℚ) = rank E(K)).** Fix a squarefree G ∈ ℤ[T] of degree d ≥ 7. Define N_odd(x) = [K:ℚ]^{−1} Σ log N𝔭, summed over the primes 𝔭 with v_𝔭(x) positive and odd. Suppose there are δ > 0 and C such that

N_odd(G(b)) ≥ (2 + δ) h(b) − C for every b ∈ K \ ℚ with G(b) ≠ 0.  (★)

Then ℤ is Diophantine over K, and H10(K) is Σ1-complete.

*Proof.* Let X be the set defined by Pasten–Vidaux's predicate Θ (their §5). Their Lemma 5.1 gives ℤ \ {roots of G} ⊆ X. Their Lemma 6.2 needs neither abc nor any other conjecture: if b ∈ X and σ(b) ≠ b for an embedding σ, then N_odd(G(b)) ≤ h(b − σ(b)) + O(1) ≤ 2h(b) + O(1). Combined with (★), the elements of X \ ℚ have bounded height and degree at most [K:ℚ]. By Northcott there are finitely many of them, which is (f). Theorem 3.2 finishes. ∎

Pasten–Vidaux derive (★) from Vojta's conjecture over K for the divisor of G: (d − 4 − ε)h(b) ≤ N_odd(G(b)) + O(1). We restate it only to record that (★) is needed only for irrational b, and only with constant 2 + δ. The Pheidas-predicate hypothesis is their Theorem 3.1. Its (Ph1) half rests on BB v1, Proposition 3.14 (§1). With BB v2 alone, Proposition 4.1 gives the (Ph2) half for a different predicate, but not (Ph1).

## 6. Verdict

- Unconditional: H10(O_K) is Σ1-complete for all K. Theorem 3.1. Proposition 3.3 without BB, for the class with ℤ Diophantine. Proposition 4.1.
- From BB: Theorem 3.2, which reduces everything to a Diophantine set between ℤ and ℚ up to finite error.
- **Undecidability of H10(K) for a specific K ≠ ℚ from BB alone: OPEN.** No field is known. The routes in the literature use abc over K (Pasten–Vidaux) or OpenAI's announced 2-converse (Sun).

One remark on transferring BB's own proof to a totally real field. The final Liouville step does transfer. Suppose b ∈ K, n ∈ ℤ, b ≠ n, and the denominator ideal 𝔡 of b satisfies N𝔡 ≤ D. Then |N_{K/ℚ}(b − n)| ≥ 1/D. So all conjugates of b − n cannot lie within D^{−1/n}. What is missing is the claim that the auxiliary varieties defining BB's set T_{C₀} gain no new K-points. That requires rank stability for their elliptic curve over F K and a fresh analysis of the squaring predicate. We did not attempt it.

## References

- M. Bhargava, A. Burungale, A Diophantine definition of ℤ in ℚ, arXiv 2611.16130v2 (v1: A. Burungale).
- H. Pasten, X. Vidaux, On Hilbert's tenth problem for number fields, arXiv 2611.24748v1.
- Z.-W. Sun, On Hilbert's tenth problem over quadratic fields, arXiv 2611.25002v4.
- P. Koymans, C. Pagano, Hilbert's tenth problem via additive combinatorics, J. Amer. Math. Soc. 40 (2027).
- L. Alpöge, M. Bhargava, W. Ho, A. Shnidman, Rank stability in quadratic extensions and Hilbert's tenth problem for the ring of integers of a number field, Invent. Math. 243 (2026).
- D. Zywina, Rank one elliptic curves and rank stability, arXiv 2505.16960.
- J. Park, A universal first-order formula defining the ring of integers in a number field, Math. Res. Lett. 20 (2013).
- T. Pheidas, An effort to prove that the existential theory of ℚ is undecidable, Contemp. Math. 270 (2000).
