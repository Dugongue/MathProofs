# The Andrews–Curtis conjecture: exact logical form, bounded versions, an invariant barrier, and the status of AK(3)

**Status: informal, not independently audited.** Written proofs in [Proof.md](Proof.md). No Lean, no computation. The Andrews–Curtis conjecture (ACC) is **OPEN**; nothing here settles it.

## Summary

ACC says that every balanced presentation of the trivial group can be reduced to the standard presentation by Andrews–Curtis (AC) moves. It is sometimes listed among problems with a "Σ¹₁ / Π¹₁ logical signature". That is wrong: ACC is a **Π⁰₂** arithmetical sentence, and its natural uniform family is **Σ⁰₁**. A Σ¹₁ encoding has nothing to act on. This package works out what the arithmetical form does give:

1. the exact form of ACC, of the stable conjecture, and of statements about single presentations;
2. an equivalence: a *computable* bound on the number of AC moves exists exactly when ACC holds **and** Magnus's triviality problem for balanced presentations is decidable. Bridson's and Lishak's lower bounds then show that any such bound grows faster than every tower of exponentials of fixed height;
3. a barrier: no invariant of the (simple) homotopy type of the presentation complex can ever certify a counterexample;
4. a **correction** to a claim that is often repeated: AK(3) has **not** been shown AC-trivial, and its *stable* AC-triviality, announced in 2024, was withdrawn by the same authors in 2025;
5. one small new equivalence: ACC holds iff every balanced presentation of the trivial group is AC-equivalent to a thickenable one. This follows from Lackenby's 2026 theorem, by the same reasoning he uses for the stable version.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The set BT of balanced presentations of the trivial group and the set AT of AC-trivial presentations are both Σ⁰₁ (c.e.). ACC is the Π⁰₂ sentence BT ⊆ AT, and the stable conjecture is likewise Π⁰₂. "P is a counterexample" is Σ⁰₁ ∧ Π⁰₁, and ¬ACC is Σ⁰₂ | PROVED |
| 2 | "AK(n) is AC-trivial" is Σ⁰₁. If it is true, Robinson arithmetic proves it, so it cannot be true and unprovable. "AK(n) is not AC-trivial" is Π⁰₁ and could be true but unprovable. No statement in this family is forcing-sensitive | PROVED |
| 3 | For computable f let ACC_f say that every P ∈ BT of length ℓ has AC(P) ≤ f(ℓ). Then ACC_f is Π⁰₁, and the following are equivalent: (i) ACC_f for some computable f; (ii) ACC holds and BT is decidable (Magnus's problem has a positive answer) | PROVED (written-out form of a remark in Lackenby 2606.06122 §1) |
| 4 | Every f in (i) satisfies f(24(n+1)) ≥ Δ(⌊log₂ n⌋) for infinitely many n, where Δ(0)=2 and Δ(m+1)=2^{Δ(m)} | PROVED from Bridson 1504.04187 Theorem A (opened) |
| 5 | For P ∈ BT the presentation complex K_P is contractible and simple-homotopy equivalent to a point. So every invariant of the simple homotopy type, or of anything coarser, is constant on BT and can certify no counterexample to ACC or to the stable conjecture | PROVED (barrier; standard ingredients) |
| 6 | ACC ⇔ every P ∈ BT is AC-equivalent to a thickenable presentation. Also: stable ACC ⇔ every P ∈ BT is stably AC-equivalent to a thickenable one | PROVED from Lackenby 2606.06122 Theorem 1.3 (the stable form is stated there) |
| 7 | AK(3): AC-triviality open; stable AC-triviality also open according to the sources we opened. The 2024 claim (2408.15332 v1) is withdrawn in v2 because of a misprint in Myasnikov–Myasnikov–Shpilrain 2002. The alternative proof 2501.18601 depends on the same misprinted input | CORRECTION |
| 8 | Σ¹₁ method: the honest uniform family is Σ⁰₁. It compiles by MRDP to one integer polynomial, and the analytic or Witt encodings add nothing. A geometric non-solvability certificate for a compiled instance P ∈ BT would be exactly the missing Π⁰₁ non-AC-triviality invariant, which by Result 5 cannot come from homotopy data | NO-GO (proved barrier, elementary) |

## What the Σ¹₁ method did and did not give

*Step 1 (witness extraction).* There is no infinite witness. An AC-trivialisation is a finite list of moves, and triviality of a presented group has a finite certificate. ACC has the form ∀P (∃ finite certificate of triviality → ∃ finite AC path), which is Π⁰₂.

*Step 2 (compile).* Only the Σ⁰₁ set AT is worth compiling. Matiyasevich–Robinson–Davis–Putnam gives one polynomial D(p, y) over ℤ with P ∈ AT ⇔ ∃y ∈ ℕ^k D(⌜P⌝, y) = 0. The function-ring compilers (O(ℂ²) with z_j and e^{2πiz_j}, from D. Ganz, Hexagon 2612.00734, or W(ℤ) with a Frobenius) contain ℤ Diophantinely, so they also encode AT. But their extra Σ¹₁ power has nothing to encode.

*Step 3 (geometry).* Nevanlinna, rigidity or p-adic Hodge arguments on a compiled instance can at best prove non-solvability, which is a Π⁰₁ fact. For P ∈ BT that fact says "P is not AC-trivial": it would refute ACC. So the geometric step is *equivalent* to finding an AC-invariant that separates some P ∈ BT from the standard presentation. Result 5 shows that no homotopy-theoretic invariant does this. Compilation preserves the many-one degree, so it cannot make this search easier.

*Attack on the problem itself.* Results 3, 4 and 6 are the substantive content. Result 3 isolates exactly what a "bounded" proof of ACC would also prove: decidability of triviality for balanced presentations, a well-known open problem of Magnus. Result 4 shows that such a bound, if it exists, is astronomically large. Result 6 reduces ACC to moving every presentation of the trivial group into the thickenable (3-manifold) class, where Perelman's theorem already gives AC-triviality.

## Prior art

Andrews–Curtis 1965; Akbulut–Kirby 1985 (the AK(n) family); Miller–Schupp 1999 (the MS family); Myasnikov–Myasnikov–Shpilrain 2002; Bridson 2015 (arXiv 1504.04187, Theorem A); Lishak 2015 (arXiv 1504.00418); Shehper, Medina-Mardones, Fagan, Lewandowski, Gruen, Qiu, Kucharski, Wang, Gukov (arXiv 2408.15332, v2 Feb 2025); Lisitsa (arXiv 2501.18601); Lackenby (arXiv 2606.06122: Theorems 1.1–1.3 and the remark on computability of AC(P)); Wright 1975 (AC moves and 3-deformations); Magnus's triviality problem (Kourovka Notebook 1.12, as cited by Lackenby). Our earlier package on independence versus decidability (`SetTheoreticIndependenceVersusTheDecidabilityHierarchy`) covers the absoluteness remark in Result 2.

## Open questions

- Is BT decidable (Magnus)? By Result 3, a negative answer would rule out every computable bound, even if ACC is true.
- Is there an AC-invariant of balanced presentations of the trivial group that is not a simple-homotopy invariant? This is the only possible route to a counterexample. Quinn-type TQFT invariants of 2-complexes are the known candidates; we did not assess them.
- Re-derive the misprinted step of Myasnikov–Myasnikov–Shpilrain independently, and decide whether the length-25 presentation of 2408.15332 (AC-equivalent to AK(3)) is stably AC-trivial.

## Credits

Mathematics as cited above. Hierarchy placement, the written proofs of Results 3–6 and the correction write-up are ours. Informal, not independently audited.
