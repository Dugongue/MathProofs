# Generic kernels, generic images and Loewy length three

We give negative answers to three questions about modules of constant Jordan type. The first two are Conjecture 13.1 and Question 12.2 in [Baland and Chan, Modules of constant Jordan type, pullbacks of bundles and generic kernel filtrations](https://arxiv.org/pdf/1504.01994). The third is Question 9.5 in [Carlson, Friedlander and Suslin, Modules for the elementary abelian group of rank two](https://ems.press/content/serial-article-files/43265?nt=1), also numbered Question 8.5 in the [authors' preprint](https://dornsife.usc.edu/ericmfriedlander/wp-content/uploads/sites/233/2023/06/38.pdf).

* Both subquotients in the conjecture can be an indecomposable of Loewy length three whose first bundle has **any prescribed positive rank**.
* The two subquotients in Question 12.2 agree for equal powers under a constant-rank hypothesis. Every unequal pair of positive powers below the characteristic admits counterexamples of constant Jordan type.
* For every $`2\le n\le p-2`$, the $`(n+1)`$-st rank on the $`n`$-th power generic kernel of a module of constant Jordan type can have **any prescribed proper closed jump scheme** on the projective line.

## Setup

Over an algebraically closed field $`k`$ of characteristic $`p>0`$, the group algebra of an elementary abelian group of rank $`r`$ is the symmetric algebra on a space $`V`$ of dimension $`r`$ modulo the $`p`$-th powers of its generators. Use the generators $`g_i-1`$ for a basis of group elements in the elementary abelian group. Let $`J`$ be the augmentation ideal. For a finite-dimensional module $`M`$ and $`v\in V`$ we also use $`v`$ for its action. A constant Jordan type means the partition for $`v`$ is independent of the nonzero direction, equivalently all ranks of $`v^j`$ are constant. This linear test suffices for elementary abelian groups, by the maximal Jordan type theory in [Friedlander, Pevtsova and Suslin](https://dornsife.usc.edu/ericmfriedlander/wp-content/uploads/sites/233/2023/06/29.pdf).

Use the conventions of Baland and Chan, Definitions 9.1 and 9.4,
```math
 K^n(M)=\bigcap_{D\ {\rm dense\ open}}\ \sum_{[v]\in D}\ker(v^n:M\to M),
 \qquad
 I^m(M)=\bigcap_{[v]\in\mathbb P(V)}v^m M ,
```
with $`D\subseteq\mathbb P(V)`$. If $`v^n`$ has constant rank then one may take the sum over all points in the first formula. Indeed the kernels form a subbundle by local elimination of unit minors. A linear functional vanishing on those kernels on a dense open therefore vanishes on them everywhere. For a graded module, powers and their kernels respect the degree decomposition with the indicated degree shift.

The sheaf $`\mathcal F_1`$ is the kernel of the universal linear operator modulo its intersection with the image of the incoming operator, using the appropriate line bundle twists. For constant Jordan type it is a vector bundle of rank
```math
 \dim M-2\operatorname{rank}v+\operatorname{rank}v^2.
```
In fact the kernel and image have constant ranks, and the operator restricted to its image has constant rank $`\operatorname{rank}v^2`$. Local elimination therefore gives these bundles and their fiberwise subquotient. The rank counts Jordan blocks of size one.

## Indecomposable counterexamples to Conjecture 13.1

**Theorem 1.** For $`p\ge3`$, $`r=2`$ and every $`d\ge1`$ there is an indecomposable module $`M`$ of Loewy length three with constant Jordan type, $`K^2(M)=M`$, $`I^2(M)=0`$ and $`\operatorname{rank}\mathcal F_1(M)=d`$. Thus the module itself occurs in both proposed subquotients.

Write $`v=ax+by`$ and let $`U=k^{d+1}`$. Introduce a linear pencil $`A(v):U\to k^d`$ by
```math
 (A(v)u)_i=b u_i-a u_{i+1}\qquad(0\le i<d).
```
It is surjective for every nonzero $`v`$, with kernel the line of
```math
 c(v)=(a^d,a^{d-1}b,\ldots,b^d)^{\mathsf t}.
```
The lines span $`U`$ by independence of monomials. Define the three graded pieces of $`M`$ to be $`U,V\otimes U,U^*`$ in degrees zero through two. Use free multiplication into degree one. Define the degree-two quotient by the quadratic matrix
```math
 v^2\otimes u\longmapsto A(v)^{\mathsf t}A(v)u .
```
Squares determine this map on $`\operatorname{Sym}^2V\otimes U`$ by polarization since $`2`$ is invertible. Kill all higher degrees. This defines a module with commuting actions and zero $`p`$-th powers.

On the generators $`v^2`$ has kernel $`kc(v)`$, and its image is the hyperplane annihilating $`c(v)`$. Also $`v`$ carries degree one onto all of $`U^*`$. Its image contains that hyperplane. For $`w`$ independent of $`v`$ the value of $`vw\otimes u`$ on $`c(v)`$ is
```math
 \tfrac12 (A(w)c(v))^{\mathsf t} A(v)u.
```
The first vector is nonzero because the kernel lines are distinct, and $`A(v)`$ is onto. Thus some such value is nonzero. In particular the module is generated in degree zero and has Loewy length three. It has dimension $`4(d+1)`$, linear rank $`2(d+1)`$ and square rank $`d`$. This proves constant Jordan type and the bundle rank. The spanning and annihilator descriptions give $`K^2(M)=M`$ and $`I^2(M)=0`$.

Any module endomorphism induces a map on $`M/JM=U`$ preserving the kernels of $`v^2`$ on that space, since $`v^2`$ kills $`JM`$. This map is scalar. Indeed the irreducible curve of lines $`kc(v)`$ lies in the finite union of its projective eigenspaces and hence in one of them, and the curve spans. An idempotent therefore acts on the top by zero or one. In the first case it sends each $`J^i M`$ into $`J^{i+1}M`$ and is nilpotent, hence zero. In the other case its complement is zero. This proves indecomposability. Taking $`N=M`$ in Conjecture 13.1 now contradicts the predicted vanishing for either subquotient.

## When the two orders agree

Put
```math
 L_{n,m}(M)=K^n(M)/I^m(K^n(M)),\qquad
 R_{n,m}(M)=K^n(M/I^m(M)).
```

**Theorem 2.** Let $`r\ge2`$ and $`n,m`$ be positive. For modules of constant Jordan type the two orders always give isomorphic modules exactly when $`n=m`$ or $`\max(n,m)\ge p`$. In the equal-power case constant $`n`$-rank already suffices. For every other pair even their dimensions can differ.

If $`n\ge p`$ the kernel operation is the identity, and if $`m\ge p`$ the image operation is zero. For the equal-power assertion set $`W=K^n(M)`$ and $`B=I^n(M)`$. The universal map
```math
 M\otimes\mathcal O\longrightarrow M\otimes\mathcal O(n)
```
has constant rank. Its kernel lies in $`W\otimes\mathcal O`$, and its image contains $`B\otimes\mathcal O(n)`$ by definition on fibers and local splitting. Inverting the induced isomorphism from the quotient by the kernel onto the image and projecting modulo $`W`$ gives a bundle map
```math
 B\otimes\mathcal O(n)\longrightarrow (M/W)\otimes\mathcal O.
```
It vanishes since $`\mathcal O(-n)`$ has no sections on positive-dimensional projective space. Hence every preimage of $`B`$ under $`v^n`$ lies in $`W`$. In particular $`B\subseteq v^n W\subseteq W`$ for all $`v\ne0`$, and $`I^n(W)=B`$. On $`M/B`$ the kernels of $`v^n`$ lie in $`W/B`$ and contain the projections of the original kernels. The latter span $`W/B`$ on every dense open. Thus both orders give $`W/B`$ canonically.

For $`1\le n<m<p`$, fix a basis of $`V`$ and put $`v=\sum a_i x_i`$. Use $`r`$ generators $`e_i`$, free through degree $`m-1`$, a final degree-$`m`$ space $`k`$ and zero higher pieces. The final quotient is specified by
```math
 v^m e_i=a_i^m .
```
Equivalently retain just the coefficient of $`x_i^m`$ in the copy generated by $`e_i`$ and sum those coefficients. For each nonzero $`v`$ multiplication by any power into the free range is injective from each contributing degree, and any power ending at the final degree is onto there because $`v^m`$ is onto. Thus $`M`$ has constant Jordan type.

The kernel $`K^n(M)`$ is the sum of degrees at least $`m-n`$. On degree $`m-n`$ the kernels of $`v^n`$ are hyperplanes which span that piece, as seen by taking two distinct coordinate directions. Higher degrees are killed and all lower ones map injectively. Consequently $`I^m(K^n(M))=0`$. In contrast $`I^m(M)`$ is the whole last degree, and $`K^n(M/I^m(M))`$ has just degrees $`m-n`$ through $`m-1`$. The two dimensions differ by one.

For the reversed pair take the dual with transposed actions. For any module $`D`$ of constant $`i`$-rank, annihilators identify
```math
 K^i(D^*)=I^i(D)^\perp,\qquad I^i(D^*)=K^i(D)^\perp .
```
These follow from sums of kernels and intersections of images. They apply here to $`M`$, to $`K^n(M)`$ at power $`m`$ since that power is zero there, and to $`M/I^m(M)`$ at power $`n`$ by the free truncation. It follows that $`L_{m,n}(M^*)`$ is dual to $`R_{n,m}(M)`$ and $`R_{m,n}(M^*)`$ is dual to $`L_{n,m}(M)`$. This proves the opposite inequality of dimensions for the reversed order. In particular Question 12.2 has a negative answer even under its extra hypothesis.

### Classification without the constant-rank hypothesis

**Theorem 2a.** On arbitrary modules, equality up to isomorphism for every module holds precisely in the following cases.

* At least one power is at least $`p`$.
* The group has rank one.
* The group has rank two and $`n=m=1`$.

In rank one the two orders on a single Jordan block of length $`b`$ each yield a block of length $`\min(b,n,m)`$, and both operations commute with direct sums. The large-power cases follow as before. Unequal smaller powers in rank at least two were settled by Theorem 2.

For an equal power $`1\le n<p`$, we can realize any degree-$`n`$ homogeneous matrix $`H(v):G\to T`$ whose coefficient images span $`T`$ as the action of $`v^n`$ from the generators to the last degree of a module. Use free multiplication through degree $`n-1`$, divide degree $`n`$ by the kernel of the map specified by the matrix, and kill higher degrees. Polarization is valid since $`n<p`$. Suppose $`H`$ is square and generically invertible and write $`B=\bigcap_{v\ne0}\operatorname{im} H(v)`$. Then $`K^n(M)`$ is the positive degrees and $`I^n(K^n(M))=0`$. On the other hand, $`I^n(M)=B`$ and the kernel on the quotient includes in degree zero the generic span of $`H(v)^{-1}B`$. Thus if that span is all of $`G`$, the right order exceeds the left in dimension by $`\dim G-\dim B`$.

For rank two and $`n\ge2`$ take
```math
 H(a,b)=\begin{pmatrix}
 a b^{n-1}&b^n-a^n\\
 a^n&a^{n-1}b
 \end{pmatrix}.
```
Its determinant is $`a^{2n}`$, and at $`a=0`$ the image is the first coordinate line $`B`$. The generic preimages of this line are spanned individually by $`(-b,a)`$, and together span the entire plane.

For rank $`r\ge3`$ and any $`1\le n<p`$, take an even-dimensional space $`D`$ of dimension at least $`r-1`$ with a nondegenerate alternating pairing $`\omega`$. Choose independent vectors $`u_1,\ldots,u_{r-1}`$ in $`D`$ and put $`w=\sum b_i^n u_i`$ in coordinates $`(a,b_1,\ldots,b_{r-1})`$. On $`k\oplus D`$ set
```math
 H=a^n I+N_w,\qquad N_w(s,z)=(\omega(w,z),sw).
```
Then $`N_w^3=0`$. At $`a=0`$ the image is $`k\oplus kw`$, and at $`a\ne0`$ the map is invertible. Thus $`B=k\oplus0`$, since the $`u_i`$ include two independent vectors. Its generic preimage is the line of $`(a^n,-w)`$. These lines span $`k\oplus\langle u_1,\ldots,u_{r-1}\rangle`$ on every dense open by independence of the coordinate powers. Hence the right order exceeds the left in dimension by $`r-1`$, whether or not the $`u_i`$ span $`D`$.

Finally let $`r=2`$ and $`n=m=1`$. Work first with the pencil $`v:M\to M`$ as a map between two separate vector spaces. In the source let $`W`$ be the generic span of kernels and $`W'`$ the generic span of preimages of $`B`$, where $`B`$ in the target is the intersection of all images. Put $`B'=\bigcap_{v\ne0} vW`$. We claim
```math
 vW\subseteq B',\qquad vW'\subseteq B,\qquad
 \dim W-\dim B'=\dim W'-\dim B.
```
These assertions respect independent basis changes and direct sums, so use the [Kronecker form of a pencil](https://arxiv.org/pdf/1403.2645), equations (2) and (3), followed by Jordan form on the regular part.

* On a right singular block the pencil is the surjection $`A(v)`$ of Theorem 1, allowing zero rows. Its generic kernels span the source. Both $`W,W'`$ are the source and $`B,B'`$ are the target.
* On the transposed block the maps are injective and the images have zero intersection by that same spanning property. All four spaces are zero.
* On a regular indecomposable block use coordinates in the parameter plane giving $`aI+bJ_0`$ for a nilpotent Jordan block $`J_0`$. Then $`W=B'=0`$ and $`B=\operatorname{im}J_0`$. In the matching source coordinates $`W'=\operatorname{im}J_0`$ since each generic map preserves that space bijectively. These assertions also give $`vW'\subseteq B`$ for all directions.

Return to the original module, identifying the two copies of $`M`$. Now $`W`$ and $`B`$ are submodules by commutativity. Thus $`B'\subseteq W`$ and $`B\subseteq W'`$. The two modules in question are $`W/B'`$ and $`W'/B`$, since taking generic preimages computes the generic kernel in the quotient. They are killed by both variables by the inclusions just proved, and have equal dimensions. This completes the classification.

## Higher generic kernels and prescribed failure of constant Jordan type

**Theorem 3.** Let $`r=2`$ and $`2\le n\le p-2`$. For any proper closed subscheme $`X`$ of $`\mathbb P(V)`$ there is a module $`M`$ of constant Jordan type on which the generic-rank minors of $`v^{n+1}`$ acting on $`K^n(M)`$ define precisely $`X`$. At a point of $`X`$ the rank drops by one. In particular a nonempty $`X`$ gives a negative answer to Carlson, Friedlander and Suslin's Question 9.5.

Choose a matrix $`D(v):k^s\to k^t`$ of homogeneous forms of degree $`n-1`$ having the asserted rank behavior and ideal. Here are explicit choices. Any proper nonempty subscheme on the smooth projective line is given locally at each of its finitely many support points by a power of a local parameter, since its local ring in the line is a discrete valuation ring. At a point of multiplicity $`e`$, take a square matrix of size $`e`$ with diagonal the vanishing linear form and superdiagonal a linear form nonzero there, all other entries zero. Its determinant and rank give the desired multiplicity and unit drop. Take the direct sum over the points. To raise the degree, replace every column by all its multiples by the monomials of degree $`n-2`$. In each local chart these generate the same column image up to a line bundle twist because one multiplier is a unit. This preserves the full row minor ideal. For the empty scheme use a row of all degree-$`(n-1)`$ monomials.

Write $`U=\operatorname{Sym}^2 V`$, use generators
```math
 G=(U\otimes k^s)\oplus(k^t\oplus k^t),
```
and use free graded multiplication through degree $`n-1`$. In degree $`n`$ divide $`\operatorname{Sym}^n V\otimes G`$ by the span of
```math
 w^n\otimes(w^2\otimes c),\qquad w\in V,\quad c\in k^s.
```
In degree $`n+1`$ take $`k^t`$. Fix coordinates $`v=ax+by`$ and the corresponding determinant on $`V`$. Define the last quotient by
```math
 \begin{aligned}
 v^{n+1}\otimes(w^2\otimes c)&\longmapsto \det(v,w)^2 D(v)c,\\
 v^{n+1}\otimes(f,g)&\longmapsto a^{n+1}f+b^{n+1}g .
 \end{aligned}
```
These polynomial expressions determine linear maps by polarization since $`n+1<p`$. The last quotient kills all multiples of the degree-$`n`$ relations. Indeed differentiating the first expression with respect to $`v`$ in any direction at $`v=w`$ gives zero from the squared determinant, and differentiating $`v^{n+1}`$ gives $`n+1`$ times the corresponding product with $`w^n`$. Thus this is a module after killing higher degrees.

The ranks of powers ending in degree at most $`n`$ are constant by $`\operatorname{GL}(V)`$-equivariance of the truncated construction through that degree. Every positive power ending in degree $`n+1`$ is onto from its contributing degree, since $`v^{n+1}`$ is onto using the last two groups of generators. Outputs from different degrees are disjoint. Hence the entire module has constant Jordan type.

The kernel of $`v^n`$ on $`G`$ is precisely $`kv^2\otimes k^s`$. To verify this, realize $`\operatorname{Sym}^n V`$ and $`\operatorname{Sym}^2 V`$ in tensor powers by averaging, valid since their degrees are below $`p`$. Each relation is symmetric in all $`n+2`$ slots. A tensor with first $`n`$ slots equal to $`v^{\otimes n}`$ that is symmetric in all slots must have each slot in $`kv`$, by using a basis beginning with $`v`$. The converse is one of the imposed relations. There are no relations on the last two groups. Thus the degree-zero part of $`K^n(M)`$ is exactly $`U\otimes k^s`$, since the squares span $`U`$.

Only that degree can contribute to the $`(n+1)`$-st power. Its image lands in the last degree, which lies in $`K^n(M)`$. The first formula for the final quotient expresses the resulting matrix as $`D(v)`$ after contraction by the functional $`w^2\mapsto\det(v,w)^2`$ on $`U`$. This functional is everywhere nonzero, so the contraction is a split surjection in local charts after trivializing the twists. The generic-rank minors therefore generate the ideal of $`X`$ including its multiplicities. This proves Theorem 3.

For comparison, if $`M`$ has constant Jordan type then every power $`i\le n`$ has constant rank on $`K^n(M)`$, since the entire kernel of $`v^i`$ lies there for every $`v`$. In particular the first possible loss of constancy is exactly the power used above. At $`n=p-1`$ or larger there is no higher nonzero power.
