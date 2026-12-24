[Corrections and proof guide](Audit.md) · [Sources](Sources.md)

# Normalization and dimension bounds for the two factor reductions

Use right actions. A label belongs to the actual acting group. A canonization chooses a common orbit representative and gives the entire coset taking the input to it. Numbered structural results below are from [Ye, Chu and Lin](Sources.md#ycl), abbreviated YCL. We give details of the descent and cost arguments for [named positions](Heavy.md) and [mixed positions](Combine.md).

## Stabilizers after changing coordinates

Let $`H`$ act on objects. Suppose a first equivariant description has chosen value $`U`$ and stabilizer $`H_1`$. Inside the fiber over $`U`$ one can use a description equivariant just for $`H_1`$. Indeed the possible aligned inputs constitute a single $`H_1`$-orbit. Any label relating two inputs aligned at both stages belongs to the stabilizer of both chosen values. Induction proves the same assertion for a tower. Each description may use its own model coordinates provided its value and action there are independent of alignment witnesses.

Suppose $`C`$ commutes with the projective lifts $`\rho(H)`$ and the object is $`xC`$. For a named batch $`B`$ form $`K_B,D_B^0`$ in the group present **at entry to this batch** as in YCL Definition 20.1. Put

```math
U_x=\langle x\rho(d):d\in D_B^0\rangle_F .
```

By normality and commutation, $`U_{x\rho(g)c}=U_x\rho(g)c`$ for $`g\in H`$ and $`c\in C^\times`$. This makes the $`C^\times`$-class of $`U_x`$ a description of $`xC`$ by YCL Lemma 6.31. After choosing a representative $`U`$ of the aligned class, retain

```math
H_1=\{g\in H:U\rho(g)c=U\text{ for some }c\in C^\times\}.
```

For its generators choose such corrections from the fixed data $`U,\rho,C`$. Write $`s(g)=(\rho(g)c_g)|_U`$ and $`A_0=\{c|_U:c\in C,\ Uc\subseteq U\}`$. By YCL Lemma 20.3 the ambiguity of $`s(g)`$ is right multiplication by an $`A_0`$-unit. The lifts normalize $`A_0`$ and every $`A_0`$-unit comes from a preserving $`C`$-unit.

For a row $`\xi`$ let $`L_\xi=(H_1)_\xi\cap K_B`$ and $`A_\xi=\sum_{l\in L_\xi}s(l)A_0`$. If $`x_1C=x_2C`$ and $`U_{x_1}=U_{x_2}=U`$, then $`x_2=x_1c`$ for a unit preserving $`U`$. Hence $`x_1A_\xi=x_2A_\xi`$. More generally, if $`x_2C=x_1\rho(g)C`$ with both spans aligned then $`g\in H_1`$ and

```math
 (x_1A_\xi)s(g)=x_2 A_{\xi^g}.
```

Indeed $`s(g)^{-1}A_\xi s(g)=A_{\xi^g}`$ since conjugation transports $`L_\xi`$ and the lift errors are in $`A_0^\times`$. Thus the entire table on the aligned fiber is unambiguous. For each row use the model row stabilizer and its image on the complementary coordinates. Its kernel $`L_\xi`$ acts by $`A_\xi`$-units. Two identifications with the model differ by a model stabilizer element, so the common model value and the coset of maps back to the occurrence agree.

Let $`S`$ be the final group from the tower of batches and $`xC`$ a current object. For any earlier batch realign its span by a $`C`$-unit. Such a unit exists since all subsequent labels preserved the first description for this batch. The table at this realignment is still the chosen table by the preceding identities. Take $`Y\le S`$ perfect, trivial on passive positions, of active movement at most $`4t`$. Choose a batch covering its support and write $`x`$ for the realigned generator. For $`y\in Y`$, the table gives $`xs(y)=xd`$ for some $`d\in A_{\xi^y}`$ for each $`\xi`$. Since $`Y\le K_B`$, both $`s(y)`$ and $`d`$ commute literally with the restrictions of $`\rho(D_B^0)`$. The vectors $`x\rho(D_B^0)`$ span $`U`$, so the two operators coincide. This gives

```math
s(Y)\subseteq\bigcap_\xi A_\xi .
```

These are the inclusions of YCL (20.19). The proof of YCL Lemma 20.10 applies inside the earlier $`H_1\cap K_B`$. In particular the rows include **all** additional tests of up to fourteen vectors, as required there for central matrix kernels. It follows that $`s(Y)\subseteq A_0^\times`$. Lifting the units and undoing the alignment shows that $`Y`$ fixes the current $`xC`$.

The normal join $`K`$ of the eligible groups consequently fixes every object in the remaining $`S`$-orbit. If $`J\le S`$, in a trial $`hKJ`$ the full set taking $`X`$ to $`Z`$ is

```math
 hK\{j\in J:(X^h)^j=Z\}.
```

This follows by writing any element of $`KJ`$ as a product in that order. It justifies restoring the normal join both for a supplement in YCL Lemma 20.11 and for the bounded-index product in YCL Proposition 18.16.

## Field identifications in a batch

Write $`m=\dim_{\mathbb F_p}U`$ in a cyclic calculation for a normalizing action modulo units of an algebra $`A`$. Use $`I=\operatorname{rad}A`$. At stage $`l`$ in $`U/UI^{l+1}`$ put $`B_l=UI^l/UI^{l+1}`$, $`d_l=\dim_{\mathbb F_p} B_l`$, $`Z=X+B_l`$ and $`T=ZI\cap B_l`$. Here $`X`$ denotes the current cyclic image. Since $`B_l I=0`$ we have $`T=XI\cap B_l`$, and $`(X\cap B_l)/T`$ embeds in $`X/XI`$. The latter is a quotient of the regular $`A/I`$-module. On a block $`\mathrm{Mat}_e(K)`$ the rank $`j`$ in the multiplicity space of dimension $`c`$ in $`B_l/T`$ is therefore at most $`e`$. Its subspace request costs

```math
 n=cj[K : \mathbb F_p]\le ce[K : \mathbb F_p].
```

This is the prime dimension of a basis stacked on $`j`$ copies. Summing $`n`$ over actual occurrences before center trials costs at most $`d_l`$.

For $`A=A_\xi`$ let $`E=(H_1)_\xi/L_\xi`$ and let $`R`$ denote the image of $`D_B^0`$. In any current block stabilizer $`P\le E`$ the action on its center field kills $`P\cap R`$ by YCL Lemma 20.5. The image in the field automorphisms is cyclic. Lift a generator first to $`P/(P\cap R)`$, then to the subgroup of $`H/D_B^0`$ giving this section. Its order upstairs is at most $`2^{2b(B)}`$ by YCL Lemma 20.2. Thus the number of center trials is bounded by $`f=2^{2b(B)}`$, even for an arbitrarily large field degree. A center-fixing lift can be right-corrected on the block to commute with its matrix algebra. Two such corrections differ on the right by a central unit. This gives a projective action on the multiplicity space and a genuine action on its subspaces. For each occurrence take the winning subspace and all attaining labels across the center trials. Later table operations use just this record. Consequently these requests have total squared charge at most $`f d_l^2`$.

After aligning $`B_1'=X\cap B_l`$, the remaining sections differ by maps in $`\operatorname{Hom}_A(Z/B_l,B_l/B_1')`$. Evaluation on a generator of $`Z/B_l`$ is injective, so their difference dimension $`h`$ over the prime field is at most $`d_l`$. Transport of a section is independent of the lift since the section intertwines the action of every unit. For $`h>0`$ a homogenizing coordinate **over the prime field** costs one. Then $`h+1\le 2d_l`$ and $`h+1\le m`$, the latter since $`Z/B_l`$ is nonzero. For $`h=0`$ omit the request. Summing over layers gives total squared charge at most $`(f+4)m^2`$. In the commuting case no center trials are needed and the linear charge is at most $`3m`$.

## Prime dimensions through a group change

Suppose $`\pi:H\to H'`$ has kernel $`N_1`$ containing $`D\triangleleft H`$, a $`p`$-group, with $`N_1/D`$ central in $`H/D`$ of order at most $`M`$. Start with the commuting calculation above. Keep an ordinary subspace of rank $`k`$ in dimension $`a`$ over $`K`$ in its original coordinates with charge $`ka[K : \mathbb F_p]`$. Stack only when actually requesting cyclic canonization after descent.

When splitting at an invariant subspace of dimension $`\ell`$, the quotient image of rank $`k_1`$ and the intersection of rank $`k_2`$ determine the new fiber of possible lifts. Choosing a linear splitting identifies the fiber with an affine space of dimension $`k_1(\ell-k_2)`$, since two sections of the chosen quotient image differ by a map to the invariant subspace modulo the chosen intersection. Scalar errors cancel on sections. The three charges divided by $`[K : \mathbb F_p]`$ sum to

```math
k_1(a-\ell)+k_2\ell+k_1(\ell-k_2)
=(k_1+k_2)a-k_2(a-\ell+k_1).
```

The group can shrink after every choice. All splittings for a subsequent step can be selected from the current action and already aligned data. For genuine affine actions use prime-field simple quotients followed by the fibers of the chosen points. Their dimensions add without a homogenizing coordinate at each split. On a simple quotient the translations from the linear kernel form an invariant subspace. If this is full, linear elimination sends the point to zero and corrects every linear generator to fix zero. Retain the kernel of the translation homomorphism on the linear kernel as well. If the translation subgroup vanishes, the action descends to its linear image. Nonprincipal cocycles are handled on one listed group by YCL Lemma 7.36, valid also in the presence of the retained solvable coordinate. A principal cocycle gives a genuine simple linear vector after choosing a fixed origin.

For an irreducible projective subspace problem under $`L\le H`$ use YCL Lemmas 19.10 and 19.11. Try at most $`M`$ cosets of $`L_0\le L`$ and extend $`K`$ once by degree at most $`M^2`$. For subspaces $`X_1,X_2`$ equality after field extension is equivalent to equality over $`K`$, by preservation of the ranks of both spaces and their sum. In a trial, read back the output by applying a winning label to the input in the **old** field. This gives the same image for every attaining label. Compare those images in old coordinates across trials. In each trial the rank is unchanged and the field degree in the charge increases by at most $`M^2`$. On direct subquotients the surviving kernel lifts continue to commute with all lifts and have split eigenvalues. Each therefore acts by a scalar on an irreducible endpoint, since one nonzero eigenspace is invariant. This argument requires no semisimplicity of the lift.

On any simple genuine vector branch with group $`L_1\le H`$, the normal $`p`$-group $`D\cap L_1`$ is trivial on the module by the fixed-vector argument. The remaining kernel acts in the endomorphism field. Using this field as scalars leaves prime dimension unchanged, and the projective line request descends through $`\pi`$. The scalar image on the chosen line in the full lifted line stabilizer is cyclic. Lifting a generator bounds its order by the maximum element order in the current labels. Its orbit can thus be traversed locally. Such a vector branch needs no further field-splitting trials. These arguments give the total charge $`3M^3m`$, including all inner trials. For a surjective cover of the new group use full preimages of the actual subgroups. Every cover element over a winning label wins, so projecting the returned coset is exact.

## Orders, trials and terminal groups

For a matrix $`g`$ of degree $`a`$ over a field of size $`q`$, all its powers lie in a unital algebra of dimension at most $`a`$ by Cayley–Hamilton. The order of $`g`$ is thus at most $`q^a`$. For a matrix model with kernel of size $`z`$ the order upstairs is at most $`zq^a`$. In a product the order divides the product of coordinate orders. These observations apply to all subgroups on fixed named positions. A cyclic image of any section has order at most the same bound, by lifting a generator.

During general changes the inherited widths $`w_i`$ control the active logarithmic element orders $`b_i`$ by YCL (22.23). Old passive coordinates remain, and fresh ones are the actual matrix images on $`M_{\mathrm{fix},i}`$. The estimate (22.15) charges them and the new active widths to the old active widths together. Retain only the projection to the passive product when carrying it to the next level. The sum of logarithmic element orders is $`O(W)`$ throughout. On passing to the passive kernel with $`s'`$ positions take

```math
 r_*=\max(r,\lceil\log_2(s'+2)\rceil).
```

Since $`s'\le W\le sr`$, we have $`r_*=O(r)`$. Increasing the parameter in Definition 21.6 preserves its order and smallness bounds, supplied for the passive groups by YCL Lemma 22.7. Begin this small-section calculation with all these positions active and $`t=\lceil r_*^{1/8}\rceil`$. At each change in YCL Proposition 21.5 the retained solvable group is a subgroup on the preceding domains. Retain its joint generators there. The fresh groups in (21.11) have central matrix kernel of order $`O(h+1)`$ in model dimension $`h`$ by (21.12), and each generation has total width $`O(W)`$ by Lemma 21.8. Over at most eight changes the union of these underlying domains still has total width $`O(W)`$, and the sum of logarithmic element orders remains $`O(W)`$. The original general active domains do not recur as extra solvable coordinates.

At a low-mass terminal node enumerate the actual image on the remaining active positions. If the remaining mass is at most $`M_0`$, this gives at most $`2^{M_0}`$ cosets, including exactly one with an empty active set. The kernel embeds in the passive product since all labels have been kept on their full joint domains. At a general node each such trial enters the small-section calculation just described. In a small-section tree the kernel is solvable. The same conclusions hold at a level cutoff by using the active order bound $`2^{O(W)}`$ in place of $`2^{M_0}`$.

For a solvable terminal group on the retained named domains, project to every matrix model and take the actions on the direct sums of the composition factors. By the completely reducible solvable group bound used in [Mixed linear actions](../FixedParameterCanonization/Mixed.md), the order on a model of degree $`a`$ over a field of size $`q`$ is at most $`q^{3a}`$ after semisimplification. The joint kernel acts by unitriangular matrices in adapted bases. Its remaining kernel on the original matrices has order at most the product of all model kernel orders, at most $`2^{O(W)}`$ as proved above. Thus the prime-to-$`p`$ part of the group order is at most $`2^{O(W)}`$. Compute a Sylow $`p`$-subgroup by YCL Proposition 4.17(i) and try its cosets. In the mixed application first kill the solvable position image and all remaining permutation projections in the kernel at index $`2^{O(W)}`$ by the solvable permutation order bound. All remaining matrix models have characteristic $`p`$, so the same argument applies.

For clarity, on a genuine prime-field representation of a $`p`$-group choose a full invariant flag by fixed vectors in successive quotients. Each nonzero quotient admits a nonzero fixed vector by counting orbits modulo $`p`$. On a vector process coordinates from the top flag quotient down. Once the higher coordinates are fixed, the next coordinate transforms by a translation depending only on those coordinates and the group element. This translation is a homomorphism to the additive prime field, so the chosen value and all attaining labels follow by elimination and kernel computation. For a subspace first canonize the intersection with the penultimate flag space. If a vector outside it occurs, normalize its last coordinate to one and canonize its class modulo the aligned intersection under the residual group. That class and the intersection determine the original subspace. This entails one lower-dimensional subspace call and at most one vector calculation at each flag level. For projective actions apply this to the genuine conjugation action on the space of endomorphisms, encoding $`X`$ by all maps with image in $`X`$. Their images span $`X`$. The dimension enlargement here occurs only at the terminal step.

## Summation across trees

Freeze $`A,e,v,M_0`$ at entry to a frame tree as in YCL Definition 20.8. Give a node of positive prime dimension $`m`$ weight $`m^2 2^{c W_c}`$ with $`W_c`$ the retained width and $`cw_i\ge 2b_i`$ at every active position. All complementary children for one row have total weight at most five times that of the parent. Indeed discarding its batch pays for the center trials, and the squared charge proved above is at most $`5\cdot 2^{2b(B)}m^2`$. The span trials yield **one** aligned row family, so no factor depending on their number is needed here. There are $`2^{O(v)}`$ occurrences per node and every child loses at least $`M_0/2`$ in mass. Summing weights through depth at most $`2A/M_0`$ costs a ratio $`2^{O(v+Av/M_0)}`$.

Each positive node has at most one residual group change outside its row children. At general level $`j`$ this change multiplies total prime dimension by at most $`3\cdot 2^{O(W/\sqrt r)}`$, including the subgroup trials, by YCL (22.13), (22.14), (22.22) and the charge argument above. The sum of squares is bounded by the square of the sum and inherited width does not increase. As $`A=O(2^{-j}rW)`$, $`v=O(r)`$ and $`Av/M_0\le\sqrt{Av}`$, the logarithm of the combined weight ratio is

```math
 O(1+r+2^{-j/2}r\sqrt W+W/\sqrt r).
```

Summing through $`\lceil\log_2 r\rceil`$ levels gives $`O(W+r^2)`$. The small-section calculation can restart the width estimate at each change. Its tree ratios, subgroup indices and fresh width factors are each $`2^{O(W+r^2)}`$ by YCL Lemma 21.8, and the number of restarts is bounded by eight.

Finally, $`M_0+4te=O(W+r^2)`$ in either kind of tree by $`M_0\le 1+2e+\sqrt{Av}`$ and the estimates of YCL Lemmas 21.8 and 22.7. The low-mass enumeration is performed **only at an exit** from the current kind of recursion. Along a path this happens at most once in the general calculation and once in the small-section calculation. Thus even allowing $`2^{O(W+r^2)}`$ for these trials at each exit preserves the claimed bound. All other local work of this size, including table operations on already stored cosets, is added over the counted nodes.

## The mixed batch and scalar choices

For a mixed batch the span uses the whole ambient complement $`\widehat Y_B`$. Once the light batch positions and their arrows are fixed, the actual subgroup acts on this span datum through its heavy projection. At an aligned span $`U`$, its ambient batch stabilizer $`P_B`$ is a function of $`U`$ alone. For a frame $`\xi`$ at $`U`$, the actual frame stabilizer has batch projection in $`L_\xi`$. If a label has components $`a,b`$ in the batch and complement respectively, then

```math
 (xD_\xi)\rho(a)\rho(b)=(xD_\xi)\rho(b)
```

because $`\rho(a)|_U`$ is a unit of $`D_\xi`$. Moreover $`D_\xi`$ commutes with the full complementary action by YCL Lemma 6.36. Hence this row can be canonized under the **actual** complementary projection, keeping the full kernel when pulling back. The located row records then impose a single consistent label by the table operation. The ambient stabilizer has supplied no additional allowed labels.

On returning to genuine coordinates, if the transported vector on the chosen line is $`\gamma e`$ and the stabilizer character has order $`b`$, its multipliers are the $`b`$-th roots of unity. The possible output coefficients are precisely the roots of $`X^b-\gamma^b`$. After choosing an output coefficient $`\delta`$ one must lift $`\delta/\gamma`$ in the actual line stabilizer and keep the whole character kernel. This distinguishes the scalar calculation in the original group from the intervening projective calculation on the cover.
