# Smoothable idealizations of non-principal modules: the route to NP-hard smoothability

**Status.** Informal written proofs for review. Not independently audited, not formalised. Theorem S and the length-14 counterexample in [SmoothingsAvoidingTheModule.md](SmoothingsAvoidingTheModule.md) (§2.2, §3.1) were re-read once after writing; nothing else was re-checked. Results labelled "modulo HI" rest on the NP-hardness of principal-component membership for concise square-zero modules, from the unaudited packages [ConciseUniversality](../ConciseUniversality/) and [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/).

**The question.** A finite commutative algebra is *smoothable* if it is a limit of products of copies of C, equivalently a point of the smoothable component of the Hilbert scheme of points. No complexity result for deciding smoothability is known to us. [ConciseMinimalBorderRankConsequences](../ConciseMinimalBorderRankConsequences/AlgebrasAndHilbertSchemes.md) proved half of a reduction to it. A concise square-zero module M over C[U], given by matrices τ, has an idealization A(τ) = (C ⊕ U) ⋉ M, a local algebra with cube-zero maximal ideal and length 2n. If M is principal, A(τ) is smoothable, and the pair (A(τ), M) is smoothable exactly when M is principal. The missing converse, "A(τ) smoothable ⇒ M principal", would make smoothability NP-hard. This package studies that converse.

**Outcome.** The converse is **false in general, and false on the collision shape** that the known hardness proofs use to certify no-instances. On the padded tensors that the hardness reduction actually outputs it is open. Every other encoding tried reduces to one named lemma, and no polynomial-time nonsmoothability test can certify all no-instances of any such reduction unless P = NP.

## Files

| File | Contents |
|---|---|
| [SmoothingsAvoidingTheModule.md](SmoothingsAvoidingTheModule.md) | a second smoothing mechanism (Theorem S), explicit counterexamples to the converse, the structure of the actual hard instances |
| [SoundnessOfTheIdealization.md](SoundnessOfTheIdealization.md) | a criterion for principality in terms of smoothings, necessary conditions on limit ideals, what remains for the converse |
| [Encodings.md](Encodings.md) | locality, cyclicity and socle obstructions for every idealization-type encoding; the family C[U]/(U)^k ⋉ M and its socle-avoidance lemma |
| [BindingTensors.md](BindingTensors.md) | minimal border rank of binding tensors is equivalent to smoothability; the slice method cannot reach it; a barrier for polynomial-time certificates |

## Selected results

| Result | Status | Where |
|---|---|---|
| **Theorem S.** A(τ) = (C ⊕ M_0) ⋉ (U ⊕ M_1) symmetrically. Suppose τ = Σ ξ^i ⊗ R_i for a basis of M_0^* and Σ_{i=0}^{a} rk R_i ≤ r + b, where R_0 = −Σ R_i (or τ is a limit of such tensors). Then A(τ) is smoothable, by degenerating a product of a+1 square-zero algebras. The mirror statement, with U and M_0 exchanged, is exactly "M principal". | proved | SmoothingsAvoidingTheModule.md §2 |
| **Counterexample, length 14.** n = 7, a = 3, b = 4, r = 6: slice space Γ_1ξ^1 + Γ_2ξ^2 + Γ_3ξ^3 with three generic planes Γ_i ⊂ C^4. A(τ) is smoothable by Theorem S, but a p = 1 Koszul flattening of rank 15 > 14 shows border rank ≥ 8, so M is not principal. (Consistent with Jelisiejew–Landsberg–Pal: every such module is principal for n ≤ 6.) | proved | SmoothingsAvoidingTheModule.md §3.1 |
| **Counterexample on the collision shape, length 16, and an infinite family.** n = 8: the rank-one locus of the slice space is exactly r − 1 = 6 reduced isolated points with zero tangents, M is not principal (collision lemma, and independently a Koszul flattening), and A(τ) is smoothable. The construction extends to n = 2m + 2 for all m ≥ 3. So no soundness proof can rest on the rank-one geometry of the slice space. | proved | SmoothingsAvoidingTheModule.md §3.2 |
| The reduction's actual outputs are padded, so A(τ) is a fibre product A(τ_s) ×_C S_p with Hilbert function (1, r+a+b−N_1, N_1). The swapped module U ⊕ M_1 is principal on every hard instance, yes or no. Theorem S requires (a+1)·min-rank ≤ r+b, and the lift instances miss this count by exactly N_1 − 1. | proved; the principality claim modulo a corollary of the square-zero-modules note | SmoothingsAvoidingTheModule.md §4–5 |
| **Criterion.** M is principal iff some smoothing of A(τ) has n of its 2n points on which 1, y_1, …, y_r span all functions over the valuation ring. | proved, curve selection taken as classical | SoundnessOfTheIdealization.md, claim 1 |
| Any split of the 2n points into n + n gives limit ideals L, L′ with LL′ = 0 and dim Ann(L) ≥ n, jointly bigradable; if dim Ann(L) = n, the collision shape excludes L. An explicit ideal span(y_J) ⊕ M_1 passes all these necessary conditions for every τ. | proved | SoundnessOfTheIdealization.md, claims 2–6 |
| **Locality.** An algebra is smoothable iff each local factor is, so adjoining idempotents or points cannot make the ideal intrinsic. M is not cyclic over any commutative algebra containing the base, and every idealization has n-dimensional graded ideals meeting the socle of the base. | proved | Encodings.md, claims 1, 2, 8 |
| For A_k(τ) = C[U]/(U)^k ⋉ M the nested theorem holds for every k ≥ 2, and soundness is equivalent to one lemma: some smoothable n-dimensional ideal avoids S^{k−1}U. k = 2 (that is, A(τ)) is the best choice. | proved | Encodings.md, claims 6, 7, 9 |
| **Binding tensors.** Minimal border rank of concise binding tensors, with binding witnesses supplied, is many-one equivalent to smoothability. On binding tensors the Strassen, End-closed and 111-equations only test "is the structure tensor of an algebra". | proved modulo Bläser–Lysikov, Jelisiejew–Landsberg–Pal and Cartwright–Erman–Velasco–Viray (statements read) | BindingTensors.md, claims 1, 2 |
| **The slice method cannot reach binding tensors.** The rank-one scheme of the multiplication space of A is positive-dimensional or contains Spec A, so no certificate of the slice-method type exists. | proved | BindingTensors.md, claims 3, 4 |
| **Certificate barrier.** Unless P = NP, every polynomial-time nonsmoothability test (tangent space, cotangent, tangency flattening, fixed invariants) misses infinitely many no-instances of any hardness reduction for smoothability. | proved, conditional on P ≠ NP | BindingTensors.md, claim 5 |
| A × B is smoothable iff A and B are; fibre products over C of smoothable local algebras are smoothable. | proved (standard) | BindingTensors.md; SmoothingsAvoidingTheModule.md §4.2 |

## Open, most promising first

1. **The actual hard instances.** On the padded no-instances of the reduction, is τ_s = Σ π ⊗ R_π with Σ R_π = 0 and |Π| + Σ rk R_π ≤ 2n, or a limit of such? A yes makes A(τ) smoothable there and kills the idealization route outright. A no is what soundness on those instances needs, and by the barrier the proof has to use that the source system has no solution.
2. **Socle avoidance for A(τ)** on the hard no-instances, in particular excluding the smoothable pairs (A(τ), K ⊕ M_1) whose ideals pass every first-order test. This needs a criterion for when a flag of commuting tuples is a limit of diagonalisable ones.
3. **An OR gadget:** a polynomial-time algebra C(A, B), smoothable iff A or B is. Together with the product it would allow a direct reduction that avoids idealizations.
4. Whether smoothability, like border rank, lies in the class of Hilbert's Nullstellensatz.

## Credits

Builds on the repository packages ConciseUniversality, MinimalBorderRankOfConciseTensorsIsNPHard and ConciseMinimalBorderRankConsequences, and on David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/abs/2612.02001v1). Outside results used: Bläser–Lysikov (arXiv 1606.04253); Jelisiejew–Landsberg–Pal (arXiv 2205.05713); Cartwright–Erman–Velasco–Viray (arXiv 0803.0341); Jelisiejew–Šivic (arXiv 2106.13137); Erman–Velasco (arXiv 0812.3342); the Koszul flattenings of Landsberg–Ottaviani; and the preprints arXiv 2610.17875 and 2606.23814. Each file lists which statements and proofs were read.
