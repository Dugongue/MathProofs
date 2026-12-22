# Arithmetic geometry of degree-four rank-two completion

For a rectangular pattern of zeros, ones and independent blanks, let $C$ be the affine scheme over $\mathbb Z$ obtained by killing every order-three minor. Throughout, a specified identity of order two forces rank exactly two. Every line (row or column) will have at most four prescribed entries. Write $T=\mathbb G_m$.

The central distinction is between a smooth cover of an arbitrary scheme and an exact product for an infinitesimal thickening. The latter retains even the multiplication in the nilpotent ideal in a transverse section.

## 1. Unit equations give exact products

Let $U$ be any finite system of equations among units using $ab=c$, $a+b=c$, identification and the constant one. We also write $U$ for its solution scheme. There is a pattern as above with

$$
C\simeq U\times T^s\times\mathbb A^h
$$

over the integers. The specified zeros form a forest. The specified ones form disjoint edges and cycles of lengths six and eight.

**Proof.** Work functorially over a commutative ring. Write entries as brackets $[r,c]=r_1 c_2-r_2 c_1$. Fix the anchor rows to $e_1,e_2$ and columns to $e_2,-e_1$. The cross entries recover every vector uniquely. Expanding each minor bordering the anchor gives exactly the bracket formula for the corresponding blank or specified entry. Conversely a bracket matrix kills all required minors.

A vector meeting a one belongs to a basis. Two such vectors pairing to zero differ by a unique unit scalar, as seen by extending one to a basis. For each label make a tree of zero edges with one distinct leaf per occurrence, choosing a tree of maximum degree three and subdividing pendant edges to get the desired row or column types. Use at least two leaves per tree, adding redundant unit tests if needed. Attach a private opposite vertex by a one to every internal vertex. This costs at most four entries. Each private vector has one free affine coordinate once its neighbor is fixed, by solving the bracket equation using an invertible coordinate as justified below.

Use the two anchor rows as leaves of the labels $0,\infty$. Their anchor zero edges merely extend the trees to the anchor columns. Require each finite label to pair to one with infinity and each unit label also with zero, using fresh leaves for every test. Include a reference unit label $1$. Thus finite labels have representatives $r_t=(1,dt)$ with $d$ the slope of the reference, a free unit, and unit labels have $t$ invertible. Indeed the test with infinity forces the first coordinate invertible and that with zero forces the second invertible. Take $r_\infty=e_2$. These charts justify the affine choices above. Each internal vector now has one free unit scale. Each test has one free unit scale and the other scale is forced.

In a cycle with successive rows $R_i$ and intervening columns $C_i$ between $R_i,R_{i+1}$, all prescribed to pair to one on the cycle edges, require all adjacent representative brackets invertible. Then exactly one scale is free provided

$$
\prod_i [R_i,C_i]/[R_{i+1},C_i]=1.
$$

Indeed successive edge equations propagate the scales by division and this identity closes the cycle. The factor $d$ cancels on each finite-column ratio when the two rows are finite, and cancels in the full product in the following six-cycle as well.

* Rows $a,c,b,1$ with columns $0,\infty,0,\infty$ give $ab=c$.
* Rows $0,1,\infty$ with columns $\infty,x,y$ give $x-1=y$ with $y$ a unit. The ratios are $1,-d(x-1),-1/(dy)$. Here $x$ need only be finite.

For $a+b=c$ introduce unique units $u,v$ by $bu=a$, $bv=c$ and impose $v-1=u$. Every auxiliary value is unique. Fresh occurrences keep all cycles disjoint even for repeated labels. Thus $s$ counts the reference slope, internal scales, single tests and cycles, and $h$ counts the private vertices. The stated choices and their inverses commute with base change, proving the scheme identity.

## 2. A uniform smooth cover over the integers

Every affine scheme $X$ of finite presentation over $\mathbb Z$ admits a smooth surjection $C\to X$ of the preceding kind with geometrically integral rational fibers. It is onto on points over **every semilocal ring whose residue fields have more than six elements**.

**Proof.** Present the equations by introducing intermediate values for sums, products and constants zero and one, imposing equalities at outputs. Negation can be expressed by summing to zero. These graph equations preserve the scheme. Represent every value $x$ by two units $u,x-u$, choosing one parameter $u$. Expand each relation as equality of sums of units. Products have four summands against two, addition has four against two, and all other relations have at most six terms in total. Empty sums are allowed.

For each equality start both sums at the same fresh unit $w$, use unit addition at every step and identify final totals. This requires precisely that $w$ avoid the negatives of the partial sums, including zero. The two initial values coincide and so do the final values, giving at most six forbidden values for any nonempty relation. All added totals are forced. Thus $C$ is a principal open in affine space over $X$, with parameters just described and the extra product factors of §1. Over every algebraically closed field each successive choice avoids finitely many values. Hence the fibers are nonempty opens of affine spaces and the projection is smooth and surjective. Over a semilocal ring choose first the splitting parameters and then the shifts simultaneously modulo all maximal ideals by the Chinese remainder theorem. Avoiding the forbidden residues ensures every required difference is a unit.

## 3. Exact stabilization of nilpotent thickenings

Let $B$ be a finitely presented algebra over $R=\mathbb Z[1/2]$ with an augmentation to $R$ having nilpotent kernel $I$. There is a pattern with

$$
C\simeq \operatorname{Spec}(B)\times T^s\times\mathbb A^h
$$

as integer schemes. In particular no open subset of the thickening is lost.

**Proof.** Force two invertible by $1+1=d_2$ among units. Translate generators by their augmentations so they lie in $I$. Clear powers of two from relations. Each resulting polynomial has zero constant term. Express it using sums, negatives and products of the translated generators, with repetitions for integer coefficients. Encode each intermediate value $x$ by $a=1+x$. For $a=1+x,b=1+y,c=1+z$ impose

* $a+b=c+1$ for $z=x+y$,
* $a+b=d_2$ for $y=-x$,
* $a+b=q+1$ and $ab+1=q+c$ for $z=xy$.

Use common unit outputs for both sides of each sum equality. The last rule gives $q=1+x+y$ and $c=1+xy$. All intermediates in the original expressions lie in $I$, so every required unit reduces to one or two modulo $I$. Every assignment satisfying the original relations therefore extends uniquely over every test algebra, since the image of $I$ remains nilpotent. Conversely subtracting one recovers the polynomial relations by pinning each final encoded zero to one. Apply §1.

## 4. Prescribed multiplication and identical field counts

For any finite family of symmetric bilinear maps $\beta: R^n\times R^n\to R^m$, there are patterns with identical counts over every finite field whose transverse local algebras realize the respective maps.

**Proof.** Take $B=R\oplus R^n\oplus R^m$ with ordinary scalar action and ideal product $(v,w)(v',w')=(0,\beta(v,v'))$. Triple products in the ideal vanish, giving associativity. Apply §3. First equalize $s$. Reserve the same number of extra blocks in every construction, each using two row leaves of label zero and two column leaves of label infinity. To keep the increment in tree sizes identical, add each new leaf by subdividing an existing tree edge twice and attaching the new leaf to the subdivision vertex of suitable type. Equip both subdivision vertices with private witnesses. Choose an edge outside the anchor block. In each block either pair the leaves by two disjoint ones or specify all four ones. The latter four-cycle always closes and costs one scale instead of two. Taking at least the original spread of $s$ in blocks allows exact equalization. This padding allows four-cycles in addition to the earlier lengths.

Finally append a path of ones from an anchor column to increase $h$ by any desired amount. Each new vector pairs to a unit with the preceding one, so the preceding two vectors give a basis in which exactly one new coordinate is free. Use the paired anchor row as predecessor at the first step. The path stays within the degree bound.

There are no points in characteristic two. Over an odd field of order $Q$ the nilpotent ideal maps to zero, giving exactly $(Q-1)^s Q^h$ points. Fixing the torus coordinates to one and affine coordinates to zero recovers the given algebra after base change. For surjective induced maps on symmetric squares, the first two ideal quotients and their multiplication recover $\beta$ up to bases.

## 5. A counting separation visible at order three

For every $n\ge 2$ there are $n+1$ patterns with equal counts over **all finite fields and their dual numbers**, but pairwise distinct counts over each odd finite field extended by a variable of cube zero.

**Proof.** In §4 use ranks $n+1,n$ with ideal bases $x_0,\ldots,x_n$ and $y_1,\ldots,y_n$. For $0\le j\le n$ set $x_i^2=y_i$ for $1\le i\le j$ and $x_0x_i=y_i$ for $j<i\le n$. All other unordered products vanish. For a field $k$ of odd order $Q$ write $A_l=k[t]/(t^l)$. The common smooth factor contributes $|A_l^\times|^s |A_l|^h$.

The ideal generators must map to multiples of $t$. The $y_i$ are determined by the displayed products, hence vanish for $l=2$, leaving $Q^{n+1}$ choices. For $l=3$ write $x_i\mapsto a_i t+b_i t^2$. The zero squares force $a_0=0$ and $a_i=0$ for $i>j$. The mixed zero products among indices one through $j$ allow at most one nonzero $a_i$. Conversely these conditions suffice since all products with the images of the $y_i$ vanish automatically. The count before the common factor is therefore

$$
Q^{n+1}\bigl(1+j(Q-1)\bigr).
$$

This separates all patterns at order three. Characteristic two is excluded by the prescribed unit two, so the common counts there are zero.
