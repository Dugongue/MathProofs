# Proofs

Conventions. Structures have finite signatures and, when called computable, domain ℕ with computable basic operations and relations. "Existential formula" means a formula ∃z̄ ψ with ψ quantifier-free (negated atoms allowed). Th_∃(M, M) is the set of existential sentences with parameters from M true in M. For a formula φ(x̄; ȳ) and a parameter tuple b̄, φ(M; b̄) = {ā : M ⊨ φ(ā; b̄)}.

(U1), (U2), (U3) are as in the README. In (U2) the set A ⊆ Mᵏ is existentially definable (with parameters) and ν : ℕ → A is a bijection; for (U2) ⇒ (U1) we use that ν is computable.

## 0. (U2) ⇒ (U1)

Let W = K (the halting set) and b̄_K with A ∩ φ(M; b̄_K) = ν(K). Then n ↦ the sentence φ(ν(n); b̄_K) is computable, and n ∈ K iff it is true. Membership of Th_∃(M, M) in Σ⁰₁ is witness search in a computable structure. ∎

## 1. Theorem 1 (creation needs IP)

Let φ, A, ν witness (U2). Let F ⊆ A be finite and G ⊆ F. The set ν⁻¹(G) is finite, hence c.e., so some b̄_G satisfies A ∩ φ(M; b̄_G) = G; therefore F ∩ φ(M; b̄_G) = G. Every finite subset of the infinite set A is shattered by the family {φ(M; b̄)}, so φ(x̄; ȳ) has the independence property, and Th(M) is not NIP. Nothing used that φ is existential. ∎

Corollary 1.1. The following are never (U2), with existential or first-order φ: stable structures (modules; ACF; DCF₀; separably closed fields; non-abelian free groups and torsion-free hyperbolic groups, by Sela; open projective planes, by Hyttinen–Paolini), o-minimal structures (Pillay–Steinhorn, Knight–Pillay–Steinhorn), Presburger arithmetic and all ordered abelian groups (Gurevich–Schmitt), real closed and p-adically closed fields, henselian fields of residue characteristic 0 with NIP residue field (Delon).

Bounded-degree structures. Let M be relational with finite signature and Gaifman graph of degree ≤ d. Fix φ(x̄; ȳ). By Gaifman's locality theorem φ is equivalent to a Boolean combination of r-local formulas in (x̄, ȳ) and of sentences, for some r. If every coordinate of x̄ is at Gaifman distance > 2r + 1 from every coordinate of b̄, the truth of each r-local formula depends only on the r-neighbourhood isomorphism types of x̄ and of b̄ separately, of which there are finitely many (bounded degree, finite signature). Hence for fixed b̄, φ(M; b̄) agrees, outside the (2r+1)-ball around b̄ (of size ≤ N(d, r, |b̄|)), with a union of type classes from a fixed finite list. A family of sets each equal to one of finitely many fixed sets up to modification on at most N points has VC dimension ≤ N + log₂(number of fixed sets); so φ is NIP. ∎

Remark 1.2 (converse fails). (ℤ, +, |) has the independence property — x | y shatters any finite set of primes, taking y a product of the chosen primes — but its existential theory is decidable (Lipshitz). So NIP is sufficient for "not (U2)" and far from necessary.

## 2. Theorem 2 (the affine level carries every Turing degree)

Let S be a set of primes and G_S = ℤ[1/p : p ∈ S] ⊆ ℚ, with signature (+, 0, 1).

**Lower bound S ≤_m Th_∃(G_S).** For a prime p let σ_p be ∃x (x + ⋯ + x = 1) with p summands. Then G_S ⊨ σ_p iff 1/p ∈ G_S iff p ∈ S (an element of G_S has denominator a product of primes from S).

**Upper bound Th_∃(G_S) ≤_T S.** An existential sentence is a finite disjunction of systems Ax = b·1, Cx ≠ d·1 with integer matrices (multiples of 1 are the only closed terms). Note that G_S is the ring ℤ[1/S], a principal ideal domain, though we only use its additive structure. Put A = U D V with U, V ∈ GL(ℤ) and D in Smith normal form with diagonal d₁, …, d_r ≠ 0. With y = V x and b′ = U⁻¹ b the equations become d_i y_i = b′_i (i ≤ r) and 0 = b′_i (i > r). Solvability over G_S holds iff b′_i = 0 for i > r and, for i ≤ r, b′_i / d_i ∈ G_S, i.e. every prime dividing d_i / gcd(d_i, b′_i) lies in S: finitely many queries to S. If solvable, the solution set is y⁰ + (0^r × G_S^{n−r}), transported by V⁻¹. Each inequation c·x ≠ d·1 either holds on the whole coset, fails on the whole coset, or fails on a proper subcoset; in the last case the failure set is contained in a proper ℚ-affine subspace of the ℚ-affine span of the coset. The coset is Zariski dense in its ℚ-affine span (it contains a translate of a full-rank lattice of that span), and a finite union of proper affine subspaces of a ℚ-affine space is a proper Zariski-closed set; so the system is solvable iff no inequation fails on the whole coset, which is decidable by linear algebra over ℚ. Hence Th_∃(G_S) ≤_T S, and in fact ≤_tt S. ∎

**Computability.** If S is c.e. then G_S is a c.e. subset of ℚ; enumerate it without repetitions as q₀, q₁, …, let i stand for q_i, and compute i + j by forming q_i + q_j in ℚ and searching the enumeration for it (it occurs, since G_S is a group). This is a computable presentation; 0 and 1 are computable constants.

**Taking S = {p_e : e ∈ K}** (p_e the e-th prime) gives a computable structure with Th_∃ Σ⁰₁-complete. G_S is a module over ℤ with a constant, hence its theory is stable and one-based (Baur–Monk pp-elimination: definable sets are Boolean combinations of cosets of pp-definable subgroups), and by Theorem 1 it is not (U2). ∎

Remark 2.1. For arbitrary S (not c.e.) the same proof gives Th_∃(G_S) ≡_T S; so every Turing degree is the degree of the existential theory of a rank-one torsion-free abelian group with one constant.

## 3. Theorem 3 (an NIP field)

Let Γ = G_S ordered as a subgroup of ℚ and K_S = ℂ((t^Γ)) the Hahn field (well-ordered supports), with the t-adic valuation v, v(t) = 1, residue field ℂ, value group Γ. It is henselian (maximal), of residue characteristic 0.

NIP. By Delon's theorem a henselian valued field of residue characteristic 0 is NIP (as a valued field) iff its residue field is NIP (ordered abelian groups are NIP by Gurevich–Schmitt); ℂ is stable. So (K_S, v) is NIP, and so is its field reduct. (Cited by name; not opened.)

Lower bound. For a prime p, K_S ⊨ ∃x xᵖ = t iff p ∈ S. If p ∈ S then 1/p ∈ Γ and x = t^{1/p} works. If xᵖ = t then p·v(x) = 1, so 1/p ∈ Γ, so p ∈ S. Hence S ≤_m Th_∃(K_S, t). ∎

A countable variant: replace ℂ by ℚ̄ and K_S by the relative algebraic closure of ℚ̄(t^γ : γ ∈ Γ) in ℚ̄((t^Γ)); this is again henselian with residue field ℚ̄ and value group Γ, and the same argument applies. We do not claim a computable presentation of this variant.

## 4. Theorem 4 ((U2) with a pairing is arithmetic)

(⇐) If M existentially interprets (ℕ, +, ×) on A (domain A, graphs of + and × existentially definable with parameters, equality the identity), then by Matiyasevich–Robinson–Davis–Putnam there is one polynomial P(n, a, m̄) with: every c.e. W equals {n : ∃m̄ P(n, a_W, m̄) = 0} for some a_W. Translating P through the interpretation gives one existential φ(x; y) with A ∩ φ(M; ν(a_W)) = ν(W), where ν is the interpretation's identification of ℕ with A. (If ν is computable, (U2) holds as defined.)

(⇒) Let π : A × A → A be existentially definable, injective, with π(ν(i), ν(j)) = ν(⟨i, j⟩) for the Cantor pairing ⟨·,·⟩. The sets W₊ = {⟨⟨i, j⟩, k⟩ : i + j = k} and W_× = {⟨⟨i, j⟩, k⟩ : ij = k} are c.e.; pick b₊, b_× for them. Then x ⊕ y = z :⇔ φ(π(π(x, y), z); b₊) and x ⊗ y = z :⇔ φ(π(π(x, y), z); b_×) are existential (the graph of π is existential), and ν is an isomorphism (ℕ, +, ×) ≅ (A, ⊕, ⊗). ∎

## 5. Theorem 5 (transmission)

Let N be existentially interpreted in M: an existentially definable D ⊆ Mᵐ, an existentially definable equivalence E on D, and existentially definable preimages of the basic relations and graphs of operations of N, with N ≅ D/E. Suppose N is (U2) via φ, A, ν, and suppose there is an existentially definable set of representatives R ⊆ D meeting each E-class of the preimage of A exactly once (for example affine charts in the projective case below). Then replacing each atomic formula of φ by its existential preimage gives φ′ with R ∩ φ′(M; b̄′) = (preimage of ν(W)) ∩ R. Hence M is (U2) with read-out R and ν′ = (class representative) ∘ ν, computable when the interpretation is computable. Conversely, if M is NIP so is every structure interpretable in M (standard), so N is not (U2) by Theorem 1. ∎

## 6. Theorem 6 (Murphy is field-relative)

Let K be an infinite field and P²(K) the two-sorted incidence structure (points, lines, incidence).

(a) K is existentially interpretable in P²(K) with parameters: fix a projective frame; von Staudt's constructions define addition and multiplication on the points of a fixed line minus one point by existential formulas (existence of auxiliary points and lines with prescribed incidences), with the line's points as domain and no quotient. So if K is (U2), so is P²(K) (Theorem 5).

(b) P²(K) is existentially interpretable in K: points and lines are nonzero triples modulo proportionality (an existential equivalence: ∃λ (λ ≠ 0 ∧ x = λy)), incidence is a bilinear equation, and the affine charts (first nonzero coordinate equal to 1) form an existential set of representatives. So if P²(K) is (U2), so is K; and if K is NIP, P²(K) is NIP and not (U2).

(c) Restricting to configurations of point-degree ≤ 3: DesarguesForcingAndTheConcurrenceWallAtThree (with its corrections) gives field-independent reductions between degree-3 realisability over K and Th_∃(K) in both directions; composing with (a) and (b), degree-3 realisability is (U2) iff K is (U2) (cited reduction; its size estimates were corrected, which does not affect (U2)).

(d) Over ℝ, ℂ and ℚ_p realisation spaces satisfy Mnëv–Vakil universality (U3), while these fields are NIP; so (U3) holds and (U2) fails. ∎

## 7. What is new, what is not

Theorem 1 is the observation that a family containing all finite subsets of an infinite set has infinite VC dimension; Laskowski's equivalence (NIP ⇔ finite VC dimension) does the rest. Theorem 4 is a reformulation of MRDP. Theorems 2, 3 and 6 are short but are not stated in the source packages, and Theorem 2 corrects the reading of the level-A row in ExistentialTrichotomyForThresholdProblems.
