# Reconstructing an entire coherent diagram from its top two levels

This is a second observation problem. We prescribe the actual vector spaces or coherent modules lost by the observed stack and all their restriction maps. We do not impose maximal rank on these stacks. The inverse criterion will also tell when every individual matrix is onto.

Fix a Noetherian affine base $`S=\operatorname{Spec} A`$ over a field $`k`$ and an $`n`$-dimensional coefficient space $`Z`$, $`n\ge2`$. Write $`G_j=S\times\operatorname{Gr}(j,Z)`$, with tautological subbundle $`\mathcal H_j`$. On the flag of nested $`i`$- and $`j`$-planes, $`i\le j`$, use the corresponding pullbacks of sheaves. An observation diagram consists of coherent $`\mathcal M_j`$ on the $`G_j`$ with restriction maps from level $`j`$ to $`i`$ on flags, unital and commuting on three-step flags. A matrix system with finite free source $`W`$ and target $`V`$ over $`A`$ gives
```math
 \mathcal M_j=\operatorname{coker}\big(W\otimes\mathcal O_{G_j}
        \longrightarrow \mathcal H_j^*\otimes V\big).
```
A stalk or fiber carries the quotient of the possible observed columns by the columns actually supplied.

**Theorem 12.** The following tests are necessary and sufficient for simultaneous realization by one matrix system.

* $`\mathcal M_0=0`$ and every level is a quotient of the pullback of $`M=\mathcal M_n`$ by its given restriction map. Write $`\mathcal K_j`$ for its kernel.
* Identify $`G_{n-1}`$ with the projective space of lines in $`Z^*`$ over $`S`$. Put
```math
 L=\Gamma(G_{n-1},\mathcal K_{n-1}(1))\subseteq Z\otimes_k M .
```
Regard each member of $`L`$ as an $`A`$-linear map $`Z^*\otimes A\to M`$. For every $`j`$, including zero, require
```math
 \boxed{\quad \mathcal K_j
 =\operatorname{im}\big(\mathcal H_j^\perp\otimes_A L\longrightarrow
                            M\otimes_A\mathcal O_{G_j}\big) .\quad}
```
The arrows in the box are evaluation. The right side uses only the top quotient and the hyperplane kernel. In particular a realizable diagram is uniquely determined by those two levels with their quotient map. Requiring every individual matrix to be onto adds exactly $`\mathcal M_1=0`$. Requiring all simultaneous evaluations on at most $`r`$ directions to be onto adds exactly $`\mathcal M_r=0`$.

### Necessity

Write $`\pi:Z^*\otimes V\to M`$ for the full quotient. Since restriction to $`\mathcal H_j`$ just divides out $`\mathcal H_j^\perp\otimes V`$, its image under $`\pi`$ is precisely $`\mathcal K_j`$. Each $`v\in V`$ defines an element of $`L`$ by $`\xi\mapsto\pi(\xi\otimes v)`$. This proves one containment.

For the other, over the flag of $`H\subseteq\ker\xi`$ the tautological line of hyperplane equations evaluates any element of $`L`$ inside the pulled-back $`\mathcal K_j`$. Indeed compatibility gives the containment for the hyperplane kernel, and the flag projections are flat Grassmann bundles. This flag over $`G_j`$ is the projective bundle of lines in $`\mathcal H_j^\perp`$. On a trivialization its basis lines have sections and generate the bundle. Pulling back to these sections proves the other containment. At $`j=n`$ it is immediate. This proof applies to arbitrary nilpotents on the base.

### Sufficiency and reconstruction

The module $`L`$ is finite since it lies in $`Z\otimes M`$ and $`A`$ is Noetherian. Choose a finite free $`V`$ mapping onto $`L`$. The displayed equality at zero gives a surjection $`Z^*\otimes V\to M`$. Choose a finite free $`W`$ mapping onto its kernel. Use the composite $`W\to Z^*\otimes V`$ as the matrix system. Its restriction cokernels agree with the given quotients by the formula, including every flag arrow since the top maps are surjective. The additional rank conditions are immediate by fiberwise surjectivity and Nakayama.

If $`A`$ is a finite type algebra with chosen generators, the realization may be taken affine-linear in those generators at the price of enlarging both free spaces. Lift the entries to polynomials and write the stack as $`\sum x^\beta T_\beta`$. Make target copies indexed by the occurring monomials and their chosen predecessors down to zero. Send $`w`$ to the vector of $`T_\beta w`$ in the copies. For each nonzero index with predecessor $`\beta-e_i`$ add a source copy of $`Z^*\otimes V`$ mapping $`u`$ to
```math
 e_\beta\otimes u-x_i e_{\beta-e_i}\otimes u .
```
Here $`e_\beta`$ denotes the copy label. After restriction the new source still supplies every $`\mathcal H_j^*\otimes V`$. Eliminating these identities leaves the original stack and gives the original quotient by summing the copies with coefficients $`x^\beta`$. This identification commutes with all restrictions. No derived base change or flatness of $`\mathcal M_j`$ is required.

### Canonical representatives and morphisms

**Theorem 13.** If coherent modules are allowed for the source and target over $`S`$, take the canonical representative
```math
 V=L,\qquad W=\ker(Z^*\otimes L\to M)
```
with stack the inclusion. On these representatives, strict maps of systems and maps of diagrams correspond bijectively and preserve composition. Thus realizable diagrams are equivalent as a category to these canonical representatives. Over a field all their spaces are ordinary finite-dimensional vector spaces.

A diagram map is uniquely specified by $`f:M\to M'`$ preserving all the kernels. Preserving the hyperplane kernel suffices since it induces $`L\to L'`$ by taking twisted sections, and all lower kernels are images of evaluations. This induces the required canonical map on $`W`$ as well. Conversely any strict map induces a quotient map $`f`$. Its target map must act on $`\ell\in L`$ by $`f\circ\ell`$ by the full quotient square. Then the source map is forced by the stack inclusion. This proves the assertion. Canonical here refers to the given base. Formation of the largest section module need not commute with arbitrary nonflat base changes.

### Exact size and all presentations over a field

**Theorem 14.** Suppose $`S`$ is a point and $`k`$ algebraically closed. Put $`\mathcal Q=\mathcal K_{n-1}(1)`$ and let $`\Sigma\subseteq\mathbb P(L^*)`$ be the image of the projective scheme of one-dimensional quotients of $`\mathcal Q`$ under evaluation. A subspace $`L'\subseteq L`$ supplies the same diagram precisely when it generates $`\mathcal Q`$, equivalently
```math
 \mathbb P((L')^\perp)\cap\Sigma=\varnothing .
```
The least possible target and source dimensions, attained together, are
```math
 \dim V_{\min}=\dim\Sigma+1,\qquad
 \dim W_{\min}=n(\dim\Sigma+1)-\dim M ,
```
with $`\dim\varnothing=-1`$.

Indeed the image of $`V\to L`$ in any realization must generate $`\mathcal Q`$ by the hyperplane formula. Conversely, generation implies equality of every evaluation image, by pulling the equality of hyperplane kernels to flags and evaluating along local basis lines as in the necessity proof. This includes the level-zero surjection. Quotient lines detect generation by Nakayama even for a nonfree sheaf. The projective scheme of quotients is projective over the hyperplane base, so $`\Sigma`$ is closed. The projective dimension theorem forces at least $`\dim\Sigma+1`$ sections, and a general complementary linear space of codimension $`\dim\Sigma+1`$ avoids $`\Sigma`$ by the incidence dimension count. For any successful $`V`$ the full stack must have image of dimension $`n\dim V-\dim M`$, proving the source bound.

More precisely, after splitting the kernel of $`V\to L'`$ and the kernel of the full stack, every realization is the direct sum of the inclusion for $`L'`$, free evaluation blocks $`Z^*\to k`$ interpreted as evaluation at the current direction, and zero source columns. Conversely these modifications preserve the diagram. With its identification fixed, the image subspace and the two redundant dimensions classify presentations up to compatible basis changes. Without an identification, take the additional action of diagram automorphisms on $`L'`$. In particular optimal realizations correspond to the indicated open part of a Grassmannian modulo this action.

### A menu of subspaces without any scheme regularity

For any set of actual subspaces containing $`0,Z`$ the same proof over a field works with no continuity assumption. Suppose the proposed observations are quotients of a finite-dimensional $`M`$ with kernels $`K_H`$, $`K_0=M`$ and $`K_Z=0`$, with the natural transition maps. Define
```math
 L_*=\{\ell:Z^*\to M\text{ linear}:\ell(H^\perp)\subseteq K_H\ \text{for every listed }H\}.
```
The exact test is $`K_H=\sum_{\ell\in L_*}\ell(H^\perp)`$ at every listed $`H`$. Necessity uses the target vectors of any presentation, and sufficiency takes $`L_*`$ itself. Thus even an uncountable menu has a simultaneous linear criterion on the given top space. When all hyperplanes are present they alone determine $`L_*`$ under the flag inclusions.
