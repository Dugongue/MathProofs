# Signed sums of properly elliptic surfaces

Work in the [monoid ring of maximal rationally connected bases](../MRCOperations/README.md) over $\mathbb C$. Let $a=\sum_B c_B e_B$ be a finite integral combination of birational classes of smooth projective non-uniruled varieties of dimension at most two, with distinct terms collected.

**Theorem.** Suppose the greatest Kodaira dimension among the surfaces with nonzero coefficient is one. Then $a$ freely generates a normalized pre-lambda subring, with no restriction on signs. The same holds for every lift through the base measure, including lifts in the Grothendieck ring before reduction modulo the affine line.

In the case of constant untwisted Jacobians, products of torsors need not determine the factors separately. We use the ordered Iitaka base to retain one copy for each leaf of the expression before repetition. A determinant argument on consecutive powers then excludes cancellation.

## 1. The first comparisons

We use the [forest basis](../FreeSymmetricOperations/README.md). A leaf represents $a$, a forest is a product of trees, and a non-leaf tree applies a symmetric operation of order $m\ge2$ to a nonempty forest. Expanded size counts a leaf as one, adds on products and multiplies by $m$ at a symmetric node. In a proposed finite relation restrict to the greatest expanded size $N$ and degree $2N$ in the dimension grading. By [the filtration argument](../MRCSums/README.md) only surface labels contribute. The empty forest alone is immediate.

In signed expansions keep separate entries until the final comparison. At a symmetric node each child entry $c e_D$ contributes the series
$$
 \left(1+\sum_{j\ge1}e_{\operatorname{Sym}^j D}t^j\right)^c .
$$
All positive-dimensional terms here have dimension at least two and are non-uniruled on smooth models, so the base operation takes their birational classes. At order $m$ one may take an unsplit term $c e_{\operatorname{Sym}^m D}$ from one entry. Every other contribution is a product of at least two positive orders adding to $m$, possibly from a single entry. This follows by binomial expansion for all integers $c$.

First maximize Kodaira dimension. It adds on products and multiplies by $m$ on these symmetric powers, by the even plurigenus formula of [Independent symmetric powers, §1](../IndependentSymmetricPowers/README.md). The maximum $N$ forces all leaves to have Kodaira dimension one. Replace their surfaces by smooth minimal models. Choose a common even order $b$ for which $bK_S=f^*L$ on every such elliptic fibration $f:S\to C$, with $L$ ample on the smooth base curve, and $P_b(S)\ge2$. This is possible by surface abundance. Minimize $P_b$ on the terms retained. If the child minimum is $u\ge2$ then at a symmetric node the minimum is $\binom{u+m-1}{m}$. Any split gives strictly more, since multiplying monomials in $u$ variables of the specified positive degrees surjects onto degree-$m$ monomials with some fibres of size greater than one. Thus every remaining node is unsplit, and every leaf takes a label attaining the least $P_b$.

The surviving terms are quotients of products of the expanded surface labels by the full permutation group $G$ of the forest. It is the independent product on disjoint supports for a forest and the wreath action on $m$ copies at a symmetric node. Each unrepeated leaf position in the expression corresponds to one orbit of expanded letters, by induction on these two rules. A surviving labelling chooses one surface for each such orbit. Its coefficient is the product of the chosen input coefficients over the **unrepeated** leaf positions, since an unsplit operation copies a coefficient just once.

We may make additional comparisons by invariants of these birational classes. The comparisons below will always be attainable by assigning one permitted label to every leaf. We will show that the remaining classes determine the underlying forest and that their signed sum for any one forest is nonzero. This suffices. Take the best successive comparison values among the greatest-size forests in a relation. A basis class attaining these values can occur only in terms extremal for their own forest. Separation of forests and nonvanishing for each then contradict the relation.

## 2. The ordered base and its polarization

We use [the Iitaka argument for permutation quotients](../EllipticSurfaceOperations/README.md) with different labels allowed on different orbits. Write $C_i,L_i$ for the expanded polarized base curves and $E_i$ for the Jacobians of their generic fibres. The $b$-Veronese canonical ring is
$$
 \bigoplus_{k\ge0} H^0\left(\prod_i C_i,
                  (\boxtimes_i L_i)^{\otimes k}\right)^G .
$$
Indeed the quotient is canonical by the age bound, and the even pluricanonical sections descend by invariants. Connectedness of the elliptic fibres gives the formula. Thus the Iitaka base is $D=(\prod C_i)/G$. The external polarization descends since equal factors are permuted and stabilizers fix the corresponding tensor line. A sufficiently divisible power of this polarization is recovered by Proj and its twisting sheaf. Use the same sufficiently divisible power in any comparison. Write $K=\mathbb C(D)$ and $K'=\mathbb C(\prod_i C_i)$. This is a Galois ordering extension with group $G$ by generic freeness.

Over $K'$ the generic fibre is a product of smooth curves of genus one. Its Albanese variety $A$ becomes the product of the $E_i$, and the generic fibre is a torsor under that product. The base, the Albanese variety and the torsor class are intrinsic under birational equivalence. Indeed a birational map between smooth projective torsors under abelian varieties is an isomorphism, by extension of rational maps to abelian varieties over an algebraic closure and application to the inverse. It intertwines their actions through the induced isomorphism of Albanese varieties, since after choosing points the map is a translation followed by a group isomorphism. These statements descend. The generic presentation used here is smooth and proper over $K$ by descent from $K'$.

When $K'$ is recovered, normalizing $D$ in it recovers the ordered product of curves and its external polarization up to common power. We need the following elementary property.

**Polarized product lemma.** An isomorphism between products of smooth projective curves identifying external ample line bundles up to a common positive power permutes the curve factors and acts by separate isomorphisms on them.

For a target curve of genus at least two, a dominant component map depends on one source curve. Indeed some restriction to a curve slice is nonconstant. Its degree is constant in the other coordinates and it cannot vary in a family, since the pullback of the target tangent line has negative degree and hence no sections. Differentiating the family in the parameter directions therefore gives zero, which implies constancy in characteristic zero. The same argument for the inverse identifies these factors by isomorphisms. A rational source factor maps constantly to all positive-genus factors. A target projection to $\mathbf P^1$ depending on a rational source factor cannot depend on another coordinate. On the corresponding two-curve slice the pullback of a point has self-intersection zero, but on $\mathbf P^1\times C$ a line bundle of positive degrees in both directions has positive square by the projective bundle formula. Applying this in both directions matches the rational factors.

What remains on the elliptic factors is a group isomorphism of their products followed by a translation possibly depending on the higher-genus coordinates. This follows by restricting to the elliptic fibres over the other factors and using rigidity of homomorphisms of abelian varieties. The group isomorphism identifies the product polarizations in cohomology. Transport an orthogonal coordinate projector to the other product. It is an integral endomorphism and a self-adjoint orthogonal projection for the positive product Hermitian form. Each diagonal entry is a real elliptic endomorphism between zero and one, hence zero or one since it preserves a rank-two lattice by real scalar multiplication. A unit vector with diagonal coefficient zero is killed by the projector and one with coefficient one is fixed, by the norm identity for orthogonal projections. Thus a rank-one projector selects exactly one coordinate. This matches all elliptic coordinates. Finally a translation in an elliptic factor varying nontrivially along a curve would give a nonzero mixed Künneth component in the pullback of the polarization on that elliptic factor times the curve. Indeed the pullback by addition of an elliptic area class has the alternating mixed term on the two copies of $H^1$, and a nonconstant curve map induces an injection on elliptic $H^1$. No other target factor involves that source elliptic coordinate. This contradicts externality and proves the lemma. Restriction to the individual slices recovers their polarized classes with the same power.

## 3. Choosing a Jacobian type and recovering the ordered field

All comparisons below involve only the finitely many labels surviving §1. The number of constant-modulus letters can be read from $A$ by summing the multiplicities of the finitely many possible constant isogeny classes in $A_{\bar K}$. A varying elliptic modulus cannot be isogenous to a constant elliptic curve since all finite subgroups of a constant elliptic curve are defined over the constants.

If any varying-modulus label is available, minimize that number to zero. The individual varying $j$-invariants are algebraically independent since they come from independent curve coordinates. The $E_i$ are consequently pairwise geometrically nonisogenous. The Galois action on the primitive central idempotents of $\operatorname{End}^0(A_{\bar K})$ is the permutation action of $G$ on its letters. Its kernel has fixed field $K'$, since the factors are defined over $K'$ and the letter action is faithful.

Otherwise choose one available constant isogeny class represented by a complex elliptic curve $E$. If any nontrivial Jacobian twist is available, choose a class containing one. Maximize the multiplicity of this isogeny class to $N$. Put $D_E=\operatorname{End}^0(E)$, choose an embedding into $\mathbb C$, and consider
$$
 W=\operatorname{Hom}(E_{\bar K},A_{\bar K})
         \otimes_{\mathbb Z}\mathbb Q\otimes_{D_E}\mathbb C.
$$
Every selected Jacobian is a twist of a constant elliptic curve isogenous to $E$. Write $s_i$ for the order of its cyclic twisting image on its coordinate base. The finite Galois image on $W$ is
$$
 \left(\prod_i\mu_{s_i}\right)\rtimes G .
$$
Indeed take the product of the connected splitting covers of the curves and use identical choices within a repeated label. The independent deck transformations and permutations account for the full degree. Each scalar acts faithfully by postcomposition with an automorphism on a line of homomorphisms up to isogeny. Maximize the order of this image. Since $G$ is the full forest action, this forces a common maximal value $s$ for the orders. No identification of different labels within the same isogeny class was assumed.

The ordering extension is intrinsic in every case.

* If $s=1$, the kernel of the action on $W$ cuts out $K'$.
* If $s=2$, use the kernel of the action on $A[2]$. Independent signs act trivially there, but a nonidentity permutation moves nonzero summands. All the two-torsion is defined over the ordered field since twists by signs act trivially on it.
* If $s>2$, in the observed image on $W$ take the subgroup generated by elements of order greater than two whose difference from the identity has rank one. This is exactly the diagonal scalar subgroup. For a monomial matrix moving letters, rank-one difference forces a single transposition with scalar product one along it and all other scalars one. Such an element has order two. Conversely independent generators of the scalar groups have order $s$ and rank-one difference. The preimage of the diagonal subgroup therefore cuts out $K'$.

In all cases the polarized product lemma identifies the ordered curve factors. The action of $\operatorname{Gal}(K'/K)$ on them recovers the original permutation action and hence the forest by [forest recovery](../FreeSymmetricOperations/README.md). It remains to handle possible cancellations between labels of the same forest.

## 4. Varying modulus or nontrivial twisting

In the varying case the individual elliptic factors over $K'$ are intrinsic as the images of the primitive central projectors. They match the base coordinates by their nonconstant $j$-invariants. In the constant-modulus case with $s>1$, the Galois group over $K'$ acts on $W$ through independent scalar characters on the $N$ lines. The characters are pairwise distinct, so an isomorphism of Albanese varieties over $K'$ must match the corresponding elliptic subvarieties. In fact the homomorphism lines determine those subvarieties as the images of nonzero homomorphisms. The character also matches the coordinate. A nontrivial twist from one coordinate cannot become the same twist as one from another, since their connected splitting covers on separate curves give independent extensions of the ordered field. This argument also compares two presentations after the base coordinates have been matched by the lemma.

Projecting the torsor to each of these elliptic factors now recovers its individual genus-one curve over the ordered field. The comparison descends to an isomorphism of generic curves over the corresponding single-coordinate function field. Indeed any such isomorphism after adjoining the independent other curve coordinates spreads out over a dense open of their product over this function field. Complex points of the other product remain dense after this extension, by expanding coefficients in a finite linearly independent set over $\mathbb C$. Specialize at one of these points. This identifies the original surfaces birationally.

Thus the multiset of expanded surface labels is intrinsic. Fix a common ordering of the labels and minimize the vector of their multiplicities lexicographically. Because uniform assignments are possible this selects one label on every leaf. The unsplit coefficient is a positive integral power of its nonzero input coefficient. This gives nonvanishing in these cases.

## 5. Untwisted constant Jacobians and one copy per orbit

Suppose $s=1$. The ordered generic Albanese is a product of constant elliptic curves $E_i$. The surface of a letter is encoded by its base curve $C_i$, its elliptic curve $E_i$ and its torsor class
$$
 \xi_i\in H^1(\mathbb C(C_i),E_i).
$$
An isomorphism of such data over isomorphic bases gives birational surfaces. We now define a commutative monoid $\mathcal M$ of lists of this data, using concatenation. Two lists of the same length are equivalent if there is a matching of the base curves by isomorphisms and a complex abelian variety isomorphism
$$
 \Phi: \prod E_i\longrightarrow\prod E'_j
$$
carrying each coordinate torsor class, inserted in the product by its coordinate inclusion, to the corresponding inserted class over the matched curve field. This is an equivalence relation compatible with concatenation. Distinct surviving surface labels give distinct singleton elements.

An identification of two ordered presentations over the matched product bases gives such an equivalence for the expanded lists. The induced group isomorphism of the constant Albanese varieties is defined over $\mathbb C$ by rigidity of homomorphisms. Equality of the total torsor classes is a sum of coordinate equalities over the product function field. To separate one coordinate, specialize all other curve arguments to general complex points. More explicitly the difference is represented by the sum of torsors defined over opens of the separate curves, with a rational section on the product since its class vanishes. Restrict the section on a nonempty open to a general slice. The other torsors become trivial over $\mathbb C$, leaving the desired equality over the one curve. This works for every coordinate.

We need a smaller list, retaining just one member per orbit of $G$. The group isomorphism above intertwines the deck actions, which on the constant Albanese varieties are literal coordinate permutations, since we used identical choices on repeated labels. It therefore restricts to an isomorphism of their fixed abelian subvarieties, each the product of the diagonals on the orbits. The matched base isomorphism is equivariant too, so the maps on all coordinates in the same orbit are identical after identifying copies. Identify the curve fields within one orbit and sum the separated coordinate equalities in that orbit. The resulting class is the image of the single torsor under diagonal inclusion. That inclusion into the full product is split by choosing one coordinate per orbit. It is therefore injective on $H^1$. This proves equivalence in $\mathcal M$ of the lists with one term per orbit. In particular the reduced list is an invariant of the surviving basis class.

## 6. Separation of singleton elements by multiplicative characters

We claim that two different singleton elements $x,y$ of $\mathcal M$ cannot satisfy both $x^n=y^n$ and $x^{n+1}=y^{n+1}$ for any $n\ge1$.

First the two elliptic curves $E,E'$ must be isomorphic. They are isogenous by the power isomorphism. If their rational endomorphism field is $\mathbb Q$, a generator $\phi$ of the rank-one lattice of homomorphisms gives every matrix of homomorphisms as an integral matrix times the coordinatewise $\phi$. Invertibility forces $\deg\phi=1$. In the imaginary quadratic case identify their complex lattices up to homothety with fractional lattices $I,I'$ in their common quadratic field. The scalar multiplier orders coincide, since the isomorphism of powers conjugates scalar endomorphisms to themselves. Both lattices are invertible fractional ideals over this common order. Indeed up to scaling write $I=\mathbb Z+\mathbb Z\tau$ with primitive equation $A\tau^2+B\tau+C=0$. Its multiplier order is $\mathbb Z+\mathbb Z A\tau$ by direct multiplication, and $I\bar I$ equals $1/A$ times that order by primitivity. The same argument applies to $I'$. Taking top exterior powers over the order in each isomorphism yields
$$
 \det(M_n) I^n=(I')^n,\qquad
 \det(M_{n+1}) I^{n+1}=(I')^{n+1}.
$$
Division of these ideal identities gives homothety and the required elliptic isomorphism.

Identify $E'=E$, with commutative endomorphism ring $O$. The base curves are isomorphic, so identify them also and write $\xi,\xi'$ for the two classes over their common field. If $\xi=0$ the power equivalence forces $\xi'=0$, proving the claim. Otherwise put $J=\operatorname{Ann}_O(\xi)$. It also annihilates $\xi'$, and conversely each annihilator of $\xi'$ annihilates $\xi$, by applying the product equivalence and its inverse to inserted classes. Here automorphisms of the base commute with $O$.

Order the target coordinates according to the base matching in each equivalence. The matrix of each product isomorphism in $\operatorname{GL}_k(O)$, $k=n,n+1$, has off-diagonal entries in $J$. Its diagonal entries reduce to units in $O/J$ carrying $\xi$ to base translates of $\xi'$. The set
$$
 U=\{u\in(O/J)^\times: \ u\xi=\alpha^*\xi'
                           \text{ for some base automorphism }\alpha\}
$$
is a nonempty coset of the subgroup of units carrying $\xi$ to a base translate of itself. This follows by fixing one element of $U$ and using commutation with the base action. The two determinants are units of $O$ reducing to elements of $U^n$ and $U^{n+1}$ respectively, where powers denote products of sets. Their ratio in the order $n+1$ over $n$ is therefore an actual unit reducing to an element of $U$. This gives an equivalence of the singleton data, proving the claim.

We detail why this suffices for signed sums. For an element $x$ of any commutative monoid put
$$
 F_x=\{u: \ uv=x^k\text{ for some }v,\ k\ge1\}.
$$
It is a submonoid and a product lies in it exactly when both factors do. If $F_x\ne F_y$ one of their indicator characters separates $x,y$. If they agree and $x,y$ have the same image in the group completion of this submonoid, then $xu=yu$ for some $u\in F_x=F_y$. Multiplying by complements gives $x^{k+1}=x^ky$ and $xy^l=y^{l+1}$ for some $k,l$. Consequently $x^m=y^m$ for every $m\ge k+l+1$, since in the chain $x^{m-j}y^j$ consecutive terms agree by the first equality when $m-j\ge k+1$ and by the second when $j\ge l$. This is impossible for distinct singleton elements by the preceding claim.

Hence in the equal-submonoid case a character of the group completion into $\mathbb C^\times$ separates the two elements. On the cyclic subgroup generated by their nontrivial ratio take a character nontrivial there and extend it by divisibility of $\mathbb C^\times$. Extend the resulting submonoid character by zero off the submonoid. Thus multiplicative complex-valued characters separate all distinct singleton elements. On a finite set of these elements their linear span contains every function, since it contains constants, is closed under products and separates points by interpolation. In particular for any nonzero signed sum $b$ of distinct singleton basis elements in $\mathbb Z[\mathcal M]$, some multiplicative character has nonzero linear evaluation on $b$. Every positive power of $b$ is then nonzero.

## 7. Summing the surviving coefficients

In the untwisted case let $b$ be the signed sum in $\mathbb Z[\mathcal M]$ of the remaining singleton labels with their original coefficients. For a forest having $k$ unrepeated leaf positions, map each surviving basis class additively to the basis element of its reduced list in §5. Its total signed evaluation becomes exactly $b^k$. Indeed the unsplit rule contributes the product of the coefficients once per position and every assignment of surviving labels to those positions is allowed. Even for equal child factors one may expand the product using an ordering of those factors, so the multiplicities in this formula are the ordinary product multiplicities. Section 6 gives nonvanishing. Thus at least one extremal basis class has nonzero total coefficient.

Sections 3–4 and 7 give separation of forests and nonvanishing in every case. The extremal comparison of §1 proves the theorem. In particular freeness here does not require a section of a genus-one fibration or a cancellation law for arbitrary products of torsors.
