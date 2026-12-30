# Signed bielliptic sums of canonical order two

Work in the complex [monoid ring of maximal rationally connected bases](../MRCOperations/README.md). Suppose the highest dimensional part of the input is a nonzero integral combination of distinct minimal bielliptic surfaces of canonical order two. The arguments concern the collected coefficients, with arbitrary signs.

**Theorem.** If even one of the surfaces has an Albanese curve without complex multiplication, the input freely generates a normalized pre-lambda subring. This includes cancellations among isogenous fibres and different translation actions on the same fibre. The conclusion applies to any lift through a homomorphism respecting the operations.

We also give tests for complex multiplication in §4. In particular the same conclusion holds whenever all the surfaces of one occurring type have the same pointed Albanese dual. This last condition allows arbitrary complex multiplication.

## 1. Classifying the individual surfaces

Use [the bielliptic surface description, Table 1 and §2](https://ems.press/content/serial-article-files/26651). Write
$$
 S=(A\times F)/D,\qquad E=A/D=\operatorname{Alb}(S),
$$
where $D$ acts by translations on $A$ and faithfully on the elliptic fibre $F$. In type 1 it is cyclic of order two. In type 2 it is elementary abelian of order four. In both cases the action on a differential of $F$ has image $\{\pm1\}$. Its character descends to the point $L\in\operatorname{Pic}^0(E)[2]$ whose pullback is $K_S$. Define
$$
 x(S)=(\operatorname{Pic}^0(E),L),\qquad
 y(S)=(F,B)
$$
up to group isomorphism preserving the marking. Here $B$ is the subgroup of translations on $F$ coming from the kernel of the character, trivial in type 1 and of order two in type 2.

These two data determine the surface. Indeed the pointed dual determines $E$ and the character of its fundamental group by the Kummer sequence. In type 1 the covering $A\to E$ is the corresponding double cover. In type 2 the covering lattice is twice the lattice of $E$, by exponent and index. The kernel generator, when present, must translate by the unique nonzero point of $B$. A chosen lift of the nontrivial sign acts by inversion after translating the origin of $F$, since multiplication by two is surjective. These transformations determine the quotient.

## 2. What survives in a birational product

Use the [forest basis](../FreeSymmetricOperations/README.md). The weight counts leaves with all repetitions. At largest weight $N$ in a putative relation take dimension $2N$, so that only surface labels remain. Expand on sums by multiplying the total series and on negative terms by inversion. At a node of order $m$ the contribution from a single part $m$ repeats the chosen presentation, with its coefficient taken only once. Every other contribution splits $m$ into several positive orders. The expansion is valid with repeated entries kept separate.

As in [torsion surface operations, §§1–4](../TorsionSurfaceOperations/README.md), each presentation has a smooth ordered product and a quotient
$$
 Y=\prod_i H_{a_i}(S_i),\qquad H_a(S)=\operatorname{Hilb}^a S,\qquad Y/G.
$$
Each part immediately over a single input is replaced by one letter of weight $a$ equal to the part size. Bare inputs are letters of weight one. The remaining repetitions give $G$ on the letters. The same argument applies to mixed surfaces since the splitting covers are chosen identically on repeated copies. The quotient is terminal with torsion canonical class and retains full dimension.

We record the precise comparison. On comparing two birational quotient presentations, take the Galois compositum of the fields of the products of splitting covers over the common field, with group $J$. By purity and isomorphism of terminal minimal models in codimension one, the smooth common covering models are étale over the respective split products and agree in codimension one. Their one-forms $V$ and their tangent projectors onto simply connected nonflat factors agree equivariantly. A letter $a>1$ contributes one such projector of rank $2a-1$ and one descending form. A bare letter contributes a descending form and an extra sign line from its canonical cover.

The common fixed space in $V$ of the elements fixing all projectors individually and having difference rank one on $V$ is the span of the descending forms. Indeed a bare permutation would move both the descending forms and the extra lines, and independent sign changes remove all extra lines. On the descending forms one has the full permutation action on letters. Its kernel $J_0$ therefore recovers the ordered field of $Y$, with its action of $G=J/J_0$. The distinct characters of $J_0$ on the quotient by the descending forms recover the bare letters equivariantly. The other letters correspond to the nonflat projectors.

For each bare letter the sign line and for each higher letter the line of top forms on its nonflat factor give the character of the letter's canonical line bundle. In the latter case use the highest exterior power of the projected cotangent bundle and take global sections. The remaining torus direction of the letter has trivial character. Descent on the common open therefore matches the individual canonical bundles on $Y$, and hence the individual double covers. These bundles are the inserted marks $L_i$ on the Albanese dual. Indeed the Albanese of $H_a(S)$ is $E$ by the symmetric sum map and the universal property on $S^a$. On the distinct-points open the canonical bundle is pulled back from $L$ by this sum, since the product of surface volume forms has even permutation sign and $L$ satisfies the sum law. Both bundles are torsion, so the identity extends across the irreducible exceptional divisor of Hilbert–Chow, which has infinite order by intersection with an ample complete intersection curve.

We may select presentations consisting entirely of either specified type. The order of the torsion subgroup of $H_1(Y,\mathbb Z)$ is the product of the orders for the individual surfaces, by [Beauville's fundamental group formula, recalled in §3](https://onlinelibrary.wiley.com/doi/10.1002/mana.70186) for $a>1$. The two possible orders are four and two by the cited table and universal coefficients. Thus at fixed letter count each pure type is intrinsically recognized by its respective extreme. This selection performs the entire expansion on the chosen subsum.

**The bare colour.** For a bare letter take its individual double cover of the ordered product $Y$. Its Albanese is a product of the canonical abelian cover $X$ of that surface with the other Albanese factors. This Albanese and its deck involution on the group are intrinsic under the birational comparison, since the identified double covers are equivariantly birational. For this involution $\iota$ take
$$
 P=\operatorname{im}(1+\iota),\qquad Q=\operatorname{im}(1-\iota).
$$
Then $(Q,P\cap Q)$ gives exactly $y(S)$. In fact $X=(A\times F)/\ker(\mathrm{sign})$ with the kernel embedded by translations in both factors. Its induced involution on the abelian variety as a group is $(1,-1)$. The images of $A$ and $F$ embed and their intersection in $X$ is precisely the identified translation subgroup. All additional factors lie on the plus side. This recovers the fibre up to isomorphism including its marked translation subgroup.

Finally take the connected fixed Albanese $\operatorname{Alb}(Y)^{G,0}$. It is a product of diagonals over the letter orbits. Restrict one inserted mark from each orbit to this product and retain the list in its dual. This gives exactly the product of the pointed curves $x(S_i)$ once per orbit, with all points inserted separately. In particular there is no multiplication of a mark by the size of an orbit.

## 3. Filtering the pointed base

Let $\mathcal M$ be the monoid of isomorphism classes of abelian varieties with unordered lists of points. Multiplication takes products and concatenates lists by coordinate inclusions. For $x\in\mathcal M$ set
$$
 D_x=\{u: \ uv=x^j\text{ for some }v,\ j\ge1\}.
$$
This is a submonoid and a product belongs exactly when each factor does. Hence its indicator is multiplicative. The last invariant of §2 allows restriction to presentations with every pointed base in $D_x$, performing the expansion on precisely that subsum.

Take $x=(C,p)$ occurring in the chosen type with $C$ without complex multiplication. The only pointed elliptic curve $(C',p')$ in $D_x$ with nonzero point is $x$ itself up to isomorphism. Indeed the inclusion and retraction of the underlying factor exhibit $C'$ as the image of an idempotent in $\operatorname{Mat}_j(\mathbb Z)$, since $\operatorname{End}(C)=\mathbb Z$. Integral idempotents split into image and kernel over the free lattice, so $C'\simeq C$. Under this identification the injection has integral entries. Its value on $p'$ is one inserted $p$. The corresponding coordinate multiplier must be odd, proving $p'=p$.

Consequently after this selection the bare colours are pairwise distinct on the collected input by §1. This also holds for a complex multiplication base whenever the pointed base is constant in the chosen type.

## 4. A general signed test

In the selected type allow any multiplicative function $\chi: \mathcal M\to\mathbb C$ with $\chi(1)=1$, including indicators as in §3. Put $q_i=\chi(x(S_i))$, reverting to indices for the input surfaces. Use separate commuting variables $X_y$ of weight one for the different bare colours, and just one variable $Z_a$ at each weight $a\ge2$ for all letters of that weight. Define
$$
 A=\sum_i c_i q_i X_{y(S_i)},\qquad
 D=\sum_i c_i q_i^2 X_{y(S_i)},\qquad C=\sum_i c_i q_i .
$$

**Test.** Freeness holds if $A\ne0$ and either $C\ne0$ or $D\ne0$. In particular for any indicator it suffices that some bare colour have nonzero selected total coefficient. This proves the theorem once the test is established by using the indicator of §3, or the constant one function for a constant pointed base.

A reduced forest uses the above variables as letters and permits nodes of order $m\ge2$ over any nonempty child forest except a single bare letter. In a presentation each lower part over a bare input is already a letter, so the remaining expression is reduced. The permutation action with the chosen colours recovers this reduced forest. To see this, take the minimal nonempty invariant subsets on which every group element can be restricted and extended by the identity within the group. These are the separate trees. In a nontrivial tree every orbit sees the same nontrivial root block action, preventing a restriction to a proper union of orbits. On any orbit the root partition is the coarsest proper invariant partition, allowing singletons. A block meeting two root blocks contains both by the independent transitive actions within them and must be the whole orbit by primitivity of the root symmetric group. Thus the root order and kernel on its blocks are intrinsic. The kernel acts as independent copies of the child forest. Recurse on these and divide multiplicities by the number of copies. Fixed singletons retain their colours. This is the argument of [free symmetric operations, §2](../FreeSymmetricOperations/README.md).

Send each selected presentation additively to its reduced forest monomial times $\chi$ of the marked product of §2. This is well-defined on the birational basis by the comparison. The coefficient multiplier is the product of $q_i$ once per orbit. In a product the multipliers multiply. Under an unsplit repetition of a child the multiplier remains that of the child because the repeated copies of each orbit become one orbit. These rules apply to each separate part in a split.

In the polynomial ring of letters the images $b_n$ of the single input and its direct symmetric powers therefore have generating series
$$
 B(t)=1+\sum_{n\ge1} b_n t^n
 =\prod_i\left(1+q_i X_{y(S_i)}t
                    +q_i\sum_{a\ge2} Z_a t^a\right)^{c_i}.
$$
Here a factor of positive order contributes its multiplier once, even if its order exceeds one. We prove algebraic independence over $\mathbb C$. We have $b_1=A$. If $C\ne0$, differentiation in $Z_n$ kills all earlier coefficients and sends $b_n$ to $C$ for $n\ge2$. If $C=0$ and $D\ne0$, for $n\ge3$ differentiate in $Z_{n-1}$. Logarithmic differentiation of the displayed product kills all earlier coefficients and sends $b_n$ to $-D$. A nonzero derivative rules out algebraicity over the field of earlier coefficients in characteristic zero.

For the missing second coefficient when $C=0$ put $d_y=\sum_{i:y(S_i)=y} c_i q_i^2$. Then
$$
 2b_2=A^2-\sum_y d_y X_y^2.
$$
Here one needs the diagonal quadratic to be independent of $A$. For the indicator case $q_i^2=q_i$, the coefficients $d_y$ are those of $A$ and sum to zero, so at least two are nonzero. More generally, in the test as stated the coefficients of $A$ sum to $C=0$ and $A\ne0$, hence at least two are nonzero. The diagonal quadratic is nonzero by $D\ne0$. It cannot be a multiple of $A^2$, which has a mixed term. In coordinates starting with $A$ it must therefore involve another variable, proving independence.

Finally adjoin the images of trees of child weight at least two. They are independent over the field of all letter variables. Induct on total weight $N$. In the image of a tree $\sigma^m(F)$ of weight $N$, the terms containing fresh reduced tree variables of weight $N$ are precisely
$$
 \sum_R [R]\mathcal I(F)\ \sigma^m(R)
$$
where $\mathcal I(F)$ is the previously formed image and $R$ runs through reduced forest monomials. Indeed an unsplit part retains its coefficient and multiplier, while every split uses only smaller reduced trees. A child of weight at least two cannot reduce to a single bare letter. For fixed $m$ the complex coefficient matrix has full row rank since the smaller forest images are linearly independent by induction and the established independence of the $b_j$. Distinct $m$ use disjoint fresh variables. The rank persists over the field generated by letters and all smaller reduced tree variables. Hence these affine linear expressions are independent over that field, proving the induction. The empty forest gives the unit. This excludes every relation at largest weight and proves the test.

The argument makes no cancellation assumption on general products of elliptic curves. The remaining possible failures of this test require complex multiplication throughout and cancellation even after grouping by the marked fibre within the selected divisors of powers of each pointed base.
