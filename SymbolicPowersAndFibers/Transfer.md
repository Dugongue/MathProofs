# Powers after fixing a nonzero Gram or a full tensor invariant value

This is a transfer of [the symplectic power argument](Powers.md). It concerns the radical ideals in the actual affine ambient spaces. Knowing only the abstract isomorphism type of a fiber would not suffice.

## Claims

Over an algebraically closed field the following prime ideals have primary ordinary powers of every positive order.

1. Any attained fixed symplectic Gram in the space of all rectangular matrices, with no restriction on characteristic.
2. The radical of any attained ordinary symmetric Gram ideal in characteristic two.
3. The ideal of a nonempty **full** invariant fiber on the characteristic-two frame charts of [Quotient](Quotient.md), taken in the polynomial ring of the whole tensor space.

Consequently their ordinary Rees algebras are normal and the associated graded rings are domains by the valuation argument of [Powers](Powers.md). This does not assert primary powers for the unreduced trace equations.

## Local principles

For a prime $P$ in a Noetherian ring, primary powers imply that each $P^j/P^{j+1}$ is torsion free over the quotient: multiplication by an element outside $P$ cannot send a class to zero. Conversely these torsion-free pieces give primary powers by induction or by taking the first nonzero class below the specified order. It suffices to check this near the vanishing set.

For the cones of [Powers](Powers.md), one may add free polynomial coordinates, localize, and append independent coordinate equations without losing primary powers. The associated graded for $(P,z_1,\ldots,z_m)$ in a polynomial extension is the old associated graded with polynomial variables of order one for the $z_i$ and order zero for the free variables. This follows coefficientwise. More generally a smooth pullback preserves the torsion-free pieces wherever the pulled-back quotient is integral. Indeed flatness pulls back the graded pieces, and a finite torsion-free module over a domain embeds into a finite free module by clearing denominators. Torsion freeness also descends through faithfully flat extensions of domains, by testing multiplication by each nonzero element.

Two further observations will be useful. A smooth coordinate factor constrained to one fixed point is locally handled by étale coordinates at that point, restricting around the chosen point to exclude other points of the étale fiber. Conversely, if a point condition on a smooth factor and an ideal on an independent factor together have primary powers locally, then the original ideal does too. Restrict a relation witnessing failure to the constant section: the extended relation holds in the product, and membership in the enlarged power restricts to membership in the original power. A multiplier outside the original prime stays outside the enlarged prime at the corresponding local ring.

## Symplectic case

Take a rank-$r$ fixed alternating Gram on $p$ columns in symplectic dimension $h$. Make a constant domain change putting the nonsingular block first and the radical last. Work in the ambient open where the first $r$ columns have invertible Gram $B$. They are a frame for a varying nonsingular alternating block. Locally in $B$ use symplectic elimination to identify it regularly with a fixed standard block. Thus the first columns have independent coordinates given by $B$ and an ordinary symplectic frame. Locally complete that frame; write the remaining columns in its span and its perpendicular. The cross Gram vanishes precisely by setting their coordinates along the frame to zero, with invertible coefficient matrix. Modulo those coordinates the remaining Gram is the standard symplectic nullcone equation in the perpendicular. The full ideal is therefore the fixed-block coordinate equations, the zero cross coordinates, and the nullcone ideal, with a free smooth frame factor. The nullcone is integral and the frame base irreducible. Apply the local principles and [Powers](Powers.md).

## Ordinary Gram in characteristic two

Fix the column sums as well as the Gram. For odd ambient dimension these are independent linear coordinates and the other equations become a fixed symplectic Gram on the orthogonal complement of the canonical unit vector. For even ambient dimension consider first all columns with one additional free marked column, with alternating form $I+ww^t$. The intermediate fiber is obtained by fixing the augmented alternating Gram and then setting the marked column to $w$. On the open set of nonzero marked columns the augmented Gram map is a product of the fixed-mark map with a smooth free variable, locally by symplectic basis completion. Primary powers of the unrestricted augmented Gram ideal therefore descend. The fixed-mark equations prescribe the ordinary Gram and column sums scheme-theoretically, by extracting the cross column and undoing its rank-one correction. By [Gram](Gram.md) this is the radical ideal in question.

## Full tensor fibers

At a given point choose one invariant frame chart with the local reference frames of [Quotient](Quotient.md). The intermediate base is $H$ times the normalized base. In the tensor source one has the compatible product of $H$ with the normalized source, by applying the inverse frame coordinate. These are ambient isomorphisms on opens, before taking fibers. Fixing the intermediate Gram and column sums imposes the final fiber ideal on the normalized factor **and** one point condition on $H$. By the previous paragraph and the constant-section argument, the normalized fiber ideal has primary powers. Restoring the free group factor proves the result for the full invariant fiber. The chart contains its entire fiber since its defining denominators are invariant. The local check therefore establishes the assertion for the prime ideal in the original polynomial ring.
