# Decidability truth tables of operations on problems — proofs

Status: informal, not independently audited.

## 0. Definitions

A *problem* is a subset of ℕ (or of Σ* for a finite alphabet Σ; we identify Σ* with ℕ by a computable bijection when convenient). D means decidable, U undecidable. Dec denotes the countable set of decidable sets, X = 2^ℕ with the product (Cantor) topology.

An *operation* is a map C : 𝒟 → P(ℕ) with 𝒟 ⊆ P(ℕ)×P(ℕ). The *row* of (A,B) ∈ 𝒟 is UU, DU (exactly one of A,B decidable) or DD. A *cell* is a pair (row, outcome) with outcome D or U according to whether C(A,B) is decidable. The *table* T(C) is the set of realised cells. A row is *forced-D*, *forced-U*, *free* (both outcomes occur) or *empty*. A cell is *forbidden* if it is not realised, *forced* if it is realised and the other cell of its row is not, *free* if both cells of its row are realised. For total operations every row is non-empty, so the table is a triple (UU, DU, DD) with entries in {D, U, F}: there are 27 *symmetric tables*. For a unary operation the table is a pair (U-row, D-row). The *spectrum* of C at Turing degrees (a,b) is Spec_C(a,b) = {deg C(A,B) : A ∈ a, B ∈ b}.

Operator classes used below:
- *Turing functional*: there is an oracle machine Φ with χ_{C(A,B)} = Φ^{A⊕B} for all (A,B). Equivalently C is computable and (hence) continuous X×X → X.
- *continuous*: continuous X×X → X (a Turing functional relative to some oracle).
- *Σ⁰ₙ-operator*: there is e with C(A,B) = the e-th Σ⁰ₙ(A⊕B) set, uniformly.

## 1. The computable-operator law

**Theorem 1.1.** If C is pointwise Turing-bounded, C(A,B) ≤_T A⊕B for all (A,B) ∈ 𝒟 (no uniformity needed), then DD→U is forbidden. In particular every Turing functional has DD forced-D (when DD is non-empty).

*Proof.* A, B decidable ⇒ A⊕B decidable ⇒ C(A,B) decidable. ∎

**Remark 1.2 (the converse is one-directional).** DD→U requires C not to be Turing-bounded on decidable pairs; all instances below come from an unbounded search (projection ∃, quotient, relativised halting, theory, index sets). But an unbounded search does not force DD→U: the downward closure ↓L under the subword order is a Σ⁰₁-operator, not a Turing functional, and its table is (D,D,D) (Theorem 5.2). The constant-valued operation C(A,B) = ℕ if A∪B is infinite, ∅ otherwise, is Π⁰₂ and not continuous, and is also (D,D,D). So the table does not detect computability of C. (A uniform version, "C maps indices of decidable pairs to indices of decidable outputs effectively", should force continuity on computable points by the Kreisel–Lacombe–Shoenfield theorem; we have not re-checked the source, so this is a remark, not a result.)

## 2. Baire transfer

**Lemma 2.1 (Baire transfer).** Let C : X×X → X be continuous, B ∈ X fixed, σ a finite binary string. If C(R,B) is undecidable for every decidable R ∈ [σ], then C(A,B) is undecidable for a comeagre set of A ∈ [σ]; in particular for some undecidable A ∈ [σ].

*Proof.* For W ∈ Dec, F_W = {A ∈ [σ] : C(A,B) = W} is closed (preimage of a point under a continuous map, intersected with a clopen). If F_W contained a basic open [τ] ⊆ [σ], it would contain a decidable R (decidable sets are dense: finite sets), and then C(R,B) = W would be decidable, contrary to the hypothesis. So each F_W is closed nowhere dense, and {A ∈ [σ] : C(A,B) decidable} = ⋃_{W ∈ Dec} F_W is meagre. Dec is countable, hence meagre. So the set of undecidable A ∈ [σ] with C(A,B) undecidable is comeagre in [σ], and non-empty by the Baire category theorem. ∎

**Corollary 2.2.** For a continuous operation, if B is undecidable and C(R,B) is undecidable for all decidable R, then UU→U ∈ T(C). Hence the table (D,U,D) is not realised by any continuous operation, in particular by no Turing functional. More generally, for continuous C: DU forced-U ⇒ UU→U is realised.

*Proof.* Apply Lemma 2.1 with σ the empty string. ∎

## 3. Cancellation and two-out-of-three

**Theorem 3.1 (cancellation).** If A ≤_T C(A,B) ⊕ B for all (A,B) ∈ 𝒟 (left recoverability, not necessarily uniform), then the cell "A undecidable, B decidable, C(A,B) decidable" is forbidden. If C is recoverable on both sides, DU→D is forbidden, i.e. DU is forced-U.

*Proof.* If B and C(A,B) are decidable then so is A. ∎

**Theorem 3.2 (two-out-of-three).** Suppose each of A, B, C(A,B) is Turing reducible to the join of the other two, for all pairs. Then the number of undecidable sets among {A, B, C(A,B)} is never exactly one. Equivalently DU is forced-U and DD is forced-D; UU is unconstrained.

*Proof.* If exactly one were undecidable, it would be computable from two decidable sets. ∎

Instances: symmetric difference (A = (A Δ B) Δ B); the join ⊕; Cartesian product A×B restricted to non-empty sets (A = {a : ⟨a,b₀⟩ ∈ A×B} for any b₀ ∈ B); concatenation with a separator A#B; shuffle of languages over disjoint alphabets restricted to non-empty languages; pointwise group operation f·g on functions ℕ → G for a computable group G. In all of them UU is free or forced-U, never forced-D, since UU→U is realised by A, B Turing-independent (A Δ B, A⊕B, ... compute A given B).

Comparison with the cancellative length-three relation inside a structure: both concern a ternary relation x C y = z in which any two arguments determine the third. Inside one structure such a relation supplies coding power; on problems it only transmits information. We record the analogy and claim no formal connection.

## 4. Identities and the cells they force

**Theorem 4.1.** Let C be total.
(a) Idempotent (C(A,A) = A): UU→U and DD→D are realised.
(b) Decidable unit E (C(A,E) = A): DU→U and DD→D are realised.
(c) Decidable absorbing element Z (C(A,Z) = Z): DU→D and DD→D are realised.
(d) Unit and absorbing element both decidable: DU is free.
(e) Complement pair (C(A, ℕ∖A) decidable for some undecidable A): UU→D is realised.
(f) Degree-invariant (C(A,B) ≡_T C(A',B') whenever A ≡_T A', B ≡_T B'): DD is forced (D or U), never free, because all decidable sets are Turing equivalent.
(g) Degree-monotone (A ≤_T A', B ≤_T B' ⇒ C(A,B) ≤_T C(A',B')): if DD→U is realised then every row is forced-U.

*Proof.* (a) C(K,K) = K, C(∅,∅) = ∅. (b) C(K,E) = K, C(E,E) = E. (c) C(K,Z) = Z, C(Z,Z) = Z. (d) (b)+(c). (e) by definition. (f) clear. (g) If C(R,S) is undecidable for decidable R, S, every C(A,B) is above it, since R ≤_T A and S ≤_T B. ∎

**Theorem 4.2 (order law for semilattice operations).** Let (P, ∨) be a join-semilattice of problems or degrees with order ≤, and let 𝔇 ⊆ P be the decidable elements.
(i) If 𝔇 is downward closed and closed under ∨ (an ideal), the table of ∨ is (U,U,D): every row is forced.
(ii) If 𝔇 is upward closed, DU and DD are forced-D.
Dually for a meet ∧ (x∧y ≤ x, y): if 𝔇 is downward closed, DU and DD are forced-D.
(iii) If 𝔇 is neither (as for ∪, ∩ on P(ℕ) ordered by ⊆), no row is forced by the order; with a decidable unit, absorbing element and complement pairs, DU and UU are both free.

*Proof.* (i) If a is undecidable then a ∨ b ≥ a is undecidable, since the undecidable elements form an up-set; DD by closure. (ii) d ∨ b ≥ d ∈ 𝔇. Meet: d ∧ b ≤ d ∈ 𝔇. (iii) Theorem 4.1(b),(c),(e) and idempotence. ∎

Instances: Turing join on degrees (U,U,D); m-degree join (U,U,D); Turing meet where it exists (F,D,D) (UU→D: a minimal pair, whose meet is 0; UU→U: a ≤ b); m-degree meet where it exists (F,D,D) (for a Turing minimal pair of non-trivial sets the only common m-lower bounds are decidable and 0_m is their greatest, so the meet is 0_m); the prefix meet A ⊓ B (largest common initial segment, §6) (F,D,D); ∪, ∩ on sets (F,F,D).

**Corollary 4.3 (refutation of the absorption heuristic in its literal form).** "Semilattice-like operations have free DU and UU rows" and "idempotent operations never force U" are false: Turing join is idempotent, commutative and associative and forces U on both rows. Theorems 4.1–4.2 are the corrected form: freeness of DU needs a decidable unit and a decidable absorbing element; UU→D needs a complement pair; what forces rows is the position of 𝔇 in the semilattice order.

## 5. Noetherian range: all rows forced-D

**Theorem 5.1.** If every value of C lies in a countable family of decidable sets, every row is forced-D.

**Theorem 5.2 (instances).**
(a) Over a one-letter alphabet, i.e. for A ⊆ ℕ, the generated submonoid A* is decidable for every A. So unary Kleene star has unary table (D,D) and (A,B) ↦ (A∪B)* has table (D,D,D). Unary star is a Turing functional: n ∈ A* iff n is a sum of elements of A∖{0} that are ≤ n, which is a bounded check.
(b) For any language L over a finite alphabet, the downward closure ↓L under the scattered-subword order is regular, and so is the upward closure ↑L. So (A,B) ↦ ↓(A∪B) and ↑(A∪B) have table (D,D,D). Status: proved modulo Higman's lemma (the subword order is a well-quasi-order).
(c) The unbounded-search operation ↓ is a Σ⁰₁-operator but not a Turing functional, and it still never produces undecidability.

*Proof.* (a) Let M = A* ≠ {0} and g = gcd(M∖{0}). Then M ⊆ gℕ, and g is already the gcd of finitely many elements m₁,…,m_k of M. Every sufficiently large multiple of g is a non-negative combination of m₁,…,m_k (Frobenius/Schur), so M contains all multiples of g beyond some N. Hence M is a finite set ∪ (gℕ ∩ [N,∞)), which is decidable. (b) Higman's lemma: every upward-closed set U has finitely many minimal elements w₁,…,w_r, so U = ↑w₁ ∪ … ∪ ↑w_r, a finite union of regular languages (↑w = Σ* w(1) Σ* … w(n) Σ*). ↑L is upward closed, and the complement of ↓L is upward closed. (c) w ∈ ↓L iff ∃v ∈ L with w ⊑ v: Σ⁰₁ in L, and not continuous (whether w ∈ ↓L can depend on arbitrarily long words). ∎

This gives a mechanism for UU→D that is not complementarity, saturation of a field, collapse to an empty factor, or a quotient: *finite-basis collapse*, where every value is determined by a finite object whose existence comes from a well-quasi-order or a Noetherian argument.

## 6. Tables of the listed operations

Notation: K is the halting set; K′ denotes an undecidable set Turing-incomparable with K where needed (any Turing-independent pair works); P_S = {p_k : k ∈ S} for p_k the k-th prime. Every Turing functional has DD forced-D by Theorem 1.1, so only witnesses for the other rows are given. For unary operations (rows 8, 9, 14–18) the UU column holds the U-row and the DU column the D-row.

| # | Operation | Class | UU | DU | DD | Witnesses |
|---|---|---|---|---|---|---|
| 1 | A ∪ B | TF | F | F | D | K∪(ℕ∖K)=ℕ; K∪K=K; ∅∪K=K; ℕ∪K=ℕ |
| 2 | A ∩ B | TF | F | F | D | K∩(ℕ∖K)=∅; K∩K; ℕ∩K; ∅∩K |
| 3 | A Δ B | TF, 2-of-3 | F | U | D | KΔK=∅; (K⊕∅)Δ(∅⊕K)=K⊕K; DU forced by Thm 3.2 |
| 4 | A ∖ B | TF | F | F | D | ordered: UU: K∖K=∅, K∖(ℕ∖K)=K; A dec: ∅∖K=∅, ℕ∖K; B dec: K∖∅=K, K∖ℕ=∅ |
| 5 | A ⊕ B | TF, 2-of-3 | U | U | D | A, B ≤_T A⊕B |
| 6 | A × B | TF | U | F | D | UU: A ≤_T A×B when B ≠ ∅ (undecidable sets are non-empty); DU: ∅×K=∅, {0}×K ≡ K |
| 7 | concatenation AB | TF | F | F | D | UU→U: A=B={ε}∪{0ⁿ1 : n∈K}, and 0ⁿ1 ∈ AB iff n∈K; UU→D: A={ε}∪0Σ*∪1L, B={ε}∪1Σ*∪0L give AB ⊇ A∪B = Σ*; DU: {ε}K′=K′, ∅K′=∅ |
| 8 | Kleene star A* (unary, ≥ 2 letters) | TF | F | D | — | {0ⁿ1 : n∈K}* contains 0ⁿ1 iff n∈K; Σ ∪ L has star Σ* |
| 9 | Kleene star, one letter | TF | D | D | — | Theorem 5.2(a) |
| 10 | right quotient A/B = {u : ∃v∈B, uv∈A} | Σ⁰₁ | F | F | F | DD→U: A={w#1ᵗ : w enters K by stage t}, B=#1* give A/B=K; DD→D: ∅/∅; UU over disjoint alphabets: A/B=∅ if ε∉B, =A if B={ε}∪L′; DU: A={0ⁿ#1ⁿ}, B={#1ⁿ : n∈K} give {0ⁿ : n∈K}; ∅/B=∅ (left quotient symmetric) |
| 11 | shuffle A ⧢ B | TF | F | F | D | as concatenation (⧢ ⊇ A∪B if ε ∈ A∩B) |
| 11′ | shuffle, disjoint alphabets | TF | U | F | D | A = (A⧢B) ∩ Σ_A* when ε∈B; ∅⧢K=∅ |
| 12 | Minkowski sum A+B ⊆ ℕ | TF | F | F | D | UU→U: A=B={0}∪{2·4ᵏ : k∈K}, and 2·4ᵏ ∈ A+A iff k∈K (4ʲ+4ᵏ is never a power of 4); UU→D: A=2ℕ∪(2K+1), B={0,1}∪(2K′+1) give ℕ; DU: {0}+K=K, ℕ+K=[min K,∞) |
| 13 | product set A·B ⊆ ℕ_{≥1} | TF | F | F | D | UU→U: A=B={1}∪P_K, and p_k ∈ A·A iff k∈K; UU→D: A={1}∪composites∪P_K, B={1}∪P_{ℕ∖K} give A·B ⊇ A∪B = ℕ_{≥1}; DU: {1}·K′, ∅·K′ |
| 14 | inverse image f⁻¹(A), f computable, infinite range | TF | F | D | — | choose A ⊇ ran f undecidable (gives ℕ); A an undecidable subset of an infinite decidable subset of ran f is computable from f⁻¹(A) |
| 15 | f⁻¹(A), f computable, finite range | TF | D | D | — | f⁻¹(A) is one of finitely many decidable sets |
| 16 | f⁻¹(A), f = χ_K | continuous | F | F | — | D-row: f⁻¹({1}) = K, f⁻¹(∅) = ∅; U-row: f⁻¹({1}∪L) = K, f⁻¹(L) = ∅ for undecidable L ⊆ [2,∞) |
| 17 | projection ∃A = {x : ∃y ⟨x,y⟩∈A} | Σ⁰₁ | F | F | — | D-row: ∃(Kleene normal form)=K, ∃∅=∅; U-row: ∃{⟨x,0⟩ : x∈K}=K, ∃({⟨x,y⟩ : y≥1} ∪ {⟨x,0⟩ : x∈K})=ℕ |
| 18 | bounded projection ∃^{≤f}, f computable | TF | F | D | — | as 17 with y = 0 |
| 19 | relativised halting K^{A⊕B} | Σ⁰₁ | U | U | U | (A⊕B)′ >_T A⊕B ≥_T 0 |
| 20 | Th(ℕ,+,×,A,B) | ω-jump operator | U | U | U | ≡_T (A⊕B)^{(ω)} |
| 21 | Turing / m-degree meet (where it exists) | partial | F | D | D | Theorem 4.2 |
| 22 | Turing / m-degree join | degrees | U | U | D | Theorem 4.2(i) |
| 23 | "A ≤_m B" as a problem: R(A,B) = {e : φ_e total ∧ ∀x (x∈A ↔ φ_e(x)∈B)} | Π⁰₂ | F | F | F | DD: R(∅,∅) = Tot (Π⁰₂-complete), R({0},∅)=∅; UU: R(K,K) is a non-trivial index set (Rice), R(K, ℕ∖K)=∅; DU: R(∅,K) non-trivial index set, R(K,∅)=∅ |
| 24 | prefix meet A⊓B = A ∩ [0, min(AΔB)) | TF | F | D | D | A=B=K gives K; A≠B gives a finite set |
| 25 | (A∪B)*, ↓(A∪B), ↑(A∪B) | TF / Σ⁰₁ / TF | D | D | D | Theorem 5.2 |

For each forbidden cell the reason is one of: Theorem 1.1 (DD→U for TF), Theorem 3.2 (Δ, ⊕), Theorem 4.2 (meets, joins), Theorem 5.1 (Noetherian range), the degree bound in row 19/20 (U forced), or the explicit argument in the witness column (rows 6, 8, 14, 15).

## 7. Which of the 27 symmetric tables are realised

**Theorem 7.1.**
(a) Every one of the 27 tables is realised by a commutative operation on P(ℕ), and even by one that is Δ⁰₄-definable uniformly in A⊕B.
(b) For continuous operations the table (D,U,D) is impossible (Corollary 2.2).
(c) For Turing functionals DD = D, so at most the 9 tables (x,y,D) occur. (D,U,D) is impossible; the following 7 are realised: (D,D,D) by the constant ∅ or the one-letter star of A∪B; (D,F,D) by Λ(A,B) = (B ∩ [0, min A)) ∪ (A ∩ [0, min B)) with min ∅ = ∞; (F,D,D) by the prefix meet; (F,F,D) by ∪; (F,U,D) by Δ; (U,F,D) by ×; (U,U,D) by ⊕.
(d) (U,D,D) is realised by a continuous (non-computable) operation. Whether some Turing functional realises it is **open**.
(e) Tables realised by operations from the standard list (§6): (F,F,D), (F,U,D), (U,F,D), (U,U,D), (F,D,D), (F,F,F), (U,U,U), (D,D,D), eight in all. Further semi-natural realisations: (F,F,U) by K Δ A Δ B; (U,U,F) by A ⊕ B ⊕ ∃(A∩B); (D,D,F) by Γ(A∪B), where Γ(X) = {e : ∃s (φ_e(e) halts within s steps and X ∩ [0,s] = ∅)} is a Σ⁰₁-operator, equal to K at X = ∅ and finite for X ≠ ∅.

*Proof.* (a) Dec(A) ("A is decidable") is Σ⁰₃ in A. For a target table pick, for each row r, outcome sets: let C(A,B) be K or ∅ according to the row of (A,B) and, inside a free row, to whether 0 ∈ A∪B. This is a Boolean combination of Σ⁰₃ conditions together with K, so it is Δ⁰₄. Each row is non-empty with both 0 ∈ A∪B and 0 ∉ A∪B available, so the table is exactly the target.
(c) Λ: bit n of B ∩ [0, min A) is B(n) ∧ (A∩[0,n] = ∅), which is computable. UU: both sets are non-empty, so the value is finite. DU: Λ(∅,K) = K and Λ({0},K) = ∅. The other entries were checked in §6.
(d) Let Dec = {d₀, d₁, …}. U = X∖Dec = ⋂_k O_k with O_k = X∖{d₀,…,d_k} open and decreasing. Write each O_k as a disjoint union of basic clopen sets C_{k,j}, and enumerate all C_{k,j} as (C_n). A point of U lies in some C_{k,j} for every k, hence in infinitely many C_n. A point d_i ∈ Dec lies in no C_{k,j} with k ≥ i, and in exactly one for each k < i, hence in finitely many. Put S_A = {n : A ∈ C_n}. Then A ↦ S_A is continuous (each C_n is clopen), and S_A is finite iff A is decidable. Let c(n) = min(|S_A ∩ [0,n]|, |S_B ∩ [0,n]|) and define
Φ(A,B) = {⟨k, A(k), B(k), s⟩ : s is least with c(s) > k}.
Membership of a code depends on finitely many bits of A and B, so Φ is continuous. If A or B is decidable, c is bounded, so Φ(A,B) is finite and decidable. If both are undecidable, c → ∞ and A(k), B(k) are found by searching for the unique code with first entry k, so A ⊕ B ≤_T Φ(A,B) and the value is undecidable. So the table is (U,D,D). The construction needs a list of Dec, so it is not computable. Any computable variant of this design fails: if S were computable, Dec = ⋃_N {A : S_A ⊆ [0,N)} would be a union of uniformly Π⁰₁ classes, each consisting of computable sets, hence countable and nowhere dense; an effective finite-extension construction would then build a computable set outside all of them, a contradiction. This rules out the design, not every Turing functional.
(e) §6. K Δ A Δ B: work in the 𝔽₂-space P(ℕ)/Dec. The value is decidable iff [A]+[B] = [K]. DD gives [K] ≠ 0, so forced-U; DU and UU can hit [K] or miss it. A⊕B⊕∃(A∩B): forced-U on UU and DU by A ≤_T value; DD takes ∃(R∩S) ∈ {∅, K}. ∎

## 8. Degree arithmetic (spectra)

**Theorem 8.1.**
(a) Turing functional: Spec ⊆ [0, a∨b]. If moreover A, B ≤_T C(A,B) (conservative: ⊕, × on non-empty sets), Spec = {a∨b}.
(b) ∩ and ∪ at (0,b): Spec = [0,b] exactly. At (a,b): Spec ⊇ {x∨y : x ≤ a, y ≤ b}. Whether Spec = [0,a∨b] is **open**.
(c) Δ: Spec_Δ(a,b) ⊆ {c ≤ a∨b : a∨c = b∨c = a∨b}. Equality holds at (0,b), where the spectrum is {b}, and at (a,a), where it is [0,a].
(d) Σ⁰ₙ-operator: Spec ⊆ the degrees of sets Σ⁰ₙ in a∨b, which lie below (a∨b)^{(n)}. Projection attains exactly the degrees c.e. in a on its U-row at a, and all c.e. degrees on its D-row. The right quotient attains all c.e. degrees on DD.
(e) Beyond the jump: K^{A⊕B} has Spec = {(a∨b)′}. R(A,B) (row 23) has DD-spectrum containing 0″ and contained in the Π⁰₂ degrees. Th(ℕ,+,×,A,B) has Spec = {(a∨b)^{(ω)}}.

*Proof.* (a) clear. (b) Upper bound R∩B ≤_T B. For x ≤ b take X ∈ x, B = X ⊕ B₀ with B₀ ∈ b (then B ≡_T B₀), and R = evens: R∩B = 2X ≡_T X. For the lower bound at (a,b) use columns: A′ = A ⊕ ∅ ⊕ X ⊕ ℕ, B′ = ∅ ⊕ B ⊕ ℕ ⊕ Y with X ≤ a, Y ≤ b. Then A′ ≡ A, B′ ≡ B and A′∩B′ ≡ X ⊕ Y. (c) A ≤ (AΔB) ⊕ B and the symmetric statements give the constraints. At (a,a): A = A₀⊕A₀, B = A₀⊕(A₀ΔC) with C ≤ A₀ gives AΔB ≡ C. (d) Kleene normal form relative to a: for W c.e. in A₀ ≤ a there is A₀′ ≤ a with W = ∃A₀′. Then A = {⟨2x,y⟩ : ⟨x,y⟩ ∈ A₀′} ∪ {⟨2x+1, 2y + a(y)⟩} satisfies A ≡_T a and ∃A = 2W ∪ odds ≡ W. Quotient: row 10 with K replaced by any c.e. set. (e) Rows 19, 20 and 23: Tot is Π⁰₂-complete, so R(∅,∅) ≡ 0″. Th(ℕ,+,×,X) ≡_T X^{(ω)} is standard. ∎

## 9. Open
1. (U,D,D) for Turing functionals (Theorem 7.1(d)).
2. The exact classification of tables for Σ⁰₁- and Σ⁰₂-operators. At Δ⁰₄ every table occurs; is the threshold Σ⁰₁, Δ⁰₂ or Δ⁰₃? In particular, is (D,D,U) realised by a Σ⁰₁-operator?
3. Spec_∩(a,b) = [0, a∨b]? Spec_Δ(a,b) equal to the constraint set of 8.1(c)?
4. A uniform version of Theorem 1.1's converse via effective continuity (Remark 1.2).
