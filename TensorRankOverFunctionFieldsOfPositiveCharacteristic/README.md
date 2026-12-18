# Tensor problems over function fields and in small rank: where isomorphism and rank part ways

## Headline

Fix a prime p. One fixed tensor format, one threshold r and one tensor family 𝒯(c), with entries polynomial in t and in a parameter c ∈ F_p[t], have the property that for every field k of characteristic p (F_p, its algebraic closure, F_p((s)), anything) the set {c : rank_{k(t)} 𝒯(c) ≤ r} is, away from one finite set, the same Σ⁰₁-complete set. So fixed-format rank is undecidable over k(t) uniformly in all constant fields of positive characteristic, algebraically closed ones included. In characteristic 0 the picture is the opposite one. Over C(t) and Q̄(t), tensor isomorphism and every orbit problem of a linear algebraic group are decidable (Steinberg's theorem plus Galois descent of components). Rank over C(t) is decidable if and only if Hilbert's tenth problem over C(t) is, which is a well-known open problem. In small rank: rank ≤ 3 is decidable over Q, over every number field and over F_q(t) (q odd), and so is "rank ≤ n" for concise n×n×n tensors over any field with a factoring algorithm. All of this sits next to undecidability of fixed-format rank over the same fields. For border rank over Q, the Euclidean notion equals real border rank and is decidable. The algebraic (degeneration) notion is genuinely arithmetic: the structure tensor of Q(√2) has real border rank 2 but algebraic Q-border rank 3.

Status: informal write-up for review, not independently audited. Result 1 is a corollary of the repository note ArtinSchreierH10 (Hilbert's tenth problem over k(t) in characteristic p; priority for that theorem belongs to Fehm, arXiv 2612.11560, Cor. 1.6) combined with Shitov's equivalence theorem and Demeyer's theorem; Shitov's characteristic-2 case is used as stated. Results 2–5 use classical ingredients. TI over F_q(t), F̄_p(t) and Q(t) stays open.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For each prime p there are fixed N₁,N₂,N₃,r, a tensor 𝒯 ∈ F_p[t][γ]^{N₁×N₂×N₃} and a finite set E ⊂ F_p[t] such that for every field k of characteristic p and every c ∈ F_p[t]∖E: rank_{k(t)} 𝒯(c) ≤ r ⟺ c ∈ Σ, where Σ ⊂ F_p[t] is a fixed Σ⁰₁-complete set independent of k. In particular fixed-format rank (and restriction) over k(t) is undecidable for every k of characteristic p | PROVED (uses ArtinSchreierH10, treated as established) |
| 2 | Let K be a perfect field with cd(K) ≤ 1 and a factoring algorithm (e.g. Q̄(t), or k(t) with k a computable algebraically closed field of characteristic 0). Every orbit problem of an explicit linear algebraic group over K is decidable; in particular TI, and every TI-complete problem, over K. For inputs over Q̄(t), TI over C(t) has the same answers as over Q̄(t), hence is decidable | PROVED |
| 3 | Over C(t) (entries in Z[t] or Q̄[t]): rank ≤ r is decidable ⟺ Hilbert's tenth problem over C(t) with coefficients in the same ring is decidable. Hence over C(t), "TI decidable, rank undecidable" holds if and only if H10(C(t)) is undecidable | PROVED (equivalence; the right side is a known open problem) |
| 4 | (a) Over a field F of characteristic ≠ 2 with a factoring algorithm and decidable isotropy of ternary quadratic forms (Q, number fields, F_q(t) with q odd), "rank_F T ≤ 3" is decidable for every order-3 tensor; over Q in polynomial time given an integer-factoring oracle. (b) Over any field with a factoring algorithm, "rank_F T ≤ n" for concise n×n×n tensors T is decidable | PROVED |
| 5 | Border rank over Q. (a) The Euclidean Q-border rank equals the real border rank, hence decidable. (b) Algebraic Q-border rank (by Q-rational degenerations) is Σ⁰₁, and for 2×2×2 tensors with Δ ≠ 0 it is 2 iff Δ ∈ Q^{×2}; so the structure tensor of Q(√2) has real border rank 2 and algebraic Q-border rank 3. (c) Undecidability of fixed-format algebraic Q-border rank | (a),(b) PROVED; (c) OPEN |
| 6 | Decidability of TI over F_q(t), F̄_p(t), Q(t); least undecidable threshold r over Q | OPEN |

---

## 1. Uniform undecidability of fixed-format rank over k(t) in characteristic p

### Inputs

- **(Sh) Shitov, *How hard is the tensor rank?*, arXiv 1611.01559, Theorem 2 and its proof (Definition 10, Corollary 12, Lemmas 14–16).** Let R ⊆ S be integral domains and F ⊂ R[x₁,…,x_n] a finite family. The construction gives an incomplete matrix B(F) and a tensor T(B(F)) ∈ R^{H×H×{0,…,ℓ}}, where ℓ is the number of unspecified entries of B(F), such that rank_S T(B(F)) ≤ ℓ+3 ⟺ F has a common zero in S. The tensor and ℓ do not depend on S. Shitov states this for arbitrary integral domains, with no hypothesis on the characteristic. We rely on that statement as given and did not re-verify the characteristic-2 case of Lemma 11, Step 7.
- **(AS) The repository note ArtinSchreierH10 (treated as established; priority Fehm, arXiv 2612.11560, Cor. 1.6).** For a fixed prime p, there is a positive-existential interpretation of the ring F_p[T] (with T named) in k(t) (with t named), valid for every field k of characteristic p, with these properties.
  - An element P = Σ a_i T^i is coded by L_P(t) = Σ a_i t^{p^i} ∈ F_p[t], and the code domain, equality, addition and multiplication are given by positive-existential formulas with constants from F_p(t) (Sections 3–5 of the note).
  - Every true translated instance already has witnesses over F_p(t), and a false one stays false over every k(t) (Section 5).
- **(De) Demeyer, *Recursively enumerable sets of polynomials over a finite field are Diophantine*, Invent. Math. 170 (2007).** Every r.e. subset of F_p[T] is Diophantine over F_p[T].

### Theorem 1

Fix a prime p. There are N₁,N₂,N₃, r, a tensor 𝒯 with entries in F_p[t][γ], a finite set E ⊂ F_p[t] and a Σ⁰₁-complete set Σ ⊂ F_p[t] with the following property. For every field k of characteristic p and every c ∈ F_p[t]∖E,

  rank_{k(t)} 𝒯(c) ≤ r ⟺ c ∈ Σ.

Consequently, for each such k, the set {c ∈ F_p[t] : rank_{k(t)} 𝒯(c) ≤ r} is undecidable. It is the same set for all k up to the finite set E.

### Proof

**Step 1: an undecidable set and its translation.** Let A ⊂ F_p[T] be r.e. and not recursive, for example A = {T^n : n ∈ 𝒦} with 𝒦 ⊂ N the halting set. By (De) there is P ∈ F_p[T][a, x₁,…,x_m] with a ∈ A ⟺ ∃x ∈ F_p[T]^m P(a,x) = 0.

Translate the right-hand side through (AS). For a code variable w, let Φ(w) say: "w lies in the code domain, and there are codes of x₁,…,x_m, and codes of every intermediate sum and product in a fixed evaluation scheme of P, such that the code of P(w,x) is equivalent to the code 0." Each clause is positive-existential, so Φ is a positive-existential formula with constants in F_p(t).

Over a field, a positive-existential formula is equivalent to the solvability of one finite system:
- existential quantifiers become new unknowns;
- a conjunction is a union of systems;
- a disjunction of systems {f_i} and {g_j} is the system {f_i g_j};
- denominators of constants are cleared.

So there is a finite family F⁰ ⊂ F_p[t][y, z₁,…,z_M] such that for every field k of characteristic p and every w ∈ k(t),

  k(t) ⊨ Φ(w) ⟺ F⁰(w, z) = 0 has a solution z ∈ k(t)^M.

Let Σ be the set of c ∈ F_p[t] that lie in the code domain and decode to an element of A. Decoding of an element of F_p[t] is computable. Ignore the constant term (AS, Section 4), and test the domain condition: the element must be a constant plus an F_p-combination of the t^{p^i}. So Σ is r.e., and a ↦ L_a(t) many-one reduces A to Σ. Hence Σ is Σ⁰₁-complete.

By (AS), for c ∈ F_p[t] the truth of Φ(c) in k(t) is the same for all k of characteristic p, and it holds iff c ∈ Σ. True instances have witnesses over F_p(t). False instances stay false over every k(t).

**Step 2: a formal Shitov tensor.** Put R = F_p[t] and R' = R[γ], with γ an indeterminate. Consider the family F_γ = F⁰ ∪ {y − γ} ⊂ R'[y,z]. Run Shitov's construction over the domain R'. This gives the label set Λ_formal, the set H_formal of label triples with a coordinate ±1, the polynomials ψ(u,v) = u·v ∈ R'[y,z], the incomplete matrix B_formal and the tensor 𝒯 := T(B_formal) ∈ R'^{H×H×{0,…,ℓ}}. Put r = ℓ+3.

**Step 3: specialisation (shape stabilisation).** For c ∈ R, the family F_c = F⁰ ∪ {y − c} ⊂ R[y,z] is obtained from F_γ by the ring map γ ↦ c. Let 𝒮 ⊂ R'[y,z] be the finite set

  Λ_formal ∪ {ψ(u,v) : u,v ∈ H_formal} ∪ F_γ ∪ {0, 1, −1}.

Shitov's construction for F_c is read off from the following data:
- equalities between elements of 𝒮 after specialisation;
- which ψ(u,v) are constant in (y,z);
- which ψ(u,v) coincide with members of F_c.

Each condition "f|_{γ=c} = g|_{γ=c}" or "f|_{γ=c} is constant", for f,g ∈ 𝒮, says that certain coefficients of f − g (or of f) vanish at γ = c. Each such coefficient lies in R' = R[γ]. If the formal condition fails, then some coefficient is a nonzero polynomial in γ over the integral domain R, and it has finitely many roots in R. Let E be the union of these root sets over the finitely many relevant pairs and coefficients. E is finite; we never need to compute it. For c ∉ E, every equality and constancy condition holds after specialisation iff it holds formally. So Shitov's construction applied to F_c over R gives exactly 𝒯(c), up to the fixed bijection of index sets.

**Step 4.** Let c ∈ R∖E and let k have characteristic p. Then R ⊆ k(t) are integral domains, and (Sh) with S = k(t) gives

  rank_{k(t)} 𝒯(c) ≤ r ⟺ F_c has a zero in k(t) ⟺ F⁰(c,z) = 0 is solvable in k(t) ⟺ c ∈ Σ.

The middle equivalence uses y = c. This proves the displayed equivalence.

**Undecidability.** Suppose that for some k the set {c : rank_{k(t)} 𝒯(c) ≤ r} were decidable. It differs from Σ by a subset of E, so Σ would be decidable. That is a contradiction. ∎

**Corollary 1.1 (restriction).** For the same formats, "the unit tensor ⟨r⟩ restricts to 𝒯(c) over k(t)" is undecidable for every field k of characteristic p. Proof: rank ≤ r is equivalent to restriction from ⟨r⟩. ∎

**Remark 1.2 (characteristic 0, real constant fields).** Denef (*The Diophantine problem for polynomial rings and fields of rational functions*, Trans. AMS 242, 1978) proved Hilbert's tenth problem undecidable over k(t) for every formally real field k, for example Q(t) and R(t). Shitov's Theorem 3 then makes rank over Q(t) and over R(t), for tensors with entries in Z[t], undecidable. This is a direct combination of known results, so we do not count it as ours. Getting a single fixed format needs a one-parameter universal family, as in Steps 2–3. Denef's Pell-equation interpretation provides one, with parameter values in Z[t] and Step 3 unchanged. We did not write this out.

**Remark 1.3.** Theorem 1 includes algebraically closed constant fields such as k = F̄_p. There the whole difficulty is in the transcendental t. The analogous characteristic-0 statement for C(t) is equivalent to an open problem (Result 3).

---

## 2. Orbit problems over perfect fields of cohomological dimension ≤ 1

### Setting

A field K is *computable with a factoring algorithm* if its elements can be represented, the field operations computed, and polynomials in K[x] factored into irreducibles. Examples:
- Q̄;
- k(t) for any such k (Kronecker; Fröhlich–Shepherdson, Phil. Trans. A 248, 1956);
- finite fields.

An *explicit linear algebraic group* G ⊆ GL_N over K is given by equations, together with a rational representation ρ: G → GL_m given by polynomial matrix entries. Ordinary TI in format n₁×n₂×n₃ is the case G = GL_{n₁}×GL_{n₂}×GL_{n₃} acting on K^{n₁}⊗K^{n₂}⊗K^{n₃}.

### Inputs

- **(St) Steinberg's theorem** (Serre, *Galois Cohomology*, III.2.3, Theorem 1′): if K is perfect with cd(K) ≤ 1, then H¹(K, L) = 1 for every connected linear algebraic group L over K.
- **(Ts) Tsen's theorem** (Serre, *Galois Cohomology*, II.3.3): if k is algebraically closed, then cd(k(t)) ≤ 1.
- **(CA) Constructive algebra** (Seidenberg, *Constructions in algebra*, Trans. AMS 197, 1974; Gianni–Trager–Zacharias, J. Symb. Comp. 6, 1988). Over a perfect computable field with a factoring algorithm, one can compute Gröbner bases, decide whether a variety has a K̄-point, decompose a variety into its K-irreducible components, and decide whether each is geometrically irreducible.

### Theorem 2

Let K be a perfect computable field with a factoring algorithm and cd(K) ≤ 1. Let (G,ρ) be an explicit linear algebraic group action over K. There is an algorithm which, given x,y ∈ K^m, decides whether ρ(g)x = y for some g ∈ G(K).

In particular TI over K is decidable. So is every problem shown TI-complete by Grochow–Qiao (arXiv 1907.00309), each directly as its own orbit problem. Examples:
- algebra isomorphism;
- cubic-form equivalence;
- alternating and symmetric matrix space isometry.

Fields covered include Q̄(t) and k(t) for every computable algebraically closed k of characteristic 0.

### Proof

Let Tr = {g ∈ G : ρ(g)x = y}, a closed subscheme of G defined over K by computable equations, and let H = Stab_G(x).

**(i) Geometric test.** By (CA) we can decide whether Tr(K̄) = ∅. If it is empty, answer NO.

**(ii) Structure.** Suppose Tr(K̄) ≠ ∅. The characteristic is 0, or more generally K is perfect, and we use only the reduced structure. H_red is a linear algebraic group over K, and its identity component H° is defined over K. Right multiplication makes Tr_red a right H_red-torsor. Over K̄ it equals g₀H(K̄) for any g₀ ∈ Tr(K̄). So the K̄-irreducible components of Tr_red are the finitely many cosets g₀hH°, they are pairwise disjoint, and Gal(K̄/K) permutes them because Tr is defined over K.

**(iii) Criterion: Tr(K) ≠ ∅ ⟺ some K̄-component of Tr_red is Gal(K̄/K)-stable.**
- (⇒) A point g ∈ Tr(K) is Galois-fixed, so the unique component containing it is Galois-stable.
- (⇐) Let C = g₀hH° be Galois-stable. Since K is perfect, C descends to a closed subvariety C₀ of Tr_red over K. Right multiplication by H° (defined over K) preserves C, and H°(K̄) acts simply transitively on C(K̄). So C₀ is a right H°-torsor over K. By (St), H¹(K,H°) = 1, so C₀(K) ≠ ∅. A point of C₀(K) is a point of Tr(K). □

**(iv) Algorithm.** Decompose Tr_red into K-irreducible components by (CA). A K-irreducible component W is the union of one Galois orbit of K̄-components. So W is a single Galois-stable K̄-component exactly when W is geometrically irreducible, which (CA) decides. Answer YES iff some K-irreducible component of Tr_red is geometrically irreducible. ∎

### Corollary 2.1 (C(t) with algebraic inputs)

Suppose x,y have entries in Q̄(t), and let (G,ρ) be defined over Q̄(t). Then x and y lie in one G(C(t))-orbit iff they lie in one G(Q̄(t))-orbit. Hence TI over C(t), restricted to such inputs, is decidable.

**Proof.** Put K₀ = Q̄(t) ⊂ K₁ = C(t). Both are perfect with cd ≤ 1 by (Ts). Apply the criterion (iii) to both fields. The K̄₁-components of Tr are the base changes of the K̄₀-components, since over an algebraically closed field irreducible varieties stay irreducible under field extension.

A K̄₀-component C has a minimal field of definition L ⊂ K̄₀, finite over K₀; it is generated by the coefficients of the reduced Gröbner basis of its ideal, and is unchanged by base change. C is stable under Aut(K̄₁/K₁) iff L ⊆ K₁. Now K₀ is relatively algebraically closed in K₁, because C(t) is a regular extension of Q̄(t). Hence L ⊆ K₁ iff L ⊆ K₀, which is the stability condition over K₀. So the two criteria agree, and Theorem 2 for K₀ applies. ∎

**Remark 2.2.** The proof uses three properties: perfectness (so that components descend and stabilisers are reduced), cd ≤ 1 (Steinberg), and computability. Over F̄_p(t), which is imperfect with cd 1, stabilisers can be non-smooth, and Steinberg's theorem fails for wound unipotent groups. Over Q(t) and F_q(t), cd > 1. Those cases are open (Section 6).

---

## 3. Over C(t): rank is exactly as hard as Hilbert's tenth problem

### Theorem 3

Let R be Z[t] or Q̄[t], and let S = C(t). The following are equivalent:
(a) there is an algorithm deciding, for a tensor T with entries in R and an integer r, whether rank_S T ≤ r;
(b) there is an algorithm deciding whether a finite system of polynomial equations with coefficients in R has a solution in S.

So for C(t), Theorem 2 (TI decidable) and an undecidable rank problem coexist if and only if Hilbert's tenth problem over C(t) is undecidable. That problem is a well-known open question: Kim and Roush, J. Algebra 150 (1992), proved undecidability for C(t₁,t₂), and the one-variable case is open.

### Proof

This is Shitov's Theorem 3 (arXiv 1611.01559) for the domains R ⊆ S. (b)⇒(a): rank_S T ≤ r is the solvability in S of the polynomial system Σ_{i≤r} a_i⊗b_i⊗c_i = T, whose coefficients lie in R. (a)⇒(b): use Theorem 2 of Shitov, the construction in Section 1. ∎

Read together with Theorem 1, this sharpens the contrast with characteristic p. Over k(t) with k algebraically closed, fixed-format rank is undecidable in characteristic p (Theorem 1), and its status in characteristic 0 is exactly the status of H10(C(t)).

---

## 4. Rank ≤ 3 is decidable

### Notation

T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃}. Replacing each F^{n_i} by the image of the i-th flattening (computable by linear algebra over F) gives the concise format (n₁',n₂',n₃'), and rank_F does not change. Rank is at least every flattening rank, so rank_F T ≤ r forces every n_i' ≤ r.

### Lemma 4.1 (slice criterion)

Let T be concise in F^{r}⊗F^{n₂}⊗F^{n₃}, with first side equal to r. Let L = {T(α,·,·) : α ∈ (F^r)*} ⊆ F^{n₂×n₃}, so dim L = r. Then rank_F T ≤ r ⟺ L has a basis of rank-one matrices defined over F. Equivalently, X(F) spans P(L), where X = P(L) ∩ {rank ≤ 1}.

**Proof.**
- (⇒) Write T = Σ_{i≤r} a_i⊗b_i⊗c_i. Concision in mode 1 makes (a_i) a basis of F^r. With (α_i) the dual basis, T(α_i,·,·) = b_i⊗c_i, and these r matrices span the r-dimensional space L.
- (⇐) Let R₁,…,R_r be an F-basis of L consisting of rank-one matrices. The map α ↦ T(α,·,·) is a linear bijection (F^r)* → L, so R_i = T(α_i,·,·) for a basis (α_i). Let (a_i) be the dual basis. Then T = Σ a_i⊗R_i, which has rank ≤ r. ∎

### Lemma 4.2 (2×2×2 over any field)

Every T ∈ F²⊗F²⊗F² has rank_F T ≤ 3.

**Proof.** Let A, B be the two slices in mode 1.

- If every nonzero matrix in span(A,B) is singular, change basis so that both slices have rank ≤ 1. Then the rank is ≤ 2. (If the span is 2-dimensional and every member is singular, the binary quadratic det(xA+yB) vanishes identically, and A, B themselves have rank ≤ 1.)
- Otherwise, after a basis change in mode 1, A is invertible. After acting by A⁻¹ in mode 2, T ≅ (I, M).
  - If M = λI, the rank is ≤ 2.
  - Otherwise M is cyclic, so it is similar over F to the companion matrix of x² − ax − b. Then (I, M) is the structure tensor of multiplication in F[ω] = F[x]/(x²−ax−b) with respect to the basis (1, ω). Its rank is ≤ 3 by Karatsuba's identity:

    (x₀+x₁ω)(y₀+y₁ω) = x₀y₀ + x₁y₁(b + aω) + ((x₀+x₁)(y₀+y₁) − x₀y₀ − x₁y₁)ω,

    which uses only the three products x₀y₀, x₁y₁ and (x₀+x₁)(y₀+y₁). ∎

### Theorem 4(a)

Let F have characteristic ≠ 2, a factoring algorithm, and an algorithm deciding whether a ternary quadratic form over F is isotropic. Then "rank_F T ≤ 3" is decidable for order-3 tensors over F. This covers:
- Q and every number field (Hasse–Minkowski, with local symbols computable after factoring);
- F_q(t) with q odd (Hasse–Minkowski over global function fields; local symbols computable after factoring in F_q[t]).

Over Q the algorithm runs in polynomial time given an oracle for integer factorisation.

**Proof.** Compute the concise format.
- If some side exceeds 3, the answer is NO.
- If all sides are ≤ 2, the answer is YES, by Lemma 4.2 or by matrix rank.
- Otherwise some side equals 3. Make it the first side and apply Lemma 4.1 with r = 3, so L is a 3-dimensional space of n₂×n₃ matrices with n₂,n₃ ≤ 3.
  - If n₂ = 1 or n₃ = 1, T is a matrix and the answer is YES.
  - Otherwise X ⊂ P² = P(L) is cut out by the 2×2 minors Q₁,…,Q_s of the generic element of L. These are ternary quadratic forms over F, not all zero: if all of L had rank ≤ 1, then L would lie in u⊗F^{n₃} or F^{n₂}⊗v, contradicting concision.

Let g = gcd(Q_j) ∈ F[x,y,z] and h_j = Q_j/g. Then X = V(g) ∪ Z with Z = ∩_j V(h_j). The h_j have no common factor, so Z is finite: two coprime h_j of degree ≤ 2 meet in at most 4 points, and if some h_j is constant, Z = ∅. Its F-points are computed with resultants and univariate factoring.

Classify V(g), which has deg g ∈ {0,1,2}:
- deg g = 1: an F-rational line.
- deg g = 2 and g of rank 3: a smooth conic. Isotropy is decidable. If the conic has an F-point, it is F-isomorphic to P¹. Then it has infinitely many F-points, any three of them non-collinear, so X(F) spans P² and the answer is YES. If it has no F-point, it contributes nothing.
- deg g = 2, rank 2, split over F: two F-rational lines.
- deg g = 2, rank 2, irreducible over F: two conjugate lines over a quadratic extension. Their F-points lie in the intersection point, which is Galois-fixed and so F-rational.
- deg g = 2, rank 1: g = cℓ² with ℓ defined over F (characteristic ≠ 2), so an F-rational line.

If no conic with an F-point occurs, X(F) is a finite set of F-points together with at most two F-rational lines. Whether it spans P² is decided by linear algebra.

On complexity over Q: concision is linear algebra; gcd and factoring of ternary forms and of univariate resultants take polynomial time (LLL); conic isotropy is polynomial time given the factorisation of the coefficients (Legendre, with Cremona–Rusin for explicit points). ∎

### Theorem 4(b) (rank n for concise n×n×n)

Over any computable field F with a factoring algorithm, "rank_F T ≤ n" is decidable for concise T ∈ F^n⊗F^n⊗F^n. Equivalently: T is isomorphic over F̄ to the unit tensor ⟨n⟩, and the étale algebra attached to T is split.

**Proof.** By Lemma 4.1, rank_F T ≤ n iff X(F) spans P(L) = P^{n−1}.

- If rank_{F̄} T > n, then rank_F T > n.
- If rank_{F̄} T = n, then over F̄ we have T ≅ ⟨n⟩ and L ≅ span{b_i⊗c_i}, with (b_i) and (c_i) bases. An element Σλ_i b_i⊗c_i has rank one iff exactly one λ_i ≠ 0. So X(F̄) consists of exactly n points, and X(F) spans iff all n are F-rational.

Both conditions are decidable. Compute X as a scheme and test whether it is 0-dimensional of length n with n distinct points; this is equivalent to rank_{F̄} = n by the same argument applied over F̄, since concise rank n means the r = n case of Lemma 4.1 over F̄. Then count the F-rational points by univariate factoring after a generic projection. ∎

(For n = 2 this recovers the classical criterion that a 2×2×2 tensor with Δ ≠ 0 has rank 2 iff Δ is a square, where Δ = disc det(xA+yB). For a non-split étale algebra the rank is larger; for a field extension of degree n over an infinite field it is 2n−1, by de Groote and Winograd.)

**Reading.** Over Q and over F_q(t), rank in a single fixed format is undecidable at threshold r = ℓ+3 (FixedFormatRationalTensorRankIsUndecidable; Theorem 1 above). Rank ≤ 3 is decidable over both, and so is every "rank = side" question for concise cubes. At r ≤ 3 the rank-one locus X is a configuration of points, lines and conics. Conics are the only genuinely arithmetic piece, and over global fields their arithmetic is governed by Hasse–Minkowski. Undecidability must enter at a threshold where X can carry curves of positive genus or surfaces with uncontrolled rational points.

---

## 5. Border rank over Q

### Definitions

- The *Euclidean Q-border rank* of T ∈ Q^{n₁×n₂×n₃} is the least r such that T lies in the real-topology closure of {S rational : rank_Q S ≤ r}.
- The *algebraic Q-border rank* is the least r such that there are a_i(ε), b_i(ε), c_i(ε) with entries in Q[ε, ε⁻¹] and an h ≥ 0 with Σ_{i≤r} a_i⊗b_i⊗c_i = ε^h T + O(ε^{h+1}).
- Write K = Q((ε)) and O = Q[[ε]]. Truncating Laurent series at high order shows that algebraic Q-border rank ≤ r iff there is T' ∈ O^{n₁×n₂×n₃} with T' ≡ T (mod ε) and rank_K T' ≤ r.

### Theorem 5

(a) The Euclidean Q-border rank equals the real border rank, so it is decidable (Tarski).

(b) Algebraic Q-border rank ≤ r is Σ⁰₁: enumerate h and the Laurent-polynomial decompositions.

(c) Let T ∈ Q²⊗Q²⊗Q² with Δ(T) ≠ 0. Then its algebraic Q-border rank is 2 iff Δ(T) ∈ Q^{×2}, and 3 otherwise. Its real border rank is 2 iff Δ(T) > 0.

In particular the structure tensor of Q(√2) (slices I and [[0,2],[1,0]], Δ = 8) has rank_Q = 3, algebraic Q-border rank 3, real rank 2 and real border rank 2.

### Proof

**(a)** Let φ: Q^N → Q^M, (a_i,b_i,c_i) ↦ Σ a_i⊗b_i⊗c_i, be the parametrisation of rank ≤ r. It is polynomial, hence continuous on R^N, and Q^N is dense in R^N. So the closure of φ(Q^N) contains φ(R^N), and it is contained in the closure of φ(R^N). The two closures agree. Real border rank ≤ r is a first-order sentence over R, so it is decidable.

**(b)** Immediate from the definition.

**(c)** For a 2×2×2 tensor over a field of characteristic ≠ 2, let q(x,y) = det(xA+yB) and Δ = disc q. A change of basis multiplies Δ by a nonzero square, so the square class of Δ is invariant.

First, for any such field, if Δ ≠ 0 then rank ≤ 2 iff Δ is a square:
- If rank ≤ 2, the slice span (2-dimensional, since Δ ≠ 0) is spanned by two rank-one matrices. These are two independent rational singular members of the pencil, so q has two distinct rational roots and Δ is a square.
- Conversely, two distinct rational roots give two independent rank-one members, and the slice criterion (Lemma 4.1 with r = 2) gives rank ≤ 2.

Now apply this over K. If T' ≡ T (mod ε) then Δ(T') ≡ Δ(T) (mod ε). If Δ(T) ∉ Q^{×2}, then Δ(T') is a unit of O whose residue is a non-square. By Hensel's lemma (characteristic 0), Δ(T') is not a square in K. So rank_K T' ≥ 3 for every such T', and the algebraic Q-border rank is 3 by Lemma 4.2. If Δ(T) ∈ Q^{×2}, then rank_Q T = 2 already.

Over R, the open set {Δ < 0} consists of tensors of real rank 3, so their real border rank is 3. The tensors with Δ > 0 have real rank 2. ∎

**Reading.** The Euclidean notion loses all arithmetic. The algebraic notion keeps the arithmetic of the residue field Q, but allows approximate solutions with poles. Concretely, Shitov's construction then encodes "∃z ∈ K^N with all f(z) ∈ εO", where z may have negative valuation (Section 6, question 3).

---

## What is new relative to the sources

- **Result 1.** New. It combines Shitov's Theorem 2 with ArtinSchreierH10 and Demeyer's theorem. New points are one fixed format and family with the same Σ⁰₁-complete sublevel set for every constant field of characteristic p simultaneously, algebraically closed fields included, and the shape-stabilisation argument over the domain F_p[t]. Rank over F_q(t) being undecidable for some format follows directly from Shitov's Theorem 3 together with Pheidas and Videla; the uniform fixed-format statement does not.
- **Result 2.** New as stated: decidability of TI and all orbit problems over perfect computable fields with cd ≤ 1, and over C(t) for algebraic inputs. The ingredients (Steinberg, Tsen, descent, constructive algebra) are classical.
- **Result 3.** A direct reading of Shitov's Theorem 3. New is its use to show that over C(t) the gap between isomorphism and rank is exactly the open problem H10(C(t)).
- **Result 4.** New as far as we know. It answers our own open question "is rank_Q ≤ 3 decidable" (FixedFormatRationalTensorRankIsUndecidable, open question 1), and extends it to number fields and F_q(t). Part (b) is the expected Galois-descent statement, written out.
- **Result 5.** (a) is elementary. (b) is a small new example separating algebraic Q-border rank from real border rank. It answers our open question 4 for the Euclidean definition and sharpens it for the algebraic one.

## Enumeration-only data

The program rank222.cpp (beside this report; g++ -O2 -std=c++17) enumerates all 2×2×2 tensors over F₃ and F₅ and computes exact ranks by breadth-first search over sums of rank-one tensors.

| q | tensors | rank 0 | rank 1 | rank 2 | rank 3 | rank ≥ 4 | violations of "Δ ≠ 0: rank ≤ 2 ⟺ Δ square" |
|---|---|---|---|---|---|---|---|
| 3 | 6561 | 1 | 128 | 4032 | 2400 | 0 | 0 |
| 5 | 390625 | 1 | 864 | 224640 | 165120 | 0 | 0 |

This agrees with Lemma 4.2 and with the Δ criterion used in Theorem 5(c). It is not a proof of either.

## Open questions

1. **TI over F_q(t) and Q(t).** Both fields have cd > 1, and the stabiliser torsor need not have a point even when a Galois-stable component exists. Steps (i)–(iv) of Theorem 2 still reduce the problem, in characteristic 0, to the following: decide whether a torsor under a connected reductive group over Q(t) has a rational point. Already for tori this includes norm equations N_{L/Q(t)}(z) = f, whose decidability we do not know. (For quaternion algebras, splitting over Q(t) is decidable by Faddeev's exact sequence.)
2. **TI over F̄_p(t).** Here cd = 1 but the field is imperfect, and stabilisers may be non-smooth with wound unipotent parts, where Steinberg's theorem fails. Is TI over F̄_p(t) decidable? A YES would give a field where fixed-format rank is undecidable (Theorem 1) while isomorphism is decidable, with algebraically closed constants.
3. **Algebraic Q-border rank.** Is it undecidable in a fixed format? Through Shitov's construction this asks whether approximate solvability over Q((ε)) is undecidable for systems over Z, where approximate solvability means ∃z ∈ Q((ε))^N with v(f_i(z)) > 0 for all i, and z may have poles. The natural reduction from H10(Q) needs a way to forbid escape to infinity by approximate equations.
4. **Least undecidable threshold.** Over Q and over F_q(t), what is the least r for which "rank ≤ r" is undecidable in some fixed format? We have shown r ≥ 4. Is rank_Q ≤ 4 decidable? For 3×3×3 tensors of rank 4 the decomposition variety is 2-dimensional, so rational points on surfaces enter.
5. **H10(C(t)).** By Theorem 3, the decidability of tensor rank over C(t) is equivalent to it.
