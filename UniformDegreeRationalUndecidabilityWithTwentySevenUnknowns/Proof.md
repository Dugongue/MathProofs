# Proof: uniform-degree rational undecidability with 27 unknowns, explicit with 29

## 0. Convention, and why 27 needs checking

**Convention (ℤℚ Diophantine Project, undecidability table).** Only existential rational unknowns are counted. The nonnegative integer instance a sits in the coefficients. In the "unrestricted degree" rows no numerical degree bound is imposed, but every recorded transfer is a family whose **total degree is bounded uniformly in a**. The direct-index transfers state this explicitly: "The total degree is uniformly bounded in a".

**Typecheck of Sun's 27.** Z.-W. Sun, arXiv:2610.20691v5, Theorem 1.1, proves HTP_27(ℚ) undecidable. Its queries q(a, T) carry the cutoff exclusions (P_1, …, P_5) ≠ ([b_1]P, …, [b_5]P) for every b ∈ [−T, T]⁵ (§17). §19 also says the degrees and branch counts of the compiled polynomials "can be very large, and may depend on a and T". In our many-one version (repository package HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns) the cutoff is T = ⌈c⌉ S_Q(a), so the number of exclusions, and with it the degree, grows with a. Sun's 27 is therefore a valid bound for HTP_27(ℚ) in the classical sense (any degree). It is not a uniform-degree family, which is what the project's table records. This explains, at least in part, why the table still lists 47. Sun's arithmetic inputs also differ from the project's retained premises: an announced five-contact height estimate, the pointwise 2-converse, Von Buhren's family height theorem, and Bhargava–Burungale.

## 1. Named inputs

- **[SX]** Z.-W. Sun and J. Xie, Hexagon 2612.00568, Theorem 1.1 (1.2) and Proposition 9.3. For every r.e. A ⊆ ℕ there is an effectively constructible Q_A ∈ ℤ[a, Z_1, …, Z_5] with a ∈ A ⇔ ∃ Z ∈ ℤ⁵ : Q_A(a, Z) = 0, for every a ∈ ℕ.
- **[B111]** J. Brox et al., ℤℚ Diophantine Project improvements repository, undecidability/direct_index_transfer_v111 (snapshot of 11 December 2026). Let Q(a, Z_1, …, Z_k) be any fixed integer polynomial, with a a nonnegative integer coefficient parameter. Assume the retained premises:
  - the square-abscissa description of 2E(ℚ(√2)) = ℤP;
  - the all-sign simultaneous prime-pattern and compatible recurrence inputs;
  - the modular contact-height input;
  - the Bhargava–Burungale prepared product pole.

  Then there is a family of integer polynomials, with degree bounded uniformly in a, whose solvability over ℚ is equivalent to ∃ Z ∈ ℤ^k : Q(a, Z) = 0. It uses:
  - 4k + 8 unknowns in the two-contact version, which adds the aggregate trace-height theorem and has one fixed ineffective exponent;
  - 4k + 10 unknowns in the three-contact version, which adds the effective index-height and abscissa-sum inputs and has an algorithmically specified exponent.
- **[BMP]** Same repository, undecidability/direct_index_mixed_poles_20261202. With the additional simultaneous mixed-class analytic-rank criterion, the counts become 4k + 7 (one fixed ineffective anchor K) and 4k + 9 (specified). The degree is uniformly bounded in a. The anchor point A_0 = [a + K]P is computed, not quantified, and it removes every instance-dependent cutoff.

Both transfers are stated for an arbitrary fixed integer source polynomial. The source enters only through:

- its integer zero set;
- its degree D_0 and coefficient one-norm C_0 in all arguments, including a;
- the shift branches s = 0, …, k.

The project applies them with Sun's ten-integer source (arXiv:2609.01594, k = 10), getting 48/50 and 47/49, and with an older mixed-domain source (k = 11), getting 52/54 and 51/53.

## 2. The theorem

**Theorem 2.1.** Assume the retained premises of [B111] (respectively [BMP]). For every r.e. A ⊆ ℕ there is a computable map a ↦ G_a with a ∈ A ⇔ G_a has a rational zero. The degree of G_a is bounded independently of a, and the number of unknowns is:

| Route | Unknowns | Their recorded row |
|---|---|---|
| Mixed-class poles [BMP], general | 4 · 5 + 7 = **27** | 47 |
| Independent BB poles [B111], general | 4 · 5 + 8 = **28** | 48 |
| Mixed-class poles [BMP], specified | 4 · 5 + 9 = **29** | 49 |
| Independent BB poles [B111], specified | 4 · 5 + 10 = **30** | 50 |

Consequently, under the same premises, HTP_n(ℚ) restricted to bounded-degree families is Σ⁰₁-complete for n ≥ 27.

*Proof.* Apply [BMP] and [B111] with Q = Q_A from [SX], so k = 5. The hypotheses of those transfers on the source are that Q is a fixed integer polynomial and a a nonnegative integer parameter, and [SX] supplies exactly that. Their conclusion is that G_a has a rational zero iff ∃ Z ∈ ℤ⁵ : Q_A(a, Z) = 0, iff a ∈ A by [SX].

The map a ↦ G_a is computable. The source Q_A is effectively constructible by [SX] Proposition 9.3. Every other constant of the transfer is either computed from D_0 and C_0 in the specified routes, or fixed once for the source in the general routes. In the general routes that constant is hardwired: a computable reduction exists even though the constant is not known, as in Lemma 1.1 of the 27-unknown package. Take A to be the halting set. Myhill's theorem gives creativity and the isomorphism with the halting set. ∎

**Remark 2.2 (why the ℤ³ × ℕ source does not help here).** In the direct-index routes an integer is an elliptic index m with A = [m]P, not a rational coordinate. A sign condition on an index has no Diophantine expression at the cost of a few unknowns: the real ordinate sign of [m]P is not monotone in m. The three-square gadget of the companion package HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns works only where integers are coordinates. So the ℤ⁵ source is the right one, and k = 5.

## 3. Effective versus ineffective

**Proposition 3.1.** Under the retained effective inputs of the specified routes, there is an *algorithmically specified* family of polynomials in 29 rational unknowns (mixed class), or 30 (independent BB poles), of degree bounded independently of a. Its solvability is equivalent to membership in a given r.e. set. All coefficients can be computed from a, with no unknown constant.

*Proof.* The specified versions of [BMP] and [B111] compute every fixed parameter from D_0 and C_0 of the source. For Q_A these are computable by [SX] Proposition 9.3. ∎

At 27 no explicit family is known in either line:

- Sun's queries q(a, T) are explicit for each T, but which T works is ineffective (the constant M_{r,0} in (3.4) and the height-theorem constant).
- The [BMP] general route hardwires one ineffective anchor K.

So the answer to "is there an explicit polynomial family in at most 27 unknowns?" is: not known. Explicit families exist at 29 and 30 under the project's retained effective inputs.

For one explicit equation equivalent to a fixed Σ⁰₁ sentence (for example a consistency statement), fix the instance in the specified family. That gives an explicit polynomial in 29 rational unknowns whose solvability is equivalent to the sentence, under the same retained inputs. The coefficients are computable but not evaluated.

## 4. What this does not settle

1. **Quartic.** The project's quartic rows (508, specified 540, abc 286) compile a specific source circuit. The Sun–Xie polynomial has no published circuit, degree or monomial list. Theorem 2.1 therefore gives no quartic count.
2. **Below 27, in any convention.** Both Sun's 27 and Theorem 2.1 have the shape 4k + 7 with k = 5. Going lower needs one of: an index sign gadget (giving 23 with the ℤ³ × ℕ source); a source with k ≤ 4 over ℤ (HTP_4(ℤ) is open); or one point-pair to carry two integer indices. All three are open.
3. **Retained premises.** The 27–30 here inherit every retained premise of [B111] and [BMP]. They are like-for-like with the table rows 47–50, and they are not unconditional theorems.
