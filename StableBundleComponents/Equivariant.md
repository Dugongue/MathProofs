# Prescribing deck transformations on components of stable bundle moduli

*Written argument over the complex numbers. The bundle statements use the uniform stability theorem of the companion manuscript [1] and await independent review. The equivariant Hilbert scheme construction is independent of that input.*

## Theorem

Let $G$ be a finite group acting on a nonempty projective scheme $W$. There exists a smooth simply connected projective surface $S$ with ample cotangent bundle and a **free** $G$-action, together with a $G$-equivariant open and closed immersion
$$
W\longrightarrow M_S(Q).
$$
Here $M$ denotes the projective moduli scheme of Gieseker-semistable sheaves for a specified polarization, and the action on sheaves is by inverse pullback. The image consists of slope-stable vector bundles and admits a universal family with a diagonal $G$-linearization. The rank can be taken arbitrarily large. All assertions include nonreduced scheme structures.

One can prescribe the behavior on the entire tower of intermediate covers. Write $S_H=S/H$, $\pi_H:S\to S_H$ and $\widehat H=\operatorname{Hom}(H,\mathbb C^\times)$ for each subgroup $H\le G$. All polarizations come from $S_G$. The following hold simultaneously.

* $S_H$ has fundamental group $H$ and ample cotangent bundle. If $W^H$ is nonempty, there is an open and closed immersion
$$
W^H\times\widehat H\longrightarrow M_{S_H}(Q/|H|).
$$
Here $W^H$ is the scheme-theoretic fixed locus and $\widehat H$ is a finite discrete scheme. The image consists precisely of the bundles whose pullbacks belong to the displayed copy of $W$. Every such bundle is slope-stable and each copy has a universal family.
* For $K\le H$ pullback from $S_H$ to $S_K$ acts on this locus by $(w,\chi)\mapsto(w,\chi|_K)$. In particular pullback to $S$ has the same scheme image as the inclusion $W^H\subset W$.
* If $W^H$ is nonempty, the rank is $1$ modulo $|H|$. Over each fixed point the different descents have distinct determinants.

**Pushforward.** If $H$ acts freely on $W$, direct image of bundles by $\pi_H$ realizes the quotient map
$$
W\longrightarrow W/H
$$
between unions of entire stable components. The target component union lies in $M_{S_H}(Q)$, has a universal family, and consists of slope-stable bundles of rank multiplied by $|H|$. In particular **every finite étale Galois cover of connected projective schemes** occurs in this way. A variant in Section 7 gives stable components on surfaces with any prescribed finite order of the obstruction to a universal family.

A finite list of projective $G$-schemes can be handled in one moduli scheme by using their disjoint union. In particular, even for a prescribed finite fundamental group, every connected projective scheme occurs as an entire component with a universal family. Take the trivial action on the parameter scheme. Section 5 gives a different consequence for double covers. Arbitrary nonreduced components downstairs can pull back into a **normal integral complete intersection** component upstairs.

The relation between linearizations and fixed loci has a broader counterpart in the work of Beckmann and Oberdieck [5]. The construction here arranges a global splitting of the choices of descent and realizes the prescribed action itself.

## 1. A free host and a system of equations

First choose a simply connected smooth projective surface $Y$ with free $G$-action. We allow an optional choice of a class $\alpha\in H^2(G,\mathbb C^\times)$, used in Sections 6 and 7. Take many copies of the regular representation or, for this option, of the twisted regular representation with multiplier a cocycle $a$ representing $\alpha$. In the latter case its operators send $e_h$ to $a(g,h)e_{gh}$ for the action of $g$. They induce an honest action on the projective space of lines. Every nonidentity element has projective fixed locus of codimension greater than two once the multiplicity is large enough, since its operator on one copy is nonscalar with a power scalar.

Cut to a surface by general invariant hypersurfaces of a common sufficiently divisible degree. The invariant system is base point free by multiplying translates of a linear form missing a given orbit, then taking a power. In the projective representation case one may first choose a root-of-unity-valued representative by the Kummer sequence and the annihilation of positive group cohomology by $|G|$, and use the resulting finite central extension for these products. Bertini and dimension counting give a smooth surface avoiding all nonidentity fixed loci. Lefschetz gives connectedness and simple connectivity. The restriction of the tautological line has multiplier $a$ in the optional construction.

Choose a $G$-linearized very ample bundle on $W$, for instance the tensor product of all translates of one very ample bundle. Embed $W$ equivariantly into a linear subspace of $B=\mathbf P^b$ and add $l>\dim W+2$ extra coordinates, enlarging further so that $b\ge 5$ and $b-\dim W-1\ge 3$. Choose $d$ large enough that
$$
R=H^0(B,\mathcal I_W(d))
$$
generates $\mathcal I_W(d)$. Choose $L$ a sufficiently high power of a very ample bundle on $Y/G$, pulled back to $Y$. A general invariant section
$$
s\in (R\otimes H^0(Y,L))^G
$$
has both of the following properties.

1. The coefficient map $R^\vee\to H^0(Y,L)$ is injective. Indeed sections surject onto their values at any chosen finite union of free orbits for large powers. These values are a sum of regular representations. With sufficiently many orbits this contains $R^\vee$, and the surjection splits equivariantly.
2. Its divisor $X\subset B\times Y$ is smooth. At every $y\in Y$ evaluation of invariant sections surjects onto $R\otimes L_y$. To see this, prescribe values on the orbit of $y$ and average. Separation of these orbits is uniform by boundedness of subschemes of length $|G|$. Hence the system is base point free outside $W\times Y$, where Bertini applies. At a point of $W\times Y$, the derivatives along the $l$ extra coordinates can be prescribed independently using each extra coordinate times a degree $d-1$ form nonzero at the point. Vanishing of these derivatives has codimension $l$ in the space of sections for each such point. Since $l>\dim W+2$, the incidence of bad points misses a general section.

These are simultaneous nonempty open conditions. The smooth ample divisor $X$ is simply connected by Lefschetz, has $H^1(\mathcal O_X)=0$, and inherits the free action. Put $n=\dim X=b+1$. As polarization use a high power $A$ of the restriction of an external product $\mathcal O_B(1)\boxtimes L$. By descent and ampleness under finite maps we can take $A$ to be the pullback of a very ample $A_0$ on $X/G$, with $A$ itself very ample.

## 2. An equivariant Hilbert scheme calculation

The family $w\mapsto\{w\}\times Y$ identifies $W$ with an open and closed part of the Hilbert scheme of $X$. More generally, the same $X$ works for every Hilbert polynomial $P$ on $W$ with respect to the embedding in $B$, by sending $Z$ to $Z\times Y$. The new polynomial is fixed by $P$ since the polarization is an external product.

Indeed the map from $\operatorname{Hilb}^P(B)$ into the Hilbert scheme of $B\times Y$ given by products with $Y$ is a proper monomorphism, as seen by restriction to a fixed point of $Y$. It is formally étale at every product. A deformation of $Z\times Y$ over a local Artin algebra $D$ is flat over $Y_D$ by the fibrewise flatness criterion over $D$. It therefore gives a map from $Y_D$ to the Hilbert scheme of $B$, with constant special fibre. This map lands in an affine neighborhood of $[Z]$ and factors uniquely through $\operatorname{Spec}D$ since $\Gamma(Y_D,\mathcal O)=D$. This proves the assertion on completed local rings and hence the open and closed immersion.

Inside that image, containment in $X$ is exactly the condition $Z\subset W$, also for families. Write $s=\sum f_i\otimes t_i$ with $(f_i)$ a basis of $R$. The $t_i$ are linearly independent by construction. Pushing along the $Y$ factor, vanishing on the family times $Y$ means that all $f_i$ vanish there on the first factor. They generate the defining ideal after untwisting. This proves the claim by base change to the Hilbert scheme of $X$. Everything commutes with $G$.

## 3. From ideals to bundles and then to a surface

We give the comparisons to specify the exact dependence on [1]. Let $Z$ now be a point of $W$ or a member of one of its Hilbert schemes, and let $I$ be the ideal of $Z\times Y$ on $X$. It is slope-stable of rank one and
$$
\operatorname{Hom}(I,\mathcal O_X)=\mathbb C,\qquad
\operatorname{Ext}^1(I,\mathcal O_X)=0.
$$
Indeed the structure sheaf of the subscheme has Ext to $\mathcal O_X$ zero in degrees below three by the codimension bound on the smooth host. Apply the ideal sequence and use $H^1(\mathcal O_X)=0$. A flat infinitesimal deformation of $I$ therefore recovers an ideal by lifting its inclusion into $\mathcal O_X$. Over each small extension the obstruction vanishes by the displayed Ext group, and lifts differ by multiplication by a unit by the Hom calculation. The lifted map remains injective with flat cokernel by fibrewise flatness. This proves the comparison of completed local rings, since stable sheaves over an Artin local complex base are classified by their stable moduli maps up to line bundles from the base (the scalar gerbe splits étale locally, see [4]). The same Hom calculation gives injectivity on geometric points. Thus the map to stable moduli is an open immersion, closed in projective semistable moduli by properness.

Apply the complete evaluation construction of [2] repeatedly. For the current bounded family of slope-stable torsion-free sheaves $F$, set $D=F\otimes A^m$ and take
$$
0\to E\to H^0(D)\otimes\mathcal O_X\to D\to 0.
$$
For large $m$, generation and vanishing of higher cohomology hold uniformly. Furthermore $\operatorname{Ext}^{0,1,2}(D,\mathcal O_X)=0$ by duality and Serre vanishing since $n\ge 3$. The input from [1] is that $E$ is slope-stable for all sufficiently large $m$ uniformly for this bounded family.

For clarity, $\operatorname{Hom}(E,\mathcal O_X)=H^0(D)^\vee$ and $\operatorname{Ext}^1(E,\mathcal O_X)=0$. Thus the inclusion is intrinsic and deforms uniquely up to change of basis by the same small-extension argument applied to a basis of Hom. Its cokernel stays flat, with sections identified with the middle coefficient module by cohomology and base change and Nakayama. Untwisting recovers the original family. This again gives an open and closed immersion, with the new polynomial determined by the old one and $m$. Each step is canonical on the chosen universal family and retains its diagonal linearization. Each positive stalkwise projective dimension drops by one. After an even number of steps at least $n$ the family is locally free, and the last twist permits arbitrarily large ranks.

Whenever a parameter is $H$-fixed, each intermediate sheaf there descends to $X/H$. Thus $\chi(D)=h^0(D)$ is divisible by $|H|$ by Riemann–Roch on a finite étale cover. Each step negates the rank modulo $|H|$, proving the rank assertion.

For $W$ itself, or simultaneously for any finite list of the Hilbert schemes, cut $X/G$ successively to a surface by general divisors of sufficiently large degrees in $A_0$. Take their inverse images upstairs. The smooth connected cuts upstairs preserve simple connectivity by Lefschetz. We recall why restriction preserves the components as in [3]. At each step in dimension at least three, for all bundles $E,F$ in the families and a smooth cutting divisor $T$, take the degree large enough to preserve slope stability by Langer [6, Theorem 5.2] and ensure
$$
H^i(E^\vee\otimes F(-T))=0\quad (i=0,1,2)
$$
by duality and Serre vanishing. Restriction gives isomorphisms on Hom and first Ext and an injection on second Ext. Thus isomorphisms lift uniquely, and deformations lift by injectivity on obstructions and the isomorphism on the first Ext groups acting transitively on lifts. This last assertion follows by lifting transition matrices over a small extension, whose triple-overlap errors restrict to the corresponding errors on $T$. We again have injectivity on points and isomorphisms on completed local rings. Properness gives the open and closed image.

Degrees can be fixed successively before choosing a general tuple. For each previous choice of degrees the smooth partial intersections form a finite-type family, with the indicated bundles restricted from fixed bounded families. Relative Serre vanishing and the numerical bound of [6] are uniform on these families. By Xie [7, Theorem 1.2], since $n-2>n/2$, the surface on $X/G$ has ample cotangent for a general tuple once each degree is large enough. All intermediate quotient surfaces, including $S$, are finite étale over it and hence have ample cotangent. This proves the assertions upstairs.

## 4. All descents at once

Restrict the universal family to $S\times W^H$. Its linearization gives descent to $S_H\times W^H$. Twist the linearization first by each character to obtain the indicated copies. The polynomial divides by $|H|$ by Riemann–Roch, and stability follows by pulling back any proposed destabilizing subsheaf.

Conversely, consider the open locus of bundles on $S_H$ whose pullback is stable and belongs to our component union. Pullback of any family there defines a map to $W^H$, since the deck transformations identify the family with its translates. After an étale localization on the parameter base the pulled-back bundle is the indicated universal family pulled back from $W^H$, up to tensoring by a line from the base. The two linearizations differ by a character, since the automorphisms are precisely scalar units over the base by the stable scalar gerbe property. Characters in families are locally constant, even on nonreduced bases, since the character scheme of a finite group in characteristic zero is finite étale. The character is independent of the local identification because scalars commute. This gives the inverse on moduli schemes. The resulting open is closed by properness of the source. Restriction of linearizations proves compatibility with every intermediate pullback.

The associated character lines on $S_H$ are distinct since a trivialization upstairs differs from any other by a constant. Changing the character multiplies the determinant by the corresponding character line to the power of the rank. The rank congruence proves distinctness.

## 5. A normal component upstairs with arbitrary fixed components

For any connected projective scheme $V$, there is a connected étale double cover $S\to S_{C_2}$ as above and a stable bundle component isomorphic to $V$ downstairs whose pullback lies in a normal integral complete intersection component upstairs. In fact there are two such copies downstairs.

Embed $V\subset\mathbf P^p$ with equations $f_1,\ldots,f_r$ generating its ideal sheaf after a common positive even twist. Take $r\ge1$ and $m\ge 2r+2$. In $\mathbf P^{p+m}$ form
$$
W=\{f_i(x)+q_i(y)=0, 1\le i\le r\},
$$
where $y$ consists of $m$ new coordinates and the $q_i$ are general forms of the same degree. The involution sends $(x,y)$ to $(x,-y)$. Its fixed scheme is the disjoint union of $V$ at $y=0$ and the complete intersection of the $q_i$ at $x=0$, since the ambient fixed scheme is the disjoint union of the two eigenspaces and the immersion is equivariant.

The forms $q_i$ cut out a smooth complete intersection of codimension $r$ in $\mathbf P^{m-1}$. Specializing $x=0$ therefore gives height $r$ for the original equations by the height theorem applied after adjoining the $p+1$ coordinates $x$. Thus $W$ is a complete intersection of dimension $p+m-r$. The locus in affine $y$-space where the gradients of the $q_i$ are dependent has dimension at most $r-1$. Indeed for each nonzero $y$ the matrix of gradients can be prescribed arbitrarily by varying the forms, so the rank defect imposes $m-r+1$ conditions. The incidence dimension bound gives the claim for general forms, including the origin. The singular locus of $W$ therefore has dimension at most $p+r-1$ by adjoining the $x$ coordinates and projectivizing. This has codimension at least two. Serre's criterion gives normality, and connectedness of positive-dimensional projective complete intersections gives integrality. Apply the theorem to this $W$. In particular the fixed scheme in a normal moduli component can retain arbitrary nilpotence orders.

## 6. Prescribing an obstruction to descent

Use the optional class $\alpha$ of Section 1. Pull the tautological line there back along $S\to Y$ and tensor the universal family by this line. This operation preserves slope stability and induces an isomorphism on deformation functors by inverse tensoring. Thus on each connected component we again have an open and closed immersion, allowing the polynomial to change. The moduli action on parameters is unchanged since the line is invariant up to isomorphism.

At each $H$-fixed point the obstruction to linearizing this new bundle is exactly $\alpha|_H$, using the convention that lifts satisfy $u_g u_h=a(g,h)u_{gh}$. The original lifts satisfy the group law and the line contributes the specified multiplier. Simplicity implies that changing lifts modifies it only by a coboundary. Thus a parameter can be fixed while its bundle admits no descent at all. If the restriction class vanishes, a single scalar cochain corrects the lifts over the entire fixed scheme and the argument of Section 4 applies there.

## 7. Direct image and the obstruction on the parameter space

Write $E_w$ for the constructed bundle on $S$ at $w\in W$. The key extra feature of the construction for points is
$$
\operatorname{Ext}^1_S(E_w,E_z)=0\qquad(w\ne z).
$$
Indeed the two subschemes $\{w\}\times Y$ and $\{z\}\times Y$ are disjoint. The map from $\operatorname{Hom}(I_w,\mathcal O_X)$ to $\operatorname{Hom}(I_w,\mathcal O_{\{z\}\times Y})$ identifies two copies of $\mathbb C$ since $Y$ is connected and projective. The ideal sequence for $z$ and the Ext vanishing of Section 3 give $\operatorname{Ext}^1(I_w,I_z)=0$.

At an evaluation step write $D_i$ for the twisted sheaves, $V_i$ for their spaces of sections and $K_i$ for the kernels. Both $\operatorname{Ext}^1(D_1,D_2)$ and $\operatorname{Ext}^1(K_1,K_2)$ are the cokernel of
$$
\operatorname{Hom}(V_1,V_2)\to\operatorname{Hom}(K_1,D_2).
$$
Apply $\operatorname{Hom}(-,D_2)$ to the first evaluation sequence and $\operatorname{Hom}(K_1,-)$ to the second, using $H^1(D_2)=0$ and the Hom and Ext calculations in Section 3. Untwisting both arguments and then applying the restriction comparison proves the claim.

Suppose $H$ acts freely on $W$. Let $B_w=\pi_{H*}E_w$. On $S$ its pullback is the direct sum of the pairwise nonisomorphic stable bundles $E_{hw}$ for $h\in H$. These have equal slopes. Any saturated subsheaf of equal slope in this direct sum is a sum of a subset of the summands. To verify this, intersect with the first summand and project to the remaining ones. Semistability forces both nonzero terms to have the common slope. The intersection, if nonzero, is the full first summand by stability and saturation. If the intersection vanishes, the projection identifies the subsheaf off codimension two with the graph of a map from its saturated image into the first summand. By induction the saturated image is a direct sum of other summands. This map extends across codimension two by local freeness and is zero by stability and nonisomorphism. Saturation gives the assertion everywhere. This argument also shows there is no subsheaf of greater slope by semistability of the sum.

Transitivity on the summands now implies slope stability of $B_w$, by pulling back a saturated destabilizing subsheaf. Its polynomial is $Q$ by the projection formula. Pullback distinguishes different orbits by the stable summands. The direct image family on $S_H\times W$ has an $H$-linearization over the action on $W$ by the diagonal linearization before direct image. It descends to $S_H\times (W/H)$.

For the infinitesimal comparison, Ext downstairs is the invariant part of Ext upstairs by finite étale descent and exactness of invariants. The map on self-Ext induced by direct image becomes the diagonal block map
$$
u\longmapsto \bigoplus_{h\in H} h\cdot u
$$
after pullback. Projection to the identity block proves injectivity in degree two. In degree one the off-diagonal entries vanish by the calculation above, so invariant matrices of classes are precisely these translates of a single entry. Thus the tangent map is an isomorphism. The obstruction to lifting a bundle over a small extension transforms by this same direct image map in degree two. Indeed on pullback the obstruction is the block sum of the translated obstruction cocycles by taking block diagonal lifts of transition matrices. This proves formal étaleness as in Section 3. Since $W\to W/H$ is étale, the resulting map from $W/H$ induces isomorphisms on completed local rings. Properness and injectivity on geometric points finish the proof of the pushforward assertion.

**Prescribing a period.** Replace $E_w$ by the line twist of Section 6, take $H=G$, and suppose $W$ is a smooth connected free projective $G$-variety on which every line bundle admits a linearization. The direct images still define a morphism from $W/G$ to stable moduli by invariance of their isomorphism classes in families. The same proof realizes $W/G$ as an entire component. Indeed all pairwise Ext comparisons survive simultaneous tensoring, and the direct image argument only requires a family étale locally on the quotient. Over $W$ the direct image family has projective descent maps with multiplier $a$.

The scalar gerbe of stable bundles on this component has class of order exactly $\operatorname{ord}(\alpha)$ in $H^2_{\text{ét}}(W/G,\mathbb{G}_m)$. Here is the descent calculation. On the étale cover $W$ the chosen family trivializes the gerbe. On double overlaps, indexed by $g\in G$, the chosen projective descent maps identify the two families. On triple overlaps their failure of compatibility is the scalar cocycle $a$ (or its inverse with the opposite convention). In the $k$-fold tensor power of the gerbe the discrepancy is therefore $a^k$. A trivialization of this power exists precisely when a line bundle on $W$ admits projective descent maps with the inverse discrepancy. Indeed any other trivialization over $W$ differs from the chosen one by a $\mathbb{G}_m$-torsor, and descent of that changed trivialization says exactly that the two discrepancies cancel. Every such line bundle has an honest linearization by hypothesis, and its automorphisms are constants since $W$ is connected and projective. Thus the discrepancy can be canceled exactly when $a^k$ is a coboundary in group cohomology.

For any integer $e\ge 2$ take $G=(\mathbb Z/e)^2$ and $a((i,j),(u,v))=\zeta^{iv}$ for a primitive $e$-th root of unity $\zeta$. Its order in cohomology is $e$ since a coboundary is symmetric and the commutator takes the value $\zeta$. Take $W$ a smooth free complete intersection threefold in the projective space of many copies of the ordinary regular representation, using the construction of Section 1 with the nonfree locus of codimension greater than three. Lefschetz gives $\operatorname{Pic}(W)=\mathbb Z[\mathcal O_W(1)]$ and the generator is linearized. The host construction uses the twisted regular representation separately on $Y$. This yields the claimed periods on smooth projective components. No universal bundle exists on these components when $e>1$.

## References

1. *Asymptotic slope stability of complete evaluation kernels in arbitrary rank*, companion manuscript.
2. *Every projective scheme as a union of components of a moduli space of slope-stable vector bundles*, companion manuscript, §2.
3. *Arbitrary projective schemes in stable bundle moduli on simply connected surfaces with ample cotangent bundle*, companion manuscript, §2.
4. D. Huybrechts and M. Lehn, [The Geometry of Moduli Spaces of Sheaves](https://doi.org/10.1017/CBO9780511711985), second edition, Chapter 4.
5. T. Beckmann and G. Oberdieck, [Equivariant categories of symplectic surfaces and fixed loci of Bridgeland moduli spaces](https://arxiv.org/abs/2006.13899), Algebraic Geometry **9** (2022), 400–442.
6. A. Langer, [Semistable sheaves in positive characteristic](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p04.pdf), Annals of Mathematics **159** (2004), 251–276.
7. S.-Y. Xie, [Generalized Brotbek's symmetric differential forms and applications](https://arxiv.org/abs/1601.05133), Theorem 1.2.
