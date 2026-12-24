# Splitting independence for all radical and socle ranks

Carlson, Friedlander and Pevtsova prove splitting independence of the maximal first radical rank and its exceptional locus in [Representations of elementary abelian p-groups and bundles on Grassmannians](https://arxiv.org/pdf/1106.4474), Theorem 2.9. On page 3 they point out the missing extension to all radical ranks. We prove it for every power and show exactly why a claim about the determinantal scheme would require extra hypotheses.

## A polynomial matrix principle

Let $`k`$ be an infinite field, $`M`$ a finite-dimensional vector space and $`I\subseteq\operatorname{End}_k(M)`$ a commutative nilpotent algebra without a required unit. Write $`I^2`$ for the linear span of pairwise products. Consider a rectangular polynomial matrix $`B(s_1,\ldots,s_r)`$ with coefficients in the endomorphisms commuting with $`I`$, evaluated on tuples in $`I^r`$ as a map $`M^a\to M^b`$.

**Theorem.** The locus where $`B`$ attains its maximum rank on $`I^r`$ is a union of entire fibers of
```math
 I^r\longrightarrow (I/I^2)^r.
```
Consequently every linear section of this projection gives the same maximum and the same exceptional set downstairs.

We use the rank theorem of Friedlander, Pevtsova and Suslin, [Generic and maximal Jordan types](https://dornsife.usc.edu/ericmfriedlander/wp-content/uploads/sites/233/2023/06/29.pdf), Theorem 1.9. For commuting nilpotent matrices $`\alpha,\alpha_i,\beta_i`$, if $`\alpha`$ has maximal rank among the shifts $`\alpha+\sum c_i\alpha_i`$ for scalars $`c_i`$, then
```math
 \operatorname{rank}\left(\alpha+\sum_i\alpha_i\beta_i\right)
 =\operatorname{rank}\alpha.
```

**Proof.** Start at a maximizing tuple. Freeze all variables except one, with current value $`u`$, and write the resulting matrix as $`B(t)`$. Choose $`D`$ with $`I^D=0`$. Form the finite vector space
```math
 N=\operatorname{coker}\left(B(t):
 (M[t]/t^D M[t])^a\longrightarrow (M[t]/t^D M[t])^b\right).
```
Both $`t`$ and all elements of $`I`$ act on $`N`$ and commute. For every $`v\in I`$,
```math
 N/(t-v)N\simeq \operatorname{coker} B(v).
```
Indeed evaluation by $`\sum t^i m_i\mapsto\sum v^i m_i`$ on each copy is surjective, kills $`t^D`$, and has kernel the image of $`t-v`$ by the difference-of-powers identity. It intertwines the polynomial matrix with its evaluation. In particular
```math
 \operatorname{rank}_N(t-v)=\dim N-b\dim M+\operatorname{rank}B(v).
```
Thus $`\alpha=t-u`$ is rank-maximal with respect to the actions of a basis $`\alpha_i`$ of $`I`$. All these operators are nilpotent, including $`t-u`$ by commutativity. For any $`u'`$ congruent to $`u`$ modulo $`I^2`$, write $`u-u'=\sum\alpha_i\beta_i`$ with $`\beta_i\in I`$. The cited theorem gives equality of the ranks of $`t-u`$ and $`t-u'`$ on $`N`$. Hence the new tuple still maximizes. Replacing one coordinate at a time proves the theorem.

## Application to shifted subgroups

Let $`k`$ now be algebraically closed of characteristic $`p>0`$, let $`E`$ be elementary abelian of rank $`n`$, and set $`A=kE`$, $`\mathfrak m=\operatorname{rad} A`$, $`Z=\mathfrak m/\mathfrak m^2`$. In coordinates $`A`$ is the polynomial ring in $`n`$ variables modulo their $`p`$-th powers and $`\mathfrak m`$ is the augmentation ideal. A splitting $`\sigma:Z\to\mathfrak m`$ is a linear section. For $`H\subseteq Z`$ and an $`A`$-module $`M`$ write
```math
 R^j_\sigma(H)=(\sigma H)^j M,\qquad
 S^j_\sigma(H)=\{m\in M:(\sigma H)^j m=0\},
```
where the power denotes the span of all length-$`j`$ products. These are the radical and socle terms on restriction to the shifted subgroup of $`H`$. Indeed a lifted basis extended to a full lifted basis gives truncated polynomial generators of $`A`$ by the augmentation filtration. They generate the associated graded algebra, and all have zero $`p`$-th power.

**Corollary.** For each finite-dimensional $`M`$, each $`1\le r\le n`$ and every $`j\ge1`$, the following data on $`\operatorname{Gr}(r,Z)`$ are independent of $`\sigma`$.

* The maximum of $`\dim R^j_\sigma`$ and the locus where it is attained.
* The minimum of $`\dim S^j_\sigma`$ and the locus where it is attained.

In particular constancy of either rank and of either entire type is independent of the splitting. The exceptional loci agree as reduced closed subvarieties.

**Proof.** Take the row of all degree-$`j`$ monomials in an ordered $`r`$-tuple, or its column version. The row has image $`R^j_\sigma(H)`$ and the column has kernel $`S^j_\sigma(H)`$ when the tuple lifts a basis. Apply the theorem to the image $`I`$ of $`\mathfrak m`$ on $`M`$. Congruence modulo $`\mathfrak m^2`$ implies congruence modulo $`I^2`$. The maximum over $`\mathfrak m^r`$ for either matrix is attained on some tuple independent modulo $`\mathfrak m^2`$ because this independence and maximality are nonempty open conditions on an irreducible affine space. Replacing such a tuple by its representatives under any section preserves maximality. The same argument in either direction compares the loci. A basis change preserves the span of all products, so these conditions descend to the Grassmannian. The exceptional loci are closed by minors.

## The limit of scheme independence

Use the determinantal scheme cut out by the minors of size equal to the generic rank of the row or column. The following examples work for **every** prime $`p`$, every $`r\ge1`$ and every $`1\le j\le r(p-1)`$ with ambient rank $`n=r+3`$.

Put $`q=\min(j,p-1)`$ and write $`B`$ for the truncated polynomial algebra in $`x_1,x_2,y`$ modulo their $`p`$-th powers and all monomials of degree greater than $`q+1`$. Let $`C`$ be the truncated polynomial algebra on $`h_1,\ldots,h_{r-1}`$ modulo their $`p`$-th powers. Use the module
```math
 M=B\otimes C
```
with the indicated variables acting by multiplication and an additional generator $`z`$ acting by zero. Compare the coordinate splitting with the one replacing $`z`$ by $`z+x_1 x_2`$. Test on the curve of planes with basis $`h_1,\ldots,h_{r-1},z+t y`$ over $`k[[t]]`$. Write $`u=t y`$ or $`u=t y+x_1x_2`$ for the resulting last action.

The generic rank on the curve equals the global generic rank for the first splitting. Indeed a general plane projects onto the $`h`$-space with residual line having nonzero component in the three $`B`$ variables. Discarding the zero action of $`z`$, a linear change in those three variables and a translation of each $`h_i`$ by a linear combination of them carry its actions to the standard span of the $`h_i`$ and $`y`$. These changes are algebra automorphisms since the $`p`$-th powers vanish and the $`B`$ degree cutoff is preserved. The corollary gives the same generic rank on the curve for the other splitting, or one can use the change $`y\mapsto y+t^{-1}x_1x_2`$ over $`k((t))`$.

For each output monomial $`h^\gamma`$ of degree $`d`$, the row of products has image there equal to $`u^e B`$ with $`e=\max(j-d,0)`$. More precisely, the input monomial $`h^\delta`$ in the column labelled by $`h^\beta u^{j-|\beta|}`$ contributes to just the block $`\gamma=\delta+\beta`$ if nonzero. In that block choose $`\beta\le\gamma`$ of degree $`\min(d,j)`$. Its multiplication matrix is $`u^e`$, and all other columns factor through it. Thus the generic-rank minor ideal on the curve is the product of those for the separate multiplication matrices. This follows by removing redundant columns and taking minors of a block diagonal map, since no block can contribute beyond its generic rank.

In a block of generic rank $`a`$, the old ideal has order $`ea`$. The new order is at most $`ea`$ since the coefficient of $`t^{ea}`$ in each new size-$`a`$ minor is the corresponding minor of multiplication by $`y^e`$, some such minor being nonzero. The ranks agree by the same change in $`y`$ over the fraction field. For $`d=j-q`$ a monomial exists since $`0\le j-q\le(r-1)(p-1)`$. Here $`e=q`$ and the new image of $`1`$ is
```math
 t^q y^q+q t^{q-1} x_1x_2 y^{q-1}.
```
All higher correction terms vanish by the cutoff. Degree-one inputs still have image $`t^q y^q B_1`$, and higher inputs give zero. The displayed correction is nonzero and outside $`y^q B_1`$. Choosing this row and a basis minor for $`y^q B_1`$ gives order $`qa-1`$. Hence the total ideals have distinct orders. This proves the failure of scheme independence, even at the first power. Taking the vector-space dual with transposed actions exchanges row and column rank tests, giving the socle assertion as well.

[Simultaneous realization](Profiles.md) shows that prescribed schemes can nevertheless be attained by specially constructed modules uniformly over all splittings.
