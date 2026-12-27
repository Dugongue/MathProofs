# Sign recovery by cancellation of moving Pfaffians

Let $k=\mathbb F_3$. A transporter of a linear and bilinear diagram may move the labels of its alternating forms. No search for the label map is needed in the following criterion. It uses **formal rational functions**, even when two of them agree on all ternary points.

## A sign-only criterion

Use a common label vertex $L$ and even-dimensional vertices $X_i$ with alternating pencils $B_i:L\to\bigwedge^2 X_i^*$. Include the pencils as trilinear tensors on the original vertices or on auxiliary spaces with forced actions. Require every original transporter to lift and all lifts to give the requested character
$$
\chi=\prod_i\det(g_i)
$$
on these vertices, in the indicated frames. Known source and target basis corrections can be applied separately. In particular, the pencils themselves may be part of the input diagram. Let $P_i(y)=\operatorname{Pf}(B_i(y))$ and take any partition into two lists, with
$$
F=\prod_{i\in I}P_i,\quad G=\prod_{i\notin I}P_i,\quad f=F/G.
$$
Assume all Pfaffians are nonzero polynomials. Write $M=\sum_i\dim X_i/2$. Give each variable power $y_j^a$ the weight equal to the sum of the base-three digits of $a$, adding weights across variables.

**Theorem.** Suppose the reduced numerator and denominator of $f$ have monomials of weight at most $d$. Then deciding whether a prescribed sign occurs requires one ordinary three-tensor decision query, of size and preprocessing cost $(2+\dim L+M)^{O(d+1)}$ times a polynomial in the input diagram size. Preprocessing is deterministic given one point on each side where $G$ is nonzero, allowed over polynomial-degree extensions. Without such points it is Las Vegas on the stated nonvanishing promise. Only the source needs the weight promise.

The choice of denominator, and the regular points used for reconstruction, are not markings. No source point must correspond to a target point. The promise can involve cancellation of high-degree factors which are neither supplied nor factored. The hypotheses involve the weighted degree of the **reduced ratio**, not the individual pencils. The result includes common hyperbolic blocks since
$$
\operatorname{Pf}\begin{pmatrix}0&C\\-C^t&0\end{pmatrix}
=(-1)^{j(j-1)/2}\det C
$$
for $j$-square $C$. The sign there is known.

## Proof

For a transporter with label map $h$ and vertex maps $g_i$, the identity $B_i(y)=g_i^t B'_i(hy)g_i$ gives
$$
f'(hy)=\chi f(y).
$$
This follows from Pfaffian congruence and the coincidence of each sign with its inverse. A direct hyperbolic doubling $g\oplus g^{-t}$ has determinant one, so applying the formula to that doubling alone would not detect $\det g$.

Let $W_d$ be the space of formal polynomials of ordinary degree at most $M$ and weight at most $d$. It is invariant under substitution of linear forms. Indeed every allowed monomial is a product of at most $d$ factors $y_j^{3^e}$ and substitution turns each factor into a linear combination of factors at that level. Carrying exponents in base three only decreases weight. Translation by constants does not increase it either. The dimension is at most $(2+\dim L\cdot(1+\lfloor\log_3 M\rfloor))^{d+1}$ for $M\ge1$.

The intrinsic subspace to retain is
$$
\mathcal R_f=\{(A,B)\in W_d\oplus W_d:AG=BF\}.
$$
It is nonzero under the promise, since cancelling a polynomial common divisor does not increase ordinary degree. Every nonzero pair has both components nonzero. Under a transporter, inverse substitution by $h$ on the two components, multiplied by $\chi$ on the first, takes this subspace onto $\mathcal R_{f'}$. Conversely a requested sign $\eta$ in place of $\chi$ can do this only when $\eta=\chi$: any nonzero pair reads back the ratio in the rational function field.

Here is how to obtain the whole subspace by small linear systems. Let $y_0$ be a point where $G(y_0)\ne0$. Impose the polynomial identity $AG=BF$ after restriction to every affine coordinate plane through $y_0$ varying at most $2d$ coordinates. Each restriction has ordinary degree at most $2M$. Interpolate on grids with $2M+1$ distinct field elements per coordinate, enlarging the field if needed. The constraints are linear in the unknown coefficients, which can be required to be in $k$ by expanding in a field basis. Pfaffians at points are obtained by alternating elimination, splitting off a nonsingular pair and continuing on its perpendicular complement with the basis determinant correction. A random regular point over a field with more than $2M$ elements succeeds with probability at least one half by the polynomial root bound.

To prove exactness write $F=C P,G=C Q$ in lowest terms. The restriction of $C$ is nonzero on each plane by the center condition. Thus the tests force $AQ-BP$ to vanish on each plane as a polynomial. After translation every monomial of this difference involves at most $2d$ coordinates by the weight bound. Every coefficient is therefore tested, proving the identity globally. This proof never asks to find $C,P,Q$. On the target, any true transporter preserves the promise by linear substitution. If no transporter exists, retaining the original diagram prevents a false positive regardless of the target interpolation result.

For completeness the induced action on $W_d$ uses only polynomially many small tensors for fixed $d$. Name the ordinary-degree and weight-bounded spaces $W_{j,t}$ for homogeneous degree $j\le M$ and weight at most $t\le d$. Use inclusions from the previous weight and maps
$$
L^*\otimes W_{j-3^e,t-1}\longrightarrow W_{j,t},\qquad
\ell\otimes p\longmapsto \ell^{3^e}p.
$$
Here $3^e\le j$ and the maps are linear in each input over $k$. Together these maps span each positive degree space by stripping one factor from a monomial. Fix the constant line pointwise. Hence the induced actions are forced exactly. Use direct sum inclusions to assemble $W_d$, and mark $\mathcal R_f$ by a subspace inclusion, with the target inclusion multiplied by $\eta$ on the first coordinate. Now the original diagram admits a simultaneous transporter precisely for the requested sign. Variable lists of typed arrows can be packed as in *Joint signs from bounded-degree transporter equations* followed by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). The construction reads one character and never constructs a transporter or any stabilizer generators.

For several signs one can use separate subspace inclusions in the same diagram if every required original transporter has a simultaneous lift. Independent auxiliary copies over the shared original vertices suffice.

## Examples and limits

For an explicit cancellation pattern, take any alternating pencil $C$ with nonzero Pfaffian, and two alternating pencils $U,V$ of fixed even sizes on the same label space. Form $B_1=C\oplus U^{\oplus 3^e}$ and $B_2=C\oplus V^{\oplus 3^e}$. Use $P_1/P_2$. Even when a change of bases hides all direct summands, the weight is bounded by the larger half-size of $U,V$, since Frobenius powers preserve weight. The output sign is the product of the two vertex determinants regardless of mixing in a transporter. The common pencil can involve arbitrarily many variables. Thus a small label dimension, a common fixed label, and low ordinary degree are all unnecessary for this test.

There is also a barrier to making the criterion universal just by adding pencils. Apply it to the family in *Exponential marking orbits and large surviving factors on a cubic family*, with $A$ of dimension $a$ and the scalar line fixed. The original projection there contains all of $\mathrm{GL}(A)$ and the requested sign is its determinant. Suppose a polynomial-size pencil diagram lifts every such map and every lift carries that character. A successful positive-sign subspace test on this one fixed source would give a fixed tensor system projecting onto exactly $\mathrm{SL}(A)$, by adjoining the inclusion of $A$ and pinning the complementary vector. Construct the sign subspace directly as a fixed subspace of this diagram; the computational question of finding it is immaterial. Before packing, every vertex has dimension at most $a^{O(d+1)}$, and all relations have at most three legs. By *Sharp finite-field width for enforcing determinant one by fixed tensors* some vertex must have dimension at least $\binom a{\lceil a/3\rceil}$. Consequently the reduced digit weight must be $\Omega(a/\log a)$ for any such polynomial diagram with nonzero Pfaffians. The same argument applies to a polynomial list of ratios whose signs multiply to the requested one: enforce a variable sign line for each subspace by tensoring its first coordinate with that line, then fix the product using scalar multiplication arrows. At least one ratio must have the stated large weight.

The remaining problem is to isolate visible signs or unrestricted sign reversals before invoking such a test, and to control the residual character when no low-weight ratio is available. A two-element abstract sign quotient alone gives no such pencil.

## Literature boundary

David Ganz's [Isometry of quadratic tuples in characteristic two](https://hexagonmath.org/pdf/2612.01549v1), abstract and sections 12–19, distinguishes the ordered comparison problem from the freely moving family problem and gives determinant prescriptions in its characteristic-two setting. Those results do not supply the moving ternary sign test here. [Almost-All Order-Four Tensor Isomorphism, Characteristic-Zero Odd-Order Inversion Obstructions, and Partitioned Order Reductions, §6.1](https://hexagonmath.org/pdf/2612.04214v1) studies bounded-degree equivariant inversion obstructions in characteristic zero. Here the formal ratio is in the label variables, and its compression uses characteristic three essentially. The width obstruction above concerns actual finite-field point groups.
