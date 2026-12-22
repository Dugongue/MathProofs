# Tensor rank, prescribed geometry and spectral separation

Twenty informal theorems connect tensor rank with slice decompositions, projective schemes, finite groups and commutative algebra. The results use the inputs stated below. The proofs are intended for mathematical review. Priority and independent verification are open.

## Where to start

- **[Theorems 19–20. Symmetric tensors and local Gorenstein algebras](Algebras.md)**. Prescribe a list of projective schemes as exact low-rank loci, with their nilpotent structure, inside symmetric tensors of asymptotically maximal rank exponent. In the algebra version these are Jordan strata of multiplication. For sufficiently large prescribed starting rank the algebra can also be strong Lefschetz in characteristic zero.
- **[Theorems 7–11. Slice rank and powers](Slices.md)**. A symmetric binary tensor attains the sharp rank exponent and the optimal slice rank exponents for every power simultaneously. A separate construction fills the interval of possible asymptotic slice rates. Other results cover simultaneous decompositions, single histogram orbits and robustness under dense and sparse perturbations.
- **[Theorems 12–18. Spectral separation](Spectrum.md)**. A quadratic loss for mixing rectangular shapes yields incompatible near-extremizers. Tensor expressions then realize maxima of positive polynomials on arbitrary compact metric spaces. A product can have asymptotically negligible normalized rank even when every proper subproduct is asymptotically multiplicative.
- **[Theorems 1–6. Geometry and arithmetic](Geometry.md)**. Independent determinantal strata occur both at the flattening bound and at the sharp slice rank frontier. Applications include an integral rank gap, character counts of class-two groups over all finite extensions, and recovery of projective classes from bilinear incidence varieties.

## Notation and common inputs

All tensors have three labeled factors over a field unless stated otherwise. A restriction applies one linear map per factor. Local dimensions are the three flattening ranks, equivalently the dimensions after removing unused coordinates. A tensor is concise if these are the ambient dimensions. A binary tensor has entries zero or one. The symbol $\boxtimes$ groups corresponding legs in a tensor product.

Throughout this collection $R$ denotes **asymptotic rank**, the limit of the $k$th roots of ordinary ranks of grouped powers. A rank of a matrix or of a linear map always means ordinary matrix rank. We use the following mathematical inputs.

1. **Rectangular theorem.** Josh Alman, Austin Conner, Mateusz Michałek and Virginia Vassilevska Williams, [*The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1). Sort $a\ge b\ge c\ge0$. For dimensions at most $n^a,n^b,n^c$ the sharp limiting exponent of $R$ over each field is

$$
D(a,b,c)=
\begin{cases}
\min(a,b+c) & a^2\ge b^2+c^2,\\
abc/(2\,\mathrm{Area}(a,b,c)) & a^2<b^2+c^2.
\end{cases}
$$

The bound $R\le n^{D(a,b,c)}$ holds at each integer base $n\ge2$, with the $b+c$ term given by expansion in two bases. Extend by permutation. On triangle triples this is the smallest enclosing diameter, including degenerate triangles. It is continuous and homogeneous, and $f(t)=D(1,1,t)=2/\sqrt{4-t^2}$ on $[0,1]$. Integer dimensions with nonintegral scales may equivalently be bounded using base two and rescaled logarithms. Sharpness in these proofs concerns limiting exponents, not exact finite maxima.

2. **Asymptotic spectrum.** We use [Strassen's spectral theorem](https://doi.org/10.1515/crll.1988.384.102) in the tensor formulation used in the rectangular paper. See also [Wigderson and Zuiddam](https://doi.org/10.1090/bull/1880). One has $R(T)=\max_F F(T)$ over normalized nonnegative spectral points that are monotone under restriction, additive under direct sums and multiplicative under grouped products. Thus $R$ is submultiplicative, multiplicative on powers, and additive on repeated identical summands. Ordinary addition is a restriction of direct sum by folding each leg, so $R(S+T)\le R(S)+R(T)$. Nonzero scalar multiplication preserves $R$ by restriction in both directions. Flattening ranks are lower bounds.

3. **Other inputs.** The orbit argument builds on the histogram construction of [Kaski and Michałek](https://doi.org/10.4230/LIPIcs.ITCS.2025.64), used in the rectangular paper. Theorem 4 uses the Davis–Putnam–Robinson–Matiyasevich theorem on integral polynomial solvability. Geometric arguments use standard facts about projective morphisms, dimension and local rings. The Grothendieck-ring statement specifies its localization.

## Scope

The field is arbitrary in Theorems 1–3 and 7–18. The integral, finite-field and motivic statements have their own settings. Theorems 19–20 use an infinite field. A construction over each field need not choose the same tensor over every field. The exponent bounds give no effective threshold for the scale at which rectangular near-extremizers occur.
