# Auxiliary tuples for maximal stacks

These two lemmas supply the fixed matrices in [Theorem 4](Maximal.md). All choices are by elementary open conditions over the given algebraically closed field. They require no restriction on characteristic.

**Lemma 5.** For $`b>n^2`$ there are $`n`$ maps $`C_i:k^{3b}\to k^{5b}`$ with all the following properties.

* Every nonzero combination is injective. Every two-dimensional restriction belongs to the same open orbit of pencils for independent row and column changes. Its combined map from two copies of the source onto the target is surjective.
* On every coordinate subset of size at least three the simultaneous endomorphisms $`Y C_i=C_i X`$ are scalar pairs.
* On each such subset, if $`Y C_i-C_iX=d_iC_i`$ for scalars $`d_i`$, then all $`d_i`$ are equal.

These properties hold on a nonempty open set, and we may require in addition that every invertible coefficient recombination used in any prescribed finite list on a three-coordinate subset also has the last two properties.

### Pencils in every direction

For a fixed direction failure of injectivity has codimension $`2b+1`$ in the tuple space by the elementary matrix rank count. For a fixed pair the failure of the combined map $`k^2\otimes k^{3b}\to k^{5b}`$ to be onto has codimension $`b+1`$. On the surjective chart its kernel is a $`b`$-plane. Its two coordinate projections together give a map from two copies of this plane to $`k^{3b}`$. Failure of injectivity of this last map has codimension at least $`b+1`$. Indeed in a frame of the kernel, the two $`3b`$ by $`b`$ matrices are arbitrary subject only to injectivity of their vertical stack, and the failure is the rank drop of their horizontal concatenation. The kernel map of the surjection chart has equidimensional frame fibers. These rank counts follow by choosing a kernel and then an injective map on the quotient.

The good pencils form one open orbit. Choose a basis of the relation plane and use its two lists of projected vectors as part of a basis of $`k^{3b}`$. This fixes the kernel in standard form. The combined surjection is then fixed up to the target basis. This description is invariant under mixing the two arrows. It also shows that any direct sum of good pencils of these ratios is good. The incidences of failure over lines and over planes have smaller dimension than the space of tuples since both parameter dimensions are less than $`b+1`$. Their closures cannot fill that space. This proves the simultaneous open condition.

### Endomorphisms and arrow rescalings

For a triple the last two requirements together say that the solution space in $`X,Y,d_1,d_2,d_3`$ has dimension two, consisting of arbitrary scalar $`X,Y`$ with their common difference as each $`d_i`$. This is open by minors. We produce a witness by first using dimensions $`3b,4b`$. In $`b`$-blocks let the first two arrows be the upper and lower shifts
```math
 D_1(x_1,x_2,x_3)=(x_1,x_2,x_3,0),\qquad
 D_2(x_1,x_2,x_3)=(0,x_1,x_2,x_3).
```
Subtract $`d_1 I`$ from $`Y`$ and put $`a=d_2-d_1`$. The first equation identifies the first three columns of $`Y`$ with $`X`$ followed by a zero row. The second identifies its last three columns with a zero row followed by $`X+aI`$. Comparing the overlaps gives zero off the diagonal and
```math
 X=\operatorname{diag}(T,T+aI,T+2aI),\qquad
 Y=\operatorname{diag}(T,T+aI,T+2aI,T+3aI).
```
Indeed the top and bottom overlap rows kill the outer off-diagonals and the recursion propagates the zeros along them. Give $`D_3`$ identity blocks at $`(1,1)`$ and $`(2,1)`$. At $`(3,1)`$ and $`(4,1)`$ put a diagonal matrix with distinct entries and the all-ones matrix, respectively, with all other blocks zero. The first two positions force $`d_3-d_1=0`$ and $`a=0`$. The last two force $`T`$ scalar. These implications use no division by a characteristic-dependent integer.

To obtain the dimensions $`3b,5b`$, take the transpose arrows $`D_i^{\mathsf t}:k^{4b}\to k^{3b}`$, stack them and quotient $`(k^{3b})^3`$ by their stacked image. The stack is injective by the shifts. Use the three quotient inclusions $`C_i`$ into this $`5b`$-space. If $`YC_i-C_iX=d_i C_i`$, the operator with diagonal blocks $`X+d_i I`$ preserves the kernel of the quotient row, inducing an operator $`L`$ on $`k^{4b}`$. Thus
```math
 (X+d_iI)D_i^{\mathsf t}=D_i^{\mathsf t} L .
```
Transposition gives the just-proved shift equations with scalings $`d_i`$. They force common scalings and scalar $`X,L`$, hence scalar $`Y`$ by surjectivity of the quotient. This is the required witness. Open conditions on any triple or fixed invertible recombination of a triple are dense by surjectivity of the linear parameter projection. Finitely many such conditions intersect the pencil open set. For larger coordinate subsets use the overlapping triples. This proves Lemma 5.

### Removing infinitesimal coefficient motion

**Lemma 6.** One can adjoin finitely many fixed $`n`$-tuples of these same dimensions, all good on every line and plane, so that for every coordinate observation of size at least three a simultaneous infinitesimal coefficient change which can be absorbed by strict basis changes on each fixed tuple is scalar.

For $`m`$ observed coefficients and a fixed good tuple $`C`$ call $`L_C`$ the linear subspace of $`m`$ by $`m`$ matrices $`G`$ for which
```math
 \sum_j G_{ij} C_j=Y C_i-C_i X
```
on these coordinates. We use one choice of Lemma 5 and also its transforms by all invertible mixings on the observed subspace extended to the whole coefficient space. All transforms keep the line and pencil properties. The corresponding subspaces are the conjugates of $`L_C`$. Their intersection is conjugation invariant, contains the scalars and contains no nonscalar diagonal matrix by Lemma 5.

Such a subspace consists only of scalars. Otherwise either a nonscalar diagonal already occurs or conjugation by the diagonal torus isolates an off-diagonal unit $`e_{ij}`$ by its distinct character. This last step follows by linear independence of Laurent monomials on the infinite torus. Conjugate by $`I+t e_{ji}`$ and take the linear coefficient. It gives $`e_{jj}-e_{ii}`$, nonscalar also in characteristic two since $`m\ge3`$. This is impossible. By finite dimensionality a finite intersection already suffices. Do this for each of the finitely many coordinate subsets and take the union of the resulting families of fixed tuples. Strict changes between different summands do not affect their diagonal infinitesimal equations. The assertion follows.
