# Bounded Galois data govern fixed-shape Hilbert's tenth problem over PAC and PSC fields

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md). Informal mathematics.

## 0. Definitions and inputs

Rings are commutative with 1, and H10(S) is the set of finite systems with integer coefficients that are solvable in S. The fragment H10_{v,d}(S) consists of the systems in at most v unknowns of degree at most d. A *template* is a fixed system f(a; x) with integer parameters a. Its parameter set is Par_S(f) = { a : f(a; x) = 0 solvable in S }. For a field K, K_0 is the algebraic part (relative algebraic closure of Q), Root(K) = { f ∈ Z[x] : f has a root in K }, and Root_{≤B}(K) is its restriction to deg f ≤ B. "Split(f)" is the splitting field of f over Q.

Inputs, used as stated in the cited packages:
- (PAC criterion) For K PAC of characteristic 0 and V a variety over Q: V(K) ≠ ∅ iff V_{Q̄} contains a nonempty closed subvariety that is irreducible over Q̄ and defined over K_0 (TameFieldsHilbertTenthTransfer, Theorem 1; Fried–Jarden, Field Arithmetic).
- (Search tree) For each V there is a finite computable Gal(Q̄/Q)-stable set 𝒯(V) of closed subsets of V_{Q̄} (closed under components, singular loci and intersections of components). The decision of V(K) ≠ ∅ queries only the subfield K_0 ∩ L*(V), up to Galois conjugacy, where L*(V) is the Galois closure of the fields of definition of the members of 𝒯(V) (ibid., Steps 1–3). By effective Bezout bounds (Heintz 1983) there is a computable T(v, d) with |𝒯(V)| ≤ T(v, d) for every V of shape (v, d) (GaloisSourcesOfUndecidability, Lemma 2.4).
- (PSC criterion) The analogous statement for pseudo-S-closed fields with the local datum LData (TameFieldsHilbertTenthTransfer, Theorem 4).

## 1. Fragments are templates, over every ring

**Lemma 1.1 (PROVED).** For every commutative ring S and all v, d, the fragment H10_{v,d}(S) is many-one equivalent to Par_S(G_{v,d}). Here G_{v,d} is the generic template: N = C(v + d, d) equations of degree ≤ d in v unknowns, with all coefficients as parameters.

*Proof.* A tuple f_1, …, f_m ∈ Z[x_1..x_v] of degree ≤ d has the same common zeros in S as every generating set of its Z-span Λ ⊆ Z^{N}, the lattice of coefficient vectors. Indeed, common zeros of the f_i are zeros of all Z-combinations, and conversely the f_i lie in Λ. Λ is a subgroup of Z^N, free of rank ≤ N, and a basis is computable (Hermite normal form). Pad with zero equations to N of them. That maps the fragment into Par(G_{v,d}), and the inclusion goes the other way. ∎

This extends GaloisSourcesOfUndecidability Lemma 0.4 from fields to all rings. **Consequences:** for the (unknowns, degree) grading of H10(S), over any ring, θ_1 = θ_T (UndecidabilityThresholdsOfFragmentFamilies, §0). The following are equivalent: some fragment is undecidable / some template is undecidable. So are: some fragment is Σ1-hard / some template is Σ1-hard (*universal uniformity*). In particular **a fragment can never be Σ1-complete while the whole problem is non-uniform.**

## 2. The governing invariant over PAC fields

For B ≥ 1 let 𝒮_B be the set of Galois extensions L/Q of the form Split(f) with deg f ≤ B. Equivalently, L/Q is finite Galois and Gal(L/Q) has a faithful action on a set of size ≤ B. (Given a faithful action with orbits O_1, …, O_r, the stabiliser fields of orbit representatives have degrees |O_i|, and the product of their minimal polynomials has degree Σ|O_i| ≤ B and splitting field L.)

**Definition 2.1 (bounded Galois datum).** Gal_B(K) is the family ( [K_0 ∩ L] )_{L ∈ 𝒮_B}, where [·] denotes the Gal(L/Q)-conjugacy class of the subfield. Equivalently, it is the conjugacy class of the image of Gal(Q̄/K_0) in Gal(L/Q). As a set, Gal_B(K) is coded by { (f, M) : deg f ≤ B, M ⊆ Split(f) a subfield, M embeds in K }. This is tt-equivalent to Root restricted to primitive elements of subfields of members of 𝒮_B: K_0 ∩ L is, up to conjugacy, any subfield of maximal degree among those that embed (ibid., Step 2).

**Theorem 2.2 (classification of PAC fragments; PROVED).** Let K be PAC of characteristic 0, d ≥ 2, v ≥ 1, and T = T(v, d). Then, uniformly in K:

 Root_{≤ dv}(K) ≤_m H10_{v,d}(K) ≤_tt Gal_T(K).

Moreover H10_{v,d}(K) depends only on Gal_T(K): if K, K′ are PAC fields of characteristic 0 with Gal_T(K) = Gal_T(K′), then H10_{v,d}(K) = H10_{v,d}(K′) as sets. For v = 1: H10_{1,d}(K) ≡_m Root_{≤d}(K). For d = 1 every fragment is decidable.

*Proof.* Upper bound. Gal(L*(V)/Q) acts on 𝒯(V), and the action is faithful: an automorphism fixing every member fixes every field of definition, hence L*(V). So L*(V) ∈ 𝒮_{|𝒯(V)|} ⊆ 𝒮_T. The decision procedure of the PAC criterion reads only [K_0 ∩ L*(V)], which is one coordinate of Gal_T(K), and the coordinate to read is computable from V. Invariance: if Gal_T(K) = Gal_T(K′), then for each V, K_0 ∩ L* and K′_0 ∩ L* are conjugate. Replacing K′_0 by an isomorphic conjugate does not change H10 (iso-invariance in the PAC criterion), and the procedure then gives the same answer for K and K′.

Lower bound. Given f of degree q ≤ dv, use unknowns x_1, …, x_v with equations x_i = x_1 x_{i−1} (2 ≤ i ≤ v, degree 2 ≤ d). Then x_i = x_1^i, and each monomial x_1^j with j ≤ dv equals a product of at most d of the x_i. This turns f(x_1) = 0 into an equation of degree ≤ d. The system has a K-solution iff f has a root in K.

v = 1: the gcd of the system over Q is computable, of degree ≤ d. d = 1: Gaussian elimination. ∎

**Audit addition (2026-12-07): the upper bound is a many-one reduction to a bounded root set.** Let V have shape (v, d) and L* = L*(V). Condition (C): "some irreducible Z ∈ 𝒯(V) is stable under Gal(L*/E)" is monotone in the subfield E ⊆ L* (a larger E gives a smaller group). By the PAC criterion, V(K) ≠ ∅ iff (C) holds for E = K_0 ∩ L*, iff some subfield E ⊆ L* satisfying (C) embeds in K_0. (If E embeds, a conjugate gE lies in K_0 ∩ L*, and gZ ∈ 𝒯(V) is stable under Gal(L*/gE); conversely take E = K_0 ∩ L*.) Let E_1, …, E_r be the subfields of L* satisfying (C) and h_i the minimal polynomial of a primitive element of E_i. Then V(K) ≠ ∅ iff h_1⋯h_r has a root in K (if r = 0, map V to the constant polynomial 1). Since L* ∈ 𝒮_T, deg(h_1⋯h_r) ≤ B′(v, d) := (number of subgroups of a group of order ≤ T!)·T!, a computable bound. Hence

 H10_{v,d}(K) ≤_m Root_{≤B′(v,d)}(K), uniformly in the PAC field K of characteristic 0,

and likewise H10(K) ≤_m Root(K). (The same disjunction trick shows that Root(K) is closed under ∨ by products; closure under ∧ holds because "f and g both have roots" is equivalent to "the polynomial with roots α_i + kβ_j has a root" for all but finitely many integers k.)

**Remark 2.3 (what the invariant is, group-theoretically).** Gal_T(K) is the conjugacy class of the image of G_{K_0} in every quotient Gal(L/Q) of G_Q that has a faithful permutation representation of degree ≤ T. So *the fixed-shape fragment (v, d) is governed by the bounded quotients of the absolute Galois group, with "bounded" meaning permutation degree ≤ T(v, d)*. Every prime dividing [L : Q] for L ∈ 𝒮_T is ≤ T. Hence a Galois-theoretic coding through extensions whose degrees have only prime factors > T is invisible to H10_{v,d}. Section 4 uses exactly this.

**Theorem 2.4 (pseudo-S-closed fields; PROVED).** Let K be PSC of characteristic 0 for a finite set P of primes (TameFieldsHilbertTenthTransfer, §5). Then H10_{v,d}(K) ≤_tt LData_T(K), the sentences of LData whose polynomials are minimal polynomials of primitive elements of subfields of members of 𝒮_T. The positivity and integrality test elements in them are taken from those subfields. Moreover H10_{v,d}(K) depends only on the restriction of (K_0, X(K)) to these subfields.

*Proof.* The decision in ibid. Theorem 4(b) uses the same tree 𝒯(V) and field L*(V). It reads a realised type (M, Y) with M ⊆ L* and Y a set of local places of M; all its LData queries concern subfields of L* ∈ 𝒮_T. ∎

For PRC fields with the orderings carrying the information, the local datum is not hidden behind degree. The PRC field of TameFieldsHilbertTenthTransfer Theorem 5 (H10 ≡_T C, computable Root) encodes C in the fragment of 5 unknowns and degree 2, through p ∉ C ⟺ ∃α (α² = p ∧ Pos(α)). So for it every fragment of shape ≥ (5, 2) has the degree of the whole problem. Galois-side information can be pushed to high fragments; information carried by orderings at a fixed number field cannot.

## 3. Uniformity: when all fragments are decidable but H10 is not

**Theorem 3.1 (PROVED).** Let K be PAC of characteristic 0.
(a) H10(K) is decidable iff Gal_B(K) is computable uniformly in B, iff Root(K) is computable.
(b) Every fragment H10_{v,d}(K) is decidable iff, for every B, Root_{≤B}(K) is decidable (non-uniformly), iff every Gal_B(K) is computable.
(c) So H10(K) is non-uniformly undecidable (all fragments decidable, whole problem undecidable) iff each bounded root datum Root_{≤B}(K) is decidable but not uniformly in B.
(d) Some fragment is Σ1-hard iff some Root_{≤B}(K) is Σ1-hard.

*Proof.* Theorem 2.2 sandwiches each fragment between Root_{≤dv} and Gal_T. Gal_B(K) ≤_tt Root_{≤B!}(K), since all queried primitive elements have degree ≤ [L : Q] ≤ B!. Conversely, Root_{≤B} ≤_m H10_{B,2}. (a) is H10 ≡_tt Root (PAC). (d) ⇐ is Root_{≤B} ≤_m H10_{B,2}. (d) ⇒: if H10_{v,d}(K) is Σ1-hard then so is Root_{≤B′(v,d)}(K), by the many-one reduction of the audit addition after Theorem 2.2. ∎

Corrected (2026-12-07): the original proof derived (d) from the sandwich with ≤_tt on the right. A truth-table reduction does not transfer many-one hardness, so (d) ⇒ was not proved; the many-one reduction H10_{v,d} ≤_m Root_{≤B′(v,d)} repairs it.

**Relations with arithmetic sources.** Let S be a field of characteristic 0.
- Linked Diophantine model of Z ⇒ some fragment Σ1-hard (GaloisSourcesOfUndecidability, Theorem 1.1).
- The converse fails, even for interpretability: take the pseudo-finite field F_{X,Y} of UndecidabilityThresholdsOfFragmentFamilies Theorem 2.1 with Y = the halting set. Then n ↦ "∃x x² = p_n" is a 1-reduction of Y to H10_{1,2}(F), so the fragment (1, 2) is Σ1-hard, but F is supersimple and interprets no structure with the strict order property, in particular not Z (GaloisSourcesOfUndecidability, Theorem 2.5(3)). PROVED (assembled from the cited theorems).
- "No linked model" does not imply "all fragments decidable" (F_{X,Y} with Y intermediate; ibid.).

So the K0 phenomenon (every fixed shape decidable, whole problem Σ1-complete) is strictly stronger than "no linked model of Z". Over PAC fields it is *exactly* the non-uniformity of bounded Galois data (Theorem 3.1(c)). This answers the uniformity question for PAC fields with an iff. For general fields we prove one direction only: a linked model excludes it.

## 4. Realisation of fragment-degree sequences by computable PAC fields

Let P = Q^tr(√−1). Pop proved P is PAC, P contains all roots of unity, and the root set of every finite extension of P is decidable (GaloisSourcesOfUndecidability, proof of Theorem 3.1).

**Lemma 4.1 (prime radicands are independent).** Let q be an odd prime. The classes of the rational primes in P^×/P^{×q} are F_q-linearly independent and nonzero.

*Proof.* Suppose c = Π ℓ^{e_ℓ} with 0 ≤ e_ℓ < q, not all zero, is a q-th power in P. Then L_c := Q(ζ_q, c^{1/q}) ⊆ P, since P ⊇ μ and P/Q is Galois. L_c/Q is Galois with group Z/q ⋊ (Z/q)^×, because x^q − c is irreducible (Eisenstein at a prime ℓ with q ∤ e_ℓ, after replacing c by a power). Then L_c ∩ Q^tr is a Galois subfield of index ≤ 2. Normal subgroups of the holomorph are 1 or contain Z/q (GaloisSourcesOfUndecidability Lemma 2.1(b)), so the subfield is L_c, impossible since ζ_q ∉ R, or lies in Q(ζ_q), of index ≥ q > 2. Contradiction. ∎

**Lemma 4.2 (uniformity of Galois type).** Let M be a finite Galois extension of Q, q an odd prime, and D = q · disc(M(√−1)). Let c > 0 be an integer that has a prime factor ℓ ∤ D with q ∤ v_ℓ(c). Then c^{1/q} ∉ M P.

*Proof.* Put Ω_c = M(√−1) L_c. L_c is ramified at ℓ (e = q) while M(√−1) is not. A Galois subfield of L_c not contained in Q(ζ_q) is L_c itself (normal subgroups as above). So L_c ∩ M(√−1) = M(√−1) ∩ Q(ζ_q) =: F, independent of c, and Gal(Ω_c/Q) is the fibre product of Gal(M(√−1)/Q) and Gal(L_c/Q) over Gal(F/Q).

Now c^{1/q} ∈ MP iff L_c ⊆ MP iff L_c ⊆ Ω_c ∩ MP = M(Ω_c ∩ P). Here P/Q is Galois and M ⊆ Ω_c (as in the proof of Theorem 3.1 of GaloisSourcesOfUndecidability). Ω_c ∩ P is the fixed field of the image of G_P = G_{Q^tr} ∩ G_{Q(i)} in Gal(Ω_c/Q). That image is the normal subgroup generated by complex conjugation, intersected with Gal(Ω_c/Q(i)). So whether c^{1/q} ∈ MP is determined by the abstract data (Gal(Ω_c/Q), its complex conjugation, its subgroups fixing M, L_c and Q(i)). For two such c, c′ these data are isomorphic. Clarified in the audit (2026-12-07): this is an isomorphism of abstract Galois data, not of fields (c^{1/q} ↦ c′^{1/q} is not a ring map when c ≠ c′). Write elements of Gal(L_c/Q) as (b, a) with c^{1/q} ↦ ζ_q^b c^{1/q} (c^{1/q} the real root) and ζ_q ↦ ζ_q^a, and likewise for c′. Both maps Gal(L_c/Q) → Gal(F/Q) and Gal(L_{c′}/Q) → Gal(F/Q) factor through a, since F ⊆ Q(ζ_q). So (g, (b, a)) ↦ (g, (b, a)) is an isomorphism Gal(Ω_c/Q) → Gal(Ω_{c′}/Q) of the fibre products. It maps Gal(Ω_c/M) (g|_M = 1), Gal(Ω_c/Q(i)) (g|_{Q(i)} = 1) and Gal(Ω_c/L_c) ((b, a) = (0, 1)) onto the corresponding subgroups, and maps complex conjugation (κ|_{M(i)}, (0, −1)) onto complex conjugation, because c, c′ > 0. The condition "L_c ⊆ M(Ω_c ∩ P)" is "Gal(Ω_c/M) ∩ N(κ) ∩ Gal(Ω_c/Q(i)) ⊆ Gal(Ω_c/L_c)", with N(κ) the normal closure of κ (the image of G_{Q^tr}). It is preserved by the isomorphism. So the answer is the same for all admissible c.

It is "no": the q-primary Kummer group of the maximal exponent-q subextension of MP/P is finite. By Lemma 4.1 only finitely many primes ℓ have ℓ^{1/q} ∈ MP, while infinitely many primes ℓ ∤ D are admissible. ∎

**Theorem 4.3 (realisation; PROVED).** Let (A_j)_{j≥1} be a uniformly c.e. sequence of subsets of N, and q_1 < q_2 < … a computable sequence of odd primes. Fix a computable injection (j, x) ↦ ℓ_{j,x} into the primes **with computable range** (for instance ℓ_{j,x} = the ⟨j, x⟩-th prime). Put

Corrected (2026-12-07): the original allowed an arbitrary computable injection. Then (2)–(4) are false. Counterexample: one index j = 1 with q_1 = 3, A_1 = N, and x ↦ ℓ_{1,x} an injective enumeration of a noncomputable c.e. set W of primes. By Lemma 4.1 and Kummer theory, x³ − ℓ has a root in K iff ℓ ∈ W, so W ≤_m Root_{≤3}(K), while ⊕_j A_j is computable. The upper-bound proof needs to list, for a prime ℓ dividing D_L, the pairs (j, x) with ℓ_{j,x} = ℓ; that is computable exactly when the range is computable (then the inverse is computable). With computable range the theorem holds as stated.

 K = P( ℓ_{j,x}^{1/q_j} : j ≥ 1, x ∈ A_j ).

Then K is a computable algebraic PAC field, H10(K) is c.e., and:
1. x ∈ A_j ⟺ x^{q_j} − ℓ_{j,x} has a root in K. So A_j ≤_1 Root_{≤q_j}(K).
2. For every B, Root_{≤B}(K) ≡_tt ⊕_{j : q_j ≤ B} A_j.
3. For every (v, d) with d ≥ 2: ⊕_{q_j ≤ dv} A_j ≤_m H10_{v,d}(K) ≤_tt ⊕_{q_j ≤ T(v,d)} A_j.
4. H10(K) ≡_tt ⊕_j A_j (uniform join).

*Proof.* K is an algebraic extension of the PAC field P, hence PAC. It is the union of a c.e. chain of fields with decidable root sets, so it is a c.e. subfield of Q̄ and has a computable presentation with c.e. H10.

Kummer theory over P (μ ⊆ P): Gal(K/P) ≅ Π_j Hom(Γ_j, μ_{q_j}), where Γ_j ⊆ P^×/P^{×q_j} is generated by the ℓ_{j,x}, x ∈ A_j. The q_j-primary part is the j-th factor, because the q_j are distinct. So the largest exponent-q_j subextension of K/P is P(Γ_j^{1/q_j}), and (1) follows from Lemma 4.1.

(2), (3) upper bounds. Let L be finite Galois over Q (L = Split(f) for (2), L = L*(V) for (3)). Then E := K ∩ LP is a finite abelian extension of P whose degree divides [LP : P], which divides |Gal(L/Q)|. So only j with q_j | |Gal(L/Q)| occur, hence q_j ≤ deg f in case (2), and q_j ≤ T(v, d) in case (3) (Remark 2.3). E is the compositum of its q_j-parts P(Δ_j^{1/q_j}), with Δ_j ⊆ Γ_j consisting of classes with a q_j-th root in LP. Represent a class in Δ_j by c = Π ℓ_{j,x}^{e_x} with x ∈ A_j and 0 ≤ e_x < q_j. By Lemma 4.2 (with M = L), every ℓ_{j,x} with e_x ≠ 0 divides D_L = q_j · disc(L(√−1)). Hence

 E ⊆ K_L := P( ℓ_{j,x}^{1/q_j} : q_j ≤ B (resp. T), ℓ_{j,x} | D_L, x ∈ A_j ) ⊆ K.

The set of pairs (j, x) with ℓ_{j,x} | D_L and q_j in range is finite and computable from L. For f of degree ≤ B: f has a root in K iff it has a root in K ∩ L (L = Split(f)), iff in K_L. And K_L is a finite extension of P determined by finitely many oracle answers "x ∈ A_j", with decidable root set. Likewise, for V of shape (v, d), K_0 ∩ L*(V) = K_L ∩ L*(V) is computed from those answers, and Theorem 2.2's procedure finishes. All queries are computed before any answer, so the reductions are truth-table.

Lower bounds: (1) and Theorem 2.2. (4): (1), (2) and H10 ≡_tt Root for PAC fields. ∎

**Corollary 4.4 (fragment-degree sequences; PROVED).**
(a) *Ascending is necessary:* fragments are nested, so deg H10_{v,d} is monotone in (v, d) (UndecidabilityThresholdsOfFragmentFamilies, Law 1). For a computable field every fragment is c.e.
(b) *Every uniformly c.e. ascending sequence is realised along a cofinal chain.* Let a_1 ≤ a_2 ≤ … be c.e. degrees with uniformly c.e. representatives A_j. Choose q_1 = 3, n_j = ⌈√q_j⌉ and q_{j+1} a prime > T(n_j, n_j). Then H10_{n_j,n_j}(K) ≡_T A_1 ⊕ … ⊕ A_j ≡_T A_j, so it has degree a_j. Every fragment (v, d) with n_j ≤ min(v, d) ≤ max(v, d) < n_{j+1} has degree between a_j and a_{j+1}. The whole problem has the degree of the uniform join ⊕_j A_j.
(c) *The whole problem is an upper bound, and it is never the supremum when the sequence is not eventually constant* (Corrected: the original said "never the supremum" without qualification; for an eventually constant sequence it can be, e.g. all A_j = ∅ gives decidable H10 equal to the supremum 0). If the a_j are strictly ascending infinitely often, the sequence has no least upper bound among Turing degrees (Spector 1956, exact pairs; KNOWN). So deg H10(K) is not determined by the fragment degrees. Even for eventually constant sequences, H10 can lie strictly above all fragments: A_j computable, ⊕_j A_j ≡ 0′ gives the K0 phenomenon of GaloisSourcesOfUndecidability Theorem 3.1, now with explicit control.
(d) *Intermediate fragments in a computable field:* with A_1 c.e. of intermediate degree (Friedberg–Muchnik) and A_j = ∅ for j ≥ 2 except a coding of the halting set at q_2, we get a computable PAC field in which every fragment (v, d) with dv ≥ 3 and T(v, d) < q_2 has exactly the intermediate degree of A_1 (and every fragment is either decidable or of that degree or above), while H10 is 1-complete. (Take T(v, d) monotone, as we may.) Previously this was only available for non-computable pseudo-finite fields (UndecidabilityThresholdsOfFragmentFamilies Theorem 2.1).
(e) *A complete fragment forces uniformity* (Lemma 1.1). With A_1 = the halting set and q_1 = 3, the fragment (2, 2) is Σ1-complete in a computable PAC field (x_2 = x_1², x_1x_2 = ℓ_{1,x}). Whether that field has an (unlinked or linked) Diophantine model of Z is OPEN. P is not bounded, so the simplicity obstruction of GaloisSourcesOfUndecidability Theorem 2.5(3) is not available.

Audit addition (2026-12-07): Galois data of the fields K of Theorem 4.3. Characteristic 0, perfect, algebraic over Q, PAC (algebraic over the PAC field P); Gal(K) is the closed normal subgroup of Gal(P) with abelian quotient ∏_j Hom(Γ_j, μ_{q_j}). K is **not bounded**: for j fixed, the primes ℓ_{j′,x} with j′ ≠ j are infinitely many and give independent cyclic extensions K(ℓ^{1/q_j}) of degree q_j (Lemma 4.1). So Th(K) is not simple (Chatzidakis 1999). The coded data enter only through the Kummer groups Γ_j. Comparison with Jarden–Shlapentokh, "On decidable algebraic fields" (arXiv 1502.03885, read in the audit): they build, by a related effective Hilbert-irreducibility tower, recursive e-free perfect PAC algebraic fields with decidable theory (their Prop. 3.5), and show (Lemma 3.4) that an e-free perfect PAC field has theory decidable relative to its root set. Their fields are bounded and decidable; ours are unbounded with prescribed undecidable root data. Neither Lemma 4.2 nor Theorem 4.3 appears there.

## 5. Weakest steps and what was not checked

1. Lemma 4.2 is the crux of the realisation theorem. It uses that "c^{1/q} ∈ MP" depends only on the isomorphism type of finite Galois data with complex conjugation. This rests on the description of the image of G_{Q^tr} in a finite quotient as the normal closure of complex conjugation, which holds because G_{Q^tr} is the closed normal subgroup generated by the complex conjugations.
2. T(v, d) is a computable but enormous bound (from Heintz's effective Bezout). The gap between dv and T(v, d) in Theorem 2.2 is real: we do not know the largest permutation degree a shape-(v, d) system can see.
3. Theorem 2.4 (PSC) is a direct reading of the cited proof; we did not re-verify the local-type bookkeeping.
4. Not checked: whether Lemma 4.2 or Theorem 4.3 appear in Jarden–Shlapentokh, "Decidable algebraic fields" (J. Symb. Log. 2017), or in work on computable PAC fields; not found in our search.
