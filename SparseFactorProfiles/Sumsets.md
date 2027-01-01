# Additive structure in the section and residue algorithms

Let $S$ be the set of $s$ exponent vectors of the nonzero input and $K=|S+S|/s$. For maximum individual degree $d\ge1$ the deterministic circuit-output bounds below follow by changing how supports are handled in [Ye, §§3–4](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper).

* Over $\mathbb Q$ the time is $((d+1)K)^{O(d)}\operatorname{poly}(n,s,H)$, with $H$ the coefficient bit bound.
* For each fixed prime $p$ over $\mathbb F_p$ the time is $K^{O_p(\log(d+1))}\operatorname{poly}(n,s,d)$. In particular this is polynomial in the numerical degree for bounded doubling.

The output includes all irreducible factors, multiplicities and scalar. The same time bounds allow the geometric output in [Arithmetic](Arithmetic.md). The exponents of the polynomial factors are absolute. The parameter here favors structured sets, complementary to the low relation rank in [Sections](Sections.md).

## Counting distinct sums

Write $aS$ for the sum of $a$ copies, $0S=\{0\}$, and $[a]S$ for dilation. We recall the Plünnecke–Ruzsa estimate $|aS-bS|\le K^{a+b}s$ and include the argument. Choose nonempty $X\subseteq S$ minimizing $\rho=|X+S|/|X|\le K$. For any finite $C$,
$|X+C+S|\le\rho|X+C|$. Indeed add translates of $X$ in sequence. If the part of the next translate already present corresponds to $Y\subseteq X$, the enlargement after adding $S$ is at most $|X+S|-|Y+S|\le\rho(|X|-|Y|)$. Iterate to get $|X+aS|\le\rho^a|X|$. The triangle inequality $|A-C||B|\le |A-B||B-C|$ follows by fixing one representation of each difference and inserting each intermediate $b\in B$ to obtain a distinct pair of differences. Apply it through $-X$ to $aS,bS$. This is the minimal-growth proof of [Petridis](https://arxiv.org/abs/1101.3507).

For the rational algorithm scale the rows and columns as in [Sections, §5](Sections.md). Every minor of order $a$ has support inside $aS$. Compute by successive row prefixes and column subsets, always combining equal terms. Orders are at most $4(d+1)+1$, so the number of tables and table sizes fit the rational bound. Find nonzero evaluations by the sparse specialization and line argument in that proof. Ye's remaining grid, lift and reconstruction costs are unchanged. Translation of $S$ on removing the largest monomial and deletion of constant coordinates preserve doubling.

## Frobenius digit products

Put $J=\lceil\log_p(d+1)\rceil$ and

$$
 T_0=\{0\},\qquad T_{j+1}=T_j+[p^j]\bigl((p-1)S\bigr),\qquad E_j=|T_j+[p^j]S|.
$$

Then $E_0=s$ and $|T_j|\le E_j$. Apply the triangle inequality with $A=T_j$, $B=-[p^j]S$ and $C=-[p^j]\bigl((p-1)S+[p]S\bigr)$. Dilation is injective on the exponent lattice, and $[p]S\subseteq pS$. Consequently

$$
 E_{j+1}\le E_j\, |(2p-1)S-S|/s\le E_j K^{2p}.
$$

All prefix tables through $2J$ thus have size at most $s K^{4pJ}$. Form each digit layer by successive additions and merging, using $p-1$ additions of one dilated support. Even incomplete layers have size bounded by the completed layer by translation with any fixed remaining choices.

In Ye's residue equations the allowed parameter exponents are obtained by projecting the $J$-digit sums, dividing by $p^J$ and applying the coordinatewise ceiling. Round only at the end. In the divisibility test the reversed polynomial is raised to $p^{2J}-1$ using the $2J$ digit layers by Frobenius. Reversal on the distinguished axis is affine. Slicing, projecting and specializing use subsets of images of the original support. For a fixed affine map the translation in a digit sum is fixed at each layer, so all these bounds descend without any doubling assumption on the images.

The remaining operations in the residue spaces use coefficient slices, derivatives, Frobenius powers and a bounded number of ordinary products per equation for fixed $p$. The unit and matching tests apply the same divisibility test to sums of a polynomial number of such products, and the center search repeats them on partial specializations. Thus the unknown counts, sparse linear system sizes and elimination times are polynomial in $n,d,s K^{4pJ}$ and the coefficient field degree. Enumeration of $p$ trial scalars costs a constant for fixed $p$. The sparse equations used for the final lifts and the interpolation field have Ye's original polynomial bounds. The field extensions used for absolute recovery also have polynomial degree. This proves the claim, including repeated factors of multiplicity divisible by $p$.
