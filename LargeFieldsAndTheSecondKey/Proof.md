# Large fields and the second key: proofs

Status: informal, not independently audited.

Conventions as in ExistentialTransmissionTheorem (1b04a44). pe = positive-existential. Th_∃+(K, ā) is the pe theory of the field K in the ring language with parameters ā. For fields, pe and existential theories are inter-reducible, since x ≠ 0 ⇔ ∃y xy = 1. A field K is **large** (Pop) if every smooth K-curve with a K-point has infinitely many K-points. Equivalently, K is existentially closed in K((t)).

## 1. Large fields can create: residue transmission

**Theorem 1.** Let k be a field of characteristic 0 and K = k((t)). Then K pe-interprets k with the parameter t. Hence Th_∃+(k) ≤_m Th_∃+(K, t). K is large.

*Proof.* Put O = k[[t]] and m = tO. Write v for the t-adic valuation.

Claim: O = {x : ∃y y² = 1 + t·x²}.
- If v(x) ≥ 0, then 1 + t·x² ≡ 1 (mod m). By Hensel's lemma (residue characteristic 0 ≠ 2) it is a square.
- If v(x) < 0, then v(t·x²) = 1 + 2v(x) is odd and negative. So v(1 + t·x²) = 1 + 2v(x) is odd, and 1 + t·x² is not a square.

So O is pe-definable. Then m = {tx : x ∈ O} is pe-definable, and so is the equivalence x ~ y :⇔ x − y ∈ m on O. Ring operations on O are atomic. Hence O/m ≅ k is pe-interpreted. Henselian nontrivially valued fields are large (Pop). ∎

**Corollary 1.1 (a large field that interprets arithmetic).** Q((t)) pe-interprets (Z, +, ×) with the parameter t. Proof: compose Theorem 1 with a Diophantine definition of Z in Q (Bhargava–Burungale, 2611.16130). So Th_∃+(Q((t)), t) is Σ⁰₁-complete. The same holds for k((t)) with k any totally real number field (2612.08971), and for iterated series fields k((t₁))…((t_n)) with parameters t₁, …, t_n.

**Corollary 1.2 (matching upper bound).** The existential Ax–Kochen–Ershov principle of Anscombe–Fehm (1501.04522) says that the existential theory of an equicharacteristic henselian valued field is determined by the existential theory of its residue field. Their Corollary 1.3 and Theorem 1.1 (opened, 1501.04522) are for the language of valued fields **without** a constant for t: Th_∃(k((t)), v) ≡_T Th_∃(k). (Correction of 2026-12-10: an earlier version also claimed this "in the ring language with t". Anscombe–Fehm explicitly do not treat the constant t; see their Section 7.) With the constant t, in characteristic 0, we can only prove: Th_∃(k) ≤_m Th_∃(k((t)), t) by Theorem 1; Th_∃(k((t)), t) is c.e. in Th_∃(k), because k(t)^h is an elementary substructure of k((t)) (Ax–Kochen–Ershov, characteristic 0) and a solution in k(t)^h is certified by finitely many coefficients in k satisfying polynomial identities and a Hensel condition, which is one existential sentence over k; and Th_∃(k((t)), t) ≤_T Th(k) by Denef–Pas quantifier elimination. For k = Q and for totally real number fields all of these are Σ⁰₁-complete, so Corollary 1.1 is unaffected. Exact Turing equivalence with t is left open. So for henselian large fields the existential theory is transmitted from the residue field, exactly in the valued-field language. In particular, both keys of ExistentialTransmissionTheorem are present in k((t)) iff they are present in k, up to the definability of Z.

*Consequence.* "Large ⇒ no second key" is **false**. Largeness does not obstruct creation. It only forces the creation to happen in a definable residue structure.

## 2. PAC fields only import

Let K be PAC of characteristic 0: every geometrically integral K-variety has a K-point. Let ā be a tuple from K. Put k₀ = Q(ā) and let K₀ be the relative algebraic closure of k₀ in K. The **root data** is

 R(K, ā) := {f ∈ k₀[x] irreducible : f has a root in K}.

**Theorem 2.** Th_∃+(K, ā) ≡_T R(K, ā), uniformly.

*Proof.* (≥) f ∈ R ⇔ K ⊨ ∃x f(x) = 0.

(≤) A pe sentence is a finite disjunction of statements V(K) ≠ ∅, with V an affine variety over k₀. Here k₀ is a finitely generated field; it is computable once the finite set of algebraic relations of ā is fixed.

**Lemma.** V(K) ≠ ∅ iff V contains a closed subvariety W that is defined over K₀ and geometrically integral.

(⇐) This is the PAC property.

(⇒) Let P ∈ V(K), and let W be the K₀-Zariski closure of P. Its ideal is prime. Its function field is K₀(P) ⊆ K. Since K₀ is relatively algebraically closed in K, it is algebraically closed in K₀(P). The extension is separable (characteristic 0), hence regular. So W is geometrically integral, and W ⊆ V.

*Procedure.* Compute the geometric components V₁, …, V_r of V over k₀^alg, with fields of definition L_i = k₀(θ_i) and minimal polynomials f_i of θ_i. If some f_i ∈ R, then a conjugate of V_i is defined over a subfield of K₀. It is geometrically integral, so V(K) ≠ ∅ by the Lemma. Otherwise, let P ∈ V(K) and let W be as in the Lemma, with W ⊆ V_j. Every τ ∈ Gal(k₀^alg/K₀) satisfies W = τW ⊆ τV_j. If V_j were fixed by every such τ, then its field of definition would embed in K₀ over k₀, so f_j would have a root in K, a contradiction. So τV_j ≠ V_j for some τ, and P ∈ V_j ∩ τV_j. Hence V(K) = V′(K), where V′ := ⋃_{i≠i′} (V_i ∩ V_{i′}), the union over **all** pairs of distinct geometric components. (Correction of 2026-12-10: an earlier version wrote the union with j fixed; j depends on the unknown point P, so the procedure must use all pairs. The set V′ is stable under Gal(k₀^alg/k₀), hence k₀-closed, and dim V′ < dim V because V_i ∩ V_{i′} is a proper closed subset of V_{i′}.) V′ is computable from V. Recurse on dimension; a zero-dimensional V is decided by the first branch alone, since then each geometric component is a point and f_i ∈ R is exactly the existence of a K-point. Every step is effective relative to R. ∎

*Re-check of the two delicate steps.* (a) "V_j is fixed by Gal(k₀^alg/K₀) ⇒ f_j has a root in K." In characteristic 0 the field of definition L_j of a geometric component is the fixed field of its stabiliser in Gal(k₀^alg/k₀). If the stabiliser contains Gal(k₀^alg/K₀), then L_j ⊆ K₀. By the primitive element theorem L_j = k₀(θ_j) ≅ k₀[x]/(f_j), so L_j ↪ K₀ over k₀ iff f_j has a root in K₀, iff f_j has a root in K (roots of f_j are algebraic over k₀ and K₀ is the relative algebraic closure). The converse direction, used in the first branch, is the same equivalence read backwards. (b) Uniformity: k₀ = Q(ā) is presented by the ideal of ā in Q[X], which is finitely generated (Hilbert), so the reduction is uniform in a finite basis of that ideal; the basis itself is computable from Th_∃+(K, ā).

This is in the spirit of Fried–Jarden (*Field Arithmetic*), where the elementary theory of a PAC field is controlled by its algebraic part and Galois data. We include the existential case with a direct proof.

**Corollary 2.1 (no creation without import).** Suppose a PAC field K pe-interprets, with parameters ā, a structure whose pe theory is c.e. and undecidable. Examples are (Z, +, ×) and every infinite finitely generated ring. Then R(K, ā) computes a noncomputable c.e. set. In particular:
- if R(K, ∅) is computable (for example when K ∩ Q^alg = Q^alg, or Q^alg ∩ R), then K pe-interprets no such structure without parameters;
- every PAC field whose root data relative to every finitely generated subfield is computable has a decidable existential theory with all parameters, and cannot create undecidability at all.

**Corollary 2.2 (bounded PAC fields interpret no arithmetic).** A PAC field with bounded Galois group (finitely many extensions of each degree) has a simple theory (Chatzidakis–Pillay; Hrushovski). A simple theory does not have the strict order property, whereas (Z, +, ×) defines an order by Lagrange's four-square theorem. Simplicity is preserved by interpretation with parameters. So bounded PAC fields, including all pseudo-finite fields, interpret no (Z, +, ×), even by first-order formulas.

**Example 2.3 (import at full strength).** Let K₀ = Q(√p_e : e ∈ H), with p_e the e-th prime and H the halting set. Let K be a PAC field with K ∩ Q^alg = K₀. Such a field exists: every field has a regular PAC extension (Fried–Jarden). Then R(K, ∅) is c.e., and it computes H. So Th_∃+(K) is Σ⁰₁-complete. We do not know whether this K pe-interprets (Z, +, ×). Corollary 2.2 does not apply here. K₀ has infinitely many quadratic extensions (adjoin √q for primes q with index outside H), and G_K surjects onto G_{K₀} because K/K₀ is regular. So K is unbounded.

## 3. NIP large fields

Real closed fields, p-adically closed fields and algebraically closed valued fields are large and NIP. By Theorem 5.4 of ExistentialTransmissionTheorem they interpret no (Z, +, ×). Their existential theories with computable parameters are decidable. F_q((t)) is large but not NIP; its existential theory is decidable (Anscombe–Fehm). This is consistent with Theorem 1, because its residue field F_q is finite.

## 4. The corrected boundary

**Theorem 3 (classification of the known large fields).** Every large field K in the following list satisfies: Th_∃+(K, ā) is Turing-equivalent to (i) the pe theory of a residue field of a pe-definable henselian valuation, or (ii) root data of the relative algebraic closure of Q(ā), or (iii) decidable relative to the quantifier-free type of ā. The list: PAC fields (ii); k((t)) and iterated series fields (i), by Theorem 1 and Anscombe–Fehm (exact for the valued-field language without parameters; with parameters only the bounds of the corrected Corollary 1.2 are proved, so for these fields (i) is a conjecture in general and a theorem when Th_∃(k) is Σ⁰₁-complete); real closed and p-adically closed fields (iii).

**Conjecture 4 (large fields never create).** For every large field K and every ā, Th_∃+(K, ā) is computable from the pe theories of the residue fields of the pe-definable henselian valuations on K together with the root data R(K, ā). Equivalently, every creation of existential undecidability in a large field happens in a non-large residue field reached by a definable valuation.

Evidence: Theorems 1–3 and Corollary 1.2. A counterexample would be a large field with no definable henselian valuation, decidable root data, and an existential pe-interpretation of an infinite finitely generated ring.

The natural test cases are:
- Q^tr, the field of totally real numbers. Its theory is decidable (Fried–Haran–Völklein), so it is consistent with the conjecture.
- Fields of totally S-adic numbers.
- Pythagorean closures of Q.
- Q^ab, which is not known to be large.
