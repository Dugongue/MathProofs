[Proof guide](README.md)

# Symmetric triples realizing two different determinantal schemes at every threshold

Let $`K`$ be any field. A directed acyclic graph with affine-linear edge labels in $`x_1,\ldots,x_n`$, with $`p\ge1`$ named sources and $`b\ge1`$ named terminals, computes a $`b`$ by $`p`$ matrix $`F`$. Its entry $`F_{ji}`$ sums the products of labels over paths from source $`i`$ to terminal $`j`$. Adjoin distinct fresh sources without incoming edges and distinct fresh terminals without outgoing edges using unit edges, and include an isolated edge labeled $`x_i`$ for each input, disjoint from all other vertices. Let $`v`$ count vertices after these additions.

Write $`I_d(M)`$ for the ideal of size $`d`$ minors of $`M`$, with $`I_0=(1)`$ and oversize minor ideals zero. Put

```math
 D_h(F)=I_{h+1}(F),\qquad
 E_h(F)=\sum_{i+j=2h+1,\ i,j\ge0} I_i(F)I_j(F).
```


**Theorem.** There is an affine-linear embedding $`x\mapsto (A(x),B,C)`$ into triples of symmetric $`r`$ by $`r`$ matrices, $`r=2v+p+2`$. The determinant of $`A`$ is a constant unit, $`B,C`$ are constant of ranks $`p,2b+1`$, and the triples are concise. Simultaneously for every $`h\ge0`$ the inverse images of the following reduced cones at threshold $`r+h`$ have these ideals:

| Cone | Ideal |
| --- | --- |
| Ordinary border rank | $`E_h(F)`$ |
| Ordinary border cactus rank | $`E_h(F)`$ |
| Partially symmetric border rank | $`D_h(F)`$ |
| Partially symmetric border cactus rank | $`D_h(F)`$ |

The four geometric border ranks coincide pointwise with $`r+\operatorname{rank} F`$. If $`p=1`$, ordinary and partially symmetric exact ranks also equal this number over every extension field. In this case all solutions map into one congruence orbit, and all nonsolutions into a second, even in characteristic two.

Use geometric vanishing ideals over an algebraic closure $`k`$ and extend the displayed ideals to $`k[x]`$. For ambient equations over $`K`$ the equalities hold in $`K[x]`$ as well. Ordinary simple summands are $`a\otimes u\otimes w`$. Partially symmetric summands have $`w=u`$ in the subspace fixed by interchanging the last two factors, also in characteristic two. Border rank uses the reduced closure of sums of simple summands. Border cactus rank uses the reduced closure of the union of affine cones over spans of finite subschemes of the corresponding projective variety of simple summands, of length at most the threshold. The partially symmetric variety embeds by the diagonal in the corresponding Segre variety.

## Section

Let $`N`$ be the strictly upper triangular weighted adjacency matrix in topological order, with parallel edges added. Put $`M=I-N`$. Write $`e_i,d_i`$ for two copies of the vertex basis. Add $`p+2`$ separate vectors $`a_1,\ldots,a_p,c,z`$. Set

```math
 A=\begin{pmatrix}0&M\\ M^{\mathsf T}&0\end{pmatrix}\oplus I_{p+2},\qquad
 B=\sum_i (a_i+d_{s_i})(a_i+d_{s_i})^{\mathsf T},\qquad
 C=cc^{\mathsf T}+\sum_j(e_{t_j}d_{t_j}^{\mathsf T}+d_{t_j}e_{t_j}^{\mathsf T}).
```

Here $`s_i,t_j`$ denote the fresh sources and terminals. The private edges recover the inputs, $`\det A=(-1)^v`$, and the diagonal entries at $`z,a_1,c`$ give three independent coefficient vectors. This proves conciseness. The ranks of $`B,C`$ follow from their supports.

Put $`L=M^{-1}=\sum_{\ell=0}^{v-1}N^\ell`$. Congruence by $`\operatorname{diag}(I,L^{\mathsf T},I_{p+2})`$ makes $`A`$ into $`H`$, obtained by replacing $`M`$ by $`I`$. It fixes $`C`$ since each terminal row of $`L`$ is unchanged. It sends $`d_{s_i}`$ to $`d_{s_i}`$ plus a combination of nonsource nonterminal $`d`$'s and $`\sum_j F_{ji}d_{t_j}`$. This follows by expanding paths. On the nonterminal $`d`$'s subtract those intermediate combinations from the respective source vectors, fixing all other $`d`$'s. This shear, with its inverse transpose on the corresponding $`e`$'s, preserves $`H,C`$. All transformations and inverses are polynomial.

Write $`U`$ for the matrix of columns $`a_i+d_{s_i}`$ and $`W`$ for the columns $`d_{t_j}`$. We obtain

```math
 T_F=(H,(U+WF)(U+WF)^{\mathsf T},C).
```

For the pairing $`H=H^{-1}`$, the columns of $`U`$ are orthonormal. The terminal pairs together with $`c`$ span a nondegenerate space $`V`$ orthogonal to $`U`$. The $`W`$ columns span a totally isotropic subspace in $`V`$, and $`CH`$ projects onto $`V`$ orthogonally. The orthogonal complement of $`V`$ and $`U`$ contains $`z`$ of norm one.

Polynomial invertible congruences preserve the substituted ideal. Indeed, substitute a variable invertible change into any ambient equation. Each coefficient in the change variables vanishes on the invariant cone by density of invertible matrices over $`k`$. Substituting the specified change gives one inclusion, and its inverse gives the other.

## Lower equations

Allow independent matrices $`X,Y`$ in place of the two occurrences of $`F`$ and write $`B_{X,Y}=(U+WX)(U+WY)^{\mathsf T}`$. Use the exterior matrix

```math
 \mathcal K(A,B,C)=\begin{pmatrix}0&A&B\\-A&0&C\\-B&-C&0\end{pmatrix}.
```

This is the three-slice [Strassen commutation method](https://doi.org/10.1016/0024-3795%2883%2980041-X). For symmetric slices it is alternating and gives Pfaffian equations, as in [Cartwright, Erman and Oeding](https://arxiv.org/abs/1009.1199).

For a tensor in a length-$`q`$ Segre span this matrix has rank at most $`2q`$. Over $`k`$, trivialize the three coordinate line bundles over the coordinate algebra $`D`$ of the scheme, a product of Artinian local rings. Let $`a,b',c'`$ and $`u_i,w_j`$ be the restrictions of the three groups of coordinates. A point of the span annihilates the kernel of restriction of ambient linear forms. Its functional on the restriction image extends to a functional $`\eta`$ on $`D`$, so the slices have entries $`\eta(u_i a w_j),\eta(u_i b' w_j),\eta(u_i c' w_j)`$. The exterior matrix factors through the three by three alternating matrix with upper entries $`a,b',c'`$ on $`D^3`$, using $`w_j`$ as input columns and $`\eta(u_i\,\cdot)`$ as output rows in each copy. On each local factor one of these three entries is a unit, since the first projective coordinates generate the unit ideal. Elimination splits off an invertible alternating pair and leaves zero. This proves the bound, which persists on the reduced closure.

For $`(H,B_{X,Y},C)`$, eliminating the first two block rows and columns splits off an invertible block of size $`2r`$, leaving up to sign

```math
 B_{X,Y}HC-CHB_{X,Y}= UY^{\mathsf T}W^{\mathsf T}-WXU^{\mathsf T}.
```

This matrix has just the two off-diagonal blocks $`Y^{\mathsf T}`$ and $`-X`$ after extending the columns of $`U,W`$ to a basis and applying inverse basis congruence. Hence the minors of size $`2r+2h+1`$ of the exterior matrix generate

```math
 \sum_{i+j=2h+1} I_i(X)I_j(Y).
```

Indeed one can include the whole invertible block and select any complementary minor. Larger complementary minors belong to the same ideal by expansion. Minors of the off-diagonal matrix are signed products of the indicated minors or zero. Invertible row and column changes preserve minor ideals by multilinearity.

For $`X=Y`$ the elimination is a congruence. Pfaffians of size $`2r+2h+2`$ generate $`I_{h+1}(X)`$, because the complementary Pfaffians of size $`2h+2`$ are exactly the signed minors or zero. The Pfaffian of an alternating form on an ordered list of vectors is the signed sum of products of pairings over matchings. It is multilinear and alternating in the list by cancellation, so invertible congruences preserve these ideals in every characteristic. Expansion over matchings also proves the block-product and complementary-minor rules above. Pfaffians of order exceeding matrix rank vanish by dependence of the vectors modulo the radical. This gives the lower ideal inclusions after setting $`X=Y=F`$. The equations work over $`K`$ directly in the original family since the induced changes of the exterior matrix are three copies of the row and column changes.

## Symmetric upper bound

We use the classical theorem that the minors of each given size of a generic matrix over a field generate a prime ideal, as in [Bruns and Vetter, Determinantal Rings](https://link.springer.com/book/10.1007/BFb0080378). Thus polynomials vanishing over $`k`$ on the rank-at-most-$`h`$ locus of the independent matrix $`X`$ belong to $`I_{h+1}(X)`$, before specialization.

For $`X`$ of general rank $`d=\min(h,p,b)`$, its kernel $`S`$ and the orthogonal complement $`S^\perp`$ under the standard dot product of $`k^p`$ are nondegenerate, and each of positive dimension is nonalternating. These are open conditions on the constant-rank locus by using local frames of the kernel. They hold for a coordinate kernel and hence on a dense open set by irreducibility. The map $`u\mapsto(U+WX)u`$ preserves the pairing. On $`S`$ it is $`U`$.

Every nondegenerate nonalternating symmetric form has an orthogonal basis over the original field. Split off nonisotropic lines until the remainder is alternating. In characteristic two an alternating remainder splits into hyperbolic pairs. For a line of norm $`a\ne0`$ with vector $`l`$ and a pair $`u,v`$ rescaled to have pairing $`a`$, the vectors $`l+u,l+v,l+u+v`$ are orthogonal with norms $`a`$. Repeat with remaining pairs.

Choose such bases for $`S,S^\perp`$. The sum of the basis squares divided by their respective norms is $`I_p`$, by matrix inversion. In $`B_{X,X}`$ the $`S^\perp`$ terms therefore cost at most $`d`$ squares. The remaining part of $`B_{X,X}`$, multiplied on the right by $`H`$, is the orthogonal projector onto $`US`$. For $`C`$ the corresponding projector is onto $`V`$. The mutually orthogonal spaces $`US,V,(US+V)^\perp`$ admit orthogonal bases since the latter two contain $`c,z`$, respectively. Summing their basis squares divided by norms gives $`H^{-1}=H`$, and the partial sums give precisely the two corresponding projector slices before right multiplication by $`H`$. Thus $`r+d`$ squares suffice.

Every symmetric border equation at threshold $`r+h`$ now vanishes on a dense subset of the determinantal variety and hence belongs after substitution to $`I_{h+1}(X)`$. Specialize $`X=F`$. This proves the two symmetric ideal equalities. For $`p=1`$ the kernel condition holds everywhere over every field and the exact bound holds pointwise. All nonzero output columns are related by a basis change on $`W`$, accompanied by the inverse transpose on its terminal partners. This preserves $`H,C,U`$ and proves the two-orbit assertion.

## Ordinary upper bound by independent left and right perturbations

Work first with independent $`X,Y`$ over $`k`$. After right multiplication by $`H`$ the triple is $`(I,P,Q)`$, with $`Q`$ identity on $`V`$ and zero elsewhere. In the decomposition into the column space of $`U`$, the columns $`W`$, their terminal partners, and the remaining coordinates, $`P`$ is given by

```math
 (u,w,t,d)\longmapsto (u+Y^{\mathsf T}t,\ X(u+Y^{\mathsf T}t),\ 0,\ 0).
```

Here $`c`$ is in the remaining coordinates on which $`Q`$ is diagonal.

Fix ranks $`i,j`$ of $`X,Y`$. Generically $`XY^{\mathsf T}`$ has rank $`\min(i,j)`$, an open condition attained by coordinate matrices. Consider the chain of maps from terminal partners to the $`U`$ space by $`Y^{\mathsf T}`$ and then to the $`W`$ space by $`X`$. By basis changes on these three spaces, which preserve $`Q`$, the chain splits into $`\min(i,j)`$ paths with two arrows, $`|i-j|`$ single arrows of one orientation, and isolated vertices. Indeed, choose a basis of $`\operatorname{im} Y^{\mathsf T}`$ adapted to its intersection with $`\ker X`$, extend it by a complement of the intersection in $`\ker X`$ and complete the basis. Lift image vectors to the domain of $`Y^{\mathsf T}`$ and use images of the nonkernel basis vectors for $`X`$, completing at both ends.

Each two-arrow block costs at most its dimension plus one ordinary summand since $`I,Q`$ are diagonal and $`P`$ has rank one there. The same bound applies to a lone single arrow. Each pair of single arrows costs at most five in border rank. To see this, the two diagonal coefficient vectors $`(1,1,0),(1,0,1)`$ and the off-diagonal coefficient $`(0,1,0)`$ are independent. Up to transposing the matrices, a pair has two identity blocks of size two with respective coefficients $`a,b`$ and an invertible off-diagonal block with coefficient $`c'`$. Any invertible off-diagonal block is equivalent to the identity by basis change on one block. Here is the five-term degeneration of the [Bini–Capovani–Lotti–Romani type](https://doi.org/10.1080/10586458.2016.1162230), with juxtaposition denoting tensor product. For independent row vectors in the second factor $`y,y',w,s`$ and independent third-factor vectors $`z,z',u,v`$, take

```math
 a(y+y')(z+\tau u)-(a-\tau c')y'(z+\tau v)
 +b(y+\tau w)(z+z')-(b-\tau c')(y+\tau s)z'-(a+b)yz.
```

The constant term cancels. Dividing by $`\tau`$ and specializing to zero gives

```math
 a((y+y')u-y'v)+b(w(z+z')-s z')+c'(y'z+yz').
```

The two diagonal coefficient blocks and the indicated off-diagonal block are invertible, as required. Isolated coordinates each cost one. Adding the blocks, with the same degeneration parameter, gives border rank at most

```math
 r+\min(i,j)+\lceil |i-j|/2\rceil=r+\lceil(i+j)/2\rceil .
```


Hence every ordinary border equation at threshold $`r+h`$, upon substitution, vanishes on the product of generic determinantal varieties of ranks at most $`i,j`$ whenever $`i+j\le2h`$. This uses density of the generic stratum just treated on each product. The product ideal is $`I_{i+1}(X)+I_{j+1}(Y)`$, by the generic minors theorem and the fact that products of reduced varieties over an algebraically closed field are reduced. Equivalently, tensor the coordinate rings viewed as rings of functions on points. This tensor product embeds into functions on pairs, by expressing a finite sum in linearly independent functions of the first variable.

The intersection of these product ideals is exactly

```math
 \sum_{s+t=2h+1} I_s(X)I_t(Y).
```

Indeed choose vector-space bases adapted separately to the finite descending chains of minor ideals. A basis vector of level $`s`$ belongs to $`I_s`$ but not $`I_{s+1}`$. The products of basis vectors form a basis for the joint ring. A product of levels $`s,t`$ lies in every indicated sum precisely when $`s+t\ge 2h+1`$, since failure is witnessed by $`i=s,j=t`$. These are exactly the basis products spanning the displayed ideal. This proof includes thresholds beyond the largest possible rank by allowing larger bounds $`i,j`$ with zero minor ideal.

Specializing $`X=Y=F`$ gives the reverse inclusion for ordinary border rank and therefore also for ordinary border cactus rank. For equations defined over $`K`$ all upper inclusions descend by injectivity after extending any quotient vector space to $`k`$. The exterior matrix has rank exactly $`2r+2\operatorname{rank}F`$ on the family, proving the pointwise lower bounds. The symmetric upper bounds and the one-source decompositions now prove all the claims.

## Consequences

* Any finite system of polynomials is a one-source program by giving each monomial a separate path. This realizes arbitrary affine schemes with one constant rank-one slice and with equality of exact ranks and all four border ranks on every fiber. Linear size in a division-free circuit description is available up to scheme isomorphism by introducing gate variables. Impose each gate equation and each output equation by separate paths of length at most two for its individual monomials. Successive elimination of the gate variables gives inverse coordinate ring maps because the gate equations are monic linear in their own variables with previously determined right sides.
* For a generic two by two matrix $`F`$ and $`h=1`$, the ordinary ideal is $`(\det F)I_1(F)`$ whereas the partially symmetric ideal is $`(\det F)`$. The class of $`\det F`$ is nonzero in the first quotient, killed by the variable ideal and square-zero. Both descriptions apply equally to the border cactus loci. Thus agreement of all four rank functions coexists with a strict difference of their inverse-image schemes.
* More generally $`F=f I_d`$ gives $`(f^{2h+1})`$ versus $`(f^{h+1})`$ for every $`0\le h<d`$, including when the original polynomial is already nonreduced.
