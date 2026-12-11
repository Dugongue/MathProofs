# Proofs: the method-elimination ladder for special-linear tensor isomorphism

Status: informal, not independently audited. OQ 1.9 remains open.

Notation: q = p^f, F = F_q, γ = gcd(n, q−1), G = GL_n³, N = SL_n³. For T′ = gT, d_i = det g_i. A tensor T over F_q is strongly rigid if Aut(T)(F_q) = {(a,b,c) ∈ (F_q^*)³ : abc = 1} (scalar triples). By Lemma R of TensorStructureQueriesSeeOnlyDeterminants, such T exist for n ≥ 8 and every q.

## 1. The grammar Γ_tw

A Γ_tw program is a deterministic program that never reads q. It manipulates field elements only through the following operations:
- the field operations, and constants from F_p;
- algebraic constructions with coefficients in F_p (direct sums with F_p-defined gadgets, tensor and Kronecker products, contractions, flattenings, polynomial maps with F_p coefficients);
- Gaussian elimination with a fixed pivot rule (ranks, kernels, images, solving);
- equality tests of field elements;
- calls to a TI oracle over the current field on structures Y, Y′ whose automorphism group scheme Aut(Y) is smooth and connected.

Its control flow branches only on the results of these operations. The program is run over F_{q^k} by interpreting the same operations there.

**Lemma 1 (base-change stability).** Let P be a Γ_tw program and let x be an input over F_q. Run P on x over F_q and on x ⊗ F_{q^k} over F_{q^k}. The two runs are identical step by step: the same branches, and the same field elements, where F_q ⊆ F_{q^k}.

*Proof.* Induction on the number of steps. Each of the following produces the same result over F_q and over F_{q^k}, because they involve the same elements: field operations, F_p-coefficient constructions, Gaussian elimination with a fixed pivot rule (it performs the same arithmetic on the same entries), and equality tests.

For a TI call on base-changed structures Y, Y′ defined over F_q: if Y′ ≅ Y over F_q, then also over F_{q^k}. Conversely, suppose an F_{q^k}-isomorphism exists. The transporter scheme Transp(Y, Y′) is a torsor under the smooth connected group Aut(Y), defined over F_q, and it is nonempty. By Lang's theorem it has an F_q-point. So the answers agree. ∎

**Remark (what Γ_tw excludes).** Γ_tw excludes:
- reading q;
- exponents depending on q (x ↦ x^{(q−1)/m}, Frobenius x ↦ x^q, which is the identity on F_q but not on F_{q^k});
- enumerating or counting F_q, or choosing a field element outside F_p;
- TI calls on structures with disconnected or non-smooth automorphism group schemes, for example structures carrying pins or marks whose stabiliser is a finite group.

It includes all field-uniform algebraic constructions, all linear algebra, and TI calls on structures such as (T, T′) with T strongly rigid. The automorphism group scheme of such a pair is a torus, smooth and connected, provided it is the scalar torus over F̄. If it is larger but still smooth and connected, Lemma 1 still applies.

## 2. The tower theorem (T1, T2)

**Lemma 2.** Let n = p^e·n′ with p ∤ n′, and let k be a positive multiple of the order of q modulo n′(q−1). Then F_q^* ⊆ (F_{q^k}^*)^n.

*Proof.* We have gcd(q, n′(q−1)) = 1, so the order exists, and n′(q−1) divides q^k − 1. Write q^k − 1 = n′(q−1)m. For x ∈ F_q^*, x^{(q^k−1)/n′} = (x^{q−1})^m = 1. In the cyclic group F_{q^k}^*, whose order is divisible by n′, this says x is an n′-th power, say x = y^{n′}. The p-power map is a bijection of F_{q^k}, so y = z^{p^e} and x = z^n. ∎

(The same inclusion is used positively in the companion transfer study of this round. The fact that Kummer classes die in finite extensions is in DeterminantChargeLangDescent.)

**Theorem 3 (T1).** Let n ≥ 8 and γ > 1. Let T be strongly rigid over F_q, λ ∈ F_q^* \ F_q^{*n}, and g_λ = (diag(λ,1,…,1), diag(λ^{−1},1,…,1), I). Let k be as in Lemma 2. Then:
(a) TI_SL(T, g_λT) is false over F_q;
(b) TI_SL(T ⊗ F_{q^k}, g_λT ⊗ F_{q^k}) is true over F_{q^k}.
Consequently, no Γ_tw program decides TI_SL correctly over both F_q and F_{q^k}. In particular, no Γ_tw program decides TI_SL over all finite fields.

*Proof.* Note that λ exists because γ > 1: the n-th power map on the cyclic group F_q^* has image of index γ.

(a) The transporters T → g_λT over F_q are g_λs with s ∈ Aut(T)(F_q), that is s = (a,b,c) with abc = 1. Then det(g_λs)_1 = λa^n ≠ 1, since λ ∉ F_q^{*n}. So there is no SL³-transporter.

(b) By Lemma 2, λ = μ^n for some μ ∈ F_{q^k}. Put s = (μ^{−1}I, μI, I) ∈ Aut(T)(F_{q^k}); scalar triples of product 1 fix T. Then h = g_λs has determinants λμ^{−n} = 1, λ^{−1}μ^n = 1 and 1, and hT = g_λT.

By Lemma 1 a Γ_tw program gives the same answer on the pair over F_q and on its base change. A correct program must answer NO by (a) and YES by (b), a contradiction. ∎

The theorem does not need n ≥ 8 beyond the existence of a strongly rigid T over F_q. It holds for every n for which one exists.

**Corollary 4 (T2).** A polynomial-time reduction of TI_SL to TI is uniform in q. If it decides TI_SL over all finite fields, then on some input it must perform at least one operation outside Γ_tw: a q-dependent operation, or a TI call on a structure with disconnected or non-smooth automorphism group scheme. The instances of Theorem 3 differ only in their Kummer class, since d₁d₂d₃ = 1. So the operation outside Γ_tw is needed to read the Kummer part.

*Proof.* Immediate from Theorem 3. ∎

*Relation to earlier results.* Kummer conservation (RigidChargeSplittingAndKummerConservation, Thm 2) says that algebraic equivariant constructions map Kummer charge to Kummer charge and cannot remove it. Corollary 4 extends this to adaptive procedures with TI calls and linear algebra. The extra hypothesis needed is connectedness of the queried stabilisers, the hypothesis that makes Lang's theorem apply. This matches the earlier observation that marks convert Kummer charge into geometric charge "only through pin searches": pins create finite, disconnected stabilisers.

**General form (sketch).** Let G be a connected smooth linear algebraic group over F_q acting on a variety X. Let N ⊴ G be connected with G/N a torus S. Let x ∈ X(F_q) have stabiliser Z. Lang's theorem gives G(F)/N(F) = S(F) for every finite extension F. The N-orbit question for (x, gx) asks whether π(g) ∈ π(Z(F)). By Lang applied to Z° and the finiteness of Z/Z°, the part of π(Z(F)) that changes in the tower is controlled by the finite group ker(π|_Z)/ker(π|_Z)°. So the charge splits into a geometric part, which injects into every extension, and a finite Kummer part, which dies in a finite extension. Lemma 1 holds verbatim, so a Γ_tw program cannot decide the N-orbit problem uniformly whenever some F_q-point has a nontrivial Kummer part.

For d-tensors under SL_n^d, the instances (diag(λ,…), diag(λ^{−1},…), I, …, I)·T work as in Theorem 3. The determinant-of-a-scalar computation is the same.

## 3. Natural realisations (T3)

**Proposition 5.** Let D be an explicit typed system that contains the sorts V_1, V_2, V_3 (each = F_q^n) and has size below the threshold of Corollary G2 of TensorStructureQueriesSeeOnlyDeterminants. Put Φ(A) = (A on (V_1,V_2,V_3)) ∪ D. Suppose that for some tensor A and every g ∈ G, the restrictions to (V_1, V_2, V_3) of the isomorphisms Φ(A) → Φ(gA) are exactly the SL³-transporters A → gA. Then q = 2.

*Proof.* Let P ⊆ G be the projection of Aut(D) onto the three sorts. An isomorphism Φ(A) → Φ(gA) is an automorphism of D whose projection h satisfies hA = gA. So the set of restrictions is P ∩ g·Aut(A).
- For g ∈ N, the SL-transporter g lies in this set, so g ∈ P. Hence P ⊇ N.
- By Corollary G2 (subexponential size, automorphisms projecting onto a group containing SL_n(q)³), P projects onto GL_n(q)³, so P = G. Take g ∈ G with nontrivial charge relative to A; such g exists if q ≥ 3. Then P ∩ g·Aut(A) ∋ g. But by hypothesis this set is the empty set of SL-transporters A → gA, a contradiction.
- If q = 2, then SL = GL. ∎

The exterior-algebra controller (GenericActionWorldsForSpecialLinearTensorIsomorphism, Theorem 5) satisfies the hypothesis with size 3·2^n + 1. There the restriction map is a bijection onto the SL-transporters, so the controller is a natural groupoid equivalence (fidelity ∞).

*Placement of the positive routes.* The repository's polynomial partial reductions (norm chains, cyclic algebras, commutative modes, torus kernels, connected stabilisers, conditional routes) all output decisions from Turing or one-query computations whose targets depend on coordinate data of T′. None is a natural construction in the sense of Proposition 5, and none preserves transporter sets. So they sit at fidelity −1. This is forced: Proposition 5 forbids polynomial natural fidelity-0 realisations, for q ≥ 3 and sizes below the G2 threshold.

## 4. The surviving class

The statements of the README section "The surviving method class" are conjunctions of the barriers in the table:
- item 1: Theorem G/G1, the generic-action world, model C;
- item 2: Corollary 4 and Theorem M5;
- item 3: Theorem 2/4 of CoprimeInvariantDegreesOfCubeTensors and Theorem 7 of RigidChargeSplittingAndKummerConservation;
- item 4: Theorem 5 of ProvabilityOfTensorIsomorphismReductions.

Nothing further is claimed. In particular we do not claim that the surviving class is nonempty; a nonempty class is exactly a positive answer to OQ 1.9.
