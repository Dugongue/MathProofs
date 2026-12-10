# Proofs

Results attributed to the literature are *recalled, not opened* and are used as stated.

## Theorem 1 (two-bit law)
(a) Fix φ and compute (ψ_i, χ_j, β). Query the oracle Th(M) ⊕ Th(N) on every ψ_i and χ_j, then evaluate β. This is a truth-table reduction, uniform in (M, N). If both oracles are decidable, so is Th(M C N).

For classes 𝒞 and 𝒟, with the result class {M C N : M ∈ 𝒞, N ∈ 𝒟}: φ holds in every member iff β(v, w) is true for every truth vector v of the ψ's realised in 𝒞 and every truth vector w of the χ's realised in 𝒟. A vector v is realised in 𝒞 iff ¬⋀(literals of v) ∉ Th(𝒞). So the class theory is truth-table reducible to Th(𝒞) ⊕ Th(𝒟).

(b) A reduction Th(M) ≤_m Th(M C N) shows that Th(M) is decidable whenever Th(M C N) is. So whenever M is undecidable the result is undecidable, and the same for N. This forbids DU→D and UU→D.

(c) Combine (a) and (b): Th M ⊕ Th N ≤ Th(M C N) ≤ Th M ⊕ Th N. ∎

## Lemma R (Ramsey: four patterns)
Let R ⊆ X×Y have infinitely many distinct rows R_x = {y : (x,y) ∈ R}. Then there are distinct x_k ∈ X and distinct y_k ∈ Y (k ∈ ℕ) such that R(x_k, y_l) holds for all k, l according to exactly one of these rules: k = l; k ≠ l; k ≤ l; k > l.

*Proof.* Choose x_0, x_1, … with pairwise distinct rows. For each pair choose one y that separates the two rows, and let Y_0 be the countable set of chosen elements. The restricted rows R_n ∩ Y_0 are still pairwise distinct, and they are points of the compact metrisable space 2^{Y_0}. Pass to a subsequence converging pointwise to a limit L. Drop the at most one index with R_n = L. For each n choose y_n ∈ Y_0 with R_n(y_n) ≠ L(y_n).

For a fixed y, R_n(y) = L(y) for all large n. Hence each y equals y_n for only finitely many n, and we may assume the y_n are distinct. By pigeonhole we may assume L(y_n) = ε is constant.

Now choose indices n_0 < n_1 < … inductively, taking n_k so large that R_{n_k}(y_{n_l}) = L(y_{n_l}) = ε for every l < k. This is possible by pointwise convergence. Then:
- R_{n_k}(y_{n_l}) = ε for k > l;
- R_{n_k}(y_{n_k}) = ¬ε.

Colour each pair k < l by R_{n_k}(y_{n_l}) and apply Ramsey's theorem to get an infinite homogeneous set with colour δ. The four combinations of (ε, δ) give:
- (0,0): R holds iff k = l;
- (0,1): R holds iff k ≤ l;
- (1,1): R holds iff k ≠ l;
- (1,0): R holds iff k > l. ∎

## Theorem 2 (cross-relation dichotomy)
Rows and rectangles: R has finitely many rows r_1, …, r_m iff R = ⋃_i (X_{r_i} × r_i), where X_r = {x : R_x = r}. Conversely, a finite union of rectangles has at most 2^k distinct rows. Recovery: M is the relativisation of C_R(M,N) to P_X, and N the relativisation to P_Y.

(a) Refine the A_i and B_i to the atoms of the Boolean algebras they generate. R is then a union of products of atoms, so it is quantifier-free definable in the marked sum (M, atoms) ⊔ (N, atoms). The FO theory of a marked disjoint sum is computable from the theories of its two parts. This is the two-factor case of Feferman–Vaught (*recalled, not opened*). It also has a direct proof: an Ehrenfeucht–Fraïssé game on a sum splits into one game on each part. The atoms are ∅-definable, so the theory of (M, atoms) is a definitional expansion of Th(M) and computable from it.

(b) Take x_k, y_k from Lemma R and put P = {x_k}, Q = {y_k}.
- M has universe X: a unary predicate P and a ternary relation A(x_a, x_b, x_c) ⟺ a + b = c. The rest of X is a pure set.
- N has universe Y: a predicate Q and Mul(y_a, y_b, y_c) ⟺ a·b = c, with the rest pure.
Th(M) is the theory of the marked sum of (ℕ,+) and a pure set: decidable by Presburger plus the sum theorem. Th(N) is the marked sum of (ℕ,×) and a pure set: decidable by Mostowski's argument. That argument is (ℕ_{>0}, ·) ≅ the weak direct power of (ℕ,+) over the primes, plus FV for weak powers (*recalled, not opened*), with 0 handled separately as the definable absorbing element.

In C_R(M,N), a bijection f between P and Q (or between Q and P minus x_0) is definable:
- pattern k = l: f(x) = y ⟺ R(x, y) on P × Q;
- pattern k ≠ l: f(x) = y ⟺ ¬R(x, y);
- pattern k ≤ l: f(y) = max{x ∈ P : R(x, y)}, using the order on P, which is definable from A;
- pattern k > l: f(y) = min{x ∈ P : R(x, y)} = x_{l+1}, a shift by one, which is definable from successor.
Pull Mul back to P along f, correcting the shift. P then carries both + and ×, so C_R(M,N) interprets (ℕ,+,×). The interpretation reduces true arithmetic to Th(C_R(M,N)). ∎

Corollary 2.1: on the same universe U, J(M,N) and C_Δ(M,N) interpret each other, using two disjoint definable copies, or two-dimensionally with equality classes. Δ has |U| distinct rows, so part (b) applies. The concrete instance is (ℕ,S) and (ℕ,×): + is definable from S and ×, via (xz+1)(yz+1) = z²(xy+1)+1 ⟺ x + y = z, valid for z ≠ 0 (Robinson, *recalled, not opened*). Edge cases are handled with S.

## Theorem 3
- M = (ℕ ⊔ P(ℕ); sort predicates, S on ℕ, ∈ ⊆ ℕ × P(ℕ)) is two-sorted S1S. Its FO theory is Büchi's MSO(ℕ,S), which is decidable (*recalled, not opened*).
- N = (ℕ ⊔ P(ℕ); sort predicates, × on ℕ) is the marked sum of (ℕ,×) and a pure set, which is decidable (see the proof of Theorem 2).
The joint expansion is (ℕ, P(ℕ), S, ×, ∈). Since + is definable from S and ×, this is full second-order arithmetic, whose theory is not even hyperarithmetical.

Lemma: if C is FV, then Th(M C N) is determined by (Th M, Th N), because β depends only on truth values of sentences in M and N. Joint expansion is not theory-invariant. Take M = (ℕ,S) with the constant 0, and a computable bijection π that fixes 0 and swaps 2 and 3. Then S′ = π⁻¹Sπ gives (ℕ,S′,0) ≅ (ℕ,S,0), so the two have the same theory. In (ℕ,S,×), the sentence "S(S(0)) · S(S(0)) = S(S(S(S(0))))" (2·2 = 4) is true. In (ℕ,S′,×), the S′-numerals for 2 and 4 are 3 and 4, and 3·3 ≠ 4, so the same sentence is false. ∎

## Theorem 4
- FO: in the Cartesian product, S₁((a,b),(a′,b′)) ⟺ S(a,a′) ∧ b = b′, and similarly for S₂. This is a generalised product over the index set {1,2} with named indices, so Feferman–Vaught (*recalled, not opened*) gives FV, and Theorem 1 applies. With the class form of Theorem 1(a), the FO theory of all finite grids is computable from the FO theory of finite paths. The latter is decidable: it is a reduct of the MSO theory of finite words.
- MSO, undecidability: let T be a Turing machine. The MSO sentence σ_T says that there are sets X_q (states), Y_a (symbols) and H (head) colouring the grid such that row 0 (no S₂-predecessor) is the initial configuration on a blank tape with the head at the corner, every 2×2 window obeys the transition table, and some cell carries the halting state. Then (ℕ²,S₁,S₂) ⊨ σ_T iff T halts. For finite grids, σ_T holds in some finite grid iff T halts, so ¬σ_T is in the class theory iff T does not halt.
- MSO, decidable side: MSO(ℕ,S) is Büchi's theorem, and MSO of finite paths is Büchi–Elgot. Both are *recalled, not opened*. ∎

## Theorem 5 (intersection of theories)
(a) Let M ≢ N, and let σ ∈ Th M with ¬σ ∈ Th N. Then φ ∈ Th M ⟺ (σ→φ) ∈ Th M ∩ Th N. Symmetrically, using ¬σ, for N. If M ≡ N, the intersection is Th M. The two-bit law then gives the rigid table; FV holds because φ ∈ T1 ∩ T2 ⟺ φ ∈ T1 ∧ φ ∈ T2.

(b) The same argument works for any separating sentence. In the example, a model of T1 is a valuation in which r holds or every p_n (n ∈ K) holds; a model of T2 is one in which ¬r holds or every p_n (n ∈ K) holds. The union of the two model classes is every valuation, so T1 ∩ T2 is the set of tautologies, which is decidable. On the other hand T1 ⊢ r ∨ p_m ⟺ m ∈ K, because valuations with r false and every p_n (n ∈ K) true are models. So T1 is undecidable, and T2 likewise via ¬r ∨ p_m. DU→D: intersect an undecidable theory with the set of validities, which is absorbing.

(c) Suppose T1 = Cn(Γ1) with Γ1 ⊆ Sent(L1) and only infinite models, ψ ∈ T2 ∩ Sent(L2), and ¬ψ has an infinite model. For φ ∈ Sent(L1), φ ∨ ψ ∈ T2 automatically. If T1 ⊬ φ, take M1 ⊨ Γ1 ∪ {¬φ}; it is infinite. By Löwenheim–Skolem, ¬ψ has an L2-model of cardinality |M1|. Put it on the same universe; the result refutes φ ∨ ψ while satisfying Γ1. So T1 ⊢ φ ∨ ψ ⟺ T1 ⊢ φ. ∎

## Theorem 6 (union of theories)
(a) ℤ is a model of T1 ∪ T2, with T1 = Th(ℤ,+,0) and T2 = Th(ℤ,·). Let F be a finite set of ring sentences true in ℤ that interprets Robinson's Q on the nonnegative integers, defined in ℤ by Lagrange's four-square theorem. F is essentially undecidable. Cn(T1 ∪ T2 ∪ F) is a consistent extension of F, hence undecidable, and T1 ∪ T2 ⊢ (⋀F → ψ) ⟺ T1 ∪ T2 ∪ F ⊢ ψ. So Cn(T1 ∪ T2) is undecidable (Tarski–Mostowski–Robinson, *recalled, not opened*).

T1 is decidable by Presburger (*recalled, not opened*). For T2: ℤ∖{0} under · is isomorphic to {±1} × the weak power of (ℕ,+), and 0 is absorbing. FV for weak and finite products (*recalled, not opened*) makes T2 decidable.

(b) If T1 ⊬ φ with φ ∈ Sent(L1), then T1 ∪ {¬φ} has a model, which is infinite. T2 has a model of the same cardinality by Löwenheim–Skolem. Merge them on one universe.

(c) T1 = Th(ℕ,+,×), which has only infinite models, and T2 = Cn({∃^{≤5}x (x=x)} ∪ {p_n : n ∈ K}) with propositional constants p_n. Both are undecidable, T1 ∪ T2 is inconsistent, and the consequence set is all sentences, which is decidable. With T2 = {∃^{≤1}x (x=x)} this gives DU→D.

For quantifier-free fragments of stably infinite theories: Rec by (b), and FV by Nelson–Oppen (*recalled, not opened*). ∎

## Theorem 7 (modal logics)
Let φ be a formula using only □₁, and suppose L1 ⊬ φ. By Kripke completeness, φ is refuted at a point u of a model on an L1-frame F1 = (W1, R1). Take any L2-frame F2 = (W2, R2) and the product frame F1×F2, where R1 moves the first coordinate and R2 the second. Put V′(p) = V(p) × W2. By induction on □₁-formulas, a formula holds at (u,v) iff it holds at u. So φ is refuted in F1×F2.

The □₁-reduct of F1×F2 is a disjoint union of copies of F1, and the □₂-reduct a disjoint union of copies of F2. Validity is preserved by disjoint unions, and frame validity is closed under the rules of normal logics. So F1×F2 validates L1 ⊗ L2, which is contained in L1×L2. Hence neither L1⊗L2 nor L1×L2 proves φ. In the other direction, L1 is contained in both. So both operations are conservative, and Rec holds. The DD rows are the recalled theorems. ∎

## Theorem 8 (groups)
(a) A word w in the generators of G is trivial in G iff its image is trivial in C(G,H), by injectivity. For a finitely generated subgroup K ≤ G, g ∈ K holds in G iff it holds in C(G,H). Embeddings: ×, *, amalgams over finitely generated subgroups, HNN extensions (normal form theorems, *recalled, not opened*), wreath products, semidirect products.

(b) Let r: C(G,H) → G be a retraction with r|_G = id. If c g c⁻¹ = g′ in C(G,H), then r(c) g r(c)⁻¹ = g′ in G. If a system with constants in G has a solution in C(G,H), applying r gives a solution in G. Retracts: × and * (kill the other factor).

(c) ≥: G embeds in D. For a word w over G, w·ŵ⁻¹ = 1 in D iff w ∈ A. If w ∈ A, then ŵ = w in D. If w ∉ A, then w ŵ⁻¹ is a reduced alternating word of length 2, hence nontrivial by the normal form theorem.
≤: given an alternating word, test each syllable for membership in A. When a syllable lies in A, enumerate words in the generators of A until WP(G) confirms equality, which terminates because membership is known. Merge the result into the neighbouring syllable through the identification, which is given by generator images. The length drops, so the procedure ends with a reduced word. A reduced word of length ≥ 2 is nontrivial; a word of length ≤ 1 is decided by WP(G).

Instance: Q is finitely presented with undecidable WP (Novikov–Boone, *recalled, not opened*). L_Q = {(u,v) ∈ F₂×F₂ : u =_Q v} is generated by the diagonal elements (x,x) and the elements (r,1), using (w r w⁻¹, 1) = (w,w)(r,1)(w,w)⁻¹. For a word u, (u,1) ∈ L_Q iff u =_Q 1, so MP(L_Q) is undecidable (Mihailova). WP(F₂×F₂) is decidable. So D = (F₂×F₂) *_{L_Q} (F₂×F₂) is finitely presented with undecidable WP: DD→U for amalgamation. The same example is DD→U for subgroup membership under ×, since F₂ has decidable membership (Nielsen, *recalled, not opened*).

(d) Let F be free on X ⊔ Y. Put G = ⟨X ⊔ Y | R(X), Y = 1⟩ ≅ Q and H = ⟨X ⊔ Y | R(Y), X = 1⟩ ≅ Q. The pushout over F is ⟨X ⊔ Y | R(X), R(Y), X = Y = 1⟩, the trivial group. Taking H instead to be the trivial quotient gives DU→D. ∎

## Theorem 9 and remaining entries of the table
- Unmarked ⊔. For S ⊆ {3,4,…}, let M_S be ℵ₀ copies of C_n for each n ∈ S. Then n ∈ S iff M_S contains an n-cycle, so S ≤ Th(M_S). Also M_K ⊔ M_{K̄} = M_{all}. Its theory is axiomatised computably: 2-regular, and for each n infinitely many n-cycles. This theory is complete, since every finite-radius neighbourhood type occurs infinitely often in every model, giving an Ehrenfeucht–Fraïssé (Hanf) argument. So it is decidable. The marked ⊔ is rigid by Theorem 1. The unmarked theory is a reduct of the marked one, so FV holds.
- Product of relational structures. Signature {R, S}. In M, R carries a relation with undecidable theory and S = ∅. In N it is the other way round. In M×N both relations are empty, leaving an infinite pure set, which is decidable.
- Product of connected rings (only the idempotents 0 and 1). The idempotents of R₁×R₂ are 0, 1, e and 1−e. If R₁ ≢ R₂ with σ separating them, then φ ∈ Th R₁ ⟺ R₁×R₂ ⊨ ∃e (e² = e ∧ e ∉ {0,1} ∧ (eR ⊨ σ ∧ φ)). Relativisation to eR is definable. Together with FV, this gives the rigid table.
- Fields. Number fields have undecidable theories (J. Robinson, *recalled, not opened*; for ℚ itself the undecidability of H10(ℚ) is used as proved). Algebraically closed, real closed and p-adically closed fields are decidable (Tarski; Ax–Kochen–Ershov, *recalled, not opened*). Compositum: ℚ(i)·R_alg = ℚ̄ is DU→D, by saturation. If K is finite over ℚ and K·L = ℚ̄, then [ℚ̄ : L] ≤ [K : ℚ], so L is real closed or algebraically closed by Artin–Schreier. Hence any UU→D instance needs both fields of infinite degree; this cell is open. Intersection: ℚ(√2) ∩ R_alg = ℚ(√2) is DU→U.
- Erasure necessity: UU→D or DU→D at a pair implies that Rec fails at that pair (Theorem 1(b)). ∎
