# The unit dilation law: why equations are decidable in SL_2(ℤ) and undecidable in SL_2(ℚ)

Status: informal, not independently audited. Full proofs in `Proof.md`. External inputs opened: Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130; totally real fields, arXiv 2612.08971); Dahmani–Guirardel, arXiv 0901.1830, Theorems 1 and 3; Bunina–Myasnikov–Plotkin, arXiv 2304.06259, Theorems 4, 6, 7; Myasnikov–Sohrabi, *The Diophantine problem in the classical matrix groups*, Theorem 7.1; Kharlampovich–López–Myasnikov, arXiv 1903.10068 v3 (abstract), and arXiv 2502.09442 §1; Gray–Levine, arXiv 2512.07690 §6.1; Mandel–Ushakov, arXiv 2302.06974. Cited by name only: Jarden–Narkiewicz (unit sum number), Dirichlet's unit theorem for tori, the Subspace Theorem.

## Why a mathematician outside logic should care

Can a computer decide whether a system of equations in a matrix group has a solution? For SL_2(ℤ) yes, for SL_2(ℚ) no, and the same reversal (integers easy, rationals hard) appears in matrix completion, in affine groups and in Borel subgroups. One invariant explains all of these: the group of scalars by which a torus can stretch a unipotent coordinate. Over ℤ this group is always {±1}, because a lattice can only be stretched by ±1. Over ℚ it contains all N-th powers as soon as the group has a split torus acting on a unipotent subgroup, and then the stretches rebuild multiplication. Rings in between, such as ℤ_(p), ℤ[1/p] and real quadratic integers, fall into three regimes that the law predicts. Two of these regimes are open problems and are identified exactly.

## Main results

DP(G) is the problem of deciding solvability of finite systems of equations with constants in a group G.

**Lemma A (dilation lemma).** Suppose a group G contains a pe-definable abelian subgroup A ≅ (Λ, +) and a pe-definable set D of elements acting on A by multiplication by scalars χ(d) ∈ Λ, and suppose every element of Λ is a signed sum of a fixed number of scalars χ(d) with a fixed sign pattern. Then the ring (Λ, +, ·) is interpretable in G by equations, without disjunctions or inequations.

**Theorem B (rational dilation law).** Let G be a linear algebraic group over a number field k. Suppose there are a finite F ⊆ G(k) and a commutative unipotent k-subgroup V such that C_G(F) normalises V and acts on it by scalars through a character with infinite image (condition (SD)). Then k is interpretable in G(k) by equations, and DP(G(k)) is undecidable for k = ℚ and for every totally real k. The proof has two arithmetic inputs: a norm argument, which gives (k^×)^N ⊆ χ(C(k)), and Waring's problem over k with a fixed sign pattern and nonzero terms.

**Proposition C ((SD) holds).**
- connected solvable U ⋊ T with T split and a nonzero weight in Z(U), including Aff = G_a ⋊ G_m, every B_n, and Borel subgroups of split groups;
- absolutely almost simple quasi-split groups of k-rank ≥ 1, using the highest root, which is Galois-fixed;
- SL_n(D) and GL_n(D) for n ≥ 2 and D a central division algebra;
- isotropic SO(q) with anisotropic part of dimension 1 or ≥ 3;
- products, and restriction of scalars.

**Proposition D (integral obstruction).** If R ⊆ ℚ and g ∈ G(R) acts by a scalar c on a commutative unipotent ℚ-subgroup, then c ∈ R^×. Over ℤ the scales are ±1, so the dilation mechanism is dead over ℤ for every algebraic group. Infinite-order integral units act non-scalarly.

**Theorem E (flip theorem).** If G(ℤ) is hyperbolic, virtually free, virtually abelian, or a finite direct product of such groups, and G satisfies (SD) over ℚ, then DP(G(ℤ)) is decidable and DP(G(ℚ)) is undecidable. This applies to Aff, B_2, SL_2, GL_2, PGL_2, SO(q) for isotropic ternary q, and SL_2 × (a torus with finite integral points).

**Corollary F (no flip above rank one).** For split Chevalley groups of rank ≥ 2, and for GL_n, SL_n, T_n, UT_n with n ≥ 3, both DP(G(ℤ)) and DP(G(ℚ)) are undecidable (Bunina–Myasnikov–Plotkin; Myasnikov–Sohrabi). The same holds for the Heisenberg group. There multiplication comes from commutators of root groups, which need no units. Flips occur exactly where the only multiplicative device is a torus.

**Corollary G (the first localisation flips).** For p ≥ 5, DP is undecidable in Aff(ℤ_(p)), GL_2(ℤ_(p)) and SL_2(ℤ_(p)), and decidable over ℤ. The reason is that ℤ_(p) is a "unit-Waring ring": every element is u + v and a² + b² − c² − d² with units. Being a field is not what matters.

**Proposition H (S-units).** For finite S, solvability of linear S-unit equations Σ c_i x_i = c reduces to DP(Aff(ℤ[1/S])). For |S| ≥ 2 no algorithm for these equations is known, because the Subspace Theorem is ineffective. Proposition 6.4 adds that SL_2(R) defines the relation 1 + xy ∈ R^× by equations, through the LDU decomposition.

## The trichotomy (scale group Λ of the dilations)

| regime | rings | Λ | outcome |
|---|---|---|---|
| inert | ℤ, imaginary quadratic O_K | finite | no arithmetic from dilations |
| exponential | ℤ[1/S] with S finite nonempty; O_K with infinite units (non-scalar) | infinite, sparse | S-unit equations; **open** |
| full | fields, ℤ_(p) (p ≥ 5), unit-Waring rings | the ring is a bounded signed Λ-sum | ring interpreted; undecidable |

## Corollary and prior-art table

| known result | relation here |
|---|---|
| Bunina–Myasnikov–Plotkin 2304.06259 Thms 4, 6, 7 (rank > 1 Chevalley, any ring) | Corollary F; this package covers the rank-one and solvable cases they exclude |
| Myasnikov–Sohrabi Thm 7.1 (GL_n, SL_n, T_n, UT_n, n ≥ 3) | Corollary F; n = 2 is Theorem E |
| Dahmani–Guirardel 0901.1830 Thms 1, 3 | the ℤ side of Theorem E |
| Bhargava–Burungale 2611.16130, 2612.08971 | the ℚ side and the totally real side of Theorem B |
| ax+b group interprets the field (classical in model theory, first-order) | Lemma A is the equational version; the only change is a fixed-pattern unit sum instead of a case split |
| Rank-two completion: decidable over ℤ, undecidable over ℚ and ℤ_(p) (RankTwoCompletionAndTheUnitsOfTheRing; RankTwoRationalMatrixCompletionIsUndecidable) | the same unit dichotomy for groups: Corollary G is the group analogue of r*(ℤ_(p)) = 2 |
| KLM 2019 claim DP(BS(1,k)) decidable | **withdrawn by the authors** (1903.10068 v3 abstract): the Aff(ℤ[1/p]) cell is open |
| Gray–Levine 2512.07690 §6.1: DP for Sol-geometry groups unknown | the real-quadratic Aff(O_K) cell is exactly this open problem |
| Heisenberg/nilpotent undecidability (Duchin–Liang–Shapiro; Garreta–Miasnikov–Ovchinnikov 1805.02573) | flip-neutral mechanism in Corollary F |

New here, to our knowledge (searched 2026-12-10: Bunina–Myasnikov–Plotkin, Myasnikov–Sohrabi, Garreta–Miasnikov–Ovchinnikov, general web search): the condition (SD) and Theorem B for arbitrary linear algebraic groups over number fields, including the norm and fixed-pattern Waring inputs; Proposition D and the trichotomy; Theorem E as a flip criterion; Corollary G (SL_2, GL_2, Aff over ℤ_(p)); Proposition H. The undecidability of DP(SL_2(ℚ)), DP(B_2(ℚ)) and DP(Aff(ℚ)) depends on Bhargava–Burungale and so is recent, but the interpretation is elementary. The same rank-one interpretation is recorded independently in the ℤ/ℚ flip catalogue of this collection.

## Open questions

1. DP(BS(1, p)) and DP(Aff(ℤ[1/p])): does a single unit suffice to create undecidability?
2. DP(Aff(ℤ[1/S])) for |S| ≥ 2: deciding it requires deciding solvability of S-unit equations.
3. DP of Sol lattices, equivalently Aff(O_K) for K real quadratic, where infinite units act non-scalarly.
4. DP(SL_2(ℤ[1/p])) and DP(SL_2(O_K)) for K real quadratic. These are rank-one lattices in products and are not covered by any known theorem. The LDU relation is the extra tool.
5. Anisotropic groups, e.g. SO_3(ℚ) and SL_1(D)(ℚ) for a quaternion division algebra D. There are no unipotent elements, so (SD) fails; is DP(G(ℚ)) decidable? This tests whether dilation is the only way a torus creates undecidability over ℚ.
6. Does (SD) hold for every connected reductive G of ℚ-rank ≥ 1? We conjecture yes.

## Credits

Bhargava–Burungale; Koymans–Pagano (2412.01768); Dahmani–Guirardel; Bunina, Myasnikov and Plotkin; Myasnikov–Sohrabi; Garreta, Miasnikov and Ovchinnikov; Kharlampovich, López and Myasnikov; Mandel–Ushakov; Gray–Levine; Duchin, Liang and Shapiro; Jarden–Narkiewicz; Matiyasevich–Robinson–Davis–Putnam.
