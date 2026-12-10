# Existential transmission theorem: proofs

Status: informal; internally audited by adversarial re-derivation on 2026-12-10, not human-reviewed. This file is kept as first published. Corrections are in `AUDIT.md`: the remark after Theorem 5.4 is false, Theorem 5.2 needs "unital", the Th_∃+ vs D(A) and parameter gaps are repaired, and several attributions are corrected. Where `AUDIT.md` disagrees with this file, `AUDIT.md` takes precedence.

## 0. Conventions

L is a finite first-order language and M an L-structure. A **positive-existential (pe) formula** is built from atomic formulas, equality included, using ∧, ∨ and ∃. Negation and ∀ are not allowed. For a tuple ā of elements of M, Th_∃+(M, ā) is the set of pe sentences of L(ā) true in M.

A **pe-interpretation** of an L'-structure N in M with parameters ā consists of:
- a number k and a pe formula δ(x̄, ā) with |x̄| = k, defining D ⊆ M^k;
- a pe formula ε(x̄, ȳ, ā) defining an equivalence relation E on D;
- for every relation symbol of L' (function symbols and constants are replaced by their graphs) a pe formula defining an E-invariant relation on D;
- an isomorphism between N and the induced structure on D/E.

When the formulas are conjunctions of atoms, this is the "e-interpretation by systems of equations" of Garreta, Miasnikov and Ovchinnikov (1805.02573). Our notion contains theirs.

Every structure below is countable. A structure is **computable** if its universe is N and its atomic diagram is decidable.

**Lemma 0.1 (translation).** Let N be pe-interpreted in M with parameters ā. Then there is an effective map φ ↦ φ* from pe sentences of L' to pe sentences of L(ā) with N ⊨ φ ⇔ M ⊨ φ*. In particular Th_∃+(N) ≤_m Th_∃+(M, ā). Composites of pe-interpretations are pe-interpretations.

*Proof.* First flatten φ. Each atom t₁ = t₂ or R(t̄) with nested terms becomes ∃z̄ (a conjunction of graph atoms), by giving each subterm its own variable. The result is still pe, and the flattening is effective. Next replace each variable by a k-tuple. Replace ∃y by ∃ȳ (δ(ȳ) ∧ …), each graph atom by its defining pe formula, and each equality by ε. Since φ is positive, no negated defining formula ever occurs, so φ* is pe. Correctness is induction on φ, using E-invariance of the defining relations. For composites, substitute the defining formulas of the inner interpretation into those of the outer one. Positivity is preserved for the same reason. ∎

## 1. Transmission (sufficiency)

**Theorem 1.** Let M pe-interpret N with parameters ā.
(a) Th_∃+(N) ≤_m Th_∃+(M, ā), uniformly in the interpretation.
(b) If N = R is an infinite finitely generated commutative unital ring, then H10(R) ≤_m Th_∃+(M, ā). So Th_∃+(M, ā) is undecidable.
(c) If N = (Z, +, ×), then Th_∃+(M, ā) is Σ⁰₁-hard.

*Proof.* (a) is Lemma 0.1. For (b), a finite system of polynomial equations with coefficients in Z is a pe sentence in the ring language, and H10(R) is undecidable by Koymans–Pagano (2412.01768). For (c), apply MRDP. ∎

**Remark 1.1 (fields; the concurrence wall).** Take N to be a field K. Then (a) says that every structure which pe-interprets K inherits a copy of Th_∃+(K) = Th_∃⁰(K), the positive existential theory of K with constants from its prime ring. This is the general form of the statement that realisation problems sit exactly at Th_∃⁰ of the fraction field. The matching upper bound in those settings comes from interpreting the realisation problem back into K.

## 2. Two keys (creation)

**Definition 2.1.** M satisfies the **two keys** if, with some parameters, the following hold.
- (K1) **Cancellative 3-term relation of rank 2.** M pe-interprets an abelian group (A, +) through the graph S(x, y, z) :⇔ x + y = z on D/E. Moreover A contains two Z-linearly independent elements e₁, e₂.
- (K2) **Rank-2 read-out.** The cyclic-membership relation C(u, v) :⇔ v ∈ Zu on A is pe-definable on D, compatibly with E.

The zero of A is pe-definable as {z : S(z, z, z)}.

**Theorem 2.** For every structure M the following are equivalent, with parameters allowed throughout:
(i) M satisfies the two keys;
(ii) M pe-interprets I₂ = (Z², +, C);
(iii) M pe-interprets (Z, +, ×).
Consequently, (i) implies that Th_∃+(M, ā) is Σ⁰₁-hard.

*Proof.* (iii) ⇒ (ii). Use D = Z², with addition coordinatewise. Then C((u₁, u₂), (v₁, v₂)) ⇔ ∃n (v₁ = n·u₁ ∧ v₂ = n·u₂), which is pe in (Z, +, ×). Compose with the given interpretation (Lemma 0.1).

(ii) ⇒ (i). This is immediate, with e₁ = (1, 0) and e₂ = (0, 1).

(i) ⇒ (iii). Work inside A, where C is pe-definable. Elements of A are tuples modulo E, and we suppress E below. Every step below is a pe formula in S, C and the parameters e₁, e₂, and d := e₁ + e₂ (pe-definable by S(e₁, e₂, d)).

1. *Lines.* Put Lᵢ := {x : C(eᵢ, x)} = Zeᵢ for i = 1, 2. Then n ↦ n·e₁ is a bijection Z → L₁, and addition on L₁ is the restriction of S. Domain: L₁. Zero: 0_A. One: e₁.

2. *Transfer L₁ → L₂.* Define τ(x) = y :⇔ C(e₂, y) ∧ ∃w (S(x, y, w) ∧ C(d, w)). Take x = n·e₁ and y = m·e₂. Then x + y = n·e₁ + m·e₂ ∈ Zd iff n = m, by independence. So τ(n·e₁) = n·e₂ and τ is total.

3. *Unique decomposition.* Since e₁ and e₂ are independent, every element of L₁ + L₂ is w = w₁ + w₂ with wᵢ ∈ Lᵢ in exactly one way.

4. *Multiplication.* For x = a·e₁, y = b·e₁ and z = c·e₁, put

 Mult(x, y, z) :⇔ ∃u ∃w ∃t (S(e₁, τ(x), u) ∧ C(u, w) ∧ S(y, τ(z), w))

 with τ expanded by item 2, so that t stands for τ(x). Here u = e₁ + a·e₂ ≠ 0. The condition C(u, w) says that w = k·e₁ + ka·e₂ for some k ∈ Z. The condition S(y, τ(z), w) says that w = b·e₁ + c·e₂. By item 3 this holds iff k = b and c = ka = ab. Conversely, if c = ab, then k = b gives a witness.

So (L₁, S|L₁, Mult, 0, e₁) ≅ (Z, +, ×) is pe-interpreted in M. The last sentence of the theorem is Theorem 1(c). ∎

**Corollary 2.2 (groups with a power constraint).** Let G be any group containing two commuting elements a, b that generate a subgroup isomorphic to Z². Consider equations over G with constants, together with constraints of the form x ∈ ⟨y⟩, where x and y are variables or constants. Deciding whether a finite system of these is solvable is Σ⁰₁-hard. If G is finitely generated with decidable word problem, the problem is Σ⁰₁-complete.

*Proof.* Let C_G(u, v) :⇔ v ∈ ⟨u⟩. The set L := {x₁x₂ : C_G(a, x₁) ∧ C_G(b, x₂)} = ⟨a⟩⟨b⟩ ≅ Z² is pe-definable in (G, ·, C_G, a, b). On L the group multiplication is the restricted atomic relation x·y = z. For u, v ∈ L we have v ∈ ⟨u⟩ in G iff v ∈ ⟨u⟩ in L, because both say v = uⁿ for some n. So (G, ·, C_G) satisfies the two keys with A = L, e₁ = a, e₂ = b. Apply Theorem 2. When the word problem is decidable and G is finitely generated, the problem is c.e.: search for witnesses (x, y, n) with x = yⁿ. ∎

Instances. Every right-angled Artin group that is not free. Every group containing Z², such as the Heisenberg group, braid groups B_n with n ≥ 3 (σ₁ commutes with the central full twist), mapping class groups of closed surfaces of genus ≥ 2 (Dehn twists about disjoint curves), SL_n(Z) for n ≥ 3, and every polycyclic group of Hirsch length ≥ 2. For the last family, the Fitting subgroup contains an infinite free abelian normal subgroup N. If N has rank 1, the centraliser of N has index ≤ 2 and contains an element of infinite order modulo N, and together with N it generates Z². Not every group qualifies: BS(1, n) with n ≥ 2 contains no Z², and neither does SL₂(Z). In each of these the power predicate with a *variable base* destroys decidability, even where plain equations are decidable: Makanin and Diekert–Muscholl for right-angled Artin groups. In the knapsack and exponent-equation literature the base of a power is a constant. That is a different problem, decidable in Z^ρ by integer programming. Credit (added 2026-12-10): the strategy of pe-interpreting (Z, +, ×) in a group through two independent cyclic subgroups and an extra predicate is that of Ciobanu–Garreta (2204.13946, Lemma 5.3, with abelianisation predicates), going back to Büchi–Senger (1988) for free semigroups. Corollary 2.2 is a variant with a different predicate.

## 3. Sharpness of the keys

**Proposition 3.1.** None of the following ingredients of Theorem 2 can be dropped: addition, the read-out, rank ≥ 2.
(a) (Z^ρ, +) has a decidable first-order theory (Presburger). It satisfies (K1) but not (K2).
(b) (Z, +, C) is the structure (Z, +, |) with C(u, v) ⇔ u | v. Its existential theory is decidable (Lipshitz, Trans. AMS 235, 1978). Here (K2) holds at rank 1 only.
(c) (Z², C) without addition has a decidable pe theory, by the line-and-content procedure of BilinearReadOutIgnitionLaw (2eb5f05, Theorem 1).

So the two keys are the minimal ignition package. In particular, at rank 1 neither the read-out nor addition by itself carries undecidability. This is why the rank-1 cases 𝔹[Z] and Clifford gluing at ρ = 1 remain open. (Items (b) and (c) are quoted; (a) is classical.)

## 4. Necessity fails in general

### 4.1 Undecidable without Σ⁰₁-hardness

**Theorem 4.1.** There is a structure M_P = (N, 0, S, Q) with the following properties. Th_∃+(M_P) is undecidable. Yet M_P pe-interprets, with any parameters, no structure N whose Th_∃+(N) is c.e. and undecidable. In particular it pe-interprets no infinite finitely generated ring.

*Proof.* Let P ⊆ N have minimal Turing degree. Such sets exist (Spector, Ann. Math. 1956). No noncomputable c.e. set is computable from P. Indeed, such a set would have degree exactly deg P by minimality, but no nonzero c.e. degree is minimal, by the Sacks density theorem. Put s_n := 4ⁿ and

 Q := (N ∖ {s_n : n ∈ N}) ∪ {s_n : n ∈ P}.

*Claim: Th_∃+(M_P) ≡_T P.* For ≥: n ∈ P ⇔ M_P ⊨ Q(S^{s_n}(0)). For ≤: write a pe sentence as a disjunction of sentences ∃x̄ θ with θ a conjunction of atoms. These atoms are S^a(u) = S^b(v) and Q(S^a(u)), where u and v are variables or 0. The equality atoms form a system of difference constraints. Its solvability over N is decidable, and it splits the variables into components. In a component containing 0 all values are fixed. In every other component all values are determined by a shift h ≥ h₀. The Q-atoms of a fixed component ask Q at explicit numbers. Q(m) is true unless m = s_n, in which case Q(m) ⇔ n ∈ P. The Q-atoms of a free component ask that h + F ⊆ Q for a finite set F of offsets. Such an h always exists: the gaps 4^{n+1} − 4ⁿ tend to infinity, so some interval [h + min F, h + max F] with h ≥ h₀ avoids every s_n. Different free components have independent shifts. Hence the truth of ∃x̄ θ is computable from P, uniformly.

Every element of N is the value of a closed term S^m(0), so parameters add nothing: Th_∃+(M_P, ā) ≡_m Th_∃+(M_P). If M_P pe-interpreted some N, then Th_∃+(N) ≤_m Th_∃+(M_P) ≤_T P. If Th_∃+(N) were c.e. and undecidable, this would contradict the choice of P. For an infinite finitely generated ring R, Th_∃+(R) ≡_m H10(R) is c.e. and undecidable (Koymans–Pagano). ∎

So "undecidable" is the wrong notion for a Rice-type statement. Hardness has to be measured against the halting problem.

### 4.2 Σ⁰₁-complete, computable, finitely generated, and still no arithmetic

**Theorem 4.2.** Let ⟨e, t⟩ be the Cantor pairing, a bijection N² → N. Define f : N → N by

 f(⟨e, t⟩) = 2e if the e-th Turing machine on empty input halts at exactly step t, and f(⟨e, t⟩) = 2⟨e, t⟩ + 1 otherwise.

The unary algebra A_H = (N, 0, S, f) has the following properties. It is computable and generated by 0. Its pe theory is Σ⁰₁-complete. It interprets no structure whose first-order theory is not arithmetical, even with arbitrary first-order formulas and parameters. In particular it interprets neither (Z, +, ×) nor any ring that interprets (Z, +, ×). So it satisfies neither key.

*Proof.* f is computable: simulate t steps. A_H is generated by 0 under S, and its atomic diagram is decidable by evaluating closed terms. Th_∃+(A_H) is c.e. because A_H is computable. It is Σ⁰₁-hard because machine e halts iff A_H ⊨ ∃x f(x) = S^{2e}(0).

*f is injective.* An even value 2e has at most one preimage, namely ⟨e, t_e⟩ with t_e the halting time. An odd value 2n + 1 has at most one preimage, namely n.

So the Gaifman graph of A_H (edges x–S(x) and x–f(x)) has degree ≤ 4. Neighbours of x are S(x), x − 1, f(x) and f⁻¹(x). All are computable except f⁻¹ on even numbers, which is computable from 0′. Hence the radius-r ball around a finite tuple is a finite structure computable from 0′, uniformly in r and the tuple.

By Gaifman's theorem (Gaifman, Proc. Herbrand Symp. 1982), every first-order formula ψ(ȳ) is effectively equivalent to a Boolean combination of two kinds of formula. The first kind is r-local around ȳ: its truth depends only on the r-ball of ȳ. The second kind is basic local sentences ∃x₁…x_s (⋀_{i<j} d(x_i, x_j) > 2r ∧ ⋀_i χ^{(r)}(x_i)). We can evaluate the first kind from 0′, by computing the ball and evaluating in a finite structure. The second kind is Σ₁ relative to 0′, since distances up to 2r + 1 are computable from 0′. Hence Th(A_H, ā) ≤_T 0″ for every ā.

Suppose (A_H, ā) interpreted, by first-order formulas, a structure N whose theory is not arithmetical. Then Th(N) ≤_m Th(A_H, ā) ≤_T 0″, a contradiction. Th(Z, +, ×) is not arithmetical, by Tarski's undefinability theorem together with the definability of N in Z by Lagrange's four-square theorem. The same holds for every ring R that interprets (Z, +, ×). Since pe-interpretations are interpretations, Theorem 2 rules out both keys. ∎

**Corollary 4.3 (no Rice theorem for varieties).** There is a variety V, namely all algebras of signature (0, 1, 1), with the following property. V contains a finitely generated computable algebra whose pe theory is Σ⁰₁-complete, but which does not interpret arithmetic. Hence the statement

 "Th_∃+(A) is Σ⁰₁-hard ⇔ A pe-interprets an infinite finitely generated ring"

fails for general varieties. This holds whenever the rings in question interpret (Z, +, ×). Aschenbrenner–Khélif–Naziazeno–Scanlon (1610.04768) characterise the finitely generated commutative rings bi-interpretable with (N, +, ×). Their class contains Z and every O_K.

In this example the undecidability is **imported**: it sits in the c.e. image of a single computable unary function, so one existential quantifier over one atom already reaches the halting problem. A second import mechanism is the Novikov–Boone groups: finitely presented groups with undecidable word problem. There the variable-free fragment of Th_∃+ is already undecidable.

## 5. Necessity in algebraic classes

**Theorem 5.1 (rings that are finitely generated as abelian groups).** Let A be a ring, possibly non-associative, non-commutative and non-unital, that is finitely generated as an abelian group. The following are equivalent:
(1) the Diophantine problem D(A) is undecidable;
(2) A² is infinite;
(3) A pe-interprets an infinite finitely generated commutative unital ring;
(4) A pe-interprets (Z, +, ×);
(5) A satisfies the two keys.

*Proof.* (2) ⇒ (4). By Garreta–Miasnikov–Ovchinnikov (1805.02573, Theorem 1.1), some ring of algebraic integers O is e-interpretable in A. By Koymans–Pagano (2412.01768), Z is Diophantine in O. The Diophantine set Z together with the restricted ring operations is a pe-interpretation of (Z, +, ×) in O. Compose (Lemma 0.1).
(4) ⇔ (5) is Theorem 2. (4) ⇒ (3) is trivial. (3) ⇒ (1) is Theorem 1(b).
(1) ⇒ (2) is the second half of GMO Theorem 1.1: if A² is finite, then D(A) is decidable. ∎

**Theorem 5.2 (finitely generated commutative rings, unital or not).** For a finitely generated associative commutative ring A, the following are equivalent: D(A) is undecidable; A² is infinite; A pe-interprets an infinite finitely generated ring.

*Proof.* Suppose A² is infinite. GMO Theorem 1.3 in the non-unital case, and Eisenträger's theorem as restated in GMO Theorem 2.17 in the unital case, give an e-interpretation of a ring of integers O of a number field or of a global function field. Such an O is an infinite finitely generated ring, and Theorem 1(b) applies. Suppose instead A² is finite, and let g₁, …, g_m generate A as a ring. Then A = Σ Zgᵢ + A² is finitely generated as an abelian group, and D(A) is decidable by GMO Theorem 1.1. ∎

The (Z, +, ×) form of Theorem 5.2 holds whenever the O produced is a ring of algebraic integers. By GMO Theorem 2.17 this is the case, for example, when A is finitely generated as an abelian group. In positive characteristic GMO produce F_p[t]. The (Z, +, ×) form for all finitely generated commutative rings would follow from a positive answer to Question Q1 below.

**Theorem 5.3 (finitely generated commutative monoids).** A finitely generated commutative monoid has a decidable first-order theory, and it interprets no infinite ring whose theory is undecidable. In particular it fails the two keys, and its Th_∃+ is decidable.

*Proof.* By Rédei's theorem, such a monoid is N^k/≡ for a finitely generated congruence ≡. By Eilenberg–Schützenberger (J. Algebra 1969), every congruence on N^k is a semilinear subset of N^{2k}, so ≡ is Presburger-definable. The monoid is therefore interpretable in (N, +), and its theory reduces to Presburger arithmetic. An interpreted infinite finitely generated ring would inherit a decidable theory, contradicting Theorem 1(b). ∎

**Theorem 5.4 (NIP structures cannot create).** If Th(M) is NIP, then M interprets no (Z, +, ×), even with first-order formulas and parameters. In particular M fails the two keys.

*Proof.* In (Z, +, ×) the formula x | y has the independence property: given distinct primes p₁, …, p_n and any I ⊆ {1, …, n}, take y = ∏_{i∈I} pᵢ. The independence property is preserved under interpretation with parameters. ∎

This covers o-minimal structures (including R_exp), real closed fields, Q_p and p-adically closed fields, algebraically closed valued fields, Presburger arithmetic and all ordered abelian groups. In every such structure, Σ⁰₁-hardness of Th_∃+ can only arise from the atomic diagram, for instance from a noncomputable constant. It can never arise from a pe gadget. The decidability of R_exp under Schanuel's conjecture (Macintyre–Wilkie) is consistent with this, and Theorem 5.4 explains why no existential "ignition" can be found there. F_p((t)) is not NIP, so it is outside the scope of Theorem 5.4.

## 6. The three channels, in general form

Theorems 1, 2 and 4 together give a classification of how a pe theory can be undecidable.
- **Transmit** (Theorem 1): M pe-interprets a base N, and Th_∃+(M) inherits Th_∃+(N).
- **Create** (Theorem 2): the two keys, which hold iff M pe-interprets (Z, +, ×).
- **Import** (Theorem 4): the atomic diagram, or the c.e. image of one atom, carries the halting problem.

Theorem 4.2 shows that import really differs from creation, even for computable finitely generated algebras. Theorems 5.1–5.4 identify classes where import is impossible. In those classes, undecidability ⇔ creation ⇔ the two keys (Theorem 5.1), or ⇔ transmission from an infinite finitely generated ring (Theorem 5.2).
