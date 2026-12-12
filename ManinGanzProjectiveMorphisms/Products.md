# A fixed smooth projective retract and the dimension of a composite

## 1. The theorems

Let $E/\mathbb Q$ be the elliptic curve $y^2=x^3-x+1$ with origin $O$ and point $P=(1,1)$. Put $L=\mathcal O_E(O)$ and $\xi_v=\mathcal O_E([v]-[O])$. We use the [quotient convention](https://stacks.math.columbia.edu/tag/01OA) throughout. Fix the following varieties, independent of the decision problem.
$$
\begin{aligned}
X_4&= E\times\mathbb P^3,\\
X_5&=\mathbb P_E(\mathcal O\oplus L)\times\mathbb P^3,\\
X_6&=\mathbb P_E(\mathcal O\oplus L\oplus(L\otimes\xi_P))\times\mathbb P^3.
\end{aligned}
$$

**Theorem.** Let $A\subseteq\mathbb N$ be any computably enumerable set, with $0\in\mathbb N$. For each $i=4,5,6$ there is a family over $E$ of smooth projective surjections
$$
 \rho_t\colon Y_{i,t}\longrightarrow X_i
$$
defined over $\mathbb Q$, smooth and projective also as a morphism to $X_i\times E$ with the parameter included. All sources and all geometric fibres are geometrically integral. Over any characteristic-zero field and for any parameter $t$ in that field the following hold.

1. There is a section precisely for $t\in\{[n]P:n\in A\}$.
2. For $i=5,6$ this is equivalent to $X_i$ being a retract of $Y_{i,t}$ by some pair of morphisms, with neither map prescribed. Every morphism $Y_{i,t}\to X_i$ admitting a section is $\rho_t$ followed by an automorphism of $X_i$.
3. For $i=6$ these conditions are also equivalent to the existence of morphisms
$$
 X_6\longrightarrow Y_{6,t}\longrightarrow X_6
$$
   with dominant composite.

The following promises hold on **every** input.

* There are a closed immersion $X_i\to Y_{i,t}$ and the smooth surjection in the other direction. The two maps need not be compatible.
* Given any closed subscheme of dimension at most three, the displayed surjection has a section on a Zariski open neighborhood whose complement has codimension at least four. In particular there are compatible sections on the entire tower of its infinitesimal thickenings. For $X_4$ this applies to every proper closed subscheme and the omitted locus is finite. Over $\mathbb C$ there is a global smooth section.
* The varieties $Y_{i,t}$ for fixed $i$ are mutually birational. Over $\mathbb C$ the displayed surjections are smoothly isomorphic over $X_i$ as $t$ varies.

Taking $A$ complete makes each of the three decision problems computably enumerable complete on the rational input sequence $t=[n]P$. This remains true for holomorphic morphisms over $\mathbb C$ by GAGA. In particular, neither abstract containment nor the existence of a smooth algebraic surjection separately tests whether a dominant composite exists. All retractions here are by everywhere-defined morphisms. The Zariski-local sections already give rational sections.

The elliptic rows draw on [the elliptic construction in §7.2 of *The decidability frontier of Diophantine problems*](https://hexagonmath.org/pdf/2612.00860v1#page=85) and [the Manin–Ganz paper on projective containment](https://github.com/Dugongue/MathProofs/blob/183b1e85cf441d042705dc08a61de19d8a14c574/ManinGanzProjectiveContainment/README.md). The new section test uses a null-correlation bundle. The two nonzero components of a quotient force two simultaneous conditions on line bundles, and the top Chern class leaves no degree available to absorb a mismatch. We give the calculations in full. For broader context on algorithms for projective varieties see [Yasuda on the isomorphism problem](https://arxiv.org/abs/2107.09277). No isomorphism decision result is asserted here.

## 2. An equality test over a fourfold

On $Z=\mathbb P^3$ choose a nondegenerate alternating form in four variables over $\mathbb Q$. The associated [null-correlation bundle](https://arxiv.org/pdf/1611.05849#page=20) is
$$
 0\longrightarrow\mathcal O(-1)\longrightarrow
 \Omega^1_Z(1)\longrightarrow F\longrightarrow0 .
$$

The first arrow sends a vector to contraction with the alternating form. This lies in the kernel of the Euler surjection $\mathcal O^4\to\mathcal O(1)$ and never vanishes on a nonzero vector. With $H=c_1(\mathcal O(1))$ the Euler sequence gives $c(F)=1+H^2$.

Let $g:Z\to Z$ be any endomorphism of positive degree on lines $a$, so $g^*\mathcal O(1)=\mathcal O(a)$. Such a morphism is finite surjective by ampleness. Write $G=g^*F$. Then
$$
 H^0(Z,G(d))=0\quad(d\le0),\qquad
 c_2(G(d))=(d^2+a^2)H^2 .
$$
For the vanishing use the pulled-back sequences and $H^1(\mathcal O(d-a))=0$. In degree zero the four defining forms of $g$ are linearly independent by surjectivity. For a negative twist even the ambient line bundles have no sections.

**Lemma.** On $E\times Z$, for a line bundle $T$ on $E$, the projective bundle
$$
 \mathbb P(G^\vee\oplus (G^\vee\otimes T^{-1}))
 \longrightarrow E\times Z
 \tag{1}
$$
has a section exactly when $T$ is trivial. Pullback signs from the two factors are suppressed.

**Proof.** The quotient line of a section has the form $M\otimes\mathcal O(d)$ by the projective bundle formula. This gives a nowhere vanishing section of
$$
 (G(d)\otimes M)\oplus(G(d)\otimes MT).
$$
Neither component can vanish identically on any $Z$-slice as the other would have to be nowhere zero there, contrary to its second Chern class. Therefore $d>0$, and both $M$ and $MT$ have nonzero sections by restricting nonzero components at suitable points of $Z$ and applying linear functionals. The top Chern number must vanish, giving
$$
 0=2d(d^2+a^2)(\deg M+\deg(MT)).
$$

Indeed each second Chern class is $(d^2+a^2)H^2+2dH c_1(U)$ with $U=M$ or $MT$. Both degrees are nonnegative, hence zero, so both lines are trivial. Conversely for $T$ trivial take a sufficiently positive twist of $G\oplus G$ on $Z$. It is generated by global sections and has rank four in dimension three, so a general section has no zeros. This follows by counting dimensions in the incidence variety of sections vanishing at a point. Over an infinite ground field a nonempty open in the affine space of sections has a rational point. Pull back along the projection to $Z$. $\square$

## 3. Rows and families

The elliptic curve has no geometric complex multiplication since $j=-6912/23$ is nonintegral. The point $P$ has infinite order. Indeed $[2]P=(-1,1)$ and $[4]P=(3,-5)$, and the latter point fails Nagell–Lutz since $25$ does not divide $23$. Every map from $E$ to $E$ in characteristic zero is of the form $z\mapsto c+[x]z$. We use
$$
 [x]^*L\simeq L^{x^2},\qquad [x]^*\xi_v\simeq \xi_{[x]v},
$$
and translation preserves degree-zero line classes. These follow from symmetry and duality, see [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf).

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) to write $A$ as the set of possible integer $x_u$ in a fixed system $Q_j(x)=0$ of integral homogeneous quadratic rows with $x_0=1$ imposed separately. Use four squares for nonnegativity and homogenize sums and products with $x_0$. Take $B=E^N$, one coordinate per variable, with projections $p_i$.

Define line bundles $T(Q)$ by taking tensor products with the exponents specified by the coefficients, starting from
$$
 x_i^2\mapsto(p_i^*L)^2,\quad
 x_i x_j\mapsto (p_i+p_j)^*L\otimes(p_i^*L)^{-1}\otimes(p_j^*L)^{-1}\quad (i\ne j).
$$
For $b:E\to B$ with coordinates $c_i+[x_i]z$ the degree of $b^*T(Q)$ is $2Q(x)$, and when all translations vanish the bundle is $L^{2Q(x)}$. Use the following list of lines $T$ on $B$.
$$
 \mathcal O_B,\qquad T(Q_j)\ \text{for all }j,\qquad
 p_u^*\xi_P\otimes p_0^*\xi_{-t}.
 \tag{2}
$$
The last pulls back to $\xi_{[x_u]P-[x_0]t}$ independently of translations. When $x_0=\pm1$, triviality of all these pullbacks implies $t=[n]P$ for $n=x_u/x_0\in A$ by homogeneity. Conversely an integer solution with $x_0=1$ gives a graph $b$ with $p_0 b=\mathrm{id}$ and all these pullbacks trivial, using zero translations. Triviality holds over the ground field by base change on sections of a geometrically trivial line bundle.

Put $U_i=X_i\times_E B$ via $p_0$, so $U_i=X_i\times E^{N-1}$. Over $U_i$ take the fibre product, one factor for each line in (2), of
$$
 \mathbb P_{U_i}(F^\vee\oplus(F^\vee\otimes T^{-1})).
 \tag{3}
$$
This is $Y_{i,t}$. The bundle $F$ comes from the $Z$ factor of $X_i$. The map $\rho_t$ forgets all the new projective coordinates and projects $U_i$ to $X_i$. Using the normalized Poincaré line for the parameter gives all the claimed smooth projective families.

For a section, the induced map to $B$ factors through $E$, since projective spaces have only constant maps to an abelian variety and the bundles have sections. The resulting $b$ has $p_0 b=\mathrm{id}$. Restrict along $E\times Z\to X_i$ using a section of the projective bundle over $E$ if present. By the lemma with $g=\mathrm{id}$ every row pulls back trivially. Conversely take a solution graph and use the lemma in each row over $E\times Z$, pulling back the chosen sections to $X_i$. This proves part 1.

## 4. Forcing the retraction

Write $X_i=S\times Z$ for $i=5,6$ with $S=\mathbb P_E(V)$ of fibre dimension $l=i-4$, equal to one or two. Work over the algebraic closure for necessity.

**Every morphism $r:Y_{i,t}\to X_i$ factors through $U_i$.** The composite to $E$ is constant on all row fibres. Maps $\mathbb P^3\to\mathbb P^l$ are constant by dimension and ampleness. To handle maps to $Z$, suppose the map has positive degree $d$ on one row fibre. Fibre degrees are constant in each ruling. Restrict to a fixed point of $B$ and a fixed point of its $\mathbb P^l$, retaining the whole $Z$ and all the rows. The row bundles are now identical. Use the diagonal to obtain a morphism
$$
 \mathbb P_Z(F^\vee\oplus F^\vee)\longrightarrow Z .
$$
Its fibre degree $d'$ is the sum of all the nonnegative row degrees, hence positive. With $\eta$ the relative hyperplane class the fourth power of $d'\eta+cH$ must vanish, since this is the pullback of a hyperplane class of $Z$. In the projective bundle ring the relation is $\eta^4+2H^2\eta^2=0$. The $\eta^3$ coefficient first gives $4(d')^3cH=0$, then the $\eta^2$ coefficient is $-2(d')^4 H^2\ne0$, a contradiction.

Thus each factor map is constant on the product fibres. Descent follows from local sections of the projective bundles. Write the induced map as $R:U_i\to X_i$.

Suppose $r$ has a section $j$ and let $f:X_i\to U_i$ be its projection. Thus $Rf=\mathrm{id}$. The maps to the elliptic bases factor through maps $b:E\to B$ and $h:B\to E$ respectively. On the $\mathbb P^l\times Z$ fibres over $z$ and $b(z)$ the two maps are inverse isomorphisms. Indeed their composition is the identity and a section of a separated morphism is a closed immersion, necessarily onto here by dimension. They preserve the $\mathbb P^l$ projection up to automorphism since $Z\to\mathbb P^l$ is always constant. The degrees of the first component on the $\mathbb P^l$ direction and of the second on the $Z$ direction are therefore both one. For $R$ these two degrees are constant over the connected base $B$ by the projective bundle formula. Thus both degrees are one on every fibre of $R$, including away from $b(E)$. In particular $R$ induces a fibrewise isomorphism
$$
 \mathbb P_B(p_0^* V)\longrightarrow\mathbb P_B(h^*V).
$$
The standard projective bundle formula gives $h^*V\simeq p_0^*V\otimes M$ for a line $M$ on $B$. Indeed pull back the tautological quotient, use its fibre degree one, and push down the resulting linear forms, which give an invertible matrix fibrewise.

Restrict to each coordinate curve $E$ of $B$ other than coordinate zero. The right side becomes a sum of identical lines. If $h$ were nonconstant there, the summands of the left side would have two different degrees. This is impossible, since a summand of the larger degree would have higher degree than the common average on the right and thus could not map nontrivially to any of its lines. Thus $h$ factors through $p_0$, as morphisms between abelian varieties are homomorphisms up to translation.

At each fixed point of the elliptic base of $X_i$, $R$ therefore gives a family of isomorphisms of $\mathbb P^l\times Z$ parametrized by the complete connected variety $E^{N-1}$. They are constant. The first component gives a family in the affine group $\mathrm{PGL}_{l+1}$. The second, on $Z$-slices, gives a family in $\mathrm{PGL}_4$ even with the $\mathbb P^l$ point also allowed to vary. Hence $R$ factors as projection followed by some endomorphism $\alpha$ of $X_i$, obtained simply by setting the extra elliptic coordinates equal to $O$. This construction descends to the original field, since $R$ itself descends by the local sections. The endomorphism $\alpha$ has a section $\rho_t j$ and is therefore an automorphism by the same closed-immersion and dimension argument. In particular $j\alpha$ is a section of $\rho_t$. This proves part 2.

## 5. A dominant composite

Suppose $i=6$ and $rj$ is dominant for morphisms in the two directions. By §4, $r$ factors through $U_6$, so $f:X_6\to U_6$ induced by $j$ has full image dimension. Over $E$ it covers $b:E\to B$ as before. The image of $b$ must be a curve and the general fibre map from $\mathbb P^2\times Z$ to $\mathbb P^2\times Z$ must be dominant by the dimension formula. Its first component factors through $\mathbb P^2$ with some degree $d>0$. The second restricts to degree $a>0$ on $Z$, since otherwise both components factor through $\mathbb P^2$. These degrees are constant. The map to $Z$ depends only on $Z$. Indeed write its pullback hyperplane class as $aH+c_1(M)$ with $M$ from $S$. In the vanishing fourth power the $H^3$ coefficient gives $4a^3 c_1(M)=0$. Hence the map is constant on each $S$-slice by ampleness, since its hyperplane class has degree zero on every curve. Write $g:Z\to Z$ for the resulting endomorphism.

Set $w=p_0 b:E\to E$ of slope $x_0$. The first component on projective fibres gives a morphism
$$
 \mathbb P_E(V)\longrightarrow\mathbb P_E(w^* V)
$$
of fibre degree $d$. We include the degree argument. For split bundles on a curve of rank three, write the source and target summand degrees in nondecreasing order as $a_j$ and $b_j$. If the target hyperplane pulls back to $\mathcal O(d)\otimes M'$ with $\deg M'=m$, then $b_j\le m+d a_j$. Indeed restrict the three forms to the first $j$ variables. A target summand of degree larger than $m+d a_j$ gives the zero form there by negativity of every coefficient line. Fewer than $j$ surviving forms have a projective common zero. Equality holds in all three inequalities, since the cubic projective bundle relation gives
$$
 d^3\sum a_j+3d^2m=d^2\sum b_j .
$$
Here this gives $m=0$ and $x_0^2=d$. Restrict now to the two-variable plane consisting of the degree-zero variable and one chosen degree-one variable. At least one of the two higher target forms must survive. Only the pure $d$th power of that degree-one variable can occur in it, and the coefficient line has degree zero, hence is trivial for a nonzero coefficient. Doing this for each degree-one variable matches the two higher target lines to the respective $d$th powers twisted by $M'$, since these powers differ by $\xi_{[d]P}$ of infinite order.

Their ratio therefore gives $[x_0]P=\pm[d]P$, so $x_0=\pm d$ and $d=1$.

Restrict $j$ along the standard copy $E\times Z\subset X_6$. Its lifts to the row bundles (3) now give exactly the sections in (1), with $G=g^*F$ and $T$ replaced by $b^*T$. The lemma forces every such pullback trivial. Since $x_0=\pm1$, §3 gives $t=[n]P$ for $n\in A$. The converse uses the actual section, proving part 3.

## 6. Why the promises hold

Over $X_i$ set all extra elliptic coordinates to $O$. Each row becomes the projectivization of a rank-four vector bundle. Fix a closed subscheme $D'$ of dimension at most three. Take a sufficiently ample twist of each dual vector bundle on the **whole** $X_i$ so it is generated by sections. At every point the condition of vanishing imposes four independent linear equations on the space of sections. By incidence dimension a general section avoids zeros on $D'$ and has zero locus of dimension at most $i-4$ on $X_i$, allowing the empty locus. The open choices have rational points over every infinite ground field. Delete the union of these zero loci. This gives a simultaneous algebraic section on an open containing $D'$, which supplies compatible sections on every infinitesimal thickening. For $X_4$ even prescribing any finite collection of proper closed subschemes simultaneously is allowed by taking their union.

For the unconditional closed immersion set the elliptic coordinates as above, retain the projective ruling over $E$ if present, and send the $Z$ factor of the source to a fixed rational point of the base $Z$ of $U_i$. The first row $T=\mathcal O_B$ is now a trivial $\mathbb P^3$-bundle. Map the source $Z$ identically to that fibre in fixed coordinates. In all other rows choose a quotient onto a trivial line from the first summand, since $F^\vee$ is now evaluated at a fixed point. This gives a closed immersion by taking the graph over the first row. The construction explains why testing just the existence of an embedding loses the arithmetic.

For a global smooth section over $\mathbb C$ again set all extra elliptic coordinates equal to $O$. The row bundles are pulled back from $E\times Z$. On that real eight-manifold the rank-four complex bundle $F\oplus(F\otimes b^*T)$ has zero top Chern number by the calculation in §2 with $d=0$. The top cohomology is infinite cyclic, so this is vanishing of the integral top Chern class. It is the only obstruction to a nowhere-zero continuous section, since the unit sphere is $S^7$. Smooth approximation preserves nonvanishing on a compact manifold. The resulting functional on each row gives the required smooth section. Also, varying $t$ changes only degree-zero twists from elliptic curves, smoothly trivial as line bundles. Thus the projections are pairwise smoothly isomorphic over $X_i$.

Finally each product of projective bundles is birational to its base times the product of its fibre projective spaces by simultaneous generic trivialization. These identifications suffice for the asserted birationality. All arguments use established arithmetic inputs and ordinary algebraic or topological bundle theory. No unannounced arithmetic conjecture is required.

