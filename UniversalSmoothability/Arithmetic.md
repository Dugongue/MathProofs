# One rational pencil, every completion, and an undecidable global test

A split formal smoothing over $k$ is a degeneration from a split algebra over $k((t))$ with table regular at $t=0$. This is an arithmetic requirement on the generic fibre. Throughout, geometric smoothability alone means membership after algebraic closure.

## Arithmetic theorem

Assume the assertion that $\mathbb Z$ is Diophantine in $\mathbb Q$ from the preprint of Ashay Burungale and Manjul Bhargava, [Hilbert's tenth problem over totally real number fields](https://arxiv.org/abs/2612.08971). We use this external input without verifying its proof. There is a **fixed** rational affine line of multiplication tables $\mu(u)$ of one length, with radical cube zero, having the following properties.

* For every integer input $u$ there is a split formal smoothing over every completion of $\mathbb Q$ and over $\mathbb C$.
* On nonnegative integer inputs, existence of a split formal smoothing over $\mathbb Q$ is computably enumerable complete under many-one reductions.
* The same decision on this line results if a rational-function degeneration with split generic fibre is required.

In particular no list of tests consisting just of existence over the completions, even the entire list, gives the global decision on this family. The result does not claim undecidability of complex smoothability.

**Proof.** By the Davis–Putnam–Robinson–Matiyasevich theorem choose a fixed Diophantine representation of a computably enumerable complete set. Nonnegativity of integer witnesses can be imposed by four squares. Use the stated external input to replace integer quantifiers by rational ones with polynomial constraints. Keep the input as a variable $v$ with the single extra equation $v=u$. The number of coordinates and the degrees are fixed, and all coefficients are affine in $u$.

Embed the affine witness space as the standard open of projective space $P$. By Bjorn Poonen, [Existence of rational points on smooth projective varieties, Theorem 1.3](https://arxiv.org/abs/0712.1782), there is a fixed projective variety $Y$ mapping to $P$ with image on rational points exactly this open's rational points. Take the graph in $Y\times P$ using a projective embedding of $Y$. Impose the homogenized witness equations on the $P$ factor. Rational points are equivalent to the affine witnesses, since the graph enforces the chart on rational points. All equations can be made bihomogeneous, then of equal bidegrees in the two groups by multiplying by all monomials of the missing degree. Segre coordinates give projective equations, including the usual two-row minors. The equations remain affine in $u$.

Add the following alternative in a separate projective block with coordinates $a,b$,

$$
(a^2-13b^2)(a^2-17b^2)(a^2-221b^2)=0.
$$

Require all cross products of the old and new blocks to vanish, retaining both lists of positive-degree equations. This realizes the disjoint union. The alternative has no rational point but has a point over every completion. At an odd prime away from 13 and 17, either one unit is a square or their product is, by the two square classes in the residue field and Hensel lifting. At 13 the residue of 17 is 4, and at 17 the residue of 13 is $8^2$ modulo 17. At 2 use $17\equiv1\bmod 8$ and over the reals all three numbers are positive.

For completeness convert the resulting fixed projective system to quadrics. Choose a common degree $D$ at least every equation degree and multiply by all monomials of complementary degree. Introduce projective coordinates $X_\alpha$ for monomials of degree $D$ and impose $X_\alpha X_\beta=X_\gamma X_\delta$ whenever $\alpha+\beta=\gamma+\delta$. These relations identify any two products with the same aggregate exponents by redistributing one unit between two factors at a time, exchanging units of two different variables. Indeed one can fill the first desired factor and then continue on the rest. Thus $X_\alpha^D=\prod_i X_{D e_i}^{\alpha_i}$ and some pure coordinate is nonzero. Normalize it to one. The coordinates with one unit moved out of it give the affine ratios, and the relations express all other coordinates as their monomials. The original degree-$D$ equations become linear and can be multiplied by every coordinate to make them quadratic. This conversion preserves points over each field with no root extraction.

Apply [the linear pencil](Pencil.md) and [split descent](Descent.md). The construction is fixed apart from the affine coefficient $u$. On the resulting line the rational positives can be enumerated by searching projective rational vectors. Completeness follows from the initial choice of set. Every positive has the rational-function construction, and a regular rational-function degeneration is formal by expansion. This proves the theorem.

## The real decision boundary

Independently of the arithmetic preprint, Euclidean split smoothability is hard for the existential theory of the reals on rational tables, even with a complex smoothing guaranteed. Use the ETR-INV theorem of Abrahamsen, Adamaszek and Miltzow, [The Art Gallery Problem is ∃ℝ-complete](https://research-portal.uu.nl/ws/files/145819294/3486220.pdf). Homogenize the equations for variables in $[1/2,2]$ with coordinate $s$, multiplying linear equations by all coordinates. Impose

$$
y_i^2=(x_i-s/2)(2s-x_i).
$$

At $s=0$ all $x_i,y_i$ vanish over the reals, so real projective feasibility is exactly the bounded problem. Add a disjoint alternative $a^2+b^2=0$ by the same cross-product rule. This guarantees complex feasibility without adding a real solution. The pencil and descent give the claim. This proves hardness, without asserting a general upper bound for Euclidean orbit closure.

## Field degree

For an unconditional example in growing dimension use $x_1^2=2s^2$, $x_{i+1}^2=x_i s$ for $1\le i<k$. There is no projective solution at $s=0$. A field giving a split formal smoothing must contain a root of $T^{2^k}-2$, irreducible over $\mathbb Q$ by Eisenstein. Conversely a root supplies all variables by successive squaring. Thus the minimum number field degree of split smoothing is precisely $2^k$. Each matrix coordinate affects at most two checks, so the sparse version of [the construction](Sections.md) has length $O(k^4)$.