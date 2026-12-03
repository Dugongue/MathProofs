# Closed smooth embeddings in even codimension: barriers

**Status.** Open for every m ≥ 2c−2. Manin–Weinberger (§1.1) write that they do not know what to expect for closed manifolds. This file proves that the available tools cannot give hardness for oriented sources, and identifies one loophole.

Throughout, n = m + c, c is even, and M is closed.

## Known decidable range

In the metastable range 2n ≥ 3(m+1), that is m ≤ 2c−3:
- smooth embeddability is equivalent to a Z/2-equivariant map from the deleted product to S^{n−1} (Haefliger);
- that problem is decidable (Čadek–Krčál–Vokřínek).

## Barriers (proved)

**B1 (Manin–Weinberger, Lemma 4.1).** A closed oriented embedded M has normal Euler class 0. So p_{c/2}(ν) = 0 rationally, and every rational condition on the normal bundle becomes linear. Any reduction that passes only through formal-immersion data ends in a decidable problem.

**B2 (localisation).** Let P ⊂ R^n be closed and oriented, and let W ⊂ P be a compact codimension-0 submanifold. Then e(ν_W) = e(ν_P)|_W = 0. Consequences for the boundary family of [EmbeddingsWithBoundary.md](EmbeddingsWithBoundary.md):
- No closed oriented manifold containing M × D^k can carry its hardness. In particular the double M × S^k fails, and so does every cap-off.
- Embeddability of M × S^k in R^{m+k+c} is sandwiched between two decidable conditions:
  - **necessary:** ν_M has a rank-c representative with e = 0;
  - **sufficient:** M immerses in codimension c−1.

**B3 (the Haefliger–Wu stage is decidable at every m).**
- The deleted product has dimension 2m, and S^{n−1} is (n−2)-connected.
- Since 2m ≤ 2(n−2)+1 for c ≥ 2, the equivariant-map problem lies in the stable range of Čadek–Krčál–Vokřínek.

So any undecidability of closed embeddings must come from the failure of the Haefliger–Wu criterion, that is, from Goodwillie–Weiss stages T_k with k ≥ 3.

**Conjecture (heuristic only).** Closed simply connected smooth embeddability in codimension ≥ 3 is decidable.
- Browder–Wall reduce the problem to a Poincaré embedding together with a bundle reduction.
- Once e = 0, the rational models of the complement are determined by M.

## The loophole: non-orientable sources (open)

Lemma 4.1 uses untwisted excision. For a non-orientable normal bundle the Thom class is twisted, so only w_c(ν) = 0 is forced. For example, RP² ⊂ R⁴ has twisted normal Euler number ±2 (Whitney–Massey).

Orientable codimension-0 pieces of a non-orientable embedded manifold can carry e ≠ 0. So the test e² = p_{c/2} on oriented 2c-cycles is not ruled out by B1 or B2. Two pieces are missing:
- an explicit example with ⟨e(ν)², Q⟩ ≠ 0 on an oriented 2c-cycle;
- a construction turning an integer solution into a closed embedding. This is outside the metastable range, so there is no h-principle to use.

## Codimension two (plausibly decidable on highly connected sources)

A closed M^m ⊂ R^{m+2} has trivial normal bundle and bounds a parallelizable Seifert hypersurface. For (q−2)-connected M^{2q−1}, embeddability reduces to whether the linking form bounds an even lattice. That is a genus question, so it is decidable.

## For review
- The free Z/2 hypotheses in Čadek–Krčál–Vokřínek.
- Massey's RP² theorem, which we cite secondhand.
