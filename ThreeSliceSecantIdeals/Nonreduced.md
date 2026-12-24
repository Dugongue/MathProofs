[Proof guide](README.md)

# Nonreduced symmetric linear sections of ordinary secant and cactus varieties

Work over an algebraically closed field of any characteristic. In the space of triples of $`n`$ by $`n`$ matrices let $`W`$ be the linear subspace of symmetric triples. In characteristic two this means fixed by transposition, with diagonal entries allowed. Let $`B_q`$ be the reduced ordinary border rank cone and $`C_q`$ the reduced closure of spans of length-at-most-$`q`$ Segre schemes. Take the **scheme-theoretic** intersections with $`W`$. In contrast, the intrinsic partially symmetric cones are reduced by definition, using spans of tensors $`a\otimes v\otimes v`$ and of finite schemes on their projective variety.

## Theorem

If

```math
 5\le q\le \left\lfloor(3n-2)/2\right\rfloor ,
```

both $`B_q\cap W`$ and $`C_q\cap W`$ are nonreduced, even projectively. A principal Pfaffian on a suitable subformat gives a nonzero local class whose square vanishes. For $`n\ge4`$ over the complex numbers at $`q=5`$, both intersections have reduction exactly the intrinsic fifth secant cone. Thus even global agreement of the underlying sets in these cases does not give scheme equality.

More precisely choose $`m\le n`$, $`h\ge1`$ and $`m\ge2(h+1)`$ with $`q=m+h`$. For each $`h+1\le l\le\lfloor m/2\rfloor`$ we exhibit a point of matrix flattening ranks $`m,m`$ where, for either intersection, the nilradical of the local ring needs at least

```math
 \binom{l}{h+1}^2
```

generators. In fact the indicated number of independent classes modulo the maximal ideal times the nilradical can be represented by square-zero elements. The point can be chosen concise in the subformat of matrix side $`m`$ if $`m>2l`$. To cover the asserted range use $`m=\min(n,q-1)`$ and $`h=q-m`$.

## A small linear family

We use the exterior matrix and the elementary lower-bound and degeneration arguments in [the determinantal threshold proof](Thresholds.md). In side $`m`$ put $`e=m-2l`$ and take diagonal blocks of sizes $`l,l,e`$. Set

```math
 A=I_m,\qquad
 B(X,Y)=\begin{pmatrix}I_l&Y&0\\ X&0&0\\0&0&0\end{pmatrix},
 \qquad C=\operatorname{diag}(0,I_l,0).
```

Here $`X,Y`$ are independent $`l`$ by $`l`$ matrices. Use zero extension in side $`n`$ and set $`Y=X^{\mathsf T}`$ for the symmetric section. The point of interest is $`X=Y=0`$. For $`e>0`$ the three diagonal coefficient vectors are independent.

At $`q=m+h`$ the pullback of either ordinary cone ideal on the symmetric section is

```math
 E=\sum_{i+j=2h+1} I_i(X)I_j(X),
```

and for either intrinsic partially symmetric cone it is $`I_{h+1}(X)`$. Here $`I_i`$ is the ideal of minors of size $`i`$ and $`I_0=(1)`$. We include details since this smaller format is important for nonreducedness already at $`n=4,q=5`$.

The exterior matrix on the selected $`m`$ coordinates splits by elimination into an invertible block of size $`2m`$ and, up to sign,

```math
 BC-CB=\begin{pmatrix}0&Y&0\\-X&0&0\\0&0&0\end{pmatrix}.
```

The exterior matrix of an ordinary length-$`q`$ span has rank at most $`2q`$, as proved in [the exterior equations argument](Thresholds.md) by factoring through multiplication operators. That factorization still holds on selected coordinates, without requiring projection of a finite scheme to be an embedding. Thus its $`(2q+1)`$-minors yield the inclusion of $`E`$ in both ordinary pullbacks, and principal Pfaffians of size $`2q+2`$ yield $`I_{h+1}(X)`$ for the intrinsic cones. In the latter assertion take the entire leading block and arbitrary sets of $`h+1`$ indices in each of the two active groups in the last block. The Schur complement is a congruence elimination preserving those principal submatrices. Each resulting Pfaffian is a signed $`(h+1)`$-minor of $`X`$ since the leading block has Pfaffian a constant unit.

## Upper inclusions

First let $`\operatorname{rank}X=i,\operatorname{rank}Y=j`$ and suppose $`i\ge j`$. Generically $`YX`$ has $`j`$ distinct nonzero eigenvalues and rank $`j`$. These conditions are open on this product of rank strata, as can be tested by the degree-$`j`$ factor of the characteristic polynomial after removing $`t^{l-j}`$. They are realized by diagonal matrices and the product is irreducible by the usual full-rank factorizations. Each nonzero eigenvector $`v`$ in the first space pairs with $`Xv`$ in the second to give a two-dimensional block for both arrows. The remaining spaces are $`\ker(YX)`$ and $`\ker Y`$, respectively. Indeed the $`j`$ paired vectors in the second space map by $`Y`$ to a basis of the nonzero eigenspaces, and zero is semisimple by the rank count. On the remaining spaces only $`X`$ acts and it has rank $`i-j`$. Constant basis changes put this map into unit pivots. For $`i<j`$ use $`XY`$ and interchange the roles of the spaces and arrows.

On a paired block the diagonal coefficient vectors are $`a=(1,1,0)`$ and $`b=(1,0,1)`$, with the off-diagonal matrix carrying coefficient $`c=(0,1,0)`$. The block costs at most three simple tensors. Complete the two prescribed off-diagonal entries to a rank-one matrix by choosing its diagonals, and absorb the two diagonal corrections into $`a,b`$. A single remaining arrow costs at most three terms on its two coordinates. Two remaining arrows of the same orientation cost only five in geometric border rank by the explicit two-pivot degeneration in [the threshold proof](Thresholds.md), using transpose if needed. Isolated coordinates cost one. Thus the ordinary border rank is at most

```math
 m+\min(i,j)+\lceil |i-j|/2\rceil=m+\lceil(i+j)/2\rceil
```

on a dense subset of the product, hence on its closure. Zero extension does not raise this upper bound. Every ordinary equation therefore restricts, before imposing symmetry, to the ideal of $`\operatorname{rank}X+\operatorname{rank}Y\le2h`$. By the generic determinantal prime ideal theorem and the adapted-basis intersection argument in [the threshold proof](Thresholds.md), this ideal is $`\sum_{i+j=2h+1} I_i(X)I_j(Y)`$. Specializing $`Y=X^{\mathsf T}`$ gives the reverse inclusion for both ordinary ideals.

For the intrinsic upper bound, take general $`X`$ of rank $`h`$. The symmetric matrix $`X^{\mathsf T}X`$ has $`h`$ distinct nonzero eigenvalues and rank $`h`$, again by the diagonal example. Its nonzero eigenlines are mutually orthogonal and orthogonal to its kernel, hence nonisotropic. Their images under $`X`$ are orthogonal nonisotropic lines as well. The remaining spaces are $`\ker X`$ and $`\ker X^{\mathsf T}`$, which are nondegenerate and generically nonalternating, as seen on the same diagonal example. These are open conditions using local frames on the constant-rank locus. Each has an orthogonal basis, including in characteristic two by the line-plus-hyperbolic-pair argument in [the symmetric construction](Symmetric.md). Normalize all vectors to norm one over the algebraic closure. In these bases $`X`$ is diagonal with $`h`$ nonzero entries and the reverse arrow is its transpose. On each active pair complete the symmetric off-diagonal matrix to a multiple of a square by using the square of the sum of the two basis vectors and correcting the diagonal coefficients. This costs three partially symmetric terms per pair and one per isolated coordinate. Density and determinantal primeness now give the intrinsic upper inclusion. This proves all claimed ideal formulas.

## Nilpotents in the whole linear intersection

Let $`\mathfrak n`$ be the nilradical in the local ring of either ordinary intersection at our point. The principal Pfaffians selected above have squares zero in this ring since their squares are determinants of size $`2q+2`$. This assertion uses ordinary equations on the entire tensor space, before restricting to $`W`$. On the displayed section the Pfaffians restrict to all signed $`(h+1)`$-minors of $`X`$. These minors are linearly independent as homogeneous forms of degree $`h+1`$ since their sets of rows and columns distinguish their monomials.

The image of any local nilpotent on the section lies in the radical of $`E`$, which is $`I_{h+1}(X)`$ by the rank condition on $`\operatorname{diag}(X,X^{\mathsf T})`$ and determinantal primeness. If a scalar combination of the Pfaffians belonged to the maximal ideal times $`\mathfrak n`$, the corresponding polynomial of degree $`h+1`$ would lie locally in

```math
 (X)I_{h+1}(X)+E ,
```

where $`(X)`$ is generated by the entries. This is impossible for a nonzero combination since the generators have degrees at least $`h+2`$ and $`2h+1`$ respectively, and $`h\ge1`$. Clearing a denominator with nonzero constant term preserves the lowest degree. Thus the classes are independent modulo the maximal ideal times the nilradical. The same proof works in the projective chart obtained by fixing the first entry of $`A`$ to one, dehomogenizing all Pfaffians there. In particular the nonreduced structure is not confined to the vertex of a cone.

For the complex fifth secant, [Cartwright, Erman and Oeding, Theorem 1.1](https://arxiv.org/abs/1009.1199) give the intrinsic ideal by the size-six matrix flattening minors and size-twelve principal Pfaffians. The flattening minors vanish on ordinary length-five spans by factorization through a five-dimensional space and the Pfaffians vanish set-theoretically by the exterior bound. The intrinsic secant is contained in both intersections. This proves equality of the reductions, and also identifies the reduced intrinsic border cactus locus in this case. When $`n=4`$ the intrinsic fifth secant is the Pfaffian hypersurface. On the example $`X=xI_2`$ the ordinary pullback is $`(x^3)`$ and the intrinsic one is $`(x^2)`$. The nonzero square-zero class in the full intersection is what distinguishes this conclusion from mere tangency of a line to a reduced variety.
