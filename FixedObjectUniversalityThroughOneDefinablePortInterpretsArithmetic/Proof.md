# Proofs

Status: informal, not independently audited.

(W_e) is a standard (acceptable) numbering of the c.e. subsets of ℕ. "pp" means positive-primitive: ∃ followed by a conjunction of atomic formulas, with parameters. Many-sorted structures are allowed; pp-formulas are then sorted.

**Fact 0 (polymorphisms).** Let s : M^m → M act sort by sort, and suppose it preserves every basic relation (if ā_1, …, ā_m ∈ R then s(ā_1, …, ā_m) ∈ R coordinatewise) and fixes a set C of elements (s(c, …, c) = c). Then s preserves every relation pp-definable with parameters from C. *Proof.* Conjunction is clear. For ∃, apply s to the witnesses too. Equality is preserved by any function. A parameter c is preserved because s(c, …, c) = c. ∎

## 1. The index lemma

**Lemma 1.1 (tagged singletons).** For every k ≥ 1 there are computable injective functions f_1, …, f_k : ℕ → ℕ with pairwise disjoint ranges such that W_{f_i(m)} = {m} for all i, m.

*Proof.* By s-m-n there is a computable s with W_{s(m)} = {m}. It is injective, because the sets differ. By the padding lemma there is a computable p : ℕ² → ℕ, injective as a function of the pair, with W_{p(x, i)} = W_x (append i dummy instructions to program x). Put f_i(m) = p(s(m), i). Joint injectivity of p gives injectivity of each f_i and disjointness of the ranges. ∎

**Theorem 1 (index lemma).** Let M be programmable through a definable port (D, π) by φ. For every k ≥ 1 and every c.e. R ⊆ ℕ^k the set

  π^{-1}R = {(a_1, …, a_k) ∈ D^k : (π a_1, …, π a_k) ∈ R}

is pp-definable in M with parameters.

*Proof.* Take f_1, …, f_k from Lemma 1.1. By s-m-n there is a computable g : ℕ^k → ℕ with W_{g(m̄)} = {f_1(m_1), …, f_k(m_k)}. The sets

  K = {g(m̄) : m̄ ∈ R},  A_i = {f_i(m) : m ∈ ℕ}  (i = 1, …, k)

are c.e. Let κ and α_i be indices of K and A_i, and use surjectivity of π to choose parameters d_κ, d_1, …, d_k ∈ D with π(d_κ) = κ and π(d_i) = α_i. Write "x ∈ D" for the pp-definition of D (with its own parameters). Put

  ψ(y_1, …, y_k) := ⋀_i y_i ∈ D ∧ ∃z ∃x_1 … ∃x_k [ z ∈ D ∧ ⋀_i x_i ∈ D ∧ φ(d_κ, z) ∧ ⋀_i ( φ(z, x_i) ∧ φ(d_i, x_i) ∧ φ(x_i, y_i) ) ].

*Soundness.* Let ψ(ā) hold, with witnesses z, x̄. From φ(d_κ, z): π(z) ∈ K, so π(z) = g(m̄) for some m̄ ∈ R. From φ(z, x_i) and φ(d_i, x_i): π(x_i) ∈ W_{g(m̄)} ∩ A_i = {f_1(m_1), …, f_k(m_k)} ∩ A_i = {f_i(m_i)}, since the ranges are disjoint. From φ(x_i, a_i): π(a_i) ∈ W_{f_i(m_i)} = {m_i}. So (π a_1, …, π a_k) = m̄ ∈ R.

*Completeness.* If (π a_i)_i = m̄ ∈ R, choose z ∈ D with π(z) = g(m̄) and x_i ∈ D with π(x_i) = f_i(m_i). All conjuncts hold. ∎

The formula has 2k + 1 + k = 3k + 1 occurrences of φ (one for z, three for each i, of which k are the read-outs φ(x_i, y_i)), and parameters d_κ, d_1, …, d_k plus those of D and φ.

**Corollary 2.** For every structure M the following are equivalent:
(i) M is programmable through some definable port;
(ii) M pp-interprets (ℕ; 0, 1, +, ×) with parameters;
(iii) there is a pp-interpreted copy of ℕ on which every c.e. relation is pp-definable.
Each of them implies that M pp-interprets (ℤ; 0, 1, +, ×) and the full integral gate (ℤ, ℤ, ℤ; +, +, +, ×).

*Proof.* (i) ⇒ (iii): Let E = {(a, b) ∈ D² : π a = π b}. It is the pullback of the (c.e.) equality relation, so it is pp-definable by Theorem 1. D/E is in bijection with ℕ through π, and by Theorem 1 every c.e. relation on ℕ, pulled back to D, is pp-definable. (iii) ⇒ (ii): the graphs of 0, 1, + and × are c.e. (ii) ⇒ (i): Let (D, E) be the pp-interpretation and π : D → ℕ the induced surjection. The relation {(e, n) : n ∈ W_e} is c.e., hence Diophantine over ℕ (DPRM), so it is defined by a pp-formula of (ℕ; 0, 1, +, ×). Its translation φ satisfies the defining property on D × D. D is pp-definable.
For the last sentence, ℤ is pp-interpreted on pairs of ℕ by (a, b) ~ (c, d) ⟺ a + d = b + c, with addition and multiplication given by the usual formulas, which are pp over (ℕ; +, ×). Multiplication ℤ × ℤ → ℤ is biadditive with a value of infinite order. ∎

**Corollary 3 (Q4 in pp-closed form).** Let 𝒫 be a marked decision problem whose objects are the pp-formulas of a structure M and whose markings are tuples of elements of M (so the class is closed under conjunction, existential quantification over markings and substitution). Fix a definable port (D, π) of M, and let right sides c ∈ ℤ^s enter through D, via a chosen pp-interpreted copy of ℤ on D² as in Corollary 2. Then the following are equivalent: (a) some fixed object of 𝒫 is universal through the port, i.e. M is programmable through (D, π); (b) 𝒫 has a pinned bilinear interface for B = multiplication ℤ × ℤ → ℤ in which right sides enter through the port; (c) M pp-interprets (ℕ; +, ×).

*Proof.* (a) ⇔ (c) is Corollary 2 (for (c) ⇒ (a) take the port of the interpretation; it is again definable). (c) ⇒ (b): a B-system with pattern Γ and right side c is a conjunction of polynomial equations over ℤ in the unknowns and in c, hence a pp-formula ψ_Γ(c) of the interpreted ring; its translation is an object X_Γ of 𝒫 in which c is the marking. (b) ⇒ (a): Theorem 2.1 of FixedObjectUniversalityForDecisionProblems (with Theorem 1.2 there for r = 1) gives a fixed pattern Γ* whose right side depends on (e, n) only through two coordinates. The object X_{Γ*} with the remaining right sides fixed is a pp-formula φ(e, n) on the port. ∎

## 2. The semilattice obstruction

**Theorem 4.** Suppose M has a binary polymorphism s, acting sort by sort, with s(x, x) = x and s(x, y) = s(y, x) for all x, y. Let (Q, +) be an abelian group pp-interpreted in M with parameters. Then multiplication by 2 is a bijection of Q. Consequently Q is not an infinite finitely generated group. M pp-interprets no copy of (ℤ, +), no full integral gate and no (ℕ; 0, 1, +, ×).

*Proof.* Let the interpretation be D ⊆ M^k, an equivalence E on D, and the preimage G ⊆ D³ of the graph of +, all pp-definable with parameters. Since s is idempotent it fixes every parameter, so by Fact 0 it preserves D, E and G coordinatewise. Preservation of E shows that s induces a well-defined map s̄ : Q × Q → Q. Preservation of G says: if x_1 + y_1 = z_1 and x_2 + y_2 = z_2, then s̄(x_1, x_2) + s̄(y_1, y_2) = s̄(z_1, z_2). So s̄ is a group homomorphism Q × Q → Q. It is idempotent and commutative. Put h(x) = s̄(x, 0). Then s̄(0, y) = s̄(y, 0) = h(y), so s̄(x, y) = h(x) + h(y). Idempotence gives x = s̄(x, x) = 2h(x) for all x. So multiplication by 2 is surjective. It is also injective: h is a homomorphism, so h(2x) = 2h(x) = x, and 2x = 0 gives x = h(0) = 0. Hence 2· is bijective.
A finitely generated abelian group on which 2· is surjective has a free part F with F = 2F, so F = 0, and the group is finite. A full integral gate has a sort A that is finitely generated and infinite, because f(a, b) has infinite order. (ℤ, +) is infinite and finitely generated. (ℕ; 0, 1, +, ×) pp-interprets (ℤ, +) (Corollary 2), and pp-interpretations compose. ∎

**Example 5 (computable, non-definable port).** Fix an enumeration of the pairs (e, n) with n ∈ W_e in which each pair appears exactly once, and let V ⊆ ℕ³ be the decidable relation "(e, n) appears at stage t". Let M_J have domain ℕ ∪ {j} (j a new element) and one ternary relation

  V^J = V ∪ {(x, y, z) : x = j or y = j}.

(a) *M_J is computable* (V is decidable) and *programmable at level L3* through ν = id_ℕ with φ(x, y) = ∃t V^J(x, y, t): for e, n ∈ ℕ a triple (e, n, t) lies in V^J iff it lies in V (the junk clause needs x = j or y = j), so φ(e, n) ⟺ ∃t V(e, n, t) ⟺ n ∈ W_e.

(b) *s(x, y) = x if x = y, and j otherwise, is a polymorphism.* It is idempotent and commutative. Let (x_1, y_1, z_1), (x_2, y_2, z_2) ∈ V^J and consider (s(x_1, x_2), s(y_1, y_2), s(z_1, z_2)). If x_1 ≠ x_2 or y_1 ≠ y_2, then the first or second entry is j and the triple is in V^J. If x_1 = x_2 = x and y_1 = y_2 = y: if x = j or y = j the triple is in V^J; otherwise both triples lie in V, so z_1 = z_2 because each pair appears at exactly one stage, and the result is the original triple.

By Theorem 4, M_J pp-interprets no gate and no arithmetic. By Theorem 1, the port ℕ is not pp-definable, which one also sees directly: a pp-definable set containing two numerals m ≠ m′ contains s(m, m′) = j. ∎

**Example 6 (two sorts).** Let I and N be two copies of ℕ (sorts) and U = {(e, n) ∈ I × N : n ∈ W_e}. Fix an index c* with W_{c*} = ℕ.

(a) With the port ν(n) = (n_I, n_N) ∈ I × N and φ((i, m), (i′, m′)) := U(i, m′), we get φ(ν(e), ν(n)) ⟺ n ∈ W_e. So (I, N; U) is programmable at level L3.

(b) Put s_I(x, y) = x if x = y and c* otherwise, and s_N(x, y) = min(x, y). Both are idempotent and commutative. If U(x_1, y_1) and U(x_2, y_2), then: when x_1 = x_2 = x, min(y_1, y_2) ∈ {y_1, y_2} ⊆ W_x; when x_1 ≠ x_2, s_I = c* and every number lies in W_{c*}. So (s_I, s_N) preserves U.

By Theorem 4, (I, N; U) pp-interprets no gate and no arithmetic. In contrast, the one-sorted (ℕ; U) is programmable through the definable port (ℕ, id), so by Theorem 1 it pp-defines + and ×. The only difference is that in one sort an element can be used both as an index and as a member; this is what the triple z → x_i → y_i in the proof of Theorem 1 uses. ∎

## 3. Corollaries on earlier statements

**Corollary 7.** FullGateLawForExistentialUniversality, Proof §8, conjectures that (ℕ; S, U) pp-interprets no full integral gate. This is false: already (ℕ; U) is programmable through (ℕ, id), whose domain is pp-definable by x = x, so Theorem 1 pp-defines the graphs of + and ×, and Corollary 2 gives the gate (ℤ, ℤ, ℤ; ×). Examples 5 and 6 are programmable structures without gates, so they serve the purpose the conjecture was meant for: "programmable ⇒ gate" fails without further hypotheses.

**Corollary 8.** Let P and φ(y, z) = ∃p [P(5p+1) ∧ P(5(p+y)+2) ∧ P(5(p−y)+3) ∧ P(5(p+z)+4) ∧ P(5(p−z)+5)] be as in LocalityAndTheFixedObjectHierarchy, Theorem 6.1. Then (ℤ, +, 0, 1, P) pp-defines ℕ and every c.e. relation on ℕ.

*Proof.* We show that φ(y, z) fails whenever y < 0 (the case z < 0 is identical with residues 4, 5). Let p be a witness. P(5p + 1) gives p = A_k with k active. Write y = −d with d > 0. P(5(p − y) + 3) gives A_k + d = A_j − e_j with j active, and P(5(p + y) + 2) gives A_k − d = A_i + e_i with i active. From the second, A_i + e_i < A_k, so i < k. From the first, A_j − e_j > A_k; j = k is impossible (it would give d = −e_k ≤ 0) and j < k gives A_j − e_j < A_k, so j > k. Then d = A_j − e_j − A_k ≥ 8A_k − j − A_k > 6A_k, so A_k − d < 0 < A_i + e_i, a contradiction.
So for all y, z ∈ ℤ: φ(y, z) ⟺ y, z ∈ ℕ ∧ z ∈ W_y (the case y, z ∈ ℕ is Theorem 6.1 there). With c an index of ℕ, D = {z : φ(c, z)} = ℕ is pp-definable, and (D, id) is a definable port through which φ programs. Apply Theorem 1. ∎

So the information in P, although imported through a sparse decidable predicate, creates arithmetic once it is read through a definable port. Locality open question 2 has a negative answer.

**Corollary 9 (one object, no closure).** Let 𝒪 = {X*}, Mark(X*) = ℤ², and P(X*, (a, b)) ⟺ a, b ≥ 0 ∧ b ∈ W_a. With m_0 = 0, m_1 = (1, 0), m_2 = (0, 1), the object X* is fixed-object universal. P has no pinned bilinear interface for any unimodular pairing B on ℤ^r, r ≥ 1, even after an automorphism of ℤ².

*Proof.* For a unimodular B, substituting y ↦ Gy (proof of Theorem 1.2 of the base package) reduces to the standard pairing, so assume B is standard on ℤ^r. Let Γ be the one-term pattern with unknowns u_1, …, u_{r+1}, v_1, …, v_{r+1} ∈ ℤ^r and equations B(u_i, v_j) = c_{ij} for all i, j. Its right-side set is S = {UVᵀ} = the set of integer (r+1) × (r+1) matrices of rank ≤ r: such a matrix M has Smith form M = P·diag(d_1, …, d_r, 0)·Q with P, Q unimodular, and then M = (P·diag(d, 0)_{(r+1)×r}) · (Q_{[1..r], ·}) is a product through ℤ^r.
An interface would give a homomorphism λ : ℤ^{(r+1)²} → ℤ² and m_Γ with S = λ^{-1}(P − m_Γ), since X* is the only object. As (r + 1)² ≥ 4 > 2, ker λ contains some w ≠ 0, and S + w = S. Then for every M ∈ S and t ∈ ℤ, det(M + tw) = 0. The polynomial t ↦ det(M + tw) vanishes on ℤ, hence identically, and its derivative at 0 is tr(adj(M)·w) = 0. For M of rank exactly r, adj(M) = xyᵀ up to a nonzero scalar, where x spans the right and y the left kernel of M. Every pair of primitive integer vectors (x, y) arises in this way (choose M of rank r with these kernels: complete x and y to unimodular bases, and take M = P diag(1, …, 1, 0) Q with the last column of Q^{-1} equal to x and the last row of P^{-1} equal to yᵀ). So yᵀwx = 0 for all primitive x, y, and w = 0. Contradiction. An automorphism of ℤ² changes λ by an automorphism, and the kernel stays the same. ∎

The base package already noted that word problems and Turing machines are fixed-object universal without an interface. Corollary 9 shows that lattice markings alone do not help. The closure of Corollary 3 is the hypothesis that does.

## 4. Self-check

- Theorem 1 uses only that φ is correct on D × D and that every value of π is attained. It does not use computability of π, injectivity of π, or any behaviour of φ outside D. All quantified variables are restricted to D.
- The disjointness of the A_i is essential. Without it, x_i could be the tag of another coordinate, and the read-out would permute coordinates.
- In Example 5, uniqueness of the stage t is what makes s preserve V^J when x and y agree. With an enumeration that repeats pairs, s would fail.
- In Theorem 4, commutativity is used once, to identify s̄(0, y) with h(y). Idempotence gives both the fixing of parameters and x = 2h(x).
- Corollary 8 needs that φ is false off ℕ², proved above. Without that, D = {z : φ(c, z)} could contain negative junk.
