# Independent rank defects inside generic kernels and image quotients

A single module of constant Jordan type can exhibit prescribed failures of constancy after taking higher generic kernels. We give simultaneous control in every group rank at least two, with the same freedom for the complementary image quotients. This strengthens the negative answer to [Carlson, Friedlander and Suslin, Question 9.5](https://ems.press/content/serial-article-files/43265?nt=1) and the single-power construction in [Generic kernels and images](Loewy.md).

Let $`k`$ be algebraically closed of characteristic $`p>0`$, let $`\dim V=r\ge2`$, and use the algebra $`A=\operatorname{Sym}(V)/(v^p:v\in V)`$ with its positive-degree ideal $`J`$. For a constant Jordan type module $`M`$ set
```math
 K^m(M)=\sum_{[v]\in\mathbb P(V)}\ker(v^m),\qquad
 I^m(M)=\bigcap_{[v]\in\mathbb P(V)}v^m M .
```
These are submodules by commutativity. The first agrees with the dense-open definition because kernels of constant rank form a subbundle, so any functional vanishing on them on a dense open vanishes on every fiber. The jump scheme of power $`j`$ on a module is cut out by the generic-rank minors of $`v^j`$, using the unit ideal at generic rank zero.

**Theorem.** For every pair $`1\le m<j<p`$ with $`m\ge2`$ or $`r\ge3`$ prescribe independently two arbitrary proper closed subschemes $`X_{m,j},Y_{m,j}`$ of $`\mathbb P(V)`$, allowing the empty scheme. One finite-dimensional $`A`$-module $`M`$ of constant Jordan type realizes these as the power-$`j`$ jump schemes on
```math
 K^m(M),\qquad M/I^m(M)
```
respectively. Every exceptional rank drops by exactly one at each point of its support. All other positive pairs can be kept free of defects, including the first generic kernel when $`r=2`$.

For $`j\le m`$ constancy is compulsory. The original kernel of $`v^j`$ lies in $`K^m(M)`$, and $`I^m(M)`$ lies in the image of every $`v^j`$. For powers at least $`p`$ the actions vanish. In rank two the ordinary generic kernel has equal images by [Carlson, Friedlander and Suslin, Section 7](https://ems.press/content/serial-article-files/43265?nt=1). This forces every power image to be constant by iteration. Duality gives the analogous rank assertion for the image quotient in the constant Jordan type case. Thus the displayed range is exact.

## A matrix for an arbitrary prescribed scheme

Fix $`2\le n<e<p`$ and a scheme $`X=X_{n,e}`$. We construct a block affecting only this test on the kernel side. First choose a matrix $`D(v):P\to T`$ of forms of degree $`n-1`$ with jump scheme $`X`$ and unit loss on its support.

For a direct construction take homogeneous equations of a common degree $`a\ge2`$ for $`X`$, padding degrees by all complementary monomials. This retains the ideal sheaf since on any standard chart some multiplier is a unit. In
```math
 V\otimes\Gamma^{a-1}V
```
take the subspace $`\Gamma^a V`$ by separating one slot of the permutation invariants in the tensor power. Its dual is the space of homogeneous polynomials of degree $`a`$. Let $`C`$ be the common kernel in it of the equations. The linear matrix
```math
 w\longmapsto v\otimes w\bmod C
```
has the required test. Indeed projection further modulo $`\Gamma^a V`$ has kernel exactly the line of $`v^{\otimes(a-1)}`$, since symmetry forces every slot into $`kv`$. This calculation splits on local frames beginning with $`v`$. After eliminating the corresponding unit pivots the remaining column is the class of $`v^{\otimes a}`$ modulo $`C`$, whose coordinates generate the prescribed ideal. Replace each column of the linear matrix by the list of its multiples by every monomial of degree $`n-2`$. Locally one multiplier is a unit, so elementary column operations restore the matrix with zero extra columns, up to local trivializations. This gives $`D(v)`$ with the same ranks and ideals.

## Two kinds of generators

Write $`d=e-n+1`$, $`d'=e-n`$. Let $`\mathcal B`$ be a basis of alternating bilinear forms on $`V`$ and let $`\mathcal L`$ be a basis of $`V^*`$. Use generators in degree zero
```math
 G_0=\bigoplus_{\beta\in\mathcal B}\operatorname{Sym}^{d}V\otimes P,
 \qquad
 G_1=\bigoplus_{\beta\in\mathcal B,\,l\in\mathcal L}
                \operatorname{Sym}^{d'}V\otimes T .
```
Start with free graded multiplication on $`G_0\oplus G_1`$. In each respective copy impose the following relations and all their multiples, for every $`w\in V`$:
```math
 w^n\otimes(w^d\otimes c)=0,\qquad
 w^{n+1}\otimes(w^{d'}\otimes t)=0 .
```
Here $`c\in P`$ and $`t\in T`$. Use these quotients through degree $`e-1`$. In degree $`e`$ take a single space $`T`$, with the quotient map on each copy specified by
```math
 \begin{aligned}
 v^e\otimes(w^d\otimes c)&\longmapsto \beta(v,w)^d D(v)c,\\
 v^e\otimes(w^{d'}\otimes t)&\longmapsto \beta(v,w)^{d'}l(v)^n t.
 \end{aligned}
```
Kill higher degrees. These formulas specify linear maps on the symmetric powers by polarization in each variable separately since all the individual degrees are below $`p`$.

To verify the relations, substitute $`v=w+z`$ in the first formula. All terms of degree at most $`e-n`$ in $`z`$ vanish because the alternating factor has degree $`e-n+1`$ in $`z`$. The term of degree $`e-n`$ on the source has nonzero binomial factor and spans the multiples of the degree-$`n`$ relation as $`z`$ varies. Similarly the second expression has no term of degree $`e-n-1`$ in $`z`$, killing the multiples of the second relation, including when $`n+1=e`$. This proves compatibility. For each nonzero $`v`$ some $`\beta(v,-)`$ and some $`l(v)`$ are nonzero. Accordingly the last map on $`v^e G_1`$ is onto $`T`$. Denote this graded module by $`B`$.

All actions ending below $`e`$ have constant ranks in each source degree. Indeed the relations there are invariant under changes of basis of $`V`$ acting on the symmetric factors and leaving the copy labels fixed. Every positive power ending in degree $`e`$ is onto there because $`v^e G_1=T`$. Different source degrees have different output degrees, so $`B`$ has constant Jordan type.

## Filling lower powers

Attach
```math
 E=(A/J^e)^*\otimes T
```
by identifying its dual-degree-zero copy of $`T`$ with $`B_e`$. Use the transpose multiplication action and put dual degree $`q`$ in grade $`e-q`$. Formally take the quotient of $`B\oplus E`$ by the anti-diagonal common copy. Both copies are killed by $`J`$. Call the result $`M`$. Its grades below $`e`$ are direct sums of the corresponding grades of $`B`$ and $`E`$, and $`E`$ starts in grade one. Thus all maps ending below $`e`$ remain equivariant and all maps ending in $`e`$ remain onto. The module $`M`$ still has constant Jordan type.

Every $`K^m(M)`$ contains all of $`E`$. In dual degree $`q>0`$ the evaluations given by $`l^q`$ for arbitrary $`l\in V^*`$ span the dual of $`\operatorname{Sym}^q V`$ by polynomial independence. Each is killed by a nonzero $`v\in\ker l`$, which exists because $`r\ge2`$. Dual degree zero is killed by all directions. In particular for every $`1\le j<e`$ the power $`v^j`$ on $`K^m(M)`$ supplies the entire output in grade $`e`$, by evaluation on $`v^j`$ from dual degree $`j`$.

We check that the **source spaces** in lower grades of $`K^m(M)`$ introduce no additional variation. The kernels of each homogeneous power are graded. In grade $`b`$ with $`b+m<e`$ their sum is invariant under $`\operatorname{GL}(V)`$ by the equivariance already proved. For $`b+m>e`$ the entire grade belongs to the kernel. If $`b+m=e`$ and $`b>0`$, the attached summand in grade $`b`$ maps onto $`T`$ by $`v^m`$. Therefore every vector of $`B_b`$ can be corrected by a vector of $`E_b`$ to land in the kernel, and the correction itself belongs to $`K^m(M)`$. Again the entire grade is present. It follows that all positive powers below $`e`$ on $`K^m(M)`$ have constant ranks once the degree-zero part of this submodule is invariant. All maps landing strictly below the last grade are then equivariant and the last grade is filled by the attachment.

## The exceptional observation

For $`m<n`$ the degree-zero part of $`K^m(M)`$ is zero by freeness. For $`m=n`$ it is precisely $`G_0`$. Indeed every generator of the displayed pure-power form in $`G_0`$ is killed by its own $`w^n`$, and those powers span since $`d<p`$. The $`G_1`$ block is still free at degree $`n`$ and has no relations mixing it with $`G_0`$. For $`m\ge n+1`$ the same argument using the second relations gives all generators. These spaces are all invariant for the action used above.

Only $`m=n`$ can therefore cause variation at power $`e`$. At this position the contributing matrix is $`D(v)`$ composed with the map $`G_0\to P`$ summing the contractions by $`\beta(v,-)^d`$ in the indicated copies. That map is locally split onto in every projective chart after further localization and trivialization, because some coefficient is a unit at each point. It preserves the ideal of generic-rank minors and the exact defect. This is the requested $`X`$.

For every $`1\le m\le e`$, $`I^m(M)`$ contains the whole last grade since $`v^e G_1=T`$. Its components in lower grades are invariant by equivariance of all maps into those grades and by intersection over all directions. Thus $`M/I^m(M)`$ is equivariant, and no power has a jump there. For $`m>e`$ this quotient is just $`M`$.

## First generic kernels in higher rank

For $`r\ge3`$ we also isolate $`n=1`$ at any $`2\le e<p`$, writing $`X=X_{1,e}`$. The factor of degree $`n-1`$ would be constant in the previous formula. We instead observe a moving subspace of bivectors.

Put $`Z=\bigwedge^2 V`$, $`H_v=v\wedge V`$ and $`h=r-1`$. The map
```math
 \mathbb P(V)\to\operatorname{Gr}(h,Z),\qquad [v]\mapsto H_v
```
is a closed immersion. For a coordinate $`i`$, projection onto the span of the wedges containing $`e_i`$ is invertible on $`H_v`$ exactly for $`v_i\ne0`$. In fact for $`v_i=0`$ its rank is at most one, whereas for $`v_i=1`$ the columns $`v\wedge e_j`$, $`j\ne i`$, are a graph basis. Each other coefficient $`v_l`$ occurs up to sign as the coefficient of $`e_l\wedge e_j`$ with $`j`$ distinct from $`i,l`$. This gives closed immersions on these charts, and the image is closed by projectivity.

There is a linear map $`D:Z\otimes P\to T`$ such that the restriction to $`H_v\otimes P`$ has precisely the ideal of $`X`$ for its generic-rank minors and loses one rank on $`X`$. Here are the details. Choose equations of a common degree $`a\ge2`$ for the embedded $`X`$ in Plücker space. Write $`F=\bigwedge^h Z`$. Embed
```math
 \Gamma^a F\hookrightarrow Z\otimes P,\qquad
 P=\bigwedge^{h-1}Z\otimes\Gamma^{a-1}F
```
by separating the first slot and then separating one vector of that wedge with alternating signs. This is injective by coordinate bases. The intersection with $`H_v\otimes P`$ is exactly the line of the $`a`$-th power of the Plücker vector. Indeed every wedge with an outside index is detected by separating that index in an adapted basis, and symmetry forces every other slot inside as well. This splits locally by changes of frame. Take $`D`$ to be the quotient by the common kernel of the equations within $`\Gamma^a F`$. Projection further modulo all of $`\Gamma^a F`$ leaves the one kernel line. Elimination of its complementary unit pivots leaves exactly the equations evaluated on that line, proving the claim.

Use the preceding graded construction with $`n=1`$, $`d=e`$, $`d'=e-1`$. In each $`G_0`$ copy change the last quotient to
```math
 v^e\otimes(w^e\otimes c)\longmapsto
 \beta(v,w)^{e-1}D((v\wedge w)\otimes c).
```
This has order at least $`e`$ in $`z`$ at $`v=w+z`$, so it kills all required multiples. All arguments on degrees, spanning of the generators and the dual attachment still apply. At the unique potentially variable test the map factors through $`H_v\otimes P`$ by the indicated contractions. For any given $`v\ne0`$ choose $`\beta(v,-)\ne0`$. The vectors $`w`$ with $`\beta(v,w)\ne0`$ span $`V`$, so the vectors $`\beta(v,w)^{e-1}(v\wedge w)`$ span $`H_v`$. Consequently the first factor is locally split onto, giving exactly the desired minors and rank. This proves the additional cases.

## Assembly

Transposition on the vector-space dual interchanges kernels and image quotients by annihilators, since the original module and its dual have constant ranks. The rank ideals are unchanged by transpose. Thus dual blocks prescribe the other side independently. Take the direct sum of the blocks for the requested pairs and sides, omitting empty prescriptions. If all are empty a trivial module suffices. The operations commute with direct sums, and at most one block has variable rank at any test. All the others split locally by unit pivots and contribute unit generic-rank ideals, so even the ideal sheaves are preserved. This proves the theorem.
