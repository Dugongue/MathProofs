# Grafting the Bhargava–Burungale square-denominator test into Sun's 26-unknown definition of ℤ in ℚ

## 0. Sources and what each step uses

- [BB] M. Bhargava, A. Burungale, *A Diophantine definition of ℤ in ℚ*, arXiv:2611.16130v2. Lemma 2.2: for c ∈ ℚ^×, if (1−c)(s⁴−c²)(t⁴−c²) = z² has a rational solution then c has a square denominator. Conversely a solution exists if c has a square denominator, 0 < c < 1, v₂(c) ≥ 3 and sqf(c) ≡ 7 (mod 8). Its converse rests on Tian–Yuan–Zhang, Gross–Zagier and Kolyvagin. Proved in [BB].
- [S26] Z.-W. Sun, *ℤ is Diophantine over ℚ with 26 unknowns*, arXiv:2611.14605v2.
- [S27] Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691 (v3 = "48 unknowns", v5 = "27 unknowns").
- [ZS] G.-R. Zhang, Z.-W. Sun, Bull. Pol. Acad. Sci. Math. 70 (2022): for nonzero A₁, …, A_k ∈ ℚ, all A_i are squares iff ∃w J_k(A, w) = 0. Published.
- [C+] G. Conant, S. Farhangi, J. Freitag, E. Glazer, J. Park, C. Terry, *ℤ is Diophantine in ℚ*, manuscript v15 (Nov. 2026). Unrefereed.

**Dependency map of [S26] (read at source).** [S26] defines ℤ with 26 unknowns using:

1. the height estimate and formal-logarithm comparison of [BB] (Burungale's Theorem E / Proposition 2.3 in the single-author version);
2. [C+] Prop. 3.1 (generator), Prop. J.7 (odd-index certificate), §A38 (aggregate trace-height theorem);
3. [S27] Theorem 4.1 (prime patterns with Gaussian congruences, via Tao–Ziegler, Browning–Loughran, Frei–Tinková), Lemmas 3.1 and 8.1, and the finite-algebra compiler of §10;
4. the pole predicate Π₀ of [S27, v3 Prop. 2.5] (= "[16, Prop. 2.3]" in [S26]).

In [S27 v3], the converse (2.16) of Π₀ is proved from OpenAI's pointwise 2-converse and the characteristic-two Fontaine–Mazur propagation (Appendices B, C there: "used, through [20], in the pole-parity and missing-address input"). [S26] itself says Burungale's predicate could replace Π₀ but does not do so. So item 4 is the only route by which the OpenAI announcements enter [S26].

## 1. The replacement predicate

Fix a prime ℓ ≡ 7 (mod 8) not among the fixed exceptional primes of [S26] (ℓ = 23 will do unless 23 is such a prime; any other prime ≡ 5 or 7 (mod 8) works the same way). Put

  Λ = {2^ε 3^α ℓ^β : ε, α, β ∈ {0, 1}},  λ_max = 6ℓ.

**Definition 1.1.** For b ∈ ℚ, Π_BB(b) holds if b = 0, or for some λ ∈ Λ there are s, t ∈ ℚ with

  (1 − λb)(s⁴ − λ²b²)(t⁴ − λ²b²) ∈ Sq(ℚ).

Like Π₀, this is a finite disjunction over a fixed multiplier list. It has two structural parameters (s, t) and one square condition per branch; Π₀ has two structural parameters (e, w) and two square conditions.

**Lemma 1.2 (forward).** If Π_BB(b) and b ≠ 0, then v_p(b) ∉ {−1, −3, −5, …} for every prime p ∉ {2, 3, ℓ}.

Proof. Write the square as z². The forward half of [BB, Lemma 2.2] applied to c = λb shows that λb has a square denominator, i.e. no negative odd valuation. For p ∉ {2, 3, ℓ}, v_p(λ) = 0, so v_p(b) = v_p(λb). ∎

**Lemma 1.3 (converse).** Let b ∈ ℚ with 0 < b < 1/λ_max. Assume b has a square denominator, v₂(b) ≥ 3, v₃(b) ≥ 0 and v_ℓ(b) ≥ 0. Then Π_BB(b).

Proof. Write b = 2^{v₂(b)} b' and let m be the odd signed squarefree part of b (the product of the odd primes with odd valuation). Choose ε ≡ v₂(b) (mod 2). Then v₂(2^ε b) is even and ≥ 4 > 3, so 2^ε b has odd squarefree part m. The classes of 1, 3, ℓ, 3ℓ in (ℤ/8)^× are 1, 3, 7, 5 (since 3ℓ ≡ 21 ≡ 5), all four classes. So there are α, β with 3^α ℓ^β m' ≡ 7 (mod 8), where m' is the odd part of the squarefree part of 3^α ℓ^β b. The class of that odd part is 3^α ℓ^β m times squares of odd integers. Put λ = 2^ε 3^α ℓ^β and c = λb. Then:

- 0 < c < 1, since λ ≤ λ_max;
- v₂(c) = v₂(b) + ε ≥ 3;
- c has a square denominator: at p ∉ {2, 3, ℓ}, v_p(c) = v_p(b); at 3 and ℓ, v_p(b) ≥ 0, so v_p(c) ≥ 0; at 2, v₂(c) ≥ 3;
- sqf(c) is odd (v₂(c) even) and ≡ 7 (mod 8).

The converse half of [BB, Lemma 2.2] gives s, t, z. ∎

**Remark 1.4 (why multipliers are needed: the direct graft fails).** In [S26], each detector input has the form B_j = R_j/Θ² ([S27 v3, Lemma 3.1]), so sqf(B_j) = sqf(R_j). By [S26, (6.10)–(6.12)], R_j is a fixed constant times the five selected primes p_{j,ξ}. Each selected prime has a Gaussian generator π ≡ 9 (mod 16) ([S26, §2.4]). Writing π = a + bi gives a ≡ 9 and b ≡ 0 (mod 16), so p = a² + b² ≡ 1 (mod 16). Hence sqf(B_j) is congruent mod 8 to a fixed constant, and this constant has no reason to be 7. Substituting [BB, Lemma 2.2] for Π₀ without multipliers therefore does not satisfy BB's converse hypothesis. The multiplier list Λ repairs this, and it is a finite disjunction, so it costs no unknowns.

## 2. The graft

**Hypothesis (H_S0).** The construction and proofs of [S26] remain valid when the fixed exceptional set S₀ = {2, 3} ∪ Supp(M) is enlarged by the single prime ℓ, and when the real bound η in (2.20) is decreased to min(η, 1/(2λ_max)).

Why (H_S0) is plausible, and what it would take. In [S26], S₀ enters in four places:

- the two-anchor multiplier c, chosen so that [c]P is formal at every prime above S₀; enlarging S₀ only enlarges c, which [S26, §2.4] says preserves the property;
- the depth conditions v_q(B) ≥ b_q for q ∈ S₀, imposed through a prescribed divisor q_div of w; [S27, Thm 4.1] allows any q_div;
- exclusion of S₀ from the selected primes;
- the forward conclusion (2.19), used only at detector primes p > 65 outside a fixed exceptional set.

The proofs quantify over "every q ∈ S₀" with S₀ fixed and finite, and do not use its particular elements beyond 2 and 3. We have checked these four uses, but not every line of [S26]. That is why (H_S0) is stated as a hypothesis.

**Theorem 2.1.** Assume (H_S0) and the inputs 1–3 of §0. Then the 26-unknown existential definition of ℤ in ℚ of [S26] remains valid when Π₀ is replaced by Π_BB throughout. In particular ℤ is Diophantine over ℚ with 26 unknowns, without OpenAI's pointwise 2-converse or 2-adic Fontaine–Mazur results.

Proof.

(Forward.) [S26] uses Π₀ only through (2.19): no negative odd valuation outside S₀. With S₀ ∪ {ℓ} ⊇ {2, 3, ℓ}, Lemma 1.2 gives exactly this.

(Converse.) [S26] verifies (2.20) for its three inputs, the ordinary B₀ and B₁ and the scalar B_sc (pp. 23–24 there). It shows each lies in D², is positive and smaller than η, and has v_q ≥ b_q ≥ 1 at every q ∈ S₀. Under (H_S0), with ℓ ∈ S₀ and η ≤ 1/(2λ_max), every hypothesis of Lemma 1.3 holds: square denominator; 0 < b < 1/λ_max; v₂, v₃, v_ℓ ≥ b_q ≥ 1, after taking b₂ ≥ 3, which is allowed since the b_q may be increased. Lemma 1.3 supplies Π_BB.

(Count.) Each use of Π₀ contributes two structural parameters in [S26, (1.2)]: "2·2" for the two ordinary poles and "2" for the scalar pole. Each use of Π_BB contributes (s, t), also two. Its square condition joins the finite list of square conditions that [S26] compiles into the final unknown by [ZS] and [S27, §10]. The multiplier λ is a finite branch label, as μ is. So the count (1.2) of [S26] is unchanged: 2(4+5) + 1 + 2·2 + 2 + 1 = 26. ∎

**Corollary 2.2.** Under the same assumptions, HTP_ν(ℚ) is undecidable for ν = 297. Replace each of the 11 integer unknowns of Sun's published universal equation (Sci. China Math. 64 (2021)) by a rational unknown and its 26-unknown certificate: 11·27 = 297.

## 3. What the graft does not do

- **[S27]'s 27-unknown HTP bound.** There the 2-converse is used in Corollary 12.7 to produce rational points on a genus-one covering attached to E_d : y² = x(x−d)(x+3d). This is not a square-denominator step: [S27 v5] already takes its terminal square-denominator witnesses from [BB, Lemma 2.2]. E_d is not a twist of the congruent-number curve, so [BB, Theorem 2.3] (Tian–Yuan–Zhang) does not apply, and no graft of [BB] removes this input.
- **"Only [BB] plus published results."** This is not reached. [S26] itself, [S27]'s Theorem 4.1, Lemmas 3.1 and 8.1 and its compiler, and [C+] (Prop. 3.1, J.7, §A38) remain unrefereed preprint inputs. The aggregate trace-height theorem [C+, §A38] is the step that lets two contact predicates control all root heights. Replacing it is the main open point.
- The fully proved fallback remains 14521 unknowns (package OneCertificateForAllRelationsGivesUnconditionalUnknownCountOverQ), which uses only [BB] and Sun 2021.

## References

[BB] arXiv:2611.16130v2. [S26] arXiv:2611.14605v2. [S27] arXiv:2610.20691 v3 and v5. [ZS] Bull. Pol. Acad. Sci. Math. 70 (2022) 93–106. [C+] manuscript v15, Nov. 2026. Z.-W. Sun, Sci. China Math. 64 (2021) 281–306.
