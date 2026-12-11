# Proofs: generic-action worlds for special-linear tensor isomorphism

Status: informal, not independently audited. OQ 1.9 remains open.

Notation. F = F_q, V = F^n, G = GL(V)³ acting on V⊗V⊗V, N = SL(V)³, γ = gcd(n, q−1), m_n = (q^n−1)/(q−1). A tensor T is strongly rigid if Aut(T) = {(x,y,z) scalar : xyz = 1}. TI and TI_SL are the languages of pairs (T,T′) related by an element of G, respectively of N. Model S, structures, copies, ε = 2γq^{−(n−1)} and Corollary G1 are as in TensorStructureQueriesSeeOnlyDeterminants (TSQ below). A structure has *size* equal to the sum of its sort dimensions plus its number of copies.

## 1. Fixed-language relativisation (Result 1)

**Proposition 1.** For languages A, B and an oracle O, write A ≤^O B if there is a polynomially clocked deterministic machine M with access to O and to B such that M^{O,B} decides A. Then:
(a) A ≤_p B ⟹ A ≤^O B for every O;
(b) A ≤^∅ B ⟺ A ≤_p B.
Hence A ≤^O B for all O ⟺ A ≤_p B, and A ≰^O B for some O ⟺ A ≰_p B.

*Proof.* (a) M ignores O. (b) An oracle machine whose oracle O = ∅ always gets the answer NO, so it can be replaced by a plain machine, and conversely. ∎

**Corollary 2.** An oracle world in which "TI_SL ≤ TI" fails (in the sense above) exists iff OQ 1.9 has a negative answer. A negative answer implies P ≠ NP: if P = NP then TI_SL ∈ P, and a zero-query reduction exists. So no unconditional pair of worlds of Baker–Gill–Solovay type exists for OQ 1.9 with the languages held fixed. The same holds for randomised, many-one and almost-everywhere versions.

*Remark.* The structure of the erasing oracles was described earlier in this project (TISLAtlas200), conditionally on a separation. Under a separation the erasing oracles form a meagre set, and weakly 1-generic oracles preserve the separation. They are null or conull according to whether the randomised version fails or holds. None of this yields an unconditional statement, by Corollary 2. To relativise in a useful way, one must change the *problems*, through the action, the field or the oracle's language. That is what Sections 2–4 do.

## 2. The generic-action world (Result 2)

**Definition (world W(𝒰_s)).** Fix (n, q) and a uniformly random injection λ : V⊗V⊗V → {0,1}^L, with L ≥ 4n³⌈log₂ q⌉. An instance is a pair (T, T′) with T known explicitly and T′ = g₀T given only as the label λ(T′). The algorithm is computationally unbounded and may call:
- Enc(S) = λ(S) for an explicit tensor S;
- Act(h, ℓ) = λ(h·λ^{−1}(ℓ)) for explicit h ∈ G and a label ℓ in the image of λ (⊥ otherwise);
- Orb(X, X′) = [X ≅ X′] for structures X, X′ of the same type and size ≤ s. Each copy in X, X′ is a label ℓ placed on a triple of n-dimensional sorts (it stands for the tensor λ^{−1}(ℓ)), and the remaining entries are explicit tensors.

The orbit oracle is the TI oracle restricted to structures of size ≤ s, with tensor copies passed by label.

**Theorem 3.** Let n ≥ 5, q ≥ 3 and s ≤ 2^{n/2}/q. Suppose an algorithm in W(𝒰_s) makes Q oracle calls and decides TI_SL with error ≤ 1/3 on every strongly rigid pair. Then Q ≥ q^{n−1}/(12γ) − 1.

*Proof.* Fix a strongly rigid T. Let the experiment draw g₀ uniformly from a coset g′N, and λ independently. The proof simulates W by model S.

**Step 1 (what labels the algorithm can hold).** Every label the algorithm receives is λ(S) for an explicit S (from Enc), or λ(hT′) for an explicit h ∈ G (from Act applied to labels of that form), or ⊥. Labels it invents are valid with probability ≤ Q·|F|^{n³}/2^L, which is negligible. Fold this into the error.

**Step 2 (the equality pattern).** The algorithm's view consists of the Orb answers and the labels. Since λ is a uniformly random injection, given the equality pattern among all points it has touched, the labels are fresh uniform strings, distinct for distinct points. There are three kinds of equality.
- Explicit/explicit (S = S′): computable without g₀.
- Orbit/orbit (hT′ = h′T′): this holds iff g₀^{−1}h′^{−1}hg₀ ∈ Aut(T). Aut(T) consists of central scalar triples, so this holds iff h′^{−1}h ∈ Aut(T), which is computable without g₀.
- Cross (S = hT′, with S explicit): this holds iff g₀ ∈ h^{−1}·Transp(T, S). That set is empty or a coset of Aut(T), of size ≤ (q−1)². Over g₀ uniform in g′N it has probability ≤ (q−1)²/|SL_n(q)|³. Let B be the event that some cross equality occurs among the ≤ 2Q points touched. Then Pr[B] ≤ δ := 4Q²q²/|SL_n(q)|³.

**Step 3 (simulation).** Consider the model-S algorithm A_S that runs the W-algorithm and does the following.
- It keeps, for each label it has issued, the explicit tensor S or the pair (h, T′).
- It answers Enc and Act by issuing fresh random labels, reusing a label exactly when the explicit or orbit/orbit equality test above says the point is old. It treats cross equalities as false.
- It answers Orb(X, X′) with one model-S query. Each labelled copy becomes the corresponding copy h·T′ (or the explicit tensor S, written as an explicit entry). The size is unchanged.

Off the event B, the view of A_S equals the view in W exactly. So the TI_SL-advantage of the W-algorithm is at most that of A_S plus 2δ. A_S is a model-S algorithm whose queries all have size ≤ s ≤ 2^{n/2}/q, and Q queries. Its explicit components have ambient dimension < 2^n because s < 2^n.

**Step 4 (apply TSQ).** By Theorem A and Theorem G of TSQ, the transcript of A_S is, except with probability Qε, a function of its coins and of quantities independent of det g₀. So its distinguishing advantage between two cosets g′N with different charge is ≤ 2Qε. A bounded-error decider separates a charge-1 coset from a charge-nontrivial coset with advantage ≥ 1/3. Hence 2Qε + 2δ ≥ 1/3. Since δ ≤ 4Q²q²/|SL_n(q)|³ is far below ε for Q ≤ q^n, this gives Q ≥ (1/6 − δ)/ε ≥ q^{n−1}/(12γ) − 1. (For Q > q^n the bound holds trivially.) ∎

*Remark.* The bound is information-theoretic, and the labels make coordinate reading of T′ useless. It is the model-S bound transported, so it inherits the hypotheses of Corollary G1 (n ≥ 5, q ≥ 3, Aut T central) and that corollary's unaudited status.

## 3. The exterior-algebra controller (Result 3)

**Lemma 4 (exterior system).** Let U be an n-dimensional F-space, any field F. Consider the typed system E(U) with sorts E_0 = F, E_1 = U, E_k = Λ^k U for k ≤ n, and tensors μ_k ∈ E_1^*⊗E_k^*⊗E_{k+1} (0 ≤ k ≤ n−1), where μ_0(u, c) = cu and μ_k(u, ω) = u∧ω. Its automorphisms (in ∏_k GL(E_k), each sort with its own group) are exactly the tuples (1, g, Λ²g, …, Λ^n g) with g ∈ GL(U). On the line E_n the element acts by det g.

*Proof.* Let (g_0, …, g_n) be an automorphism. Here g_0 is multiplication by some s ∈ F^*. From μ_0: g_1(cu) = μ_0(g_1u, g_0c) = sc·g_1u for all c, u, so s = 1. Induction on k: suppose g_k = Λ^k g_1. From μ_k, g_{k+1}(u∧ω) = g_1u ∧ g_kω = Λ^{k+1}g_1(u∧ω). Products u∧ω span Λ^{k+1}U, so g_{k+1} = Λ^{k+1}g_1. Conversely every such tuple is an automorphism, because Λ^• g is an algebra automorphism of the exterior algebra. On Λ^n U the map Λ^n g is multiplication by det g. ∎

**Theorem 5.** Fix a nonzero e ∈ Λ^n F^n. For tensors A ∈ V_1⊗V_2⊗V_3 (V_i = F^n), let X(A) be the structure consisting of:
- A on the sorts (V_1, V_2, V_3);
- for i = 1, 2, 3 the system E(V_i), sharing its sort E_1 with V_i;
- the explicit vectors e ∈ Λ^n V_i (pins).

Then X(T′) ≅ X(T) iff TI_SL(T′, T), over every field and for every pair. The size of X is 3·2^n + 1.

*Proof.* An isomorphism restricts on each E(V_i) to (1, g_i, …, Λ^n g_i) by Lemma 4. It fixes the pin, so det g_i = 1. On (V_1, V_2, V_3) it sends T′ to T. So (g_1, g_2, g_3) ∈ N maps T′ to T. Conversely, any such element extends by Lemma 4 and fixes the pins. Size: Σ_k C(n,k) = 2^n sorts per mode, plus one copy. ∎

In W(𝒰_s) with s ≥ 3·2^n + 1, Theorem 5 is one Orb call: the copy is the label of T′ or of T, and everything else is explicit. Together with Theorem 3, the cheapest controller size s* satisfies 2^{n/2}/q < s* ≤ 3·2^n + 1. (The lower bound is Theorem G of TSQ, which states that no query of size ≤ 2^{n/2}/q is a charge query.) The construction is field-uniform. That is consistent with the earlier volume-optimum bound of this repository, which says field-uniform controllers need an auxiliary sort of dimension ≥ C(n, ⌈n/3⌉); here the largest sort is Λ^{⌊n/2⌋}.

*d-tensors.* The same structure with d modes and d exterior systems decides TI_SL for d-tensors with one query of size d·2^n + 1.

## 4. Permutation gadgets (Result 4)

**Lemma 6.** Let n ≥ 3, q ≥ 3 and (n,q) ≠ (4,2). Every subgroup K ≤ SL_n(q) of index < m_n equals SL_n(q).

*Proof.* This is Lemma 1 of TSQ: if K is proper, then KZ/Z is a proper subgroup of PSL_n(q), or KZ = SL_n(q) and then K ⊇ [KZ, KZ] = [SL_n(q), SL_n(q)] = SL_n(q). Use the minimal permutation degree m_n of PSL_n(q) (Patton; Cooperstein; exceptions with n ≥ 3 only (4,2)) and the perfectness of SL_n(q) for n ≥ 3. ∎

**Proposition 7.** Under the hypotheses of Lemma 6, N acts trivially on every transitive G-set Ω with |Ω| < m_n.

*Proof.* Let H be a point stabiliser, so [G : H] = |Ω| < m_n. For each i let SL^{(i)} be SL_n(q) embedded in the i-th factor. Then [SL^{(i)} : H ∩ SL^{(i)}] ≤ [G : H] < m_n, so SL^{(i)} ⊆ H by Lemma 6. Hence N ⊆ H. N is normal, so it lies in every conjugate of H, that is, in every point stabiliser. ∎

**Proposition 8 (one permutation query).** Let G act on D = (F^*)³ by g·d = det(g)·d, where det(g) is the determinant triple; this G-set is regular for G/N. Extend structures by allowing one point of D. Then (T′, (1,1,1)) ≅ (T, (1,1,1)) iff some g with det(g) = (1,1,1) maps T′ to T, that is, iff TI_SL(T′, T).

*Proof.* Immediate from the definitions. ∎

Reading. By Proposition 7, the permutation G-sets of size below m_n ≈ q^{n−1} see exactly the abelian quotient G/N, and among them the charge set D has size (q−1)³. By Theorem G of TSQ, no linear structure of size ≤ 2^{n/2}/q carries any nontrivial character of G/N. So the charge is cheap as a permutation module and expensive as a linear one. The orbit problem with the gadget universe extended by D is still a G-orbit problem on a family closed under products and explicit G-sets, and it is still in NP. In that world OQ 1.9 has a positive answer with one query.

## 5. Black-box fields (Result 5)

**Proposition 9.** Let F_q (q ≤ poly(n)) be given as a black-box field: injective random labels, oracles for +, −, ×, inverse and equality, and labels of 0, 1 and of a generator α of F_q over F_p (as in the usual black-box field model; for q = p take α = 1). Let the TI oracle accept tensors with labelled entries. Then polynomial-time algorithms in this world and in the explicit world simulate each other with poly(q, n) overhead.

*Proof.* From the black-box world to the explicit world: compute the labels of all elements and translate. The prime field is 0, 1, 1+1, … (p−1 additions). Then compute the q labels of Σ_{i<k} c_i α^i with c_i ∈ F_p, and find α's minimal polynomial by locating the first linear relation among 1, α, …, α^k with equality tests over the p^k coefficient vectors. This gives an explicit model of F_q and a complete label table. Translate every input entry by table lookup, run the explicit algorithm, and translate each TI query back. Conversely, an explicit-world algorithm is run inside the black box by the same tables. ∎

So field-genericity gives no barrier for small q. For prime q superpolynomial, Boneh–Lipton's subexponential de-labelling excludes an exponential barrier. Whether a superpolynomial one exists is open (README, Open question 3).

## 6. Excluded techniques (Result 6)

Call a proof of "TI_SL ≤ TI" *action-generic* if the reduction it constructs uses T′ only through the operations available in W(𝒰_s) for some polynomial s. These operations are: encode an explicit tensor, act by explicit group elements, compare labels, and query TI on structures of polynomial size built from such points and explicit gadgets. By Theorem 3 no action-generic proof exists. Examples of action-generic devices:
- collision and birthday search for a transporter;
- orbit self-reduction, i.e. random re-randomisation of the instance inside its orbit (Lemma 1 of ChargePseudorandomnessForSpecialLinearTI);
- sampling of stabilisers or cosets by random walks on labels;
- every model-S device: individualisation, pins, marks, gadgets of size ≤ 2^{n/2}/q, two-sided copies.

Call a proof of "TI_SL ≰ TI" *orbit-abstract* if it uses only the following properties of the oracle language:
- it is an orbit-equivalence language of an efficiently computable action;
- it is closed under products and explicit finite G-sets;
- it lies in NP;
- it is self-reducible or complete in the sense used.

All of these hold in the world of Proposition 8, where the reduction exists. So no orbit-abstract proof of a negative answer exists. A negative proof must use that the TI oracle accepts only linear structures. By Corollary 2 it would also prove P ≠ NP.

Both statements together say that the residual content of OQ 1.9 is the linearisation question: can data computed non-generically from the coordinates of T′ play the role of the charge set D?
