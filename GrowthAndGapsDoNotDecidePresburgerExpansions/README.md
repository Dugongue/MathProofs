# Growth and gaps do not decide Presburger expansions

**Status:** informal, not independently audited. Written proofs. Theorems 2, 3, 4 and Lemma 5 are proved here, using Büchi–Bruyère, Semenov's decidability of (N, +, 2^x) and the Hieronymi–Schulz theorem as black boxes. Theorem 1 is known and is reproved. Conjectures 6 and 7 are labelled as conjectures. Nothing here is Lean and nothing is computed.

## Summary

Let R ⊆ N be infinite and consider Presburger arithmetic expanded by R, written 𝒜_R = (N, +, R). A natural guess for an "interference law" is that the *growth* of R decides the theory. On this guess, sparse sets (consecutive ratios bounded away from 1, as for 2^N, factorials and Semenov's sparse sets) give decidable theories. Dense superlinear sets (ratios tending to 1, as for squares and primes) give undecidable ones.

This package refutes every version of that guess that is phrased only through the counting function, the ratio sequence and the gap sequence. It also isolates the one version that survives.

1. **Sparse is not enough** (Theorem 2). There is a computable R ⊆ 2^N, so all consecutive ratios are at least 2, whose *existential* theory is already Σ⁰₁-complete. The natural version of this is due to Karimov, Nieuwveld and Ouaknine: linear recurrence sequences with two dominant roots.
2. **Dense is not enough** (Theorem 3). R* = 4^N ∪ {4^c + 2^c : c ≥ 1} and T = 2^N ∪ 3^N both have logarithmic counting functions, liminf of consecutive ratios equal to 1, finite limsup of ratios, and gaps tending to infinity. Yet Th(𝒜_{R*}) is decidable (by Semenov) and Th(𝒜_T) is undecidable (by Hieronymi–Schulz). Their existential theories are both decidable.
3. **Natural twin pairs at every growth scale** (Theorem 4). Each of the scales log x, (log x)², √x and x has a decidable member and an undecidable member.
4. **What survives** (Lemma 5 and Conjecture 6). Every set definable in a known decidable *numeration* expansion of (N, +) (base k, Ostrowski, Pisot/Bertrand) that has polynomial density has infinitely many gaps of bounded size. Conjecture 6: polynomial density together with gaps tending to infinity forces undecidability. All polynomial sets of degree ≥ 2 satisfy both hypotheses, and so does every nonempty finite union of such sets.
5. **The replacement invariant is the number of independent top-order scales** (Theorem 8 and Conjecture 7). For two geometric progressions a^N ∪ b^N, decidability holds exactly when a and b are multiplicatively dependent.

---

## 0. Setting

N = {0, 1, 2, …}. For infinite R ⊆ N write r₀ < r₁ < r₂ < … for its increasing enumeration, and use the following invariants:
- the counting function N_R(x) = |R ∩ [0, x]|;
- the ratio limits ρ₋(R) = liminf r_{j+1}/r_j and ρ₊(R) = limsup r_{j+1}/r_j;
- the gaps g_j = r_{j+1} − r_j.

R is *k-recognizable* if the base-k representations of its elements form a regular language. By Büchi's theorem in the form proved by Bruyère, Hansel, Michaux and Villemaire (Bull. Belg. Math. Soc. 1994), this holds iff R is definable in (N, +, V_k), where V_k(x) is the largest power of k dividing x. Th(N, +, V_k) is decidable. Semenov arithmetic is (N, +, x ↦ 2^x), and its theory is decidable (A. L. Semenov, Izv. Akad. Nauk SSSR 1979/1980; complexity refinements by Benedikt, Chistikov and Mansutti, arXiv 2305.03037).

## 1. The candidate laws

- **(G1) Sparse ⇒ decidable.** If R is computable and ρ₋(R) > 1, then Th(𝒜_R) is decidable.
- **(G2) Dense superlinear ⇒ undecidable.** If r_j/j → ∞ and ρ₋(R) = 1, then Th(𝒜_R) is undecidable.
- **(G2′) G2 with gaps → ∞.** The same, but assuming in addition g_j → ∞. This excludes trivial clusters such as 2^N ∪ (2^N + 1).
- **(G3) Counting law.** The decidability of Th(𝒜_R) depends only on the growth class of N_R.

All four are false (Theorems 2–4).

## 2. Results

**Theorem 1 (polynomial sets ignite; known).** Let p ∈ Q[t] be integer-valued on N with deg p = d ≥ 2 and positive leading coefficient, and let R = p(N). Then 𝒜_R defines multiplication, so Th(𝒜_R) is undecidable (it interprets true arithmetic). The definition of the graph of squaring uses one block of universal quantifiers, inside positive occurrences only. So already the Σ₂-sentences of 𝒜_R form an undecidable set.

The full theories are recorded as known by Bacik, Nieuwveld, Ouaknine, Vahanwala, Venkatesh and Wieser (arXiv 2605.16985, LICS 2026). They prove decidability of single-variable fragments for fixed powers and for degree ≤ 3. The squares case is folklore. We include the proof because its mechanism (successor, finite differences, then polarisation) is the *quadratic germ* used throughout this run.

**Theorem 2 (sparse is not enough).** There is a computable set A ⊆ N such that R = {2^n : n ∈ A} has ρ₋(R) ≥ 2 and N_R(x) = Θ(log x), while the set of true *existential* sentences of 𝒜_R is Σ⁰₁-complete.

**Theorem 3 (dense is not enough; a natural twin pair).** Let
 R* = {4^c : c ≥ 0} ∪ {4^c + 2^c : c ≥ 1}, T = {2^a : a ≥ 0} ∪ {3^b : b ≥ 0}.
Both have N(x) = Θ(log x), ρ₋ = 1, ρ₊ < ∞ and g_j → ∞. Th(𝒜_{R*}) is decidable and Th(𝒜_T) is undecidable. The existential theories of both are decidable.

**Theorem 4 (twin pairs at four growth scales).**

| growth of N_R | decidable member | undecidable member |
|---|---|---|
| log x | R* (Theorem 3), or 2^N | T = 2^N ∪ 3^N |
| (log x)² | B₂ = {2^a + 2^b : a > b ≥ 0} (2-recognizable) | S = {2^a 3^b : a, b ≥ 0} (3-smooth numbers) |
| √x | D₄ = {Σ ε_i 4^i : ε_i ∈ {0, 1}} (4-recognizable) | Sq = {n² : n ∈ N} |
| x | N itself, or the Beatty set {⌊n√2⌋} | N ∖ Sq |

In the √x, (log x)² and log x rows both members have ρ₋ = 1.

**Lemma 5 (numeration sets have bounded gaps).** Let R be k-recognizable, and suppose that the language of base-k representations of R has exponential growth; this holds whenever N_R(x) ≥ x^ε for all large x and some ε > 0. Then there is C such that infinitely many pairs of distinct elements of R lie at distance ≤ C. In particular g_j ≤ C for infinitely many j. The same holds for sets recognizable in any positional numeration system with unique representations, in particular Ostrowski numeration for a quadratic irrational and Pisot/Bertrand systems. The expansions of (N, +) by these systems are decidable (Hieronymi–Terry 2018; Bruyère–Hansel 1997).

**Conjecture 6 (the surviving threshold).** If N_R(x) ≥ x^ε for all large x, and g_j → ∞, then Th(𝒜_R) is undecidable.

*Evidence.* Theorem 1 covers every polynomial set of degree ≥ 2, and these satisfy both hypotheses. Lemma 5 shows that no set definable in a decidable numeration expansion is a counterexample. Semenov's sparse sets have far smaller counting functions. The Beatty sets, which are decidable for quadratic α, have gaps taking two values. The sets of Theorems 2 and 3 have only logarithmic density. *Status: conjecture.* The most likely source of a counterexample is a set definable in Semenov arithmetic (N, +, 2^x), for which we have no structure theorem on definable sets of polynomial density. A forcing-style construction, which ignores naturality, is a second possible source. So the conjecture is meant for sets with an explicit arithmetic description, and we do not know how to make that restriction precise.

**Theorem 8 (two geometric progressions).** For integers a, b ≥ 2, Th(N, +, a^N ∪ b^N) is decidable if and only if a and b are multiplicatively dependent.

**Conjecture 7 (scale conjecture).** For a finite union G = ⋃_i {c_i λ_i^n : n ≥ 0} of integer geometric progressions (c_i ≥ 1, λ_i ≥ 2), Th(N, +, G) is decidable iff all λ_i are powers of one integer. More generally, for an integer linear recurrence sequence (u_n) with a single simple dominant root, Th(N, +, {u_n}) is decidable. For instance, {3^n + 2^n} is expected to be decidable by Semenov's sparseness method, which we have not checked. By contrast, Karimov, Nieuwveld and Ouaknine prove undecidability for a large class with two dominant roots.

*Evidence.* The direction "all λ_i powers of γ ⇒ decidable" is proved below (G is then γ-recognizable). Theorem 8 is the two-term case of the converse.

---

## 3. Instance table

| known result | how it sits in the picture |
|---|---|
| Presburger 1929: Th(N, +) decidable | R = N, bounded gaps, linear density: decidable member of the x row |
| Büchi 1960; Bruyère–Hansel–Michaux–Villemaire 1994: k-recognizable R decidable | Single-scale sets. Lemma 5: at polynomial density they have bounded gaps, so they cannot test Conjecture 6. B₂ and D₄ in Theorem 4. |
| Semenov 1979/80: (N, +, 2^x) decidable; effectively sparse predicates (powers, factorials) decidable | Decidable side of G1. Also the source of R* (Theorem 3), which refutes G2′. |
| Hieronymi–Schulz (arXiv 2110.11858, STOC 2022): X k-recognizable and Y l-recognizable, both non-Presburger, k and l independent ⇒ undecidable; Villemaire 1992 for (N, +, V_k, V_l) is the case of full valuation functions | Undecidable side of Theorems 3, 4 and 8 (T, S, a^N ∪ b^N). The prototype of an interference between two individually decidable predicates. |
| Karimov–Luca–Nieuwveld–Ouaknine–Worrell (arXiv 2407.05191, SODA 2025): existential fragment of (Z, <, +, α^N, β^N) decidable; their counter-machine proof of undecidability uses two quantifier alternations (HS used three) | The ∃ column of Theorem 3: the twins agree existentially and differ in the full theory |
| Squares and polynomial sets undecidable (folklore; Bacik et al. 2605.16985 for the single-variable fragments) | Theorem 1; undecidable members of the √x and x rows; main evidence for Conjecture 6 |
| Bateman–Jockusch–Woods (JSL 58, 1993): Th(N, +, P) undecidable under the linear case of Schinzel's hypothesis; made unconditional by Nieuwveld (arXiv 2611.32977) via Hildebrand–Maier prime-gap limit points | Dense, superlinear, ρ₋ = 1, but with bounded gaps (Zhang, Maynard). It lies outside the hypothesis of Conjecture 6, so it is consistent with the conjecture without being evidence for it. |
| Karimov–Nieuwveld–Ouaknine, "Rich sequences and decidability of logical theories" (2026): (N, +, {u_n} ∩ N) undecidable for integer LRS with two non-repeated dominant roots (non-degenerate) | Natural refutation of G1, with exponential growth and ρ₋ > 0, and undecidable. Theorem 2 is the elementary artificial version. |
| Hieronymi (2016), Hieronymi–Terry (Notre Dame J. Formal Logic 2018): Ostrowski expansions, Beatty sequences for quadratic α decidable | Decidable member of the x row. Lemma 5 applies to Ostrowski-recognizable sets. |
| Konieczny (arXiv 2402.09647): Presburger plus a quadratic generalised polynomial of a specific form undecidable | Quadratic germ of generalised-polynomial type. Consistent with the polynomial-growth side. |
| The read-out ignition package of the Manin programme (2eb5f05): product read-out via polarisation | Theorem 1's last step is the same polarisation read-out. Here it is fed by a successor/finite-difference gadget instead of cyclic membership. |

New here: Theorems 2, 3, 4 (the twin pairs R*/T and B₂/S, and the ∃-agreement of R*/T), Lemma 5 as a statement about gaps, Theorem 8 as stated, the refutation of G1–G3, and Conjectures 6 and 7. Theorems 3, 4 and 8 are short corollaries of the cited theorems. Their point is the *comparison*. The prior-art search was light, and some twin pairs may appear in the literature.

---

## 4. Proofs

### Theorem 1

Choose n₀ such that p is strictly increasing on [n₀, ∞) and p(n) > max p([0, n₀)) for n ≥ n₀. Then R′ = p([n₀, ∞)) differs from R by a finite set, so it is definable. Enumerate R′ as r_j = p(n₀ + j). The successor on R′,
 σ(x) = y :⟺ R′(x) ∧ R′(y) ∧ x < y ∧ ∀z ¬(R′(z) ∧ x < z < y),
is definable, with < definable in (N, +). Put D₁(x) = σ(x) − x and D_{i+1}(x) = D_i(σ(x)) − D_i(x) on R′. Then D_i(r_j) = Δ^i p(n₀ + j), where Δ is the forward difference. Δ^{d−1}p(t) = A t + B with A = d!·a_d a positive integer (a_d is the leading coefficient; the d-th difference of an integer-valued polynomial is an integer) and B ∈ Z. Hence
 x = r_j ⟺ R′(x) ∧ D_{d−1}(x) = A(n₀ + j) + B,
so the function P(j) = p(n₀ + j) is definable. Let Q(j) = Δ^{d−2}P(j) (Q = P if d = 2). This is a fixed integer combination of P(j), …, P(j + d − 2), and a quadratic polynomial α j² + β j + γ with 2α = A. Clearing denominators, s = j² is defined by one linear equation in s, j and Q(j). Finally z = xy ⟺ 2z + x² + y² = (x + y)². So × is definable and Th(N, +, ×) interprets into Th(𝒜_R).

Quantifier count: σ is Π₁ over the atoms. Every function above is obtained by composing σ a bounded number of times with linear terms. So the graph of j ↦ j² is defined by an existential formula whose matrix is a conjunction of linear atoms and Π₁ formulas, that is, a Σ₂ formula. Its complement is also Σ₂, since ¬(s = j²) ⟺ ∃s′ (s′ = j² ∧ s′ ≠ s). Replacing each multiplication atom of a Diophantine sentence turns it into a Σ₂ sentence, and Hilbert's tenth problem (DPRM) reduces to the Σ₂ theory. □

### Theorem 2

Let K ⊆ N be the halting set, with a computable injective enumeration k₀, k₁, k₂, …. Put c₀ = 1, c_{s+1} = c_s + k_s + 3 and
 A = ⋃_s [c_s, c_s + k_s + 1].
The blocks are separated by at least one missing integer, and 0 ∉ A. So the maximal runs of consecutive integers in A are exactly the blocks, of lengths k_s + 2. A is computable: to decide n ∈ A, generate c₀, c₁, … until c_s > n. Let R = {2^n : n ∈ A}. Then every consecutive ratio of R is a power of 2, so ρ₋(R) ≥ 2. A has density bounded below, so N_R(x) = Θ(log x).

For e ∈ N, let 2^i x stand for the term x + x + ⋯ + x (2^i copies), and let
 ψ_e :≡ ∃x ∃w [ w + w = x ∧ ¬R(w) ∧ R(x) ∧ R(2x) ∧ ⋯ ∧ R(2^{e+1}x) ∧ ¬R(2^{e+2}x) ].
This is existential. Suppose x, w witness ψ_e. R(x) gives x = 2^n with n ∈ A, and w + w = x forces n ≥ 1 and w = 2^{n−1}. The other conjuncts say n − 1 ∉ A, that n, …, n + e + 1 ∈ A, and that n + e + 2 ∉ A. So ψ_e holds iff A has a maximal run of length exactly e + 2. Here we use that every block starts at c_s ≥ 1, so the "n − 1 ∉ A" witness always exists. That happens iff e = k_s for some s, that is, iff e ∈ K. The map e ↦ ψ_e is computable, so K ≤_m Th_∃(𝒜_R). The upper bound Σ⁰₁ holds because R is computable. □

*Remark.* A is not "effectively sparse" in Semenov's sense, because the pattern of A is as complicated as K. Theorem 2 shows that the decidable side of any growth law needs an independent effectivity hypothesis, and that this hypothesis is doing all the work.

### Theorem 3

*Invariants.* R* has two elements in each interval [4^c, 4^{c+1}) for c ≥ 1, so N_{R*}(x) = log₂ x + O(1). Its gaps are 2^c and 4^{c+1} − 4^c − 2^c, so g_j → ∞. Its consecutive ratios are (4^c + 2^c)/4^c → 1 and 4^{c+1}/(4^c + 2^c) → 4, so ρ₋ = 1 and ρ₊ = 4.

T has N_T(x) = log₂ x + log₃ x + O(1). Gaps between two powers of the same base tend to infinity. Gaps |2^a − 3^b| tend to infinity as max(a, b) → ∞, because for each C the equation |2^a − 3^b| ≤ C has finitely many solutions (Pillai 1931; effectively by Baker's method). log 3/log 2 is irrational, so there are infinitely many pairs with 1 < 3^b/2^a < 1 + ε. No element of T lies strictly between such a pair, since another power of 2 or 3 would differ from one of them by a factor ≥ 2. Hence ρ₋(T) = 1. Every interval [2^a, 2^{a+1}] contains a power of 2 at each end, so ρ₊(T) ≤ 2.

*Decidability of R\*.* In Semenov arithmetic,
 x ∈ R* ⟺ ∃c [x = 2^{c+c}] ∨ ∃c [c ≥ 1 ∧ x = 2^{c+c} + 2^c].
So every sentence of 𝒜_{R*} translates effectively into a sentence of (N, +, 2^x), whose theory is decidable (Semenov). In particular the existential theory of 𝒜_{R*} is decidable.

*Undecidability of T.* In 𝒜_T,
 x ∈ 2^N ⟺ T(x) ∧ (x = 1 ∨ ∃y x = y + y),  x ∈ 3^N ⟺ T(x) ∧ ¬∃y x = y + y.
(Powers 3^b are odd, powers 2^a with a ≥ 1 are even, and 1 lies in both.) So 𝒜_T defines (N, +, 2^N, 3^N). 2^N is 2-recognizable, 3^N is 3-recognizable, and neither is Presburger-definable: Presburger-definable subsets of N are ultimately periodic, while these sets are infinite with unbounded gaps. 2 and 3 are multiplicatively independent. By Hieronymi–Schulz, Th(N, +, 2^N, 3^N) is undecidable, hence so is Th(𝒜_T).

*Existential theory of T.* An existential sentence of 𝒜_T translates into an existential sentence of (Z, 0, 1, <, +, 2^N, 3^N). Replace T(x) by 2^N(x) ∨ 3^N(x), and restrict the variables to x ≥ 0. If the convention there is positive powers only, add the disjunct x = 1. The existential fragment of that structure is decidable (Karimov–Luca–Nieuwveld–Ouaknine–Worrell). □

### Theorem 4

*(log x)² row.* B₂ is 2-recognizable (its representations are 1 0* 1 0*), so it is decidable. N_{B₂}(2^m) = m(m+1)/2, and ρ₋(B₂) = 1 because 2^a + 1 and 2^a + 2 are consecutive elements whose ratio tends to 1. For S, define 2^N = {x ∈ S : 3 ∤ x} and 3^N = {x ∈ S : 2 ∤ x}; divisibility by a fixed integer is Presburger-definable. Hieronymi–Schulz then gives undecidability as in Theorem 3. N_S(x) ~ (log x)²/(2 log 2 log 3), by counting lattice points in a triangle. ρ₋(S) = 1 because the numbers a log 2 + b log 3 have gaps tending to 0 as they grow. Tijdeman (Compositio Math. 1973) proved that the gaps of S tend to infinity, and B₂ has bounded gaps, so in this row the twins differ in their gap behaviour.

*√x row.* D₄ is 4-recognizable (digits in {0, 1}), so it is decidable. There are 2^m elements below 4^m, so N_{D₄}(x) = Θ(√x). Sq is covered by Theorem 1. Both have ρ₋ = 1: for D₄ take 4^m and 4^m + 1; for Sq it is clear.

*x row.* N ∖ Sq and Sq are interdefinable, and N_{N∖Sq}(x) = x − √x + O(1). The Beatty set {⌊n√2⌋} is decidable by Hieronymi 2016 / Hieronymi–Terry 2018 (quadratic irrational). □

### Lemma 5

Let L be the regular language of base-k representations of R (most significant digit first, no leading zeros), accepted by a trimmed DFA. A regular language has either polynomially bounded or exponential growth. It has polynomial growth iff it is a finite union of languages u₀ v₁* u₁ ⋯ v_t* u_t (Szilard, Yu, Zhang and Shallit, "Characterizing regular languages with polynomial densities", MFCS 1992). If N_R(x) ≥ x^ε for all large x, the number of words of length ≤ m is at least k^{εm}, so the growth is exponential.

In the exponential case some state q has two cycles labelled y and z with yz ≠ zy. If at every state all cycle labels commuted, each state's cycles would be powers of a single primitive word (Lyndon–Schützenberger). Every accepted word would then follow one of finitely many simple paths through such states, which would make L bounded and its growth polynomial.

Let u lead from the start state to q, and let w lead from q to an accepting state. For every n the words
 W_n = u (yz)^n zy w,  W′_n = u (yz)^n yz w
are accepted. They have the same length, they differ exactly in the block of length |y| + |z| immediately before w, and they are distinct. They begin with the same nonzero digit, because accepted words have no leading zeros. Their values therefore differ by |val(zy) − val(yz)|·k^{|w|}, which is a nonzero integer at most C := k^{|y|+|z|+|w|}. The values tend to infinity with n. So R contains infinitely many pairs at distance between 1 and C, and between the two members of each pair there are at most C − 1 further elements. Hence some gap ≤ C occurs infinitely often.

For a positional system with place values U₀ < U₁ < ⋯ and unique representations (Ostrowski, Pisot/Bertrand), replace C by Σ_{i < |y|+|z|+|w|} (max digit)·U_i. Distinctness of the values follows from uniqueness of representations. □

### Theorem 8 and the easy half of Conjecture 7

*(⇐)* If λ_i = γ^{p_i} for all i, then the base-γ representation of c_i λ_i^n is rep(c_i) followed by p_i n zeros. This is a regular set, and finite unions of regular sets are regular. So G is γ-recognizable and Th(N, +, G) is decidable (Büchi–Bruyère).

*(⇒ for a^N ∪ b^N)* Let a, b be multiplicatively independent and G = a^N ∪ b^N. Then
 a^N = {x ∈ G : a·x ∈ G}.
Here a·x is the term x + ⋯ + x. Indeed a^{n+1} ∈ G. If x = b^n with n ≥ 1 and a b^n ∈ G, then either a b^n = b^m, which forces a = b^{m−n} and contradicts independence, or a b^n = a^m, which forces b^n = a^{m−1} and again contradicts independence. Symmetrically b^N is definable. Both are recognizable in their own bases and not Presburger-definable, so Hieronymi–Schulz gives undecidability. □

---

## 5. Open questions

1. Conjecture 6. In particular: does Semenov arithmetic (N, +, 2^x) define a set with N_R(x) ≥ x^ε and gaps tending to infinity?
2. Conjecture 7 for unions with coefficients. Separating the progressions needs more care when two progressions of the same scale class have coefficients differing by a power of the other base.
3. The existential twin question: is there a natural pair R, R′ with the same growth invariants whose *existential* theories differ? Theorem 2 gives an artificial undecidable one. For squares, existential undecidability is conditional on Büchi's problem; see the companion package IgnitionDepthOfArithmeticExpansions.
4. Is Th(N, +, {3^n + 2^n}) decidable (single dominant root)?

## 6. Credits

All decidability and undecidability inputs are due to the cited authors: Presburger; Büchi; Bruyère, Hansel, Michaux and Villemaire; Semenov; Villemaire; Hieronymi and Schulz; Karimov, Luca, Nieuwveld, Ouaknine and Worrell; Karimov, Nieuwveld and Ouaknine; Nieuwveld; Bateman, Jockusch and Woods; Hieronymi; Hieronymi and Terry; Bruyère and Hansel; Konieczny; Bacik, Nieuwveld, Ouaknine, Vahanwala, Venkatesh and Wieser; Pillai; Baker; Tijdeman; Szilard, Yu, Zhang and Shallit. The contribution here is the refutation of the growth-type laws by natural twin pairs, the gap lemma for numeration sets, and the threshold and scale conjectures.
