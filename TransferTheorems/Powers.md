# Independent polynomial rank tests in one nilpotent matrix

Let $`R`$ be a commutative ring with identity, $`x`$ a finite tuple of indeterminates and $`M_i(x)`$ a nonempty finite list of rectangular matrices over $`R[x]`$. Write $`I_r`$ for the ideal of minors of order $`r`$, using the unit ideal at order zero and zero beyond the dimensions.

**Theorem 1.** For independently prescribed, distinct, sufficiently large positive integers $`L_i`$, there is a split affine-linear embedding of affine space into strictly upper triangular matrices $`x\mapsto N(x)`$. Every row and column has at most two nonzero entries, each constant or an indeterminate. For every positive $`k`$, invertible polynomial row and column operations reduce $`N^k`$ to an identity of size $`b_k`$, a zero remainder, and precisely the block $`M_i`$ if $`k=L_i`$. The sizes $`b_k`$ are fixed. In particular
```math
 I_{b_{L_i}+r}(N^{L_i})=I_r(M_i).
```
All reductions commute with arbitrary substitution and change of base. Entries at positions reserved for the coordinates give an affine left inverse.

### Construction of one summand

Write $`M:A\to B`$ with $`A,B`$ finite free coordinate modules. Use levels $`0,\ldots,L`$ with spaces $`A,W,\ldots,W,B`$, where $`W=A\oplus C\oplus B`$. Put only arrows to the next level, with initial inclusion into the first summand and final projection onto the last. The intervening arrows are individual elementary additions of a multiple of one coordinate to a different coordinate.

For each term of each entry start at the appropriate source coordinate, successively add the preceding value times one indeterminate into a fresh scratch coordinate of $`C`$, and add the resulting value times the coefficient into the prescribed output. A constant term uses the source directly. No scratch coordinate is reused as a destination. Add unused copies of the variables by elementary additions on private pairs of scratch coordinates. This also works with empty source. The full composite is $`M`$. Insert identities internally to attain any greater length. In reverse level order the resulting operator $`T_L`$ has the required triangularity and sparsity. Its direct sum over the list is $`N`$.

Transport the interior bases to the final interior space by the remaining interior products. All interior arrows become identities, and the first becomes $`(I,C_0,M)^{\mathsf t}`$ in block-column notation since the sources were unchanged. A common shear on the interior spaces subtracts $`C_0`$ times the source from the scratch part. Thus the normal model has first and last arrows
```math
 u\longmapsto(u,0,Mu),\qquad (u,c,v)\longmapsto v .
```
All changes have polynomial inverses. In what follows the **zero model** means this normal model with $`M=0`$, even if no parameter realizes that value.

### Powers

For $`k<L`$, each length $`k`$ interval is an identity or one of the two displayed end maps. Each end map separately splits with free complement, by a shear or permutation. Distinct intervals in one power have distinct source levels and distinct target levels, so these reductions can be made independently by row and column operations. The contribution to $`b_k`$ is
```math
 \operatorname{rk}A+\operatorname{rk}B+(L-k-1)\operatorname{rk}W .
```
At $`k=L`$ only $`M`$ survives, and at larger exponents the summand vanishes. This proves the reduction. The minors formula follows by adjoining all identity pivots in one direction and expanding along them in the other.

Thus simultaneous rank bounds on chosen powers realize arbitrary simultaneous determinantal conditions, with the defining ideals retained. For example the cokernel at a selected exponent is the specified cokernel plus a fixed free summand. On replacing each matrix by a column of equations one obtains arbitrary finite systems of closed subschemes of the same affine space. The distinction between separate row and column operations and a single change of basis is essential for [joint observations](Coalitions.md).

For a related universality result concerning a section inside a single orbit, see [Every Affine Scheme Is a Linear Section of a Closed Lagrangian Cell in a Smooth Square-Zero Nilpotent Orbit](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=7199240). The construction here controls the ideals of several powers and their simultaneous similarities.
