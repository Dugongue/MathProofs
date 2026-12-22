# Smooth forms with universal secant sections and unique minimal spanning schemes

Over the complex numbers, every degree $d\ge8$ admits a single construction with the following properties.

* An arbitrary affine scheme of finite type, with any finite sequence of its ordinary infinitesimal neighborhoods, occurs by successive rank thresholds on the same affine linear space. All hypersurfaces parametrized there are normal and integral. The singular locus can be required to have arbitrarily high codimension.
* One may insist on **smooth hypersurfaces** in a neighborhood of any prescribed finite collection of parameters. With variable diagonal coefficients the smooth part covers the entire parameter space by a smooth surjection.
* At each parameter the unique shortest spanning scheme is nonreduced, even allowing independent factors in the Segre embedding. On the first threshold the incidence of such schemes recovers the prescribed base including its nilpotents.

The proof combines a squarefree quartic construction with a choice of diagonal powers that leaves enough degree-four equations to recover a scheme. For the background on local apolar schemes see [Bernardi and Ranestad](https://arxiv.org/abs/1110.2197). For relative spans and high-degree cactus schemes see [Buczyński and Keneshlou](https://arxiv.org/abs/2410.21908). Here the degree can remain fixed while the ranks and the lengths of the schemes increase. The assertions concern specific families and their sections.

## 1. Normal hypersurfaces and simultaneous thresholds

Let $J_1,\ldots,J_s\subset\mathbb C[t_1,\ldots,t_q]$ be ideals and let $k_i$ be positive even integers. For $l\ge1$ put

$$
 K_l=\sum_{0\le b_i\le k_i,\ \sum b_i=l}\prod_i J_i^{b_i}.
$$

**Theorem 1.** Given $d\ge8$ and $m\ge3$, there are an affine-linear embedding by degree-$d$ forms and a number $R$ such that the following three ideal pullbacks agree with $K_l$ for every $l\ge1$.

1. The ideal of the reduced Veronese secant cone of rank at most $R+l-1$.
2. The ideal of the reduced $d$-slot Segre secant cone of the same rank, using polarization.
3. The ideal of size-$R+l$ minors of the order-four catalecticant.

All forms are concise and define integral normal projective hypersurfaces with singular locus of codimension at least $m-1$ **inside the hypersurface**. The two border ranks and catalecticant rank agree everywhere, with value $R+\sum_{i:t\notin V(J_i)} k_i$.

**Proof.** We specify the algebraic input from [the quartic construction, Theorems 1 and 2](../QuadraticFibresAndSecantSections/Geometry.md) and [the determinantal pullback theorem, Theorem 1](../QuadraticFibresAndSecantSections/Powers.md). For a generic matrix $L$ of any prescribed positive sizes the first construction supplies a concise squarefree quartic $F(a_1,\ldots,a_n)$ affine-linear and injective in $L$. The direct sum of all five derivative matrices is equivalent over the polynomial ring to identity pivots of size $h$, one copy each of $L,L^T$, and zeros. At every specialization the apolar algebra $A=\mathbb C[\partial_a]/\operatorname{Ann}(F)$ is smoothable of length $h+2\operatorname{rank} L$.

Use new letters $z,y_1,\ldots,y_m$. Take the basis of linear forms

$$
 \mathcal B=(z+a_1,a_1,\ldots,a_n,y_1,\ldots,y_m)
$$

and nonzero scalars $w_p$ indexed by that basis. Write $N=|\mathcal B|$. Set

$$
 G=z^{d-4}F(a)+\sum_{p\in\mathcal B}w_p p^d .
$$

The first summand has order-four flattening equal, up to units and zeros, to the direct sum just described. Group the differentiations by their $a$-degree $j=0,\ldots,4$. The outputs have $z$-degree $d-8+j$. Its border Waring rank is at most the length of $A$, since applying the functional of differential evaluation on $F$ at zero to

$$
 (z1_A+\sum a_i[\partial_i])^d
$$

gives $\binom d4 4! z^{d-4}F$. In a smoothing with fixed vector-space basis, keep this functional and the differential vectors fixed and vary the unit regularly near the given algebra. This is possible by solving the multiplication equations for the unit using an invertible maximal minor. Split fibers give sums of as many powers as the length.

On either side of the flattening, of degree $e=4$ or $d-4$, the first summand uses only monomials squarefree in $a$ and free of $y$. The vectors $p^e$ are independent modulo that coordinate space. Inspect first $z^{e-2}a_1^2$, then $a_i^e,y_j^e$. Constant changes of bases therefore split off the entire diagonal of weights on both sides. The flattening rank increases by $N$, which matches the upper bound. The same argument on degree $d-1$ outputs proves conciseness. The original quartic coefficients are read from the terms with four distinct $a$ letters, so injectivity persists. Polarization adds only zeros up to equivalence for the ordinary flattening.

The determinantal pullback theorem applies on both tensor spaces, since the flattening is linear of rank at most one on the respective pure cones and the computed upper bound is attained. Thus every secant pullback agrees with the indicated minors before and after substitution. For clarity, take $M$ the block sum of $k_i/2$ copies of a generating row of $J_i$, with a zero row of positive width for a zero ideal. Substitute an injective affine-linear matrix $L(t)$ equivalent over the polynomial ring to $I_c\oplus M$ as in the quartic construction. Such linearizations also follow by replacing products $uv$ by a Schur complement with a unit pivot and adding triangular identity blocks carrying the parameters. Now $R=h+N+2c$. After clearing these pivots each nonzero remaining minor selects at most one entry from each row block or transposed row block, and all such products occur. This gives $K_l$ and the pointwise formula.

All singular points have $y=0$ by the $y$ derivatives, proving the codimension estimate. A repeated component would be singular in codimension zero, and two distinct projective components would meet in codimension one inside the hypersurface. Thus the hypersurface is integral and normal by the hypersurface Cohen–Macaulay property and Serre's criterion. $\square$

## 2. Smooth representatives

**Theorem 2.** For any finite set of parameters one choice of constant nonzero weights makes all their hypersurfaces smooth. In particular any finite affine scheme and any prescribed finite sequence of its powers occur exactly on the smooth locus. More generally allow the weights as extra affine parameters. On the smooth hypersurface locus the three pullbacks are the extensions of $K_l$, and the projection to the original affine space is smooth and surjective with geometrically irreducible fibers. This remains a smooth surjection after restriction to each threshold scheme.

**Proof.** At any given $t$, dividing by a common large weight exhibits a pencil with smooth Fermat member at the limiting parameter, in coordinates $\mathcal B$. Smoothness is open, so good weights form a nonempty open in the weight torus. Intersect finitely many such opens. For a single ideal of finite support all its positive powers have that support, hence restriction to this open in $t$ loses none of their schemes.

If any weight vanishes, take the corresponding coordinate point in the basis $\mathcal B$. At that point the Fermat part has zero gradient. The first summand does too, since at most one $a_i$ is nonzero and $F$ is squarefree of degree four. Thus the smooth locus is contained in the torus of weights. Over the torus the minors have the same ideals by the block calculation. For the opposite inclusion of secant equations in those ideals, specialize at each tuple of nonzero constant weights and apply Theorem 1. The Laurent coefficients vanish modulo $K_l$ by linear independence of characters, valid even with coefficients in the vector space $\mathbb C[t]/K_l$. The total family is affine-linear in $(t,w)$ and the weights are recovered by the same distinguishing monomials used above in degree $d$. The smooth locus is open in a product, with fibers nonempty opens of a torus. Surjectivity follows since its open image contains all closed points. Smooth surjections are preserved by base change. $\square$

For arbitrary positive-dimensional support the assertion with varying weights is a cover, without claiming a single constant choice works at every parameter.

## 3. Rigidity even for independent slots

**Theorem 3.** For every tuple of nonzero weights and every parameter, let $r$ be the computed flattening rank. In either embedding the shortest finite scheme whose linear span contains $G$ has length $r$ and is unique. In the Segre case it is diagonal. In the common projective space of linear forms it is

$$
 S=\operatorname{Spec} A\ \sqcup\ \{[p]:p\in\mathcal B\},
$$

where the first component is placed near $[z]$ by the coordinates $[z+\sum_i [\partial_i]a_i]$. In particular actual tensor rank and actual Waring rank are both strictly larger than the common border rank.

**Proof.** The displayed functional formula gives the claimed spanning, and the coordinates generate $A$, giving a closed immersion of the local component. Any finite spanning scheme imposes a bound on the flattening rank by its length. Indeed, after trivializing the restricted line bundles on the finite scheme, the flattening pairs the restrictions from the two groups of slots by applying a functional to their product. At equality both restriction maps are onto, and the four-slot kernel consists exactly of the sections vanishing on the scheme. This works for every choice of four slots. In particular the kernel contains all antisymmetries on pairs multiplied by arbitrary linear sections on two more slots. These latter sections generate their line bundle everywhere. Hence the pairwise diagonal equations hold scheme-theoretically. It suffices to work on the diagonal.

We show that the quartics vanishing on $S$ cut out $S$ scheme-theoretically. Use dual homogeneous coordinates $Z,X_i,Y_j$ and group $X_i,Y_j$ as $U_i$ with $U_1=X_1$. The quartics

$$
 U_i^3 U_j\ (i\ne j),\qquad ZU_i^3\ (i\ne1),\qquad
 Z^2 X_1^2-ZX_1^3
$$

vanish on $S$ because each differential variable squares to zero. On $U_i=1$ these leave precisely a reduced axis point for $i\ne1$, and for $i=1$ the reduced pair $Z=0,1$. Only the origin of the chart $Z=1$ remains to check. There the last equation gives $X_1^2=0$ locally. Further vanishing quartics $Z^2 X_i^2$ for $i\ne1$ and $Z^3Y_j$ kill all remaining squares and the $Y$ coordinates. For each homogeneous apolar relation in $X$ of degree at most four, discard terms divisible by squares. The remainder still annihilates $F$. If nonzero it has degree at least two by conciseness. Homogenizing it with $Z$ gives a quartic vanishing also at the extra points, hence it holds locally. Every squarefree monomial of degree five is generated by these relations and squares. In fact choose a monomial of $F$ containing one of its five letters, possible by conciseness. Modulo quartic apolar relations the other four letters' product is a scalar multiple of this chosen monomial, since the top quotient has dimension one. Multiplication by the omitted letter gives zero. This proves the local assertion.

The four-slot kernel therefore forces containment in $S$, and equal lengths force equality. Since $A$ is nonreduced, no set of $r$ reduced points suffices. $\square$

## 4. The entire incidence functor on the first threshold

**Theorem 4.** Use the family with fixed nonzero weights or variable invertible weights. Over this parameter space, consider the functor of finite locally free degree-$R$ embedded schemes spanning the given form in the Veronese or Segre model. Here spanning means locally factoring the tensor functional through restriction of sections to the scheme, using a linear functional on the restricted sections. Both functors are represented by the same closed subscheme $V(K_1)$ of parameter space, via the forgetful map. In particular every affine scheme of finite type occurs in this way, without extra choices of a decomposition. For finite support the forms along the whole incidence can be taken smooth.

**Proof.** Work locally on an arbitrary test base. The restriction pairing for a spanning scheme factors the flattening through a locally free module of rank $R$ because the restricted line bundle on the finite flat family has pushforward of that rank. Thus all size-$(R+1)$ minors vanish as functions, forcing factorization through $V(K_1)$.

Conversely on that closed subscheme every generating row vanishes. The block equivalence makes the sum of the five quartic derivative matrices split of constant rank $R-N$, with formation of image and kernel commuting with arbitrary base change. The graded differential quotient $A$ in degrees zero through four is this image, with higher degrees zero. It is locally free and carries the same multiplication after base change because the kernels are the annihilator ideal. Its generators define the indicated embedded scheme in the affine chart, closed also in projective space by finiteness over the base. Adjoining the basis points gives a finite locally free family $S$ of length $R$ spanning by the same functional formula.

For uniqueness, the flattening has a unit size-$R$ minor locally. In any rank-$R$ factorization by restriction and pairing, the corresponding square factors have invertible determinants. Thus the four-slot kernel equals the kernel of restriction, compatibly with base change. In the Segre model this again forces the diagonal. In the symmetric coordinates the kernel cuts out $S$ even relatively. Indeed, its equations vanish on $S$ and on every geometric fiber cut out precisely $S$ by Theorem 3. If $W$ denotes their common zero scheme, the kernel of $\mathcal O_W\to\mathcal O_S$ commutes with passage to fibers by flatness of $S$. It is locally finitely generated since $S$ is finitely presented in projective space (one can also pull back its defining equations from the original Noetherian base). Nakayama's lemma makes the kernel zero. Any alternative family is therefore contained in $S$ and coincides by equal finite locally free ranks. This proves the functor assertion, including on nonreduced test bases. The last statements use one ideal $J_1$ and Theorem 2. $\square$
