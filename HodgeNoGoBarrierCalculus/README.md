# HodgeNoGoBarrierCalculus

**A barrier calculus for the Hodge conjecture on Weil classes: every no-go in the programme typed by the instrument it relativizes to, a charge theorem that explains about twenty of them at once, and a proof that transfer barriers against polarization-using methods on abelian varieties cannot exist unless HC fails.**

Status: written proof, not independently audited; the Hodge conjecture remains open.

## Summary

The repository's hodge/ programme records about 330 heading-level NO-GO statements across 109 reports. This package sorts them by the data the killed method is allowed to see (its instrument), checks the load-bearing proofs, and states what erases each family. Three general results organize the sorting. (1) A relativization-style barrier-transfer theorem: a sound method that factors through an invariant cannot certify a class if a non-algebraic class with the same invariant exists. For rational HC on projective varieties the separating model must be non-projective Kähler, integral, or non-Hodge. On abelian varieties the rational Hodge structure is complete, so no transfer barrier against polarization-using methods can be proved without refuting HC. The polarization is the exact boundary: Voisin's Weil tori kill every polarization-free argument, and this extends here to all dimensions $2n \ge 4$. (2) A charge calculus for the norm-one torus of $K$. Cup product, Pontryagin product, the polarized Fourier transform and K-commuting isogenies all respect charge. The Weil classes are exactly the extreme charge $\pm 2n$. On the Weil-generic fibre every off-middle Hodge class has charge $0$. So the whole functorial closure of the off-middle Hodge data has no Weil component. The Product, Pontryagin-weight, polarization-twisting, divisor-derived and semihomogeneous, line-bundle-complex, singular-branch and relative-square no-gos are all instances of this one theorem, generalized to every $n$. The barrier lifts exactly at special points such as $(E\times E)^n$, which is where Markman's method builds its object. (3) Object-level no-gos (semiregularity and first-order obstructions) are not invariants of the class. Semiregularity is sufficient but not necessary for deformation, so the Hard Semiregularity no-go does not kill the centered-divisor ansatz, contrary to how the programme's master synthesis reads it. Smoothing no-gos are artefacts for rational HC. Every surviving obstacle lives in one step: transporting an algebraic class along the Weil family. The $\Sigma^0_1$ witness search escapes every no-go at once. Transfer barriers do not apply to it, and range barriers only prune it. No no-go in the programme bears on whether the search terminates.

## Results

| Statement | Status |
|---|---|
| Thm 2.2 barrier transfer (sound method factoring through $I$ + separating non-algebraic model ⇒ cannot certify) | PROVED (elementary) |
| Thm 2.3 trichotomy: transfer barriers to rational HC use Kähler, integral, or non-Hodge models | PROVED |
| Thm 2.4(a) rational Hodge structure on $H^1$ is complete for algebraicity on abelian varieties | PROVED |
| Thm 2.4(b)(c) polarization-free arguments are killed for Weil classes (Voisin, $n=2$), and in every dimension $2n\ge4$ | PROVED for $n=2$ (citing Voisin); PROVED modulo analytic GRR for $n\ge3$ |
| Lemma 1.1–1.2, Thm 1.3 charge barrier and budget form, any Weil-type $A$ | PROVED |
| Prop 1.4 off-middle Hodge classes have charge 0 on Weil-generic $A$ | PROVED |
| Cor 1.5–1.6 functorial closure is Weil-blind; about 20 repository no-gos as corollaries, Product No-Go for all $n$ | PROVED (one item uses a cited level lemma) |
| Prop 1.7 charge barrier lifts at $(E\times E)^n$; Weil classes are divisor products there | PROVED |
| Prop 3.1 semiregularity not necessary ($L\oplus L$) ⇒ Hard Semiregularity overstated | PROVED |
| Prop 3.2 smoothing no-gos are artefacts for rational HC | PROVED |
| Prop 3.3 dimension-count no-gos relativize to direct construction; escape = transport | PROVED |
| Thm 4.2 witness search escapes all no-gos; range barriers prune it; no no-go bears on termination | PROVED ((c) by audit of the inventory) |
| Prop 4.3 uncomputable witness degrees are a presentation artefact | PROVED |
| Barrier lattice (§6): 10 families, each no-go typed GENUINE / RELATIVIZED / ARTEFACT / REDUCED | audit, with proof-check column |
| Hodge conjecture for non-split Weil sixfolds, Weil eightfolds | OPEN |

## Obstacles erased (and how)

- **Confirmed GENUINE**: integral failures (kill integral-target methods only); Voisin (kills polarization-free methods); Shoenfield (kills independence routes).
- **Relativized, with named escape**: charge family (escape: build at a special fibre with non-K-equivariant operations, then transport); host/representation family (escape: hosts of type $\mathrm{SU}(n,n)$ or derived symmetries); object-deformation family (escape: other objects; equivariant descent and twisting, as in Markman); dimension counts (escape: transport); uncomputable witness degrees (escape: exact algebraic presentations); period-indistinguishability (only theorem-level transcendence is blind).
- **Artefacts**: smoothing and local-analytic no-gos; integral parity no-gos applied to rational HC; the EdGFS parity no-go used along the Weil locus (Weil-type ppavs are not very general); complexity-transfer guardrails; Chow-level and birational-invariant barriers.
- **Reduced to equal strength (no progress)**: Hodge-level barriers (need a level-$n$ correspondence); $p$-adic lifting (needs algebraization).

## Open questions

1. Transport: for the Weil family of dimension 8 (and non-split 6), is there an object at a special fibre whose class has a Weil component and which deforms along the whole Weil locus? Semiregularity of higher-genus secant-square objects is the explicit test.
2. Is there a charge-type invariant for the transport step itself, i.e. an invariant of objects at special points that is preserved by deformation along the Weil locus and detects the Weil component?
3. Does Theorem 2.4(c) hold for analytic cycles, not only for Chern characters, in dimension $\ge 6$?
4. The level lemma used in Cor 1.6(vi) (images of level-1 Hodge structures in $H^{4n-3}$ of a Weil-generic $A$ lie in $\omega^{2n-2}\cup H^1$) is cited, not re-proved here.

## Credits

A. Weil; B. Moonen and Yu. Zarhin; C. Voisin (IMRN 2002); P. Deligne (absolute Hodge cycles); Y. André (motivated cycles); R.-O. Buchweitz and H. Flenner (semiregularity); E. Markman (arXiv 2502.03415, 2509.23403); C. Schoen (Compositio 114, 1998); A. Beauville (Fourier transform on abelian varieties); P. Engel, O. de Gaay Fortman and S. Schreieder (arXiv 2507.15704); M. Atiyah and F. Hirzebruch; J. Kollár; O. Benoist and J. C. Ottem; C. Simpson (TCS 392, 2008); J. Grivaux; N. O'Brian, D. Toledo and Y. Tong; E. Cattani, P. Deligne and A. Kaplan; G. Baldi, B. Klingler and E. Ullmo; J. Shoenfield; H. Hironaka; W. Fulton. Earlier no-go statements are from the repository's hodge/ programme, cited by report file name in Proof.md.
