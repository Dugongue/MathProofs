# Proofs: covariant-mark queries and tensor search

Status: informal, not independently audited.

## 0. Setting

F = F_q with q ≥ 3, n ≥ 3, V = F^n, G = GL(V)³ and Σ = SL(V)³. T is a strongly rigid n×n×n tensor: Aut(T) = Z_T = {(xI, yI, zI) : xyz = 1}. The hidden transporter g₀ = (A₀, B₀, C₀) is uniform in G, and T′ = g₀T. We use m_n = (q^n − 1)/(q − 1), γ = gcd(n, q − 1) and ε = 2γq^{−(n−1)}.

Model S, Proposition 3 (dichotomy) and Theorem A (determinant simulation) are those of the package TensorStructureQueriesSeeOnlyDeterminants. Theorem A says: for any right-Σ-invariant distribution of g₀ and any Q-query model-S algorithm, the transcript equals a function Fake(coins, det g₀) except with probability Qε.

A *structure* of type τ on the input sorts is a tuple of tensors over V and V* (vectors, subspaces as tuples of spanning vectors modulo the obvious equivalence, flags, frames, auxiliary tensors). G acts on structures of a fixed type. Two structures of the same type, possibly also using auxiliary sorts, are *isomorphic* if some element of the product of the general linear groups of all sorts maps one to the other. Isomorphism of polynomial-size structures is one TI query (Grochow–Qiao).

**Constructions.** A construction of input type τ is a map Φ sending a tensor S and a structure Z of type τ to a structure Φ(S, Z) of a fixed type. It must satisfy

 (iso-covariance)  Φ(gS, gZ) ≅ Φ(S, Z) for all g ∈ G.

No bound is placed on the complexity of Φ. The construction is **T-retaining** if Φ(S, Z) = (S, Φ₀(S, Z)), with S on the input sorts and Φ₀ strictly covariant: Φ₀(gS, gZ) = g·Φ₀(S, Z). Examples:
- slices, kernels and images of slices at a marked covector;
- restrictions to a marked subspace;
- rank loci, derivation and adjoint algebras, and any canonical (choice-free) decomposition, each with or without the mark;
- model S itself, as the construction (S, Z) ↦ (S, Z).

**Model C.** The algorithm knows T and is computationally unbounded. It may ask:
- (i) any model-S query;
- (ii) *construction queries*: it names an explicit structure X, a construction Φ from a fixed family 𝔉 and an explicit Z, and receives [X ≅ Φ(T′, Z)].

Queries mixing construction outputs with further copies of T′ in a single structure are not included. They are discussed in Section 6.

## 1. Construction queries are level sets of pointed invariants

**Lemma 1.** For a construction query, [X ≅ Φ(T′, Z)] = [κ_Φ(T, g₀^{−1}Z) = [X]], where κ_Φ(S, u) denotes the isomorphism class of Φ(S, u). The point u := g₀^{−1}Z is uniform on the orbit O = G·Z. For each class c, the fibre F_c(S) = {u ∈ G·Z : κ_Φ(S, u) = c} is covariant: F_c(gS) = g·F_c(S).

*Proof.* Φ(T′, Z) = Φ(g₀T, g₀(g₀^{−1}Z)) ≅ Φ(T, g₀^{−1}Z). Since g₀^{−1} is uniform in G, g₀^{−1}Z is uniform on O. For covariance: κ(gS, gu) = κ(S, u), so u ∈ F_c(S) iff gu ∈ F_c(gS). ∎

The *frequency* f_c = |F_c(T)|/|O| is the probability that the query answers YES. By covariance it depends only on the orbit of T. Each construction query therefore asks whether the hidden point g₀^{−1}Z lies in one covariant subset of O. Equivalently it asks whether Z ∈ F_c(T′).

**Special cases.**
- If Z has trivial type (only covariant marks of T′, no explicit data), then O is a single point and every construction query is constant. Covariant marks of T′ alone carry no information about g₀.
- Model-S one-sided queries are the construction (S, Z) ↦ (S, Z). Each fibre is then a single Z_T-orbit in O, which is the rare case of Proposition 3.
- *Covariant-enriched individualisation.* Take Φ(S, Z) = (S, Ψ(S), Z) with Ψ strictly covariant. Again each fibre is a single Z_T-orbit, because Aut(T, Ψ(T)) = Aut(T) = Z_T. The proof of Theorem A uses T only through the centrality of its automorphism group, so Theorem A and its Corollary C apply verbatim to the structure (T, Ψ(T)). Search with such queries still needs q^{n−1}/(5γ) of them.

## 2. Dense oracle bits are list-matching bits

**Proposition 2.** Let Φ = (S, Φ₀) be T-retaining. Consider a construction query (X, Φ, Z) and fix δ > 0. If X is not isomorphic to a structure of the form (T, X₀), the answer is constantly NO. Otherwise, transporting X by an isomorphism, we may write X = (T, X₀). Then the answer is

  [Φ₀(T, u) ∈ Z_T·X₀] = [Φ₀(T′, Z) ∈ g₀·Z_T·X₀],

and its frequency f is the frequency of the class Z_T·X₀ among the values Φ₀(T, u), u ∈ O. Exactly one of the following holds.

- (light) f < δ.
- (inert) f ≥ δ and the set Z_T·X₀ is G-stable. The answer is then [Φ₀(T′, Z) ∈ Z_T·X₀], which is computed from the coordinates of Φ₀(T′, Z) with no oracle call (|Z_T| ≤ (q−1)²). The query is a pointed invariant.
- (active) f ≥ δ and Z_T·X₀ is not G-stable. Then Z_T·X₀ belongs to the list

   𝓛_δ(T; Φ, O) = {non-G-stable Z_T-classes with frequency ≥ δ}.

  This list has at most 1/δ elements and is covariant: 𝓛_δ(gT) = g·𝓛_δ(T). It is computable from T alone, without oracle, with O(δ^{−1} log(1/(δη))) evaluations of Φ₀(T, ·) at uniform points of O (sample h ∈ G uniformly and use hZ), with failure probability η. The query asks whether g₀ matches the list element X₀ ∈ 𝓛_δ(T) with the element Φ₀(T′, Z) ∈ 𝓛_δ(T′). That is the marked TI question (T, X₀) ≅ (T′, Φ₀(T′, Z)).

*Proof.* T is rigid, so an isomorphism (T, X₀) → (T′, Y) is an element of g₀Z_T mapping X₀ to Y. This gives the displayed formula. Frequencies come from Lemma 1. In the inert case g₀Z_TX₀ = Z_TX₀.

For the list: covariance follows from Φ₀(gT, gu) = gΦ₀(T, u), because u ↦ gu is a bijection of O. Each element has frequency at least δ, so there are at most 1/δ elements. Sampling s = δ^{−1} ln(1/(δη)) points misses a fixed heavy class with probability at most (1 − δ)^s ≤ δη. A union bound over at most 1/δ classes gives η. Empirical frequencies with threshold δ/2 and O(δ^{−2} log(1/η)) samples separate δ-heavy classes from (δ/4)-light ones with the same failure bound. If Y = Φ₀(T′, Z) and the answer is YES, then Y ∈ g₀𝓛_δ(T) = 𝓛_δ(T′). ∎

**Reading.** Every construction query of a T-retaining family falls into one of three kinds:
- rare (light);
- a pointed invariant that coordinate reading of T′ already provides (inert);
- a matching question between two explicit, polynomial-size, covariant lists 𝓛_δ(T) and 𝓛_δ(T′) = g₀𝓛_δ(T) (active).

The TI oracle contributes only the last kind, together with rare events. The positive side of this picture is already in the repository: with polynomial-size covariant line lists in two modes, TI queries compute the full determinant profile and give TI_SL ≤ TI (TensorSignSearchSpace, ProjectiveLists). Proposition 2 is the converse direction inside model C. A dense question that genuinely uses the oracle *is* a covariant list, and the list can be found without the oracle.

## 3. Hyperplane descent is all-or-nothing

**Theorem 3.** Let v ≠ 0 and let W be a mode-1 hyperplane. Suppose a construction query (X, Φ, W) answers [A₀v ∈ W] for every g₀ ∈ G. Then:
- (a) for every hyperplane W′, the query (X, Φ, W′) answers [A₀v ∈ W′];
- (b) the line A₀⟨v⟩ is determined by at most n(q+1) such queries;
- (c) if Φ is T-retaining and the YES class is inert, A₀⟨v⟩ is computed from T′ with no oracle call, by evaluating Φ₀(T′, W′) on at most n(q+1) hyperplanes W′;
- (d) in model S (Φ(S, Z) = (S, Z)) no such query exists.

*Proof.*
(a) Write W′ = kW with k ∈ G and mode-1 part K. Apply the hypothesis to g = k^{−1}g₀: g^{−1}W = g₀^{−1}W′, and A_g v ∈ W ⟺ K^{−1}A₀v ∈ W ⟺ A₀v ∈ W′. By Lemma 1 the answer to (X, Φ, W′) on g₀ equals the answer to (X, Φ, W) on g.

(b) With x spanning A₀⟨v⟩, first query H_∞ = {y : y₁ = 0}. If x₁ ≠ 0, then for each i = 2, …, n the hyperplanes H_{i,t} = {y : y_i = t·y₁}, t ∈ F, contain x for exactly one t, namely t = x_i/x₁. So q queries per i give x up to scale. If x₁ = 0, repeat with another coordinate in place of the first. The total is at most n(q+1) queries.

(c) In the inert case the answer [Φ₀(T′, W′) ∈ Z_T·X₀] is computable from T′.

(d) For Φ = identity, the YES set in O is a single Z_T-orbit of hyperplanes, namely one hyperplane. The required YES set {u : v ∈ u} contains m_{n−1} > 1 hyperplanes. (Quantitatively, Theorem 3 of ContainmentConstrainedTensorIsomorphism shows that whole adaptive model-S algorithms need q^{n−1}/(9(q+1)γ) queries.) ∎

**Consequence.** Descent cannot halve a candidate set gradually. Either one exact descent step for v is available, and then the matched point (v, A₀v) costs only n(q+1) more queries (or none, in the inert case), or it is not available at all. The same argument applies to any subspace-membership step. "Hyperplane descent" is therefore not a separate route to search-to-decision. It is equivalent to having a model-C procedure that outputs a matched point.

## 4. The generic pointed-invariant model

Pointed invariants are the inert part of Proposition 2: functions of (S, u) that are constant on G-orbits, read off T′ by coordinate computation. We bound what they can give when they have no algebraic structure.

**Model S + labels.** A uniformly random injective labelling λ of the set 𝒫 of *projective structures* (tuples of nonzero proper subspaces of the three input sorts) idealises a complete pointed invariant of T. The algorithm may:
- ask for λ(x) for any x ∈ 𝒫 (a *T-side* evaluation, cost 1);
- ask for λ′(Z) := λ(g₀^{−1}Z) for any Z ∈ 𝒫 (a *T′-side* evaluation, cost 1). This is the value a complete pointed invariant of (T′, Z) would have;
- make any model-S queries.

Let M and K be the numbers of T-side and T′-side evaluations and Q the number of model-S queries.

**Theorem 4.** Every algorithm in model S + labels that outputs g₀ modulo Z_T succeeds with probability at most

  MK/m_n + Qε + |Z_T|/|Σ|.

So success 1/2 needs MK ≥ m_n/4 or Q ≥ q^{n−1}/(8γ). In particular it needs M + K ≥ √m_n ≈ q^{(n−1)/2} label evaluations, or q^{n−1}/(8γ) structure queries.

*Proof.* Consider a *fake world*:
- every evaluation returns a fresh uniformly random label, consistent for repeated arguments on the same side;
- every model-S query receives the fake answer of Theorem A.

The fake transcript is a function of the coins, the fake labels and det g₀. Conditioned on det g₀, it is therefore independent of g₀, which is uniform on a coset c·Σ.

The real and fake transcripts agree until the first *bad event*. A bad event is either:
- (1) a T-side x and a T′-side Z with g₀x = Z (the only way real labels can collide across sides; Z_T fixes projective structures); or
- (2) a model-S query whose real and fake answers differ.

Since the transcript is fixed before each bad event is tested, it suffices to bound bad events in the fake world.

For (1), fix x and Z, both nonzero proper projective structures. Then Pr[g₀x = Z | det g₀] ≤ 1/|Σ·x|. The stabiliser of x in Σ is a proper subgroup of SL_n(q)³, so its index is at least m_n. This is Lemma 1 of the cited package for a proper projection, and Goursat plus perfectness otherwise (as in the proof of Proposition 3′ there). A union bound over the at most MK pairs gives MK/m_n.

For (2), Proposition 3 gives at most ε per query, hence Qε.

In the fake world the output depends only on the fake transcript, so given det g₀ it names the correct coset g₀Z_T with probability at most |Z_T|/|Σ|. ∎

**Tightness.** Suppose a complete pointed invariant is computable. Then the birthday algorithm proceeds as follows:
- evaluate it on M ≈ 2√m_n random lines on each side and find a collision g₀x = Z;
- complete from the matched pair, which for generic tensors is a polynomial-time step in the cryptanalytic literature (Leon-type and collision attacks on MEDS-type schemes), heuristic.

This uses O(q^{(n−1)/2}) evaluations. So in the generic model the TI oracle adds nothing: the bound is min(q^{(n−1)/2}, q^{n−1}/γ) up to polynomial factors, and the birthday term wins.

## 5. Where the halving route breaks: summary

1. Constraint gadgets for containment are not TI-equivalent (ContainmentConstrainedTensorIsomorphism, Theorem 1).
2. Inside model S, containment costs q^{n−2}/poly queries (same package, Theorem 3).
3. Allowing covariant constructions of T′ (model C):
   - a dense bit that needs the oracle is a matching bit between polynomial-size covariant lists that are computable without the oracle (Proposition 2);
   - a descent step is all-or-nothing (Theorem 3);
   - pointed invariants without algebraic structure give only the birthday bound (Theorem 4).

A polynomial search-to-decision for TI on rigid tensors must therefore do one of three things:
- (a) produce polynomial-size active covariant lists and complete from their matching;
- (b) exploit algebraic structure of pointed invariants (for example the slice determinant x ↦ det T(x), a degree-n form). This turns search into an equivalence problem for derived forms, itself of TI type;
- (c) use queries outside model C: mixed queries, or two-sided copies of T′ inside construction queries.

None of (a)–(c) is excluded unconditionally. An unconditional exclusion would prove P ≠ NP (ChargePseudorandomnessForSpecialLinearTI, Proposition 5).

## 6. Scope and weakest steps

- Model C excludes queries in which a construction output and additional copies of T′ (or of T on the second side) occur together. Section 1 handles mixtures with covariant enrichments of T′ itself. Mixing with *pointed* constructions and copies of T′ on both sides is open; it is the analogue of the two-sided case of Theorem A″.
- Proposition 2 uses strong rigidity to identify isomorphisms of (T, X₀)-type structures with g₀Z_T. For tensors with small non-central Aut(T), the same holds with Z_T replaced by Aut(T) and the list bound multiplied by |Aut(T)/Z_T|. This extension is not written out.
- Theorem 4 is a generic-model statement. Real pointed invariants have algebraic structure, so it is a barrier for structure-blind methods, not an unconditional lower bound.
- The completion step quoted after Theorem 4 is heuristic and is not used in any proof.
