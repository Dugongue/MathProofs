# Proofs

## 0. Encodings and solvability probabilities

An *encoding* of an instance space I is a c.e. prefix-free set P ⊆ {0,1}* together with a computable bijection code⁻¹ : P → I, such that μ(P) := Σ_{p∈P} 2^{−|p|} is a computable real. Examples: every complete computable prefix code (μ(P) = 1, every infinite bit sequence parses), and every unambiguous context-free prefix code (μ(P) algebraic). For A ⊆ I put

Ω(A) = Σ_{x ∈ A} 2^{−|code(x)|} = μ(X), X = code(A) ⊆ P.

For a ring R and A = the solvable systems, Ω_R := Ω(A) is "the probability that a random system is solvable" (normalised by μ(P)).

**Theorem 1.** If A is c.e. then Ω(A) is left-c.e., A ≤_wtt Ω(A) (bits of Ω(A)), and Ω(A) ≤_T A; more precisely A computes 2^{−k}-approximations of Ω(A) querying only instances whose codes lie in a finite set computable from k. Hence Ω(A) ≡_T A.

*Corrected:* the earlier statement claimed Ω(A) ≡_wtt A. The second half of the proof below gives approximations to within 2^{−k} with computably bounded use, not the binary digits of Ω(A): to fix the n-th digit one needs an approximation that does not straddle a multiple of 2^{−n}, and no computable bound on the required precision follows. Whether the digits of Ω(A) are always wtt-reducible to A is left open here (we expect a counterexample by a carry-propagation diagonalisation, but did not complete it). Every downstream use needs only ≡_T.

*Proof.* Left-c.e.: Ω_s = μ(code(A_s)) increases to Ω(A).
A ≤_wtt Ω: if A is decidable there is nothing to prove; otherwise Ω is not a dyadic rational (else A would be decidable by the argument below with exact knowledge), and to decide x with |code(x)| = ℓ: read the first ℓ + 1 bits of Ω, giving q ≤ Ω < q + 2^{−ℓ−1}; find s with Ω_s > q; then x ∈ A iff x ∈ A_s, because a later entry would give Ω ≥ Ω_s + 2^{−ℓ} > q + 2^{−ℓ}. The use is ℓ + 1.
Ω ≤_wtt A: given k, search for a finite stage P_t of the enumeration of P with μ(P) − μ(P_t) < 2^{−k} (possible because μ(P) is computable); then |Ω − Σ_{p∈P_t, code⁻¹(p)∈A} 2^{−|p|}| < 2^{−k}, and the oracle is queried only on the finitely many instances coded in P_t, a set computable from k. ∎

## 1. Non-randomness

**Theorem 2.** Let P be c.e., prefix-free, with μ(P) computable, and X ⊆ P c.e. Then α = μ(X) is not Martin-Löf random.

*Proof.* If X is finite, α is rational. Assume X infinite, so α_s := μ(X_s) < α for all s.

*Blocks.* Because μ(P) is computable and P is c.e., there is a computable increasing sequence m_1 < m_2 < … such that μ(P ∩ {p : |p| > m_k}) ≤ 4^{−k} (search for a stage t and m with μ(P) − μ(P_t ∩ {|p| ≤ m}) < 4^{−k}). Let block(p) = k when m_k < |p| ≤ m_{k+1}, and block(p) = 0 when |p| ≤ m_1.

*Boosted real.* β := Σ_{p∈X} 2^{block(p)} 2^{−|p|} ≤ μ(P) + Σ_{k≥1} 2^k 4^{−k} < ∞. β is left-c.e. with approximation β_s = Σ_{p∈X_s} 2^{block(p)} 2^{−|p|}.

*Kučera–Slaman.* Suppose α is random. Every left-c.e. real is Solovay reducible to a random left-c.e. real, so β ≤_S α: there are c and a partial computable f on rationals with f(q)↓ < β and β − f(q) ≤ c(α − q) for every rational q < α.

Fix K with 2^K ≥ 2c. Only finitely many p ∈ P have block < K, so there is s* such that every p ∈ X with block(p) < K lies in X_{s*}. For t ≥ s* every element entering X after stage t has block ≥ K, hence

β − β_t ≥ 2^K (α − α_t)  (t ≥ s*).

Define s_0 = s* and s_{j+1} = the least t ≥ s_j with β_t ≥ f(α_{s_j}) (this exists since f(α_{s_j}) < β, and the search is computable). Then

2^K (α − α_{s_{j+1}}) ≤ β − β_{s_{j+1}} ≤ β − f(α_{s_j}) ≤ c (α − α_{s_j}),

so α − α_{s_{j+1}} ≤ ½ (α − α_{s_j}) and α − α_{s_j} ≤ 2^{−j}. The sequence (α_{s_j}) is computable (s* is a fixed number), so α is computable — contradicting randomness. ∎

*Relation to the literature.* Theorem 2 is a direct corollary of Bienvenu–Downey (Kolmogorov complexity and Solovay functions, STACS 2009, Lemma 2.1 and Theorem 2.5: for computable f with Σ 2^{−f(n)} < ∞, the sum is Martin-Löf random iff liminf (f(n) − K(n)) < ∞). Enumerate X without repetition as x_0, x_1, … and put f(n) = |x_n|, g(n) = f(n) − block(x_n). Then Σ 2^{−g(n)} = β < ∞, so K(n) ≤ g(n) + O(1) by Lemma 2.1, and f(n) − K(n) ≥ block(x_n) − O(1) → ∞ because each block is finite. So f is not a Solovay function and μ(X) is not random. The direct proof above is the same Kučera–Slaman argument specialised.

*Which hypothesis separates Theorem 2 from Chaitin's Ω.* Exactly the computability of μ(P). Chaitin's Ω = μ(dom U) is the measure of a c.e. prefix-free set; Theorem 2 with X = dom U shows that dom U is contained in NO c.e. prefix-free set of computable measure. Decidability of the code does not help: replacing each p ∈ dom U enumerated at stage s by its extensions of length max(|p|, s) gives a DECIDABLE prefix-free set of measure Ω. With that set as the code of an instance space, even the trivial problem A = I has random probability Ω. So "never random" is a statement about computable-measure (in particular complete, μ = 1) codes only, and is false for decidable prefix codes in general.

The same proof relativises to any oracle Z: if P is Z-c.e. with Z-computable measure and X ⊆ P is Z-c.e., μ(X) is not Z-random (Kučera–Slaman relativises).

**Corollary 3.** Let R be a computable ring (so H10(R) is c.e.), and fix any encoding of polynomial systems over R as above (a c.e. prefix code of COMPUTABLE measure; every complete self-delimiting coding of coefficient lists qualifies). Then Ω_R is left-c.e., Ω_R ≡_T H10(R) with H10(R) ≤_wtt Ω_R (*Corrected:* was "≡_wtt", see Theorem 1), and Ω_R is not random. This covers Z, every O_K, Q, F_q(t), C[z] with algebraic coefficients (solvability is c.e. by bounding degrees and using decidability of the complex field), and the computable fields whose H10 has an arbitrary c.e. degree (package HilbertTenthDegreesOfComputableFields). The probability that a system has a finite set of values in its first coordinate (a Σ₂ = Σ₁^{∅′} property) is not ∅′-random.

*Remark 4.* Chaitin's Ω = μ(dom U) is random because there the code is P = dom U itself, a c.e. prefix-free set whose measure is Ω, not computable. Theorem 2 says this adaptation is unavoidable: no fixed computable-measure distribution on instances makes a c.e. yes-set have random probability. Thus "Ω of a ring" is a Barzdin-type object (it wtt-encodes H10(R), so it is noncomputable exactly when H10(R) is undecidable) and never a Chaitin-type object. In particular rings with H10 of incomplete c.e. degree are not even candidates (random left-c.e. reals are Turing complete), but Theorem 2 rules out the complete ones as well.

## 2. Information tiers

For P ⊆ I with a numbering of I, the *profile* of P is the set of functions n ↦ C(B↾n) for B ≤_m P; equivalently, the plain complexity of the answer strings χ_P(x_0) … χ_P(x_{n−1}) along computable sequences of instances (a computable sequence (x_i) gives B = {i : x_i ∈ P} ≤_m P, and an m-reduction f gives x_i = f(i)).

**Theorem 5.**
(T0) Every function in the profile is ≤ log n + O(1) iff P is decidable.
(T1) If P is c.e. and of array computable Turing degree, every function in the profile is ≤ log n + g(n) + O(1) for every nondecreasing unbounded computable g.
(T2) If P is c.e., every function in the profile is ≤ 2 log n + O(1); if P is m-complete, the profile contains a function ≥ 2 log n − O(1) for infinitely many n.
(T3) If some Δ₂ Martin-Löf random set (e.g. the bits of Ω) is ≤_m P — in particular if P is Π₂-hard or Σ₂-hard — the profile contains a function ≥ n − 2 log n − O(1) for all n.

*Proof.* (T0) If P is decidable every B ≤_m P is computable and C(B↾n) ≤ C(n) + O(1) ≤ log n + O(1). If P is undecidable, B = P (via the numbering) is not computable, and by Chaitin's theorem a set with C(B↾n) ≤ log n + c for all n is computable.
(T1) Every B ≤_m P is c.e. and of degree ≤ deg P, hence of array computable degree (array computability is closed downward among c.e. degrees); apply Kummer's gap theorem.
(T2) Barzdin: for c.e. B, B↾n is computed from n and |B ∩ [0,n)|. Kummer: there is a c.e. B with C(B↾n) ≥ 2 log n − O(1) infinitely often; B ≤_m P when P is m-complete.
(T3) For random Ω, K(Ω↾n) ≥ n − O(1), and K(x) ≤ C(x) + 2 log |x| + O(1), so C(Ω↾n) ≥ n − 2 log n − O(1). The set {k : the k-th bit of Ω is 1} is Δ₂, hence ≤_m every Σ₂-hard and every Π₂-hard set. ∎

*Scope (added in audit).* The tiers do not classify all c.e. problems: a c.e. P of array noncomputable Turing degree that is not m-complete is not placed by Theorem 5 (Kummer's complex set lies in its Turing degree, not necessarily in its m-degree). The source for (T1) and the second half of (T2) is Kummer's gap theorem as stated in Downey–Hirschfeldt, Algorithmic Randomness and Complexity, §16.1 (quoted second-hand).

No c.e. problem lies above T2, and every m-complete Σ₁ problem sits exactly at T2; so all Σ₁-complete problems of the Hilbert's tenth stock have the same information tier (a collapse), and the next tier is reached only by changing the question to a Σ₂/Π₂ one.

**Theorem 6 (placement).**
(a) Tier T2 (exactly): H10(Z); H10(O_K) where undecidable; H10(Q) assuming Bhargava–Burungale; H_n for n ≥ 99 (conditional on Sun); C[z]-systems at fibre dimension 11 (package ProductsOfPellToriOverPolynomialRings, solvability c.e. as in Cor 3); membership d ∈ D(M,N) with (M, N, d) as input. Each is c.e. and m-complete (package MyhillCollapseForDiophantineProblems).
(b) Along a single one-parameter family the profile is that of the family's yes-set, and by the package EncodingSpectraOfUndecidableProblems (value-set lines, fixed degree-set pairs) every c.e. set occurs, so one-parameter families can sit in T0, T1 or T2.
(c) Tier T3: the *finite value-set problem* over Z: given g ∈ Z[q, y], is { q ∈ Z : ∃ y, g(q, y) = 0 } finite? It is Σ₂-complete. Likewise over every ring in which Z is Diophantine (O_K where known; Q assuming Bhargava–Burungale), with q ranging over Z via the Diophantine definition.

*Proof of (c).* Upper bound: "finite" is ∃N ∀q (|q| > N → ¬∃y g = 0), Σ₂. Hardness: let S = { a : ∀N ∃z R(a, N, z) } be Π₂ with R decidable. The relation T(a, N) := N ≥ 0 ∧ ∀M ≤ N ∃z R(a, M, z) is c.e., hence Diophantine over Z: T(a, N) ⟺ ∃y G(a, N, y) = 0. If a ∈ S, T(a, N) holds for every N ≥ 0; if a ∉ S, it holds for only finitely many N (it fails for all N beyond the first failing M). So a ∈ S iff { N : ∃y G(a, N, y) = 0 } is infinite, and a ↦ G(a, ·, ·) is computable. Over a ring R in which Z is Diophantine, replace each integer variable by an R-variable constrained by the Diophantine definition of Z, and project onto the coordinate N. The witnesses may be infinitely many per N; that does not matter, because the problem asks about the projection. ∎

(d) Full solution sets: Inf_Z = { f : f = 0 has infinitely many integer solutions } is Π₂ and Σ₁-hard (package ArithmeticalLevelsAboveHilbertTenth). If every c.e. set has a finite-fold Diophantine representation (Matiyasevich's conjecture), the proof of (c) gives Π₂-hardness of Inf_Z and hence T3. For exponential Diophantine equations, Chaitin's single-fold construction places infinitude in T3 directly.

(e) Degree sets: finiteness of D(M,N) is Σ₂ (degrees of maps are c.e.); it is in T3 if the realisation of c.e. sets as degree sets is uniform in an index (the uniformity hypothesis of the package ArithmeticalLevelsAboveHilbertTenth); we did not verify uniformity.

**Conjecture 7.** If P is m-complete for level m of the Ershov difference hierarchy, the profile of P has supremum (m+1) log n ± O(log log n).

*Upper bound (proved).* B at level m is a Boolean combination of m nested c.e. sets A_1 ⊇ A_2 ⊇ …; B↾n is computed from n and the counts |A_i ∩ [0,n)|, i ≤ m, so C(B↾n) ≤ (m+1) log n + O(log log n). For m = 1 this is Barzdin's bound and Kummer shows it is attained. *Evidence for the lower bound:* Kummer's construction for m = 1; we have not carried it out for m ≥ 2.

## 3. Weakest steps

1. Theorem 2 rests on the Kučera–Slaman theorem; the rest of the proof is elementary and was checked twice.
2. Theorem 6(a) for C[z] uses c.e.-ness of solvability over C[z] for algebraic coefficients (degree bound + decidability of C); the m-completeness of the fibre-dimension-11 class is taken from the cited packages.
3. In (T1) we use downward closure of array computability among c.e. degrees and Kummer's gap theorem as stated in the literature; not re-proved.
