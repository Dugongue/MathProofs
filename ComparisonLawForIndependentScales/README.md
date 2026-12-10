# The comparison law for independent scales

**Status:** informal, not independently audited. Theorems 1 and 2 and their corollaries are proved here. Theorem 3 is an assembly of published theorems, credited row by row. Conjectures 1–4 are conjectures, with the evidence stated. Novelty is marked in the instance table.

## 0. The law in one paragraph

A **scale** is an infinite cyclic structure that an operation lays inside a tame ambient structure: an additive group αZ, a multiplicative group α^Z, Büchi's V_k, or the orbit of an iterated map. One scale alone is inert in characteristic 0 (companion package DiscreteTrapLaw, Theorem D). Two independent scales ignite the full theory **exactly when the ambient can compare them**, that is, when it defines the map sending each element of one scale to its neighbour in the other. Comparison comes from an order (N, R) or from a valuation that reads both scales discretely (Q_p with both scales of positive valuation). There is one exception: in a purely additive ordered ambient a quadratic ratio makes the comparison map automatic (Ostrowski numeration), and the theory stays decidable. Multiplication removes that exception. A definable logarithm on the domain of a scale is a third route: it turns a multiplicative scale into an additive trap outright. Comparison is a quantifier-alternation phenomenon. Every proved existential fragment with two scales is decidable, whereas an additive trap ignites existentially. The sharpest instance is new: the *same* subset Γ = γ^Z of C is stable and decidable in the complex field but defines Z in the real field on R², because complex conjugation supplies the comparison.

## 1. Definitions

Let 𝔄 be a tame ambient structure (Presburger N, (R, <, +), the real or complex field, Q_p) and let S, T be definable scales.

- S and T are **independent** if no nonzero powers or multiples coincide: S ∩ T is trivial and S, T generate a group of rank 2.
- The pair is **comparable** in 𝔄 if 𝔄 ∪ {S, T} defines a map c : T → S with finite fibres. In an ordered ambient the canonical choice is c(t) = max{s ∈ S : s ≤ t}. In a valued ambient it is c(t) = the s with v(s) = v(t), when both scales have positive valuation.
- The **comparison word** of the pair is the sequence that c induces on exponents. For αZ against Z it is n ↦ ⌊nα⌋. It is **automatic** if it is recognised by a finite automaton in a suitable numeration. For n ↦ ⌊nα⌋ this happens for Ostrowski numeration exactly when the continued fraction of α is eventually periodic, that is, when α is a quadratic irrational (Lagrange).

## 2. Theorem 1: the spiral, one set in two fields

Let γ ∈ C^× with |γ| ≠ 1 and Γ = γ^Z. Identify C with R², so that Γ is also a subset of R².

**Theorem 1.**
- (a) The complex structure (C, +, ·, Γ) is stable. It defines no infinite discrete subset of R and no additive trap. If γ is transcendental, all these structures are isomorphic and their common theory is decidable.
- (b) The real structure (R, +, ·, Γ) (Γ ⊆ R²) defines Z if and only if arg γ ∉ πQ. If arg γ ∈ πQ it is interdefinable, over the parameter γ, with (R, +, ·, λ^Z) for λ = γ^q, where q is the least positive integer with γ^q ∈ R_{>0}. That structure is tame and decidable for computable λ (van den Dries 1985).

*Proof.* (a) Every finitely generated subgroup of C^× has the Mann property (van der Poorten–Schlickewei 1982; Evertse 1984; Laurent 1984). By van den Dries–Günaydın (Proc. LMS 93, 2006) the pair (C, G) for a Mann group G is tame: every definable set is a Boolean combination of sets ∃g ∈ G^m φ(x, g) with φ a field formula, the induced structure on G is that of the abelian group (with constants), and the theory of the pair is stable. A stable structure defines no infinite linear order, so it defines neither an infinite discrete subset of R with its order nor an infinite finitely generated ring (each such ring interprets (N, <)). If γ and δ are transcendental, some field automorphism σ of C has σ(γ) = δ. Then σ(γ^Z) = δ^Z, so the structures are isomorphic. For transcendental γ no nontrivial linear relation Σ a_i γ^{n_i} = 1 with rational a_i holds, because it would make γ algebraic. The Mann data in the van den Dries–Günaydın axiomatisation are therefore empty and the axioms form a computable set. As we read their axiomatisation, the theory is decidable.

(b) Suppose θ = arg γ ∉ πQ. Assume |γ| > 1 (otherwise replace γ by γ^{-1}). Let D = {|g| : g ∈ Γ, |g| ≥ 1} = {|γ|^n : n ≥ 0}. It is closed and discrete in R and definable, since |·| is semialgebraic on R². On D define f(r) = Re(g)/r, where g is the unique element of Γ with |g| = r. Then f(|γ|^n) = cos(nθ). Because θ/π is irrational, nθ mod 2π is dense in the circle, so f(D) is dense in [−1, 1]. Hieronymi's theorem (PAMS 138, 2010) says that if D is closed and discrete and f(D) is somewhere dense, then (R, +, ·, f) defines Z. Since f is definable from Γ, so is Z.

Now suppose θ ∈ πQ. The set {n : γ^n ∈ R_{>0}} is a nonzero subgroup qZ, so Γ ∩ R_{>0} = λ^Z and Γ = ⋃_{0 ≤ j < q} γ^j λ^Z. Each side is definable from the other with the parameter γ. ∎

*Remark.* Part (b) is a special case of the Hieronymi–Walsberg–Xu dichotomy for discrete subgroups of GL_n(C) (arXiv:1809.02273); we give the direct argument. The point of Theorem 1 is the contrast. The angle sequence nθ mod 2π is a *hidden second scale* (Z against 2πZ, ratio 2π/θ). The complex field cannot compare it with the modulus scale, because it defines neither modulus nor argument. The real field can, because Re and |·| are semialgebraic.

## 3. Theorem 2: a logarithm on the scale turns it additive

**Theorem 2 (log conversion).** Let 𝔐 expand a field K of characteristic 0 and define a multiplicative trap G ≤ K^× together with a map L, defined on a set containing G, such that L restricted to G is a homomorphism to (K, +) with infinite image. Then L(G) is an additive trap, and by DiscreteTrapLaw Theorem A, Th(𝔐) is undecidable.

*Proof.* L(G) is a homomorphic image of a finitely generated group, so it is finitely generated. It is infinite by hypothesis, and definable as {L(g) : g ∈ G}. ∎

**Corollary 2.1 (R).** (R, +, ·, exp, 2^Z) defines Z = {log x / log 2 : x ∈ 2^Z}. Yet R_exp is o-minimal (Wilkie 1996) and (R, +, ·, 2^Z) is decidable (van den Dries 1985). By contrast, (R_an, 2^Z), with only *restricted* analytic functions, gets no conversion, because 2^Z is unbounded and restricted log only sees finitely many of its points.

**Corollary 2.2 (Q_p, new as stated).** Let p be odd and u ∈ 1 + pZ_p not a root of unity. Let Q_p^an be the Denef–van den Dries expansion by restricted analytic functions on Z_p^n.
- (i) (Q_p^an, u^Z) is undecidable and defines the additive trap Z·log u. In particular this holds for u = 1 + p, although (Q_p, (1+p)^Z) is decidable (Mariaule, JSL 2017) and Q_p^an is P-minimal and model complete (Denef–van den Dries 1988).
- (ii) Let γ = p·u. Then (Q_p^an, p^Z, γ^Z) defines Z ⊆ Q_p.

*Proof.* The series log(1 + px) = Σ_{k≥1} (−1)^{k+1} p^k x^k / k has coefficients of valuation k − v_p(k) ≥ 1 tending to ∞. It is therefore a restricted analytic function on Z_p, and log w = log(1 + p·(w − 1)/p) is definable on 1 + pZ_p ⊇ u^Z. It is a homomorphism there, injective because 1 + pZ_p is torsion-free for odd p, so log(u^Z) = Z·log u is infinite. Theorem 2 gives (i). For (ii), u^Z = {y/x : x ∈ p^Z, y ∈ γ^Z, v(x) = v(y)}, because v(γ^n) = n = v(p^n) and γ^n/p^n = u^n. Then Z = {log w / log u : w ∈ u^Z}. ∎

So in Q_p a *dense* scale can be converted by a restricted function, because it lives in a compact domain. In R only an unrestricted logarithm converts, because discrete scales there are unbounded. This is the p-adic face of the trap law: compactness of the scale's domain decides which tame expansions can convert it.

## 4. Theorem 3: the comparison law, assembled

**Theorem 3 (comparison law; every clause a published theorem or Theorem 1–2).**

1. *Incomparable pairs do not interpret arithmetic.*
   - Complex field, one Mann group of any rank: (C, G) is stable (van den Dries–Günaydın).
   - Q_p with α or β of valuation 0: (Q_p, α^Z, β^Z) does not interpret Peano arithmetic, and it is decidable iff (Q_p, α^Z β^Z) is (Mariaule, arXiv:1905.11146).
   - Complex spiral: Theorem 1(a).
2. *Comparable independent pairs ignite the full theory, unless the comparison word is automatic.*
   - N: (N, +, V_k, V_l) for multiplicatively independent k, l (Villemaire 1992), and (N, +, k^N, l^N) (Hieronymi–Schulz, arXiv:2110.11858). For dependent k, l the pair collapses to one scale and is decidable (Büchi; Cobham–Semenov).
   - R: (R, +, ·, α^Z, β^Z) defines Z when log_α β ∉ Q (Hieronymi 2010). The real spiral is Theorem 1(b).
   - (R, <, +): (R, <, +, Z, αZ) is decidable iff α is quadratic (Hieronymi, JSL 2016, arXiv:1407.7002), and it is undecidable for non-quadratic α. The quadratic case is the automatic exception.
   - Q_p: (Q_p, α^Z, β^Z) interprets Peano arithmetic when both have positive valuation (Mariaule, arXiv:1905.11146). Theorem 2.2(ii) is the analytic version for arbitrary γ = pu.
3. *Three comparable independent scales leave no exception.* (R, <, +, Z, aZ, bZ) defines multiplication on R when 1, a, b are Q-linearly independent (Hieronymi 2016).
4. *Multiplication kills the automatic exception.* In the real field two multiplicative scales with log_α β a quadratic irrational still define Z (clause 2, R). In N the exception never arises for integer bases, because log_l k is then rational or transcendental (Gelfond–Schneider: if it were algebraic irrational, k = l^{log_l k} would be transcendental).
5. *Existential fragments do not see two scales.* ∃(Z, <, +, α^N, β^N) is decidable for all integers α, β > 1 (Karimov–Luca–Nieuwveld–Ouaknine–Worrell, arXiv:2407.05191). ∃(N, +, V_α, V_β) is decidable for coprime α, β (Nieuwveld, arXiv:2608.24410). Both full theories are undecidable. By contrast, an existentially definable additive trap ignites the existential theory (DiscreteTrapLaw, Theorem A(2)).

**Why comparison and automaticity are the right invariants (proof sketch of the mechanism, not a uniform theorem).** If c is definable and the comparison word w(n) = ⌊nα⌋ is available, then the structure defines the Beatty sequence of α on the exponent set. With + this gives the Sturmian word of α. When α is quadratic, the Ostrowski representation turns the Sturmian word, addition and comparison into automatic relations. The structure then embeds in an automatic structure, which is decidable (this is the route of Hieronymi 2016). When α is not quadratic, the partial quotients are not eventually periodic. Unbounded or aperiodic partial quotients let quantifier alternation code arbitrary finite sets of integers, and then multiplication. Hieronymi 2016 and Hieronymi–Schulz carry this out in their settings. An existential formula can only assert finitely many approximations at once. This is why clause 5 holds, and why we expect it to hold generally (Conjecture 2).

## 5. Instance table

| # | Known result | How it is a case of the law | Novelty |
|---|---|---|---|
| 1 | Presburger; Büchi (N, +, V_k) decidable | one scale | classical |
| 2 | Cobham–Semenov: sets recognisable in two independent bases are Presburger | independent scales share no common structure | classical |
| 3 | Villemaire 1992: (N, +, V_k, V_l) undecidable | comparable independent pair | classical |
| 4 | Hieronymi–Schulz 2022: (N, +, k^N, l^N) undecidable | comparable pair; integer log-ratio never quadratic | classical |
| 5 | Karimov et al. 2024; Nieuwveld 2026: the ∃-fragments are decidable | clause 5 | recent |
| 6 | van den Dries 1985: (R, +, ·, 2^Z) decidable | one scale | classical |
| 7 | Hieronymi 2010: (R, +, ·, α^Z, β^Z) defines Z | comparable via order; × kills the automatic exception | classical |
| 8 | Hieronymi 2016: (R, <, +, Z, αZ) decidable iff α quadratic | automatic exception | classical |
| 9 | Hieronymi 2016: three independent scales undecidable | clause 3 | classical |
| 10 | Hieronymi–Nguyen–Pak (LMCS 2021): α-PA tower-type for quadratic α, undecidable with four quantifier alternations otherwise | alternation is the resource | classical |
| 11 | van den Dries–Günaydın 2006: (C, G) stable | incomparable | classical |
| 12 | Hieronymi–Walsberg–Xu: discrete Γ ≤ GL_n(C) in the real field | comparable via real structure | classical |
| 13 | Mariaule 2017, 2019: Q_p with powers | comparable iff both scales have positive valuation | classical |
| 14 | Kannan–Lipton 1986: orbit problem in P; Skolem problem decidable for order ≤ 4 (Mignotte–Shorey–Tijdeman 1984; Vereshchagin 1985) | ∃-questions about scales (the eigenvalue group) | consistent; Conjecture 3 |
| 15 | Bilu–Luca–Nieuwveld–Ouaknine–Purser–Worrell 2022: Skolem decidable for simple recurrences under the p-adic Schanuel and exponential local-global conjectures | ∃ on scales is decidable modulo transcendence | consistent |
| 16 | Laczkovich 2025: ring generated by 1, sin x^n, cos x^n has decidable roots under Schanuel | scales π^{1/n}Z^{1/n} with no closing composition, ∃ | consistent |
| 17 | Spiral: complex stable, real defines Z | Theorem 1 | **new** (real half is a case of HWX) |
| 18 | (R_exp, 2^Z) defines Z although both parts are tame | Theorem 2 | folklore |
| 19 | (Q_p^an, (1+p)^Z) undecidable although (Q_p, (1+p)^Z) is decidable and Q_p^an is P-minimal | Theorem 2.2(i) | **new as stated** |
| 20 | (Q_p^an, p^Z, (pu)^Z) defines Z for every non-torsion u ∈ 1 + pZ_p | Theorem 2.2(ii) | **new as stated** (Mariaule: pure field, integer bases) |

## 6. Refuted candidate laws

1. **"Two independent scales always ignite."** False: (R, <, +, Z, √2Z) is decidable (Hieronymi 2016), and (Q_p, p^Z, (1+p)^Z) does not interpret arithmetic (Mariaule 2019).
2. **"One cyclic scale never ignites."** False: the real spiral (Theorem 1(b)) is cyclic and defines Z. It hides a second scale in its angle. The correct statement counts the scales the ambient can see.
3. **"Ignition depends only on the set."** False: the same Γ ⊆ C is stable in the complex field and defines Z in the real field (Theorem 1).
4. **"Tame + tame over a shared field is tame" (combination over a shared sort).** False: R_exp and (R, 2^Z) combine to define Z, and so do Q_p^an and (Q_p, (1+p)^Z) (Theorem 2). Their non-field symbols are disjoint, so Nelson–Oppen-style disjointness gives nothing here: the shared field sort carries the interaction.
5. **"Existential decidability fails together with full decidability."** False for scales (clause 5). True for additive traps. The existential/full split detects which mechanism is at work.

## 7. Conjectures

- **Conjecture 1 (complex split scales).** For multiplicatively independent α, β ∈ C^×, (C, +, ·, α^Z, β^Z) with *separate* predicates is stable and, for computable Mann data, decidable. *Evidence:* G = α^Z β^Z is a Mann group, and the structure induced on G by the field and both predicates is the abelian structure (Z², +, Z×0, 0×Z) with constants. That structure is stable (abelian structures are stable) and decidable (Presburger in coordinates). By Casanovas–Ziegler (JSL 2001), stability of a pair follows from stability of the induced structure once the pair is *bounded*. Boundedness is what van den Dries–Günaydın prove for (C, G). We conjecture that their back-and-forth goes through with the two subgroup predicates added. This would contrast sharply with (R, +, ·, α^Z, β^Z), which defines Z.
- **Conjecture 2 (∃ is scale-blind).** For any finite set of scales over Presburger arithmetic, over (R, <, +) or over the real field with computable data, the existential theory is decidable unless an additive trap is existentially definable. Open test cases: ∃(Z, <, +, 2^N, 3^N, 5^N), which is open according to the literature; ∃(R, +, ·, 2^Z, 3^Z), where Baker's theorem settles two-variable cases but the general case would need an effective subspace theorem.
- **Conjecture 3 (Skolem).** The Skolem problem is decidable. This is a well-known conjecture. The law gives a reason: Skolem asks an existential question about finitely many scales (the powers of the characteristic roots), with no additive trap.
- **Conjecture 4 (p-adic comparison).** (Q_p, p^Z, (pu)^Z) in the pure field language, for every non-torsion u ∈ 1 + pZ_p, interprets arithmetic, as Mariaule proved for integer bases. Without restricted log the comparison c still identifies exponents, and v(u^n − 1) = v(u − 1) + v_p(n) supplies Büchi's V_p. What is missing is a definable copy of the exponent ring.

## 8. Credits

Hieronymi (2010; 2016); Hieronymi–Schulz; Hieronymi–Walsberg–Xu; Hieronymi–Nguyen–Pak; Villemaire; Büchi; Cobham; Semenov; Karimov, Luca, Nieuwveld, Ouaknine, Worrell; Nieuwveld; van den Dries; van den Dries–Günaydın; Casanovas–Ziegler; van der Poorten–Schlickewei; Evertse; Laurent; Mariaule; Denef–van den Dries; Wilkie; Gelfond; Schneider; Lagrange; Ostrowski; Kannan–Lipton; Mignotte–Shorey–Tijdeman; Vereshchagin; Bilu, Luca, Nieuwveld, Ouaknine, Purser, Worrell; Laczkovich. The comparison formulation, Theorem 1 as a complex/real contrast, Theorem 2 with its p-adic corollaries, the refutations in Section 6, and Conjectures 1, 2 and 4 are the contributions of this package.
