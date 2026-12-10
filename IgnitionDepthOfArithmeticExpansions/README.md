# Ignition depth of arithmetic expansions: when the existential theory and the full theory separate

**Status:** informal, not independently audited. Written proofs. Theorems 1, 2, 4, 5 and 6 are proved here from the cited classical theorems. Theorem 3 is conditional on a Büchi-type rigidity hypothesis, which is stated explicitly. For squares it follows from the Bombieri–Lang conjecture (Vojta). Conjecture 7 is a conjecture. Nothing here is Lean and nothing is computed.

## Summary

For a structure 𝒜, let Th_{Σn}(𝒜) be the set of true prenex Σ_n sentences; the matrix is quantifier-free and may contain negated atoms. Define the **ignition depth**

> ι(𝒜) = the least n such that Th_{Σn}(𝒜) is undecidable (ι = ∞ if Th(𝒜) is decidable).

Th_{Σ1} is the existential theory. The question "when does the ∃-theory stay decidable while the full theory does not" becomes the question "when is ι ≥ 2". This package proves a *germ law* that bounds ι from above. It explains why every classical full-theory ignition over quantifier-free atoms happens at depth ≤ 2. It identifies depth 1 with a Diophantine *rigidity* statement. It then refutes the naive version of the extremal mechanism with a natural example.

1. **Germ law** (Theorem 1). If an expansion of (N, +) or (Z, +) has a *quadratic germ* (a function agreeing with a polynomial of degree ≥ 2 on an infinite arithmetic progression) whose graph is Σ_k-definable, then ι ≤ k.
2. **Extremal operators sit at depth 2** (Theorem 2). Successors in a set, least common multiples and nearest elements are Π₁ over their atoms. So ι(N, +, |) = 2, using Bel'tyukov–Lipshitz for the lower bound. Also ι(N, +, p(N)) ≤ 2 for every polynomial set of degree ≥ 2.
3. **Depth 1 is rigidity** (Theorem 3). If a Büchi-type rigidity statement holds for p, then ι(N, +, p(N)) = 1. For squares this is Büchi's observation, and it holds under Bombieri–Lang by Vojta.
4. **Corollary** (Theorem 4). No existential formula of (N, +, |) defines lcm, or any function that agrees with a polynomial of degree ≥ 2 on an infinite arithmetic progression.
5. **Rank one** (Theorem 5). The Boolean group semiring 𝔹[Z] = (finite subsets of Z, ∪, Minkowski +) positive-existentially interprets (Z, +, |, <), with Δ₁ atoms. Its full first-order theory is therefore undecidable and ι(𝔹[Z]) ≤ 3. The open rank-one cases of the Manin programme are purely existential questions.
6. **The extremal mechanism is not the only one** (Theorem 6). In (N, +, 2^N ∪ 3^N) the successor and the nearest-power operators are existentially definable with existentially definable complements. Yet ι ∈ {2, 3}: the ∃-theory is decidable (Karimov–Luca–Nieuwveld–Ouaknine–Worrell) and the full theory is not (Hieronymi–Schulz).
7. **Depth trichotomy conjecture** (Conjecture 7). For natural expansions of (N, +) by finitely many relations, ι ∈ {1, 2, ∞}. In particular, Th_{Σ2}(N, +, 2^N, 3^N) should already be undecidable.

---

## 1. Definitions

All structures are expansions of (N, +) or (Z, +), possibly interpreted in other structures. Over N, the order x ≤ y ⟺ ∃z (x + z = y) and its negation are existential, and fixed congruences are existential.

A **quadratic germ** of 𝒜 is a function g, definable in 𝒜, whose domain contains an infinite arithmetic progression {a m + b : m ∈ N} (a ≥ 1), such that m ↦ g(a m + b) is a polynomial in m of degree ≥ 2. Its **depth** is the least k such that the graph of g is Σ_k-definable. For k ≥ 1 the complement of a Σ_k function graph is again Σ_k, via ¬(g(x) = y) ⟺ ∃y′ (g(x) = y′ ∧ y′ ≠ y).

An **extremal operator** over a definable relation is a function of one of the following forms:
- the successor σ_R(x) = min{y ∈ R : y > x};
- the least common multiple for a definable divisibility-type preorder;
- the nearest element of R above x.

## 2. Results

**Theorem 1 (germ law).** If 𝒜 has a quadratic germ of depth k ≥ 1, then the graph of multiplication is Σ_k-definable (with Σ_k complement), and Th_{Σk}(𝒜) is Σ⁰₁-hard. So ι(𝒜) ≤ k.

**Theorem 2 (extremal operators sit at depth 2).**
- (a) In (N, +, |), lcm is Π₁. It yields a quadratic germ x ↦ x(x + 1) of depth 2, so ι(N, +, |) ≤ 2. With Bel'tyukov (1976) and Lipshitz (1978), ι(N, +, |) = 2.
- (b) For R = p(N), p integer-valued of degree ≥ 2, the successor σ_R is Π₁ and yields a germ of depth 2. So ι(N, +, R) ≤ 2.

**Theorem 3 (rigidity gives depth 1).** Let p be as in (b), with d = deg p, and let A = d!·(leading coefficient) and B be defined by Δ^{d−1}p(t) = A t + B. Consider the hypothesis:

> **Büchi_p.** There is M > d such that, with finitely many exceptions, every tuple (y₁, …, y_M) ∈ p(N)^M with Δ^d y_i = A for 1 ≤ i ≤ M − d has the form y_i = p(n + i) for some n ∈ Z.

Under Büchi_p the graph of m ↦ p(m) on N is positive-existentially definable in (N, +, p(N)). Hence the positive-existential theory is Σ⁰₁-complete and ι(N, +, p(N)) = 1.

- For p(t) = t² the hypothesis is Büchi's problem, written in terms of the values y_i = x_i², which absorb the signs. Büchi's motivation was exactly this consequence (reported by Lipshitz 1990). Vojta (*Diagonal quadratic forms and Hilbert's tenth problem*, Contemp. Math. 270, 2000) proved that the Bombieri–Lang conjecture implies a positive answer.
- For p(t) = t^k the hypothesis is Hensley's k-th power version (Pasten, Pheidas and Vidaux, survey on Büchi's problem, Zap. Nauchn. Sem. POMI 377, 2010).

**Theorem 4 (lcm is not existential).** No existential formula of (N, +, |) defines the graph of lcm. More generally, no existential formula defines a function whose restriction to an infinite arithmetic progression is a polynomial of degree ≥ 2. The same holds for (N, S, |).

**Theorem 5 (rank one).** Let 𝔹[Z] be the set of nonempty finite subsets of Z with union, Minkowski sum and the constants {0} and {1}. Then:
- (a) the singletons form a positive-existentially definable set, whose complement is also p.e.-definable. Under Minkowski sum they are a copy of (Z, +). On it, divisibility, strict order and their negations are positive-existentially definable;
- (b) the full first-order theory of 𝔹[Z] interprets (Z, +, ×), so it is undecidable;
- (c) ι(𝔹[Z]) ≤ 3.

More generally, every structure that interprets (Z, +, |) on a definable domain has undecidable full theory (J. Robinson). If the interpretation is positive-existential with Δ₁ atoms, its ignition depth is at most 3. So every open rank-one case that arises through cyclic membership (which equals divisibility at rank one) is an open question about Σ₁ or Σ₂ only.

**Theorem 6 (a separation without an extremal obstruction).** Let T = 2^N ∪ 3^N. In 𝒜_T = (N, +, T):
- (a) 2^N, 3^N, the nearest-power functions ν₂, ν₃ and the successor σ_T all have existential definitions with existential complements;
- (b) Th_{Σ1}(𝒜_T) is decidable, but Th(𝒜_T) is undecidable, and ι(𝒜_T) ∈ {2, 3}.
So adding σ_T does not change the existential theory, and the separation cannot be blamed on a missing existential extremal operator.

**Conjecture 7 (depth trichotomy).** If 𝒜 is an expansion of (N, +) by finitely many relations with an explicit arithmetic description, then ι(𝒜) ∈ {1, 2, ∞}. It predicts that Th_{Σ2}(N, +, 2^N, 3^N) is undecidable, improving the two-alternation proof of Karimov–Luca–Nieuwveld–Ouaknine–Worrell by one alternation.

*Status: conjecture.* Evidence is the table in §3, where every computed value is 1, 2 or ∞. Artificial computable expansions can presumably realise other depths, which is why naturality appears in the statement.

---

## 3. Instance table: ignition depths

| structure | ι | source and how it is an instance |
|---|---|---|
| (N, +); (N, ×); (R, +, ×); (N, +, V_k); (N, +, 2^x) | ∞ | Presburger; Skolem; Tarski; Büchi–Bruyère; Semenov |
| (N, +, ×), (Z, +, ×) | 1 | DPRM: the germ x ↦ x² is atomic |
| (N, ×, 2^x) | 1 | x + y = z ⟺ 2^x·2^y = 2^z, so (N, +, ×) is p.e.; an elementary observation |
| (Q, +, ×) | 1 | Z is Diophantine in Q (2612.08971). Unconditionally ≤ 2 from Koenigsmann's universal definition of Z in Q (Ann. of Math. 183, 2016); J. Robinson 1949 gave the first definition. |
| (Z², +, C), C = cyclic membership with variable generator | 1 | Read-out ignition package 2eb5f05, Theorem 1(d): germ of depth 1 |
| 𝔹[G], G torsion-free of rank ≥ 2; Clifford gluing of rank ≥ 2 | 1 | c817a36, 5840f41: they p.e.-interpret (Z², +, C) |
| (N, +, |), (Z, +, |) = rank-one (Z, +, C) | 2 | Bel'tyukov 1976, Lipshitz 1978 (Σ₁ decidable); J. Robinson's lcm gives Σ₂ (Theorem 2a). This is the "rank-one ceiling" of 2eb5f05. |
| (N, S, |) | ≥ 2, finite | Σ₁ is a fragment of Σ₁(N, +, |); J. Robinson 1949 defines + and × |
| (N, +, Sq) | 1 under Bombieri–Lang; ≤ 2 unconditionally | Theorems 2b and 3; Büchi, Vojta |
| (N, +, p(N)), deg p ≥ 2 | ≤ 2; 1 under Büchi_p | Theorems 2b and 3 |
| (N, +, 2^N, 3^N), (N, +, 2^N ∪ 3^N) | 2 or 3 | KLNOW 2407.05191 (Σ₁ decidable; undecidable with two alternations); Hieronymi–Schulz 2110.11858; Theorem 6 |
| (N, +, P), P = primes | finite; Σ₁ open | Nieuwveld 2611.32977 (undecidable unconditionally); BJW 1993 under Dickson. An algorithm for Σ₁ would decide, for each c, whether a twin-prime pair exceeds c. |
| (N, +, V_k, V_l), k, l independent | finite; Σ₁ open | Villemaire 1992 |
| 𝔹[Z] | ≤ 3; Σ₁ open | Theorem 5 (new); c817a36 left the existential question open |
| a base k with transmission ≡_m Th_∃⁰(k) | 1 or as for the base | Closing-algebra and transmission packages 33720e7, 0eeaddc: the wall is the base's ∃⁰-theory, i.e. depth-1 data |

New here: the ignition-depth formulation, Theorems 1, 2, 4, 5 and 6, Theorem 3 for general p (the squares case is Büchi's), and Conjecture 7. Theorem 4 is an immediate corollary of Lipshitz's theorem. We have not seen it stated, but it is surely known to experts. The prior-art search was light.

---

## 4. Proofs

### Theorem 1

Let g be the germ, with h(m) = g(a m + b) = c_e m^e + ⋯ a polynomial of degree e ≥ 2 on N. Write Δ for the forward difference in m. Then Δ^{e−2}h(m) = α m² + β m + γ, with 2α = e!·c_e a nonzero integer. Δ^{e−2}h(m) is a fixed integer combination of h(m), …, h(m + e − 2), that is, of g at the points a(m + i) + b, which are Presburger terms in m. So
 s = m² ⟺ ∃v₀ … ∃v_{e−2} [ ⋀_i v_i = g(a(m + i) + b) ∧ L·Σ_i c′_i v_i = L·α s + L·β m + L·γ ],
where the c′_i are the binomial coefficients with signs and L clears denominators. This is Σ_k, since a block of existential quantifiers in front of a conjunction of Σ_k formulas is Σ_k. Then z = x·y ⟺ (x + y)² = x² + y² + 2z is Σ_k. Over Z use x² = (−x)². The complement of each graph is Σ_k by the remark in §1. Translating a Diophantine sentence ∃x̄ P(x̄) = Q(x̄) into 𝒜, by introducing one variable per subterm and replacing each multiplication atom, yields a Σ_k sentence. DPRM gives Σ⁰₁-hardness. □

### Theorem 2

(a) For x, y ≥ 1,
 lcm(x, y) = w ⟺ x | w ∧ y | w ∧ ∀v (x | v ∧ y | v → w | v),
which is Π₁ over the atoms of (N, +, |). Since lcm(x, x + 1) = x(x + 1), the germ G(x) = x(x + 1) has graph
 G(x) = w ⟺ x | w ∧ (x + 1) | w ∧ ∀v (x | v ∧ (x + 1) | v → w | v)
(and G(0) = 0), which is Π₁ ⊆ Σ₂. By Theorem 1, ι ≤ 2. The existential theory is decidable (Bel'tyukov over N; Lipshitz over Z, including negated divisibility atoms), so ι = 2.

(b) The successor σ_R(x) = y ⟺ R(x) ∧ R(y) ∧ x < y ∧ ∀z ¬(R(z) ∧ x < z < y) is Π₁. The construction in Theorem 1 of the companion package GrowthAndGapsDoNotDecidePresburgerExpansions defines m ↦ p(n₀ + m) by an existential formula over finitely many σ-atoms and linear atoms. That is a germ of depth 2. □

### Theorem 3

Write Δ^d y_i for the d-th forward difference of the tuple at i; it is a fixed integer combination of y_i, …, y_{i+d}. Let E be the finite exceptional set of tuples. Consider
 Φ(s, m) :≡ ∃y₁ … ∃y_M [ ⋀_{i ≤ M} R(y_i) ∧ ⋀_{i ≤ M−d} Δ^d y_i = A ∧ y₁ = s ∧ Δ^{d−1} y₁ = A m + B ∧ ⋀_{e ∈ E} (ȳ ≠ e) ],
where each ȳ ≠ e is a finite disjunction of inequalities. This is existential. In the case without exceptions it is positive-existential, and after the case split on the inequalities it is p.e. with order.

- *If s = p(m) with m ∈ N*, take y_i = p(m − 1 + i). These lie in p(N), they satisfy Δ^d y_i = A because Δ^d p = A, and Δ^{d−1}y₁ = Δ^{d−1}p(m) = A m + B. Take E to be exactly the set of non-trivial tuples, meaning tuples not of the form (p(n + i))_i. It is finite by Büchi_p, and excluding it never removes a trivial tuple.
- *Conversely*, if Φ(s, m) holds, Büchi_p gives y_i = p(n + i) for some n ∈ Z. Then A m + B = Δ^{d−1}p(n + 1) = A(n + 1) + B, so m = n + 1, and s = y₁ = p(m).

So Φ defines the graph of p on N, which is a germ of depth 1. Theorem 1 finishes the proof. The positive-existential form gives Σ⁰₁-completeness of the p.e. theory, since the structure is computable.

For squares: if the x_i are integers with x_{i+2}² − 2x_{i+1}² + x_i² = 2, then the values y_i = x_i² satisfy Δ² y_i = 2 = A. "Trivial" means x_i = ±(n + i), which in values means y_i = (n + i)². □

### Theorem 4

Suppose an existential formula of (N, +, |) defined lcm. Then G(x) = x(x + 1) = lcm(x, x + 1) would be a germ of depth 1, and by Theorem 1 the existential theory of (N, +, |) would be undecidable. This contradicts Bel'tyukov–Lipshitz. The general statement is the same argument applied to Theorem 1 directly. For (N, S, |), note that its existential formulas are existential formulas of (N, +, |). □

### Theorem 5

Work with singletons, written as integers.

*Singletons.* X is a singleton ⟺ ∃Y (X + Y = {0}), because |X + Y| ≥ |X| + |Y| − 1 for finite nonempty sets of integers. X is not a singleton ⟺ ∃a ∃b (a, b singletons ∧ a ≠ b ∧ (a ∪ b) ∪ X = X). Inequality of singletons is handled below. {a} + {b} = {a + b}, and −a is the Y with a + Y = {0}.

*Progression lemma.* For singletons d ≥ 1 and b, and a finite nonempty Y,
 Y + ({0} ∪ {d}) = Y ∪ {b} and Y + ({0} ∪ {−d}) = Y ∪ {−d}
hold iff Y = {0, d, 2d, …, b − d} and b is a positive multiple of d.

*Proof.* The first equation says Y + d ⊆ Y ∪ {b}. Since max Y + d ∉ Y, we get b = max Y + d, and every other y ∈ Y has y + d ∈ Y. Following y, y + d, y + 2d, … inside the finite set Y, the chain must end at max Y. So every element of Y is congruent to max Y mod d and Y is an unbroken progression {min Y, min Y + d, …, max Y}. The second equation says Y − d ⊆ Y ∪ {−d}. Since min Y − d ∉ Y, we get min Y = 0. Conversely the progression satisfies both equations. □

Write Mult(d, b) for the existential statement "∃Y (both equations)". Then:
- b ≥ 1 ⟺ Mult(1, b);
- a < b ⟺ ∃c (c ≥ 1 ∧ a + c = b);
- a ≠ b ⟺ a < b ∨ b < a;
- d | b ⟺ b = 0 ∨ ⋁_{ε, η ∈ {±1}} (εd ≥ 1 ∧ ηb ≥ 1 ∧ Mult(εd, ηb));
- ¬(d | b) ⟺ ⋁_{ε ∈ {±1}} (εd ≥ 1 ∧ ∃r (r ≥ 1 ∧ r < εd ∧ d | (b − r))), by division with remainder.

All of these are positive-existential, because disjunctions inside an existential formula are allowed. This proves (a).

(b) In the interpreted (Z, +, |), J. Robinson's definition (§2a, relativised to x ≥ 0, which is p.e. by (a)) gives × on N, and then on Z by signs. So the full theory of 𝔹[Z] interprets Th(Z, +, ×).

(c) Translate a Σ₂ sentence of (N, +, |) that encodes a Diophantine problem, as in Theorem 2(a), into 𝔹[Z]. Each atom and each negated atom becomes a Σ₁ formula. The innermost universal block then absorbs these Σ₁ formulas as one extra existential block, giving a Σ₃ sentence. Quantifiers over integers become quantifiers over singletons, and the singleton predicate is Σ₁ in positive and negative form. Hence Th_{Σ3}(𝔹[Z]) is undecidable. □

### Theorem 6

(a) Over N, x ∈ 2^N ⟺ T(x) ∧ (x = 1 ∨ ∃y x = y + y), and x ∉ 2^N ⟺ ¬T(x) ∨ (x ≠ 1 ∧ ∃y x = y + y + 1). Both are existential, and similarly for 3^N (odd elements of T together with 1). For x ≥ 1,
 ν₂(x) = y ⟺ y ∈ 2^N ∧ x ≤ y ∧ y < x + x,
because y/2 < x ≤ y pins down the unique power of 2 in [x, 2x). Likewise ν₃(x) = y ⟺ y ∈ 3^N ∧ x ≤ y < 3x. Then σ_T(x) = min(ν₂(x + 1), ν₃(x + 1)), which is existential with existential complement (functions). So (𝒜_T, ν₂, ν₃, σ_T) has the same existential theory as 𝒜_T, up to effective translation.

(b) Th_{Σ1}(𝒜_T) is decidable by Karimov–Luca–Nieuwveld–Ouaknine–Worrell. The translation is as in the companion package: variables are restricted to x ≥ 0, and T(x) is replaced by a disjunction. Th(𝒜_T) is undecidable by Hieronymi–Schulz, since 2^N and 3^N are definable. KLNOW report a proof of undecidability by sentences with two quantifier alternations. Our definitions of 2^N and 3^N are Δ₁, so those sentences translate without raising the alternation count beyond Σ₃/Π₃. Hence ι(𝒜_T) ≤ 3. We rely on their reported alternation count and have not checked the exact prefix. □

---

## 5. How the pieces fit

- **Depth 1** needs an existential quadratic germ, or some other existential interpretation of arithmetic. The known natural sources are atomic multiplication (rings), an existential read-out gadget (cyclic membership at rank ≥ 2, Minkowski sums at rank ≥ 2), an exponential homomorphism (N, ×, 2^x), and rigidity theorems (Büchi-type, conditional).
- **Depth 2** is where extremal operators live. lcm and the successor in a set are Π₁. Whenever multiplication comes from an extremal operator over quantifier-free atoms and the existential theory is decidable, ι = 2.
- **Depth ≥ 2 without an extremal obstruction** happens for two independent exponential scales (Theorem 6). There the undecidability is a density phenomenon (Kronecker), and it uses alternation in an essential way. Conjecture 7 says it still costs only one alternation.
- **Rank one** (Theorem 5) is the place where a structure contains exactly (Z, +, |) and nothing visibly more. There the full theory always ignites and only depths 1 and 2 are in doubt.

## 6. Open questions

1. Conjecture 7, and specifically ι(N, +, 2^N, 3^N) = 2?
2. An unconditional proof of ι(N, +, Sq) = 1, that is, existential undecidability of Presburger arithmetic with a squares predicate, equivalently of systems of diagonal quadratic equations. Over Z this is open, and it follows from Bombieri–Lang via Büchi and Vojta.
3. ι(𝔹[Z]): is it 1, 2 or 3? Value 1 would settle the open rank-one case of the Boolean group semiring.
4. Th_{Σ1}(N, +, V_2, V_3) and Th_{Σ1}(N, +, P): decidable?

## 7. Credits

Bel'tyukov; Lipshitz; Lechner, Ouaknine and Worrell (the existential theory of (Z, <, +, |) is in NEXPTIME); J. Robinson; Davis, Putnam, Robinson and Matiyasevich; Büchi; Vojta; Pasten, Pheidas and Vidaux; Koenigsmann; Hieronymi and Schulz; Karimov, Luca, Nieuwveld, Ouaknine and Worrell; Nieuwveld; Bateman, Jockusch and Woods; Villemaire; Presburger; Skolem; Tarski; Semenov; Bruyère, Hansel, Michaux and Villemaire. The contribution here is the depth formulation, the germ law, the rank-one theorem for 𝔹[Z], the extremal-free separation and the trichotomy conjecture.
