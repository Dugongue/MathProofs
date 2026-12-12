# Every projective family is the scheme of lines through a moving point, but relative Fano schemes of smooth hypersurface families are isotrivial

**Status: informal written proofs, not independently audited.**

Hexagon 2612.00619 (D. Ganz) proves that every projective scheme W over an infinite field is the full scheme of lines F(X) of a smooth hypersurface X. That paper also realises an arbitrary projective family over a projective base by two-point evaluation of *conics* on one fixed hypersurface. This package asks the family question for *lines*, in two forms.

1. **Relative Fano schemes.** Is every family W → B the relative scheme of lines F(X/B) of a smooth family of hypersurfaces X → B? Over a proper connected base the answer is no. The coarse moduli space of smooth hypersurfaces is affine, so every such family is isotrivial, and F(X/B) is too. A pencil of conics with a degenerate member, a Kodaira fibration and any non-flat family are therefore all excluded. Over any base the answer is yes after a finite stratification.
2. **Lines through a moving point.** With the hypersurface fixed and only the point moving, every projective family W → B over a projective base is realised. There is one smooth hypersurface H and a closed immersion p: B → H such that, for every test scheme, the lines of H through p(b) form exactly W_b. One mark and degree one suffice. This is the degree-one, one-mark analogue of Ganz's two-mark conic theorem (2612.00619, Thms 1.2 and 8.1). There the isotriviality obstruction does not arise, because the target never moves.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Let B be a proper connected scheme over a field and X → B a flat family in a Brauer–Severi scheme whose geometric fibres are smooth degree-d hypersurfaces. Then all geometric fibres of X, and hence of F(X/B), are isomorphic. Over an algebraically closed field of characteristic 0, with B reduced and d ≥ 3, X and F(X/B) become constant after a finite étale surjective base change. | PROVED (classical input: Mumford's affine coarse moduli of smooth hypersurfaces) |
| 1.1 | Hence a family W → B over a proper connected reduced base, over an algebraically closed field of characteristic 0, is F(X/B) for a smooth hypersurface family only if it is étale-isotrivial; in particular it must be flat with all geometric fibres isomorphic. Trivial families W₀ × B do occur. | PROVED |
| 2 | Let K be an infinite field, B of finite type over K and W ⊂ B × P^m closed. Then B is a finite disjoint union of locally closed B_i carrying smooth hypersurface families X_i ⊂ P^{N_i} × B_i with F(X_i/B_i) ≅ W ×_B B_i. | PROVED |
| 3 | Let K be an infinite field, B projective over K and W → B projective. There are a smooth hypersurface H ⊂ P^N_K (every sufficiently large degree) and a closed immersion p: B → H with U(H) ×_{H,p} B ≅ W over B. Here U(H) is the universal line with its evaluation map. In words, the lines of H through p(b) form W_b scheme-theoretically, uniformly in families. Moreover F(H) equals the line scheme of an explicit relative cone. | PROVED (from 2612.00619 §2.2) |
| 3.1 | One smooth hypersurface carries, as schemes of lines through its points, every member of a Hilbert scheme Hilb^P(P^m), and every zero scheme of a system of forms of a fixed format. These are the analogues of 2612.00619 Cor 13.2 and Thm 13.1. | PROVED |
| 4 | Murphy's law: every complete local ring of a point of a finite-type K-scheme (K infinite) occurs on F(X) of a smooth hypersurface. No fixed degree and no fixed ambient dimension suffices. | PROVED; the first half is immediate from 2612.00619, the second is from SchemeOfLinesSharpBounds Thm A |
| 5 | Motivic corollaries. Every Voevodsky motive M^c(W) of a projective scheme is M^c(F(X)). Every Chow motive and Hodge structure H^k of a smooth projective variety is that of a smooth F(X). The nonzero square-zero element of K₀(Var_Q) from GrothendieckRingNotReduced is [F(X₁)] − [F(X₂)] for smooth hypersurfaces X₁, X₂ of the same degree in the same P^N. | PROVED (immediate) |
| Q1 | Over an affine base, for example B = A¹, is every family F(X/B) for a single smooth hypersurface family? Theorem 1 does not obstruct this. | OPEN |
| Q2 | Over a proper base, is every étale-isotrivial family realised? This needs a G-equivariant version of 2612.00619 for finite G. | OPEN |
| Q3 | Isotriviality for smooth complete-intersection families. This would follow from affineness of their coarse moduli, which is known only in some cases (Benoist). | OPEN |

## Comparison with 2612.00619

- Ganz, Thm 8.1: one smooth hypersurface, two moving marks, degree-two maps. Theorem 3 here: one smooth hypersurface, one moving mark, degree-one maps. Two marks cannot work in degree one, since a line through two distinct points is unique (2612.00619 Prop 12.3). With one mark the variety of lines through a point carries the whole family.
- Ganz §6.1 recalls the classical description of lines through a point by Taylor components. The family statement and the scheme-theoretic identification over test bases are not stated there.
- Theorem 1 explains why the target must stay fixed: a moving smooth target over a proper base cannot move in moduli.

## Credits

- D. Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*, Hexagon 2612.00619. Its §2.2 line-preservation argument is used for Theorems 2 and 3, and its Lemma 11.1 for constancy of projections in families.
- D. Mumford, *Geometric Invariant Theory*, Ch. 4 §2: smooth hypersurfaces of degree ≥ 3 are stable, and their coarse moduli space is affine. Also A. Javanpeykar and D. Loughran, arXiv:1511.09291, for the statement over Z, and O. Benoist (JEMS 2014; arXiv:1111.1589) for complete intersections.
- H. Matsumura and P. Monsky: finiteness of linear automorphism groups of smooth hypersurfaces.
- R. Vakil, *Murphy's law in algebraic geometry*, for the formulation of Result 4.
- Our packages SchemeOfLinesSharpBounds (bounds on equations and embedding dimension) and GrothendieckRingNotReduced (the square-zero class).
