[Proof guide](README.md)

# Three symmetric matrix slices recording coloring defects

Let $`G=(V,E)`$ be a finite connected simple graph with at least one edge. Work over a field $`K`$ of characteristic three. Orient every edge **both** ways and write $`D`$ for this set of darts. For a vector $`x`$ indexed by $`V`$ consider differences $`t_{uv}=x_u-x_v`$. They are unchanged by a common translation, so the parameter is a point of $`K^V/K\mathbf 1`$. Put $`r=2|D|=4|E|`$. Use three slices

```math
 I_r,\qquad X=\bigoplus_{uv\in D}(t_{uv}-1)P,\qquad
 Y=\bigoplus_{uv\in D}(t_{uv}+1)Q,
```

where

```math
 P=\begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad
 Q=\begin{pmatrix}1&1\\1&1\end{pmatrix}.
```

This is an affine-linear embedding because edge differences determine a potential up to a constant on a connected graph. The slices are independent. For example the two directions cannot both have $`t=-1`$, so the off-diagonal entries detect the third slice. The second slice vanishes on the second diagonal entry of every block but is nonzero somewhere by the same reasoning. The identity gives full rank on the other two flattenings.

## Exact rank identity

Let $`b(x)`$ count unoriented edges with $`t_{uv}\notin\{1,-1\}`$. Over every extension field the ordinary rank, the rank using symmetric squares in the last two factors, and both corresponding geometric border ranks equal

```math
                         r+2b(x).
```


Indeed on a good dart at most one of $`X,Y`$ is nonzero. Both $`P`$ and $`Q`$ are diagonalizable together with $`I`$ by congruence. For $`Q`$ use the orthogonal basis $`(1,1),(1,-1)`$ whose norms are two. This gives two square terms. On a bad dart use the three squares $`e_1^2,e_2^2,(e_1+e_2)^2`$, which span all symmetric two by two matrices. This proves the upper bound.

For the reverse bound use the exterior flattening

```math
 \begin{pmatrix}
  0&I&X\\-I&0&Y\\-X&-Y&0
 \end{pmatrix}.
```

Here the operation on a general input $`(A,B,C)`$ replaces the three displayed upper blocks by $`A,B,C`$ and the lower blocks by their negatives in the respective reflected positions, without transposition. A simple tensor gives the tensor product of a three by three alternating scalar matrix and a rank-one matrix, hence rank at most two. The bound survives closures by minors. In the displayed case the first two block rows solve for the first two unknowns from the third. Substitution leaves the commutator up to sign. Its rank adds to $`2r`$. On each dart the commutator equals $`(t^2-1)(PQ-QP)`$ and $`PQ-QP`$ is invertible. Thus the flattening has rank $`2r+4b(x)`$, as claimed. This is the three-slice form of Strassen's commutation bound, with the calculation included to avoid any additivity assumption for tensor rank.

On the prime field $`b(x)`$ counts monochromatic edges. More generally its minimum is unchanged by extension. In the subgraph of good edges all differences within a connected component belong to the prime field. Subtract one component value on each component. This produces a prime-field assignment that keeps every good edge good. Hence

```math
 \min_x\underline{\operatorname{R}}(I,X,Y)
     =4|E|+2\big(|E|-\operatorname{Max3Cut}(G)\big)
```

even over the algebraic closure. Here the maximum counts edges crossing between three color classes, allowing empty classes.

## The entire minimum-threshold scheme

At threshold $`r`$, the pullbacks of the reduced Segre border rank cone, the partially symmetric border rank cone, and the Segre cactus cone all have the same ideal

```math
                       ((x_u-x_v)^2-1:uv\in E).
```

For the cactus cone the commutation argument in [Three slices](ThreeSlices.md) applies with first determinant one, so every displayed generator occurs. For the reverse direction pin one vertex value to zero and use oriented differences along a spanning tree as the remaining coordinates. The tree equations alone give a product of copies of $`K`$ by the Chinese remainder theorem since $`1\ne-1`$. Every further quotient is again such a product, possibly the zero ring. Each surviving point has a decomposition by $`r`$ square terms from the preceding proof. Consequently the ideal has no nilpotents and exactly the asserted restrictions. The same proof with a spanning forest shows that requiring goodness on any subset of edges gives a reduced disjoint union of affine spaces. Higher rank thresholds have as their underlying sets the unions obtained by allowing the corresponding number of bad edges. No scheme equality at higher thresholds is needed.

Every graph isomorphism permutes the parameters and carries each dart block to the corresponding block. Passing to the quotient by constants is intrinsic. In particular the normal subgroup of translations in the permutation group of three colors has already been divided out. The remaining palette inversion $`x\mapsto-x`$ interchanges the two directions of every edge. These operations commute. A canonical graph gives an explicit canonical presentation by ordering the darts lexicographically and pinning the first vertex. If desired one can recover a graph from its presented family with vertex coordinates retained before translation quotient, since the nonzero linear coefficient rows of $`X`$ are the signed edge differences. This last recovery concerns the marked presentation. It does not identify arbitrary changes of basis of unmarked tensors with graph isomorphisms.

## Clause consequence

Apply the construction to [the graph of a formula](Colorings.md). Its distinguished palette is recoverable intrinsically. At threshold $`r`$ the scheme has exactly twice as many geometric points as there are satisfying assignments, since the six palette choices are divided by the three translations. Pinning $`x_B=0,\ x_T=1`$ leaves $`x_F=-1`$ and gives exactly the reduced scheme indexed by satisfying assignments. Equivalently one can quotient the translation-normalized points by inversion. Each formula isomorphism transports the entire pinned scheme and its marked tensor equations. The stabilizer on each point is the assignment stabilizer. The ambient matrix size is linear in the formula description. Subject to the [graph theorem](../SharpGraphCanonization/Audit.md), incidence exclusion of a topological $`K_h`$ gives canonical presentations and the relabeling groups in $`2^{O(\log^2(h+2))}N^{O(1)}`$ time. This is a statement about presenting a locus and transporting specified points. It provides no algorithm at that bound for deciding nonemptiness or for minimizing rank.
