# Fixed-dimensional rational varieties with an undecidable isomorphism system

The [blowup reduction](../ConnectedBilinearSystems/README.md) allows the ambient dimension to grow with the number of components. We give a fixed-dimensional version. The issue is to arrange arbitrarily many components so that two different comparisons can be made by projective linear maps in the **same** dimension. Over the rationals equal counts will use the identity. Over each completion arbitrary counts will use a reflection.

## Statement

There are fixed integers $N$ and $d>0$ and a finite list of templates for existential systems of unmarked isomorphisms with the following properties.

* All variables range over one family of pairs of smooth projective rational $N$-folds. All varieties being compared are also smooth projective rational $N$-folds. Each is a blowup of $\mathbf P^N$ along disjoint copies of members of a fixed finite list of smooth geometrically integral varieties of dimensions $d$ or $2d$.
* For every assignment, corresponding varieties in a pair have equal Picard ranks, are birational over $\mathbb Q$, are isomorphic at every completion and over one fixed finite extension, and have isomorphic integral Chow motives. This applies both to the variables and to the output comparisons.
* For **each** nonzero integral bilinear map the templates can be chosen so existence is computably enumerable complete. Only the templates need depend on the map. Their operations use products and unions of centres with the placement rule below. They do not involve a test of whether two multiplicities are equal.
* The dimensions and types are fixed. Picard ranks are unbounded and admit no computable witness bound as a function of input length.

The problem concerns existential assignments in the specified family. Its operations are defined below, independently of any choice of markings on the varieties being compared.

## 1. Placement in a fixed projective space

Take $X_1,X_0$ from [the actual isomorphism reduction](../ActualBilinearIsomorphisms/README.md), of common dimension $d$. The first has a rational point, the second has none. They are isomorphic over every completion and over a common finite extension, and have isomorphic integral Chow motives. Embed each by the same sufficiently divisible canonical power into $\mathbf P(W)$, choosing coordinates separately. Their section dimensions agree by geometric isomorphism. Each stated field isomorphism induces a projective linear change of coordinates.

Consider two embedded blocks
$$
 A=(X_1\times X_1)\sqcup(X_0\times X_0),\qquad
 B=(X_1\times X_0)\sqcup(X_0\times X_1).
$$
Put $U=(W\otimes W)^{\oplus2}\oplus W$. Use two copies of $U$ in $U'=U\oplus U$, using the first copy for $A$ and the second for $B$. Embed the components of each block in the indicated order by Segre in the separate tensor summands. Place $X_1,X_0$ in the respective extra summands. Over any field where $X_1\simeq X_0$ one projective linear transformation interchanges $A,B$ **in both directions**. Indeed the chosen isomorphism and its inverse on second factors yield a linear equivalence between the two embedded blocks in their separate copies of $U$. Extend by the equivalence on the extra summands and swap the copies by this linear map and its inverse.

Use the Segre embedding $\mathbf P^1\times\mathbf P(U')\subset\mathbf P^N$ with fixed $N=2\dim U'-1$. Slot $i$ denotes the fibre at $[1:i]$. Distinct slots are disjoint and the codimensions of all components are at least three.


## 2. One comparison

For nonnegative $p,q$ with $m=p+q\ge1$, let $R(p,q)$ be the blowup in $m$ consecutive slots starting at one, using $A$ in the first $p$ slots and $B$ in the last $q$. Compare
$$
 R(p,q)\quad\text{and}\quad R(q,p).
$$
Over any field admitting the block swap, use it together with the projective reflection $i\mapsto m+1-i$ on the first factor. Their tensor product takes the first centre to the second, hence lifts to the blowups. This works for arbitrary $p,q$.

Over $\mathbb Q$, on the other hand, an isomorphism exists exactly for $p=q$. Sufficiency is equality of the two presentations. For necessity use [the intrinsic exceptional divisor lemma](../ConnectedBilinearSystems/README.md). There are $2m$ components, and exactly one component in each $A$ and none in each $B$ has a rational point. Thus the first variety has $p$ exceptional prime divisors with a rational point and the second has $q$. An abstract isomorphism must preserve that number.

The integral Chow motives agree by the blowup formula, since $A,B$ have isomorphic motives by the product formula and all components have the same codimension. Both Picard ranks are $1+2m$, by the same divisor calculation as in the lemma. The varieties are rational by construction.

## 3. From bilinear forms to placements

For each integer $a\ge2$ let $U_a$ be the ordered pair of blowups in slots $1,\ldots,a$ using one copy of $X_1$ per slot on the first side and one of $X_0$ on the second. These pairs form the variable domain. Each side has Picard rank $a+1$, so the slot count is intrinsic. The local, motivic and birational assertions follow as in §2, using the linear swap without reflection.


Take [Ganz's finite templates for a fixed nonzero integral bilinear map](https://hexagonmath.org/pdf/2612.00484v2#page=2). Replace every scalar integer variable by a difference of the slot counts of two freely chosen pairs $U_a,U_b$. Every integer occurs. Expand each scalar row with its right side moved to the left into signed products and signed constants. For a positive product use all pairs of slots of its factors, putting one $A$ per pair on the first side and one $B$ per pair on the second. Indeed these are exactly the two unions of centre products given by multiplying the ordered pairs with the [signed multiplication rule](../ActualBilinearIsomorphisms/README.md). For a negative product reverse the roles. Take a single such pair of blocks per signed unit of a constant.

Place each resulting list with all $A$ first and all $B$ last, adding one of each block to both lists to avoid empty cases. This placement uses the formal signs of the expanded template, with no comparison of input sizes. The outputs are $R(p,q),R(q,p)$ where $p-q$ is the scalar row residual. Thus the isomorphism test enforces exactly that row. All operations are invariant under changes of representatives of the input pairs since their slot counts determine their standard presentations.

There are finitely many templates up to variable names. The equivalence proves completeness for the stated systems. A computable bound on the smallest achievable maximum Picard rank of the input witnesses in positive instances would bound all slot counts. A finite search of the original integer equations would then decide solubility, a contradiction.

The construction does not give a decision obstruction for testing a single supplied pair. The quantification over the rational varieties in the specified family is essential to the reduction.
