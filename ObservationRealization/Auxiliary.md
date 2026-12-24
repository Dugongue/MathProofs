# Auxiliary systems rigid on every subspace

Fix an algebraically closed field $`k`$ of arbitrary characteristic, $`Z=k^n`$, $`n\ge3`$. A system with coefficient space $`Z`$ is a linear map $`C:Z\to\operatorname{Hom}(U,V)`$. Strict maps are pairs $`(X,Y)`$ of maps on source and target with $`YC(z)=C'(z)X`$. A restriction retains all source and target coordinates.

**Lemma 1.** For all sufficiently large $`b`$ (for instance $`b>20(n+1)^2`$) there are systems of dimensions $`(3b,5b)`$ with the following simultaneous properties.

1. All nonzero maps are injective. All independent pencils lie in the same open strict orbit for those dimensions. On every plane the combined map from two copies of the source onto the target is surjective.
2. On every coefficient subspace of dimension at least three the system is stable. Every nonzero proper pair of subspaces of dimensions $`(u,t)`$ preserved from source to target satisfies $`3t>5u`$.
3. On every such subspace any coefficient automorphism absorbable by source and target changes is scalar, including infinitesimally. Even between different subspaces of the same dimension at least three no coefficient identification gives equivalent systems.

We give the dimension estimates, since rigidity simultaneously on an infinite set of subspaces is important. All exclusions below are by incidence dimension, using constructible images and their closures. The space of all systems is irreducible. For a fixed ordered independent list its evaluations are independent arbitrary matrices. Varying an ordered triple costs at most $`3n`$ dimensions.

## Ranks and stability

At a fixed direction failure of injectivity costs codimension $`2b+1`$. For a fixed pair failure of the combined surjection costs $`b+1`$. For a surjective pair its $`b`$-dimensional kernel in $`U^2`$ has two projections into $`U`$. Require their horizontal concatenation in any kernel frame to have rank $`2b`$. Failure costs at least $`b+1`$, by the matrix rank formula on the open chart of vertically stacked full-rank kernel frames. The surjection with that kernel is just a quotient frame. These counts exceed the costs of varying a direction or pair. The good kernels are all equivalent by choosing the two independent lists of projected vectors as part of a basis. This proves the pencil claim. Direct sums of good pencils are good.

For a fixed triple and a destabilizing pair with $`1\le u\le3b`$, $`0\le t\le5u/3`$, excluding the whole representation, the codimension is at least
```math
 3u(5b-t)-u(3b-u)-t(5b-t).
```
Indeed choose the two subspaces and impose three linear containment conditions. For $`u<3b`$ this is at least $`(11/9)u(3b-u)`$ by substituting the largest allowed real $`t`$. For $`u=3b`$ it is at least $`4b+1`$. These bounds exceed $`3n`$. Stability for every triple implies stability on every larger subspace. A nonzero strict map between stable systems of this slope is an isomorphism. Its kernel and image have additive weight $`3t-5u`$ summing to zero, while any nonzero proper subobject has positive weight. Thus the endomorphisms are scalars by taking an eigenvalue over $`k`$.

## Rigidity inside a triple

Fix an ordered triple and write $`C:k^3\otimes U\to V`$ for its combined map. Consider a nonscalar coefficient transformation $`g`$ that lifts, so
```math
 YC=C(g\otimes X)
```
for invertible $`X,Y`$. Also consider the infinitesimal equation
```math
 YC=C(\eta\otimes I+I\otimes X)
```
for nonscalar $`\eta`$ and arbitrary $`X,Y`$. The following bound treats both.

In the first equation pass to multiplicative Jordan parts. An intertwiner respects the generalized eigenvalue decompositions and commutes with the corresponding semisimple and unipotent parts. The parts of a tensor product are the products of the parts, as is seen on Jordan blocks. In the second equation use additive Jordan parts, where the two commuting nilpotents have nilpotent sum. Thus it suffices to exclude a lift with all three operators semisimple and coefficient operator nonscalar, or all unipotent with coefficient operator nonidentity, or all nilpotent with coefficient operator nonzero.

Let $`A,B`$ be the dimensions of the linear centralizers of $`X,Y`$ respectively. For each eigenvalue take the column lengths of its Jordan partition. The centralizer dimension is the sum of their squares, summed over eigenvalues. Indeed a map of Jordan strings of equal eigenvalue has dimension the minimum of their lengths, and summing these minima counts common columns. The same argument and Cauchy–Schwarz bound the dimension of an intertwiner space by $`\sqrt{AB}`$, also when one operator is multiplied by a nonzero scalar or shifted by a scalar. Filter the three-dimensional coefficient space by an invariant complete flag. The successive source quotients carry such multiples or shifts of $`X`$. Restricting an intertwiner to a submodule has kernel the maps from the quotient. Hence for fixed operators the dimension of possible $`C`$ is at most $`3\sqrt{AB}`$.

We can use $`A\le(5b/2)3b`$. In the semisimple case evaluate on two coefficient eigenvectors with different eigenvalues. Each $`X`$-eigenspace injects into two distinct $`Y`$-eigenspaces via these directions, by the individual rank property. In the multiplicative case the eigenvalues of $`X`$ are nonzero. Thus no eigenspace has dimension above $`5b/2`$. In the other cases use the bottom two vectors $`e_1,e_2`$ of a nontrivial coefficient Jordan string. On the kernel of the nilpotent part of $`X`$, the nilpotent part of $`Y`$ kills $`C(e_1)`$ and sends $`C(e_2)`$ to $`C(e_1)`$. Both rank and nullity of that part of $`Y`$ are at least the nullity for $`X`$. This bounds every Jordan column of $`X`$ by $`5b/2`$ as well.

Within each Jordan pattern the parameters for $`X,Y`$ have dimension at most $`34b^2-A-B+8b`$ by conjugacy and the eigenvalues. The coefficient operator adds at most nine. Thus the bad triples in the $`45b^2`$-dimensional space have codimension at least
```math
 11b^2+A+B-3\sqrt{AB}-8b-9
 \ \ge\ 11b^2-\tfrac54 A-8b-9
 \ \ge\ \tfrac{13}{8}b^2-8b-9 .
```
The estimates use the individual injectivity open already imposed. There are only finitely many Jordan patterns. Even after varying the triple the codimension is positive.

## Moving a triple

Suppose $`K,K'`$ are distinct three-spaces and $`f:K\to K'`$ an isomorphism. Put $`s=\dim(K\cap K')\le2`$. Once $`C|_K`$ is chosen, an equivalence with $`C\circ f`$ must intertwine on the $`s`$-space where $`f`$ takes values in $`K`$. The space of such invertible pairs, if nonempty, has dimension $`(34-15s)b^2`$: it is a translate of the stabilizer of an open $`s`$-tuple, by the line and pencil results. The remaining $`3-s`$ independent matrix values outside $`K`$ are forced by that pair. Thus the incidence costs at least
```math
 15(3-s)b^2-(34-15s)b^2=11b^2 .
```
The same calculation excludes $`YC(z)-C(z)X=C(\eta z)`$ on $`K`$ for a linear map $`\eta:K\to Z`$ whose image is not contained in $`K`$. Use $`s=\dim\eta^{-1}(K)`$ and the affine space of solutions on that subspace. Its homogeneous equations are the endomorphism equations of the open tuple, of the same dimension since the automorphisms are open in that linear space. The other values are forced. Variation of source triple and linear map costs at most $`6n`$ in either argument. This proves the exclusion.

An equivalence in higher dimension must now carry every triple subspace to itself and act on it by a scalar. Likewise an infinitesimal transformation must preserve every triple subspace and be scalar there. This proves Lemma 1.

## A common off-diagonal matrix

**Lemma 2.** Choose two systems $`C_1,C_2`$ as above with sizes $`b_1,b_2`$. There is a fixed $`B:U_2\to V_1`$ such that on every $`H`$ of dimension at least three the linear map
```math
 H^*\longrightarrow
 \frac{\operatorname{Hom}(H,\operatorname{Hom}(U_2,V_1))}
 {\{Y C_2(-)-C_1(-)X\}},\qquad \xi\longmapsto [\xi B]
```
is injective. Here $`X:U_2\to U_1`$ and $`Y:V_2\to V_1`$.

For any plane $`L`$ the pairs intertwining on $`L`$ have dimension $`4b_1 b_2`$. The good pencil of size $`b`$ is a direct sum of $`b`$ copies of the good pencil of size one, by the kernel description above. The latter has endomorphism dimension $`34-30=4`$ by its open orbit. A nonzero $`\xi`$ in the kernel would give a plane in $`\ker\xi`$ and a vector $`v`$ with $`\xi(v)=1`$. Then $`B=YC_2(v)-C_1(v)X`$ for one of the intertwining pairs on the plane. This union of images has dimension at most $`4b_1 b_2+2(n-2)+n`$, strictly below $`15b_1 b_2`$. Choose $`B`$ outside its closure.
