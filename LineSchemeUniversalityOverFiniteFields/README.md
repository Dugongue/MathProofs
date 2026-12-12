# LineSchemeUniversalityOverFiniteFields

**Every projective scheme over a finite field is the scheme of lines of a smooth hypersurface, and of smooth complete intersections of every codimension, over that same finite field. Over Dedekind bases the realisation can have good reduction at any prescribed finite set of primes. Over all of Spec ℤ it fails in dimension ≤ 3.**

The theorem that every projective scheme is the scheme of lines of a smooth hypersurface (Hexagon 2612.00619, D. Ganz) needs an infinite field. The reason is that it picks a rational point in a dense open set of equations. Over F_q we combine two ingredients:

- Wutz's Bertini theorem for hypersurfaces containing a singular subscheme (a positive density of smooth members);
- a new sieve showing that the members whose scheme of lines is wrong have density 0.

The sieve splits one equation into p + 1 disjoint *coefficient windows* along the universal line, one per Grassmannian chart. Each window behaves as an independent random equation in the Bucur–Kedlaya style. Heintz's Bézout inequality then bounds the number of components at each step by a polynomial in d, while each window kills a component with probability q^{−(d/(p+1) − O(1))}.

## Results

| # | Statement | Status |
|---|---|---|
| 1.2 | For S = W × P¹ (Ganz embedding) in P^N, Prob_{h ∈ I_S(d)(F_q)}(F(V(h)) ≠ W) ≤ C · d^p · q^{−d/(p+1)+O(1)} → 0, uniformly in q | PROVED (unaudited) |
| 2.1(1) | W projective over F_q, N ≥ κ(W)+3: for d ≫ 0 a smooth hypersurface H ⊂ P^N_{F_q} has F(H) ≅ W, universal line W × P¹; the good equations have density exactly Wutz's constant c_S = ζ_{P^N−S}(N+1)^{−1} ∏_e ζ_{S_e}(N−e)^{−1} > 0 | PROVED (unaudited; uses Wutz, arXiv:1611.09092, Thm 1.2) |
| 2.1(2) | Same for smooth complete intersections of every codimension c over F_q, N ≥ κ(W)+2+c | PROVED (unaudited) |
| 2.2(2) | If W(F_q) = ∅ and F(H) ≅ W for H ⊂ P^N_{F_q} of degree d, then N < 1 + d(d+1)/2 | KNOWN input (arXiv:2111.10976), consequence recorded |
| 2.2(4) | Relative Fano schemes of smooth hypersurfaces over 𝕎(k) can be non-flat in the shape of any non-liftable scheme | PROVED (unaudited) |
| 3.1 | R Dedekind (not a field), W flat projective over R, Σ a finite set of primes: there is X ⊂ P^N_R smooth over a dense open U ⊃ Σ with F(X)_U = W_U | PROVED (unaudited) |
| 3.2 | A smooth complete intersection over Spec ℤ of dimension ≤ 3 (all degrees ≥ 2) is a quadric, so its Fano scheme is smooth; smooth cubic and (2,2) surfaces over ℤ do not exist (mod-2 count) | PROVED (Fontaine–Abrashkin input; probably known) |
| 3.3 | Conditional on Fontaine's conjecture (h^{i,j} = 0 for i ≠ j), no smooth hypersurface of degree ≥ 3 exists over ℤ, so U = Spec ℤ is out of reach for hypersurface universality | CONDITIONAL on that conjecture |

Positive characteristic over infinite fields is already in 2612.00619, Thm 2.1, whose proof is characteristic-free. The finite-field case and the integral statements are what this package adds.

## Open questions

1. Can the degree threshold in Theorem 2.1 be chosen independently of q for a fixed embedded W defined over ℤ? It can along towers F_{q^m}, m ≫ 0, by Lang–Weil.
2. Is there, over F_q, an explicit (non-random) smooth equation with F = W, in the spirit of 2612.00619 §5 for conics?
3. Over Spec ℤ in dimension ≥ 4: does any smooth projective ℤ-scheme have a non-reduced Fano scheme of lines?
4. Finite-field analogues of the stable-map and Hilbert-scheme forms (2612.00619 Thm 7.1, Cor. 8.2). The window sieve appears to apply verbatim to the coefficient ideals of Ganz §7; this has not been written out.

## Credits

- Hexagon 2612.00619, D. Ganz, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface* (the model S = W × P¹, the projectivised ideal test, the rank lemma).
- F. Wutz, arXiv:1611.09092; J. Gunther, arXiv:1510.04733 (Bertini with a singular base scheme over F_q); B. Poonen, *Bertini theorems over finite fields*.
- A. Bucur and K. Kedlaya, *The probability that a complete intersection is smooth* (decoupling device).
- J. Heintz (Bézout inequality).
- J.-M. Fontaine, V. Abrashkin (smooth proper schemes over ℤ); M. I. de Frutos Fernández, S. Garai, K. Isham, T. Murayama, G. Smith, arXiv:2111.10976 (rational planes over finite fields); J.-P. Serre (non-liftable variety).
