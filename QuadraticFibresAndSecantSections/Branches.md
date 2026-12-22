# Universal highest multiple loci of quadratic normalizations

For the Fitting scheme framework see [Kleiman, Lipman and Ulrich](https://arxiv.org/abs/alg-geom/9412010) and [Botbol, Busé and Chardin](https://arxiv.org/abs/1310.4915). Here the maps can have large codimension. The realization is exact, including nilpotents, without adjoining smooth coordinates. Compare the singularity-type formulation of [Vakil](https://arxiv.org/abs/math/0411469).

## 1. Exact global realization

**Theorem.** Fix $r\ge3$. Every affine scheme $Z$ of finite presentation over a commutative ring $R$ occurs as

$$
 V(\operatorname{Fitt}_{r-1}(f_*\mathcal O_{\mathbb A^N_R}))
 \subseteq \mathbb A^M_R
$$

for a finite polynomial map $f\colon \mathbb A^N_R\to\mathbb A^M_R$ of degree at most two. This identification commutes with arbitrary extension of scalars. Every geometric fibre has length at most $r$. On the displayed subscheme the inverse image is the disjoint union of $r$ copies of $Z$. Over each field the map normalizes its integral image. At every geometric point of the highest locus the $r$ branches are smooth and every nonempty proper subcollection intersects cleanly. Here clean means that the scheme intersection is smooth with tangent space the intersection of the tangent spaces.

A quadratic presentation with $d$ variables and $m$ equations suffices, with source dimension $r+2d+1+(r-2)m$ after padding $m$ to a positive even number. The construction has polynomial size for circuit presentations, by adding each gate output as a new variable subject to its defining equation. Substitution eliminates these variables over every base.

### Selector

Output from $x\in\mathbb A^r$ the coordinates

$$
 a_i=x_i^2-x_i,\qquad b=\sum x_i,\qquad d_{ij}=x_i x_j\quad(i<j).
$$

The monic equations give finiteness. If some $d_{ij}$ is nonzero over a field then $x_i$ is a unit on that fibre. All other entries are determined by $x_i$ via the products. Its inverse is a polynomial in it by finite dimensionality, so the fibre length is at most two. If all products vanish, $(b-1)x_i=a_i$ holds on the fibre. Unless $b=1$ the length is at most one. At $b=1$ all $a_i$ must vanish for a nonempty fibre, and the pairwise orthogonal idempotents summing to one give exactly the $r$ reduced points $e_i$. On the open set $b\ne1$ the more general recovery formula $(b-1)x_i=a_i+\sum_{j\ne i}d_{ij}$ is valid, writing $d_{ji}=d_{ij}$.

### Equations of the map

Write $Z=V(F)$ in variables $t$ with the quadratic column $F=L(t)T$, where $T=(1,t)^t$ and $L$ is affine linear. Write $q=r-2$. Choose integral $m$ by $m$ matrices $C_i$, $1\le i\le q$, such that they and $I-\sum C_i$ are unimodular. For even $q$ use pairs $I,-I$. For odd $q$ use pairs and one block diagonal matrix with blocks
$\left(\begin{smallmatrix}0&-1\\1&1\end{smallmatrix}\right)$.

Use variables $t,x,z,s_1,\ldots,s_q$ with $z$ of length $d+1$ and each $s_i$ of length $m$. Besides the selector, output $t,s$ and

$$
 w=z-x_rT,\qquad H=x_1 z,\qquad
 v=\sum_{i=1}^q x_{i+1}s_i+x_r\sum_i C_i s_i+L(t)z.
$$

Given $x$ and the outputs one recovers $z$ polynomially. This proves finiteness, the fibre bound and birationality over any field by the open recovery formula. Normality of affine space proves the normalization assertion. At the selector value for $e_1,\ldots,e_r$, the outputs $v-Lw$ on the successive sheets are

$$
 c_1=0,\qquad c_{i+1}=s_i,\qquad
 c_r=\sum_i C_i s_i+F.
$$

The values of $H$ are $w$ on the first sheet and zero on the others. Thus all sheets agree when $s=w=0$ and $F=0$.

### Scheme equality

On the target make the faithfully flat finite free extension adjoining $u_i$ with $u_i^2-u_i=a_i$. In a neighborhood of any point above the candidate locus with $u=0$, all $p_i=1-2u_i$ are units. The pulled-back source splits by the two roots $u_i,1-u_i$ of every monic equation. All choices except those with precisely one flipped coordinate have closed images missing the point by the selector computation. The remaining sheets are closed graphs over $(u,t,s,w)$ with $x=u+p_j e_j$ on sheet $j$. This works over a nonreduced base. For another root choice at the point, interchange the labels.

For a direct sum of $r$ cyclic quotients by ideals $I_j$, the $(r-1)$st Fitting ideal equals $\sum I_j$, by the one-row minors of a block presentation. Thus take the scheme intersection of these graphs. For each $l$ compare $d_{il}$ on sheets $i$ and $j$ for $i,j,l$ distinct. This gives $p_i u_l=0$. Therefore $u=0$, even in characteristic two. The remaining differences impose exactly $w=s=0$ and $F=0$. The target values of $H,v$ are zero. These are exactly the equations of the proposed copy of $Z$ pulled back near this point, since $a_i=0$ gives $u_i=0$ locally. Away from it fibre length is less than $r$, so the Fitting ideal is the unit ideal by the generator criterion. Faithfully flat descent proves equality. Restricting the equations to $Z$ proves the splitting of the inverse image. All calculations survive base change.

### Proper intersections

Over a geometric point the root chart is étale. It gives the completed branches of the reduced image since flat extension preserves the kernel of the map on coordinate rings, and the graphs are distinct (compare the product coordinates). For two distinct sheets $i,j$, equality of the selector outputs imposes $u_l=0$ off the pair and $u_i=u_j$, the latter since $p_i u_j-p_j u_i=u_j-u_i$. These conditions suffice. For at least three sheets it imposes $u=0$.

For a selected set $J$ of at least two sheets the common $p_j$ is a unit. Subtracting the sheet-independent part of $v$ leaves $p_j c_j$. Equality of $H$ imposes exactly $w=0$ when $1\in J$, and nothing otherwise. Indeed for the pair $1,r$ the terms $p_1 u_r T$ and $p_r u_1 T$ cancel. For the other pairs at least one of $u_1,u_r$ needed for the cross term vanishes.

Any proper subcollection of the $c_j$ can be equated by eliminating $|J|-1$ whole vectors among the $s_i$ after an invertible linear change. It suffices to treat omission of a single sheet. Omitting $r$ fixes the $s_i$ to zero. Omitting $i+1$ uses invertibility of $C_i$. Omitting 1 equates all $s_i$ to one vector determined using $I-\sum C_i$. For smaller sets, differences along a tree on the selected vertices extend to a tree on an all-but-one set, so they form part of an invertible system of coordinates. Thus proper intersections are smooth. The tangent statement follows by linearizing the sum of ideals.

## 2. Sharpness of the number of sheets

**Theorem.** Over an algebraically closed field a quadratic map of affine spaces with a fibre containing two distinct points has a positive-dimensional double-value locus if the map is finite. In particular the preceding exact universality with distinct sheets cannot hold for two sheets, even for a single reduced point.

**Proof.** Restrict to the line $P+\lambda(Q-P)$ through two distinct points with the same value. The restriction is $f(P)+v\lambda(\lambda-1)$ since every coordinate has degree at most two. Finiteness implies $v\ne0$. The parameters $\lambda$ and $1-\lambda$ have equal images and are distinct on a dense open set in every characteristic. The entire image line lies in the closed second-value scheme set-theoretically. In contrast the construction with three sheets realizes every affine scheme, including any finite scheme. Linear maps alone cannot give such examples since finite affine-linear maps over a field are injective.

## 3. Decision and counting consequences

**Theorem.** For each fixed $r\ge3$, testing whether a quadratic map given by integer coefficients admits $r$ distinct real inputs with one common output is complete for the existential theory of the reals. Hardness holds already on the finite birational family above with length bound $r$ and clean proper intersections along the highest locus. Counting distinct complex values with $r$ preimages on a Boolean subfamily presented by circuits is parsimoniously #P-complete. For integer inputs, existence of such a collision is computably enumerable complete even with fixed source and target dimensions.

**Proof.** The real upper bound uses $r$ input vectors, equality of their outputs and strictly positive squared pairwise distances. Convert an existential real formula to polynomial equations with auxiliary variables. In negation normal form use squares for weak inequalities, $a y^2=1$ for $a>0$, and $ay=1$ for nonvanishing. Replace conjunction by a sum of squares and disjunction by a product of the residual polynomials, using disjoint auxiliary variables. Circuit gates keep the size polynomial. Apply the theorem over the integers and take real points. All $r$ lifts are real whenever the base point is real.

For a Boolean circuit use $t_i^2=t_i$, impose the gate equations with their unique outputs and require output one. Over the complex numbers every solution is Boolean and contributes one value regardless of the ordering of the sheets. This is a parsimonious reduction from counting satisfying assignments, and guessing the input bits gives membership on the indicated subfamily.

Finally fix a Diophantine representation of a computably enumerable complete subset of the natural numbers by the Davis–Putnam–Robinson–Matiyasevich theorem. Replace each natural witness by a sum of four integer squares and specialize the input parameter. This leaves a fixed-size circuit. The $r$ lifts over an integral solution have integral coordinates, and conversely rationalizing any integral collision forces the integral output coordinates $t$ to solve the specialized system. Enumeration gives the upper bound. This argument concerns integral points exclusively.
