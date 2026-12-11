# Proofs: empty polygons as bands under point–line duality

Status: informal, not independently audited.

## Setup

Use the polarity that sends a point p = (a, b) to the non-vertical line p* : y = a x − b, and a non-vertical line λ : y = m x + c to the point λ* = (m, −c). It is an involution: (p*)* = p. It preserves incidence (p ∈ λ ⟺ λ* ∈ p*), and:

**(V) vertical order.** p lies strictly above λ ⟺ λ* lies strictly above p*.
*Proof.* p_y > m p_x + c ⟺ −c > p_x m − p_y = p*(m). ∎

For a nonempty finite set X of points define the lower and upper envelopes of the dual lines,

L_X(m) = min_{x ∈ X} x*(m),  U_X(m) = max_{x ∈ X} x*(m),

and the *band* B(X) = {(m, y) : L_X(m) ≤ y ≤ U_X(m)}. Say a line q* *stays in the band* if L_X(m) ≤ q*(m) ≤ U_X(m) for every m ∈ ℝ, and *leaves the band* otherwise.

## Proposition 1 (convex hull membership is band containment)

For every point q: q ∈ conv(X) ⟺ q* stays in B(X).

*Proof.* q ∉ conv(X) ⟺ some line strictly separates q from the compact convex set conv(X). Strict separation is an open condition on the line, so the line may be taken non-vertical: λ : y = mx + c. There are two cases.
- q strictly above λ and X strictly below λ. By (V) this says −c > q*(m) and −c < x*(m) for every x ∈ X, that is, q*(m) < −c < L_X(m). Such a c exists iff q*(m) < L_X(m).
- q strictly below λ and X strictly above. Such a c exists iff q*(m) > U_X(m).
So q ∉ conv(X) ⟺ q*(m) < L_X(m) or q*(m) > U_X(m) for some m ⟺ q* leaves B(X). ∎

## Corollary 2 (dual of holes)

Let P be finite and X ⊆ P with |X| = k ≥ 3.
1. X is in strictly convex position ⟺ for every x ∈ X, the line x* leaves the band B(X ∖ {x}). Equivalently, every line of X* contributes a piece of positive length to the upper or the lower envelope of X*.
2. X is a k-hole of P (strictly convex and conv(X) ∩ P = X) ⟺ (1) holds and every line p*, p ∈ P ∖ X, leaves the band B(X).

*Proof.* (1) applies Proposition 1 to q = x and the set X ∖ {x}. For the reformulation: if x*(m) > U_{X∖x}(m) at some m, then x* is the strict maximum near m, so it carries a piece of positive length of the upper envelope of X*; the lower case is symmetric; conversely a piece of positive length on which x* is the envelope contains a point where x* is the strict maximum (or minimum), since distinct lines agree at only one point. (2) applies Proposition 1 to each p ∈ P ∖ X. ∎

Under this dictionary "no ℓ collinear points" becomes "no ℓ concurrent lines". So the ℓ = 4 empty-hexagon question (see `EmptyHexagonsWithCollinearTriples`) is equivalent to: *does every sufficiently large arrangement of distinct non-vertical lines with no 4 concurrent contain 6 lines, each carrying an edge of the envelope of the six, such that every other line of the arrangement leaves their band?*

## Proposition 3 (holes are not faces)

1. A face (2-cell) of the arrangement P* corresponds to a class of non-vertical lines inducing one fixed partition of P into the points above and the points below. The points of P whose dual lines bound the face are the points through which a line of the class can be moved while keeping the rest of the partition.
2. There is no injection from the k-holes of P into the faces of P* in general: n points in convex position with no three collinear have C(n, k) k-holes, while an arrangement of n lines has at most C(n, 2) + n + 1 faces. For k = 3 and n ≥ 7 (C(n, 3) > C(n, 2) + n + 1 once n ≥ 7) and for every fixed k ≥ 3 and large n, the holes outnumber the faces.

*Proof.* (1) A point c on no line of P* is λ* for the non-vertical line λ = c* through no point of P. By (V), c is above p* iff p is above λ, so the face containing c, which is fixed by the above/below pattern of c relative to the lines p*, corresponds to the partition that λ induces. A bounding line p* of the face is one that c can reach while staying in the closure of the face, that is, λ can be moved inside the class until it passes through p. (2) A line arrangement of n lines has at most C(n, 2) + n + 1 faces (each new line adds at most as many faces as the number of lines it crosses plus one). Count: C(7, 3) = 35 > 21 + 8 = 29, and C(n, 3) − C(n, 2) − n − 1 is increasing for n ≥ 7. ∎

So faces of arrangements correspond to *line separations* of the dual set (the objects of k-set and halving-line theory), not to empty polygons. Statements about "k-gon faces in arrangements with only double and triple points" are therefore statements about separations of point sets with no 4 collinear. They are not duals of the hole problem.

## Remark 4 (choice of chart)

The polarity singles out the vertical direction. Its dual is the point at infinity of the vertical lines, which no dual line passes through. Holes are invariant under projective transformations that keep the line at infinity off conv(P). Under such a transformation the dual picture changes by a projective transformation that keeps the distinguished point off the closed band region of the relevant lines. Both sides of Corollary 2 are therefore projectively meaningful once this one extra point (or line) is fixed. Plain projective duality, with no distinguished point, cannot express convex position. Any two 4-point sets in general position are projectively equivalent (projective frames), so four points in convex position can be mapped to a triangle with an interior point. Convex position and holes depend on the chosen affine chart.
