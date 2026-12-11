# Proofs: the integers with addition and finitely many power sets are decidable

Status: written proof, not independently audited. The only non-classical input is (EU) below, the effective unit theorem in any number of variables, which follows from the effective Subspace Theorem announced by Alpöge et al., used as in Hexagon 2612.01090 and 2612.01143. Everything else is quoted from published or posted papers that were opened and read for the steps used (Hieronymi–Reitmeir–Wang arXiv:2602.19602v2; Mariaule arXiv:1905.11146 and arXiv:1803.10564; Karimov–Luca–Nieuwveld–Ouaknine–Worrell arXiv:2407.05191).

## 0. Notation

N = {0, 1, 2, …}. For an integer γ ≥ 2, γ^N = {γ^e : e ∈ N}. Integers γ, δ ≥ 2 are *multiplicatively independent* if γ^m = δ^n with m, n ∈ N forces m = n = 0. For a set L ⊆ Z_{≥2}, the structure

 Z_L = (Z, +, −, 0, 1, (γ^N)_{γ∈L})

has one unary predicate U_γ per γ ∈ L. D_n(x) abbreviates ∃y (n·y = x). Z_L^< is Z_L with the order added.

## 1. The input

**(EU) Effective unit theorem.** There is an algorithm which, given a number field K, a finite set S of places of K containing the archimedean ones, n ≥ 1 and a_1, …, a_n ∈ K^×, outputs the finite set of solutions (x_1, …, x_n) ∈ (O_S^×)^n of

 a_1x_1 + ⋯ + a_nx_n = 1

that are non-degenerate, i.e. Σ_{i∈I} a_ix_i ≠ 0 for every non-empty I ⊆ {1, …, n}.

Finiteness is classical (van der Poorten–Schlickewei 1982, Evertse 1984, via the Subspace Theorem); for n = 2 it is effective by Baker's method (Győry). For n ≥ 3 an algorithm was not known. Unit equations are decomposable form equations (Evertse–Győry, *Unit Equations in Diophantine Number Theory*, CUP 2015): the solutions of the displayed equation are the points (1 : x_1 : … : x_n) of the decomposable form equation X_0X_1⋯X_n(a_1X_1 + ⋯ + a_nX_n) ∈ O_S^× (after scaling the a_i into O_S). Hexagon 2612.01090 makes these equations effectively solvable: heights of all solutions outside finitely many explicitly given infinite families are effectively bounded. Every member of an infinite family of solutions of a unit equation is degenerate. (Proof: a family is a coset xH with H ≤ (O_S^×)^n infinite on which the equation holds identically; group the terms by the character h ↦ h_i of H; by Artin's independence of characters, the terms with a fixed non-trivial character sum to 0, and some character is non-trivial because H is infinite. So each member has a vanishing subsum.) Hence the non-degenerate solutions have bounded height and are found by enumeration. We use (EU) as a named input, "announced by Alpöge et al., used as in Hexagon 2612.01090".

We need only K = Q.

## 2. Computing the Mann axioms

Let L ⊆ Z_{≥2} be a set of pairwise multiplicatively independent integers. Hieronymi, Reitmeir and Wang (HRW, arXiv:2602.19602v2, Definition 3.3) define for n ≥ 1, a ∈ (Z∖{0})^n, b ∈ Z∖{0} and γ = (γ_1, …, γ_{n+1}) ∈ L^{n+1} a sentence Mann(a, b, γ). It lists the non-degenerate solutions of

 (∗) a_1x_1 + ⋯ + a_nx_n = b·y,  x_i ∈ γ_i^N, y ∈ γ_{n+1}^N,

namely: if the γ_i are not all equal, all non-degenerate solutions (s_1, …, s_n, t); if they are all equal to γ, all non-degenerate *primitive* solutions, where primitive means some s_i = 1 or t = 1. Here non-degenerate means Σ_{j∈J} a_js_j ≠ 0 for every non-empty J ⊆ {1, …, n}. HRW Lemma 3.2 and the Mann property show these lists are finite.

**Lemma 2.1.** Assume (EU). There is an algorithm which, given (a, b, γ), outputs the list in Mann(a, b, γ). In particular, for computable L the axiom scheme Mann(L) is computable.

*Proof.* Let S be the set of primes dividing γ_1⋯γ_{n+1}, together with ∞. A solution of (∗) gives r_i := s_i/t ∈ Z_S^× with Σ (a_i/b) r_i = 1, and (s, t) is non-degenerate iff r is a non-degenerate solution of this unit equation (the subsums are the same up to the factor 1/t). By (EU) we compute the finite set R of non-degenerate r ∈ (Z_S^×)^n with Σ (a_i/b) r_i = 1.

Case 1: the γ_i are not all equal. For each r ∈ R we decide whether there are s_i ∈ γ_i^N, t ∈ γ_{n+1}^N with s_i = r_i t, and find them. Pick j with γ_j ≠ γ_{n+1}. The equation γ_j^{e} = r_j γ_{n+1}^{f} in (e, f) ∈ N² is a system of linear equations in (e, f) obtained by comparing p-adic valuations for p ∈ S; since γ_j, γ_{n+1} are multiplicatively independent, its coefficient matrix has rank 2, so there is at most one solution, and it is computed. Then t = γ_{n+1}^f is determined, and for each i we check whether r_i t ∈ γ_i^N (again by valuations). Distinct (s, t) give distinct r (HRW Lemma 3.2), so this lists all non-degenerate solutions.

Case 2: all γ_i equal γ. Then r_i ∈ γ^Z. For r ∈ R write r_i = γ^{d_i} (computed by valuations; if some r_i ∉ γ^Z, r gives no solution). The primitive solution attached to r is s_i = γ^{d_i + c}, t = γ^c with c = −min(d_1, …, d_n, 0) (HRW, end of proof of Lemma 3.6). This lists the primitive non-degenerate solutions. ∎

The other axiom schemes of HRW's theory T(L) (Definition 5.1) are: torsion-free abelian group with 0 ≠ 1; the Presburger congruence axioms; U_γ(1) ∧ ∀x(U_γ(x) → U_γ(γx)); and the Carmichael axioms Carmichael(L), which are computable for computable L (HRW, remark after Definition 3.7). So:

**Corollary 2.2.** Assume (EU). For every computable set L of pairwise multiplicatively independent integers ≥ 2, the theory T(L) is computable.

## 3. Theorem A

**Theorem A.** Assume (EU). For every computable set L ⊆ Z_{≥2} of pairwise multiplicatively independent integers, Th(Z_L) is decidable, uniformly in an index for L. In particular Th(Z, +, 2^N, 3^N, 5^N) is decidable, and so is Th(Z, +, (p^N)_{p prime}).

*Proof.* HRW Corollary 5.6 states that T(L) is complete; Section 5 of HRW fixes an arbitrary set L of pairwise multiplicatively independent integers (no bound on |L|). Since Z_L ⊨ T(L), T(L) axiomatizes Th(Z_L). By Corollary 2.2, T(L) is computable, so its theorems are computably enumerable; a complete theory with a c.e. axiomatization is decidable (enumerate proofs of φ and of ¬φ). Primes are pairwise multiplicatively independent. ∎

HRW proved the case |L| = 2 (their Corollary 5.7), using Karimov–Luca–Nieuwveld–Ouaknine–Worrell for the Mann axioms of two bases; that route uses Baker's theorem and does not extend to three bases, because then (∗) contains unit equations in three or more unknowns, e.g. 2^a + 3^b = 5^c + 7^d.

**Corollary A.1 (effective relative quantifier elimination).** Under (EU), HRW Theorem 5.8 becomes effective: there is an algorithm which, given an L-formula φ(x), outputs a Boolean combination of formulas ∃y(⋀_i U_{γ_i}(y_i) ∧ ψ(x, y)), ψ quantifier-free in {+, −, 0, 1, D_k}, that is equivalent to φ in Z_L.

*Proof.* Search through all formulas of that shape until T(L) proves the equivalence; HRW Theorem 5.8 guarantees that one exists, and T(L) is computable. ∎

## 4. All bases at once

**Theorem A′.** Assume (EU). Th(Z, +, −, 0, 1, (n^N)_{n≥2}) is decidable.

*Proof.* Let L* be the set of integers m ≥ 2 that are not perfect powers. It is computable.

(i) L* is pairwise multiplicatively independent. Let m^p = m'^q with m, m' ∈ L*, p, q ≥ 1. Put g = gcd(p, q), p = gp', q = gq'. Taking g-th roots of positive integers, m^{p'} = m'^{q'} with gcd(p', q') = 1. Comparing prime exponents, every exponent of m is divisible by q', so m = u^{q'} for an integer u; as m is not a perfect power, q' = 1. Likewise p' = 1. So m = m'.

(ii) Every n ≥ 2 is uniquely n = m^k with m ∈ L*, k ≥ 1, and (m, k) is computable from n.

(iii) For m ≥ 2, k ≥ 2: for x ∈ m^N, x ∈ (m^k)^N iff x ≡ 1 (mod m^k − 1). Indeed write x = m^e, e = qk + r with 0 ≤ r < k. Then m^e ≡ m^r (mod m^k − 1), and 0 ≤ m^r − 1 < m^k − 1, so m^e ≡ 1 iff m^r = 1 iff r = 0. (This is HRW Lemma 2.3 in the case at hand.)

So U_n(x) ↔ U_m(x) ∧ D_{m^k−1}(x − 1) holds in the structure, uniformly and computably in n. Translating every U_n in this way reduces the theory to Th(Z_{L*}), which is decidable by Theorem A. ∎

## 5. One predicate for a union

**Theorem A″.** Assume (EU). Let L ⊆ Z_{≥2} be finite with pairwise distinct radicals, and S_L = ⋃_{γ∈L} γ^N. Then Th(Z, +, −, 0, 1, S_L) is decidable. Example: S = 2^N ∪ 3^N ∪ 5^N, or the set of powers of the primes in any finite set.

*Proof.* Distinct radicals imply pairwise multiplicative independence (dependent integers have the same prime support). Let P_γ be the set of primes dividing γ and Q = ⋃ P_γ. We claim

 γ^N = {1} ∪ {x ∈ S_L : ⋀_{p∈P_γ} D_p(x) ∧ ⋀_{q∈Q∖P_γ} ¬D_q(x)}.

If x = γ^e with e ≥ 1, x is divisible by every p ∈ P_γ and by no q ∉ P_γ. If x = δ^e with e ≥ 1 and δ ∈ L∖{γ}, then rad δ ≠ rad γ: either some p ∈ P_γ ∖ P_δ, and p ∤ x, or some q ∈ P_δ ∖ P_γ ⊆ Q ∖ P_γ, and q | x. So x is not in the right-hand set. Hence each γ^N is definable in (Z, +, S_L), and S_L is definable from the γ^N. Apply Theorem A. ∎

## 6. Theorem B: the p-adic field with two cyclic groups

Mariaule (arXiv:1905.11146) studies (Q_p, +, ·, α^Z, β^Z) for α, β ∈ N_{≥2}:

- (Theorem 1.1) If v_p(α), v_p(β) > 0, the theory is decidable iff α^Z ∩ β^Z ≠ {1}; for multiplicatively independent α, β it interprets (N, +, V_p, p^x) and is undecidable.
- (Corollary 2.7 and its proof) If v_p(α) = 0 or v_p(β) = 0, then Th(Q_p, α^Z, β^Z) is decidable iff Th(Q_p, α^Zβ^Z) is decidable iff the Mann axioms of the group G = α^Zβ^Z are recursively enumerable; all the other axioms of the complete axiomatizations used (his Theorem 2.6 and Theorem 2.4 of arXiv:1803.10564) are recursively enumerable. If α, β are dependent the theory is decidable.

Here the Mann axioms of G (in the language with constants for the elements of G) say, for each a ∈ (Q^×)^n, that the non-degenerate solutions in G of a_1x_1 + ⋯ + a_nx_n = 1 are exactly a given finite list.

**Lemma 6.1.** Assume (EU). For α, β ∈ Q_{>0}^×, the map a ↦ (list of non-degenerate solutions in α^Zβ^Z of Σ a_ix_i = 1) is computable.

*Proof.* Let S be ∞ together with the primes dividing the numerators and denominators of α, β. Then G = α^Zβ^Z ≤ Z_S^×. Clearing denominators of the a_i only enlarges S; so by (EU) compute the non-degenerate solutions in Z_S^×, and keep those whose coordinates lie in G. Membership x ∈ G is decidable: x > 0 and the valuation vector (v_q(x))_{q∈S} lies in the Z-span of those of α and β, a linear system over Z. A solution in G is non-degenerate in G iff it is non-degenerate in Z_S^×. ∎

**Theorem B.** Assume (EU). Let p be prime and α, β ≥ 2 multiplicatively independent integers. Then Th(Q_p, +, ·, α^Z, β^Z) is decidable if and only if p ∤ α or p ∤ β. In that case Th(Q_p, +, ·, α^Zβ^Z) is decidable as well.

*Proof.* If p | α and p | β, Mariaule's Theorem 1.1 gives undecidability. Otherwise one of the valuations is 0 and Corollary 2.7 applies; by Lemma 6.1 the Mann axioms of α^Zβ^Z form a computable, hence r.e., set. So both theories are decidable. ∎

*Remark 6.2 (not counted as a result).* Theorem 2.4 of arXiv:1803.10564 axiomatizes Th(Q_p, G) for finitely generated G ≤ Q_p^× with the Mann property, written G = T^Z × D with D dense in an open subgroup of 1 + pZ_p, and the proof of Mariaule's Corollary 2.7 records that its axioms other than the Mann axioms are recursively enumerable. With Lemma 6.1 (valid for every finitely generated G ≤ Q^×) this would give decidability of Th(Q_p, G) for every such G inside Q^×, including α^Zβ^Z with p | α and p | β. We checked the hypotheses of that theorem only for the groups of Theorem B.

The dividing line is exactly Mariaule's: two discrete groups (both of positive valuation) can be compared by the valuation, which defines a bijection between a discrete set and a dense one, and arithmetic is interpreted; one discrete and one dense group, or two dense groups, cannot be compared, and the only obstacle left was the effectivity of the Mann property, which (EU) supplies.

## 7. The real and complex fields (remark, not counted as a result)

Van den Dries and Günaydın (Proc. LMS 93, 2006) axiomatize Th(R, Γ) and Th(C, Γ) for Mann groups Γ, with the Mann axioms over the constants of Γ as the only part not obviously computable; van den Dries–Günaydın Proposition 8.7 makes them effective for cyclic Γ, as quoted by Mariaule (arXiv:1905.11146, proof of Corollary 2.7). Lemma 6.1 extends verbatim to every finitely generated Γ ≤ Q̄^× (use (EU) over the number field generated by Γ). If, as we read their axiomatization, nothing else is non-computable, then Th(R, Γ) for finitely generated dense Γ ≤ Q̄_{>0}^× and Th(C, Γ) for finitely generated Γ ≤ Q̄^× are decidable under (EU). We did not reopen the paper, so we do not claim this.

## 8. The frontier

Decidable side (this package, under (EU)):
1. Th(Z, +, (γ^N)_{γ∈L}) for every computable pairwise independent L; Th(Z, +, (n^N)_{n≥2}); Th(Z, +, S_L) for distinct radicals.
2. Th(Q_p, α^Z, β^Z) and Th(Q_p, α^Zβ^Z) whenever p does not divide both α and β.

Undecidable side, each one operation away:
1. **Adding the order.** Th(Z, +, <, k^N, l^N) is undecidable for multiplicatively independent k, l (Hieronymi–Schulz, arXiv:2110.11858), already for formulas with three alternating quantifier blocks (Karimov et al., arXiv:2407.05191, Section 8). With one base it is decidable (Büchi).
2. **Replacing Z by N.** On N the order is definable from addition (x ≤ y ⟺ ∃z x + z = y), so Th(N, +, 2^N, 3^N) is undecidable, while Th(Z, +, 2^N, 3^N, 5^N, …) is decidable. The same sets, the same addition, the other domain. For a single predicate: Th(N, +, 2^N ∪ 3^N) is undecidable, Th(Z, +, 2^N ∪ 3^N) is decidable (Theorem A″).
3. **Adding a valuation function.** Th(N, +, V_k, V_l) defines multiplication for independent k, l (Villemaire 1992), and (N, +, <, V_k, l^N) already does (Bès 1997).
4. **Comparable groups in a field.** (R, +, ·, α^Z, β^Z) defines Z for log_α β ∉ Q (Hieronymi 2010); (Q_p, α^Z, β^Z) with both valuations positive interprets arithmetic (Mariaule).

Open between the two sides: the existential theory of Z_L^< for |L| ≥ 3 (decidable for |L| = 2 by Karimov et al.). Its single-occurrence fragment is treated in the companion package SingleOccurrenceExistentialPresburgerWithPowersIsDecidable, where the remaining obstruction turns out to be Q-linear relations among the numbers 1/log γ.

## 9. What is new

- Theorems A, A′, A″ for |L| ≥ 3. HRW proved |L| = 2 and wrote that their axiomatization is computable for |L| = 2; for |L| ≥ 3 the computability of Mann(L) is exactly an effective unit theorem in three or more unknowns. Mariaule (2019) and others record "(Z, +, 2^Z, 3^Z) decidable?" as open; HRW settled two bases.
- Theorem B is the complete classification of Mariaule's two-group question, whose only open part was the effective Mann property.
- The proofs are assemblies: the mathematics is HRW's completeness theorem, Mariaule's axiomatizations and (EU). The contribution is to identify that (EU) is the single missing ingredient and to state the frontier.
