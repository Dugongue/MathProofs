# Shared growth directions and power bounds

Use the prequadratic systems and linear recession cone $`C`$ of [Growth](Growth.md). Say two coordinates have the same support if they vanish on exactly the same vectors of $`C`$. They may differ by unbounded amounts.

## Many centers with common support

**Theorem 1.** Outside the balanced products let each atom be written $`x_i\le Y_i z_i`$. Suppose all the chosen $`Y_i`$ have the same support. Then satisfiable instances have polynomial-bit solutions. The feasibility problem is NP-complete, even if the choice of orientations is left implicit.

**Proof.** Start from a solution $`v`$. As in Growth let $`R\ge1`$ bound primitive original rays and $`U`$ bound the integral remainder of the original decomposition, both of polynomial bit length. For any two centers,

```math
v_{Y_j}\le U+R v_{Y_i},
```

since on each contributing integral ray with positive $`Y_j`$ the coordinate $`Y_i`$ is at least one. This includes the case of empty support.

For each exceptional atom with $`v_{z_i}\le R`$ fix that leaf at its value and replace the atom by the corresponding linear inequality. Let $`C'`$ be the new recession cone. Its primitive rays still have polynomial-bit coordinates because all added coefficients do. Each such ray $`r`$ admits, after positive integer scaling, a splitting

```math
a r=p+q,\qquad p,q\in C\cap\mathbb N^n ,
```

where $`p`$ sums contributions from original rays positive on the centers and $`q`$ from original rays zero on the centers. Use at most $`n`$ linearly independent original rays in a conic decomposition and clear denominators by a nonsingular minor. Cramer's rule bounds the scale and both parts by polynomial-bit integers. In particular $`p_x\le R p_{Y_i}`$ for every coordinate $`x`$ and center $`Y_i`$. Also $`p\in C'`$ since removing $`q`$ preserves the centers, decreases outputs of the added homogeneous inequalities, and preserves zeros on the fixed leaves. Membership of $`q`$ in $`C'`$ is unnecessary.

Decompose $`v`$ for the new linear system using these scaled rays and take integer parts of their multipliers, giving

```math
v=u+\sum_{j=1}^b m_j(p_j+q_j),\qquad b\le n .
```

The same homogenization argument works with these longer generators. Let $`B\ge1`$ bound all coordinates of $`u,p_j,q_j`$, of polynomial bit length, and put $`D=(n+1)B`$. If some center is below $`2D`$, all are at most $`U+2RD`$ by the original estimate. Fix all centers and linearize all exceptions. Growth with zero remaining exceptions applies, since restricting the cone preserves balance.

Otherwise choose $`S=4D^2+2R`$ and $`T=DS`$. Keep $`u`$ and change the multipliers of $`p_j,q_j`$ respectively to $`\min(m_j,T)`$ and $`\min(m_j,S)`$. The resulting point $`v'`$ satisfies the linear part, since each summand is a nonnegative combination of $`p_j+q_j`$ and $`p_j`$. All coordinates decrease weakly and are at most $`2DT\le S^2`$. Each changed balanced product with a decreased factor has both factors at least $`S`$, by balance on the original cone applied separately to $`p_j`$ and $`q_j`$.

For every surviving exception,

```math
v'_{x_i}\le R v'_{Y_i}+DS .
```

Indeed the $`p`$ contributions satisfy the first term's bound, and the remainder and all $`q`$ contributions fit the second. If the center decreases it remains at least $`T`$, and the leaf remains at least $`R+1`$ whether changed or unchanged. If only the leaf decreases it remains at least $`S`$, and the center is at least $`2D`$, giving $`(S-R)v'_{Y_i}\ge DS`$. If neither decreases the old inequality suffices. All bit lengths are polynomial.

For recognition one can try each possible first center and check whether each other exceptional pair has a factor with the same support using rational linear feasibility. Linear integer feasibility gives NP-hardness. $`\square`$

## How the size of an exponent changes feasibility

Consider PQ with the additional requirement at each product that the larger factor $`M`$ and smaller factor $`m`$ satisfy $`M\le K(1+m)^d`$, for a positive binary integer $`K`$ and positive integer $`d`$ specified at that atom. Put $`d_*`$ equal to the maximum exponent or one if none occur.

**Theorem 2.** Satisfiable instances have witnesses of bit length $`(1+d_*)\,\mathrm{poly}(N)`$. Unary exponents give NP-completeness. For binary exponents the problem is NEXPTIME-complete, already for a common exponent and $`K=1`$.

**Proof.** Put all degree-one guards into the linear part as two affine inequalities. For the resulting linear system use the decomposition in Growth, with remainder bound $`U`$, primitive ray bound $`R`$ and $`C=1+nR`$. Clip the multiplicities at an integer $`T`$ larger than $`U,C`$ and every $`K(1+C)^d`$. Each new coordinate is at most $`CT`$. When a factor drops, the old larger factor was at least $`T`$, so the old smaller exceeded $`C`$. The changed factor is still at least $`T`$ and the other at least $`C`$. This proves all product bounds. For guards of degree at least two, if the minimum decreases its new value is at least $`T`$, so the allowed maximum is at least $`T^2\ge CT`$. If it does not decrease the guard persists by monotonicity. This gives the bound and the stated upper complexities by binary powering.

For hardness take ordinary PQ. By Growth its positive instances admit solutions of bit length at most $`2^{p(N)}`$ for a fixed polynomial $`p`$. Replace each product by

```math
x+y+z+1\le(y+1)(z+1)
```

with linear definitions of the three entries. This is exactly equivalent before guards. Take common $`d=2^{p(N)+1}`$ in binary. The shifted minimum is at least one, so $`(1+m)^d`$ covers every shifted factor of the bounded solution. Conversely a guarded solution gives the original inequalities by cancellation. This proves the binary lower bound. The unary lower bound already follows with no products. $`\square`$
