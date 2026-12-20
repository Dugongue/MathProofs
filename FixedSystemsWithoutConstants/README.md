# Fixed systems, visible fields and equations without constants

The main question is how much arithmetic survives when all named elements of a group are removed. A second question asks whether every finite quotient can simultaneously miss a negative answer. The two questions lead to different arithmetic inputs.

## Main results

**Lead application.** [Integral bilinear systems with a simultaneous local promise](Anchors.md). For every nonzero integral bilinear map there is a fixed affine line of systems with affine solution sections over the reals and the profinite integers. Integral solubility on the line is computably enumerable complete. This uses no Diophantine definability claim over fields.

1. [Visible fields and finite tables](Fields.md). For every nonzero integral bilinear map, a homogeneous test with one nonvanishing output detects exactly the polynomial systems soluble over a field represented by that map. For quadratic inputs the required monomial degree is at most one plus the smaller effective input dimension. A primitive polynomial selects any maximal represented field.
2. [Comparison and tensor products](Comparison.md). Inclusion of these tests is equivalent to inclusion of field spectra. For the dot product of length $s$ over a number field $K$ the exact criterion for a field $F$ is a factor of $K\otimes_{\mathbb Q} F$ of degree at most $s$ over $K$.
3. [Group equations without constants](Groups.md). For every finitely generated virtually nilpotent group outside the virtually abelian case, Hilbert's tenth problem over a suitable number field reduces to coefficient-free existential sentences with one inequation. Assuming integer definability in that field, a single fixed template realizes all computably enumerable sets with two varying exponents, each written once on the same unknown base.
4. [Equations with constants](Integral.md). An infinite-order central commutator with one argument in the second center suffices in any finitely generated host. The two exponents use a single fixed base. This result and its transfer to virtually nilpotent groups use integer definability in rings of integers only.
5. [Finite quotients](Local.md). With constants, even the promise of simultaneous profinite solubility leaves a computably enumerable complete family of equations in every finitely generated virtually nilpotent group outside the virtually abelian case. Without constants the field reduction preserves a fixed nonzero local output, hence gives solutions on a cofinal family of finite quotients.
6. [Alternation](Hierarchy.md). The full Boolean matrix language with constants realizes each arithmetical level on these groups. A trailing universal conjunction admits finite elimination, with sharp total test length in nilpotent groups.
7. [Universal membership and arithmetic](Bridge.md). Two accessible outputs per program suffice in a two-sorted model. One cannot suffice, even allowing positive primitive interpretations on powers and quotients.

## Relation to earlier results

[Ganz, Theorems 3.14 and 3.29](https://hexagonmath.org/pdf/2612.00484v2) already gives fixed-system universality on an affine parameter line for nonzero integral bilinear maps. The homogeneous construction here varies integer multipliers, allows a single nonzero test and retains the entire vector-valued pairing. It recovers a field from any successful table. The [flat extension literature](https://arxiv.org/abs/0812.2563) provides context for the rank argument.

[Garreta, Miasnikov and Ovchinnikov](https://arxiv.org/abs/1805.04085) develop interpretation of rings of integers by equations in groups. [Duchin, Liang and Shapiro](https://arxiv.org/abs/1401.2471) treat single equations and systems in nilpotent groups. The integral argument here gives an explicit way to test the required left columns in the ambient group and read both numerals through one primitive column. It uses [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768).

The stronger **field** input for coefficient-free completeness is isolated in [the group proof](Groups.md). The general [Jaswal–Ryan preprint](https://hexagonmath.org/pdf/2612.01489v2) invokes an abc preprint, while [Burungale–Bhargava](https://arxiv.org/abs/2612.08971) addresses totally real fields. The reductions, comparison, local constructions and integral completeness theorem do not require those field claims.

These are informal mathematical arguments. The fixed-host statements allow choices of bases, fields and representatives once per host. They do not give an algorithm selecting a maximal field from an arbitrary tensor, or a classifier for arbitrary decision problems.