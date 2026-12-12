# The isomorphism problem for products of split projective bundles

## 1. A boundary between containment and isomorphism

Consider varieties of the form
$$
Z=\prod_{\alpha=1}^s {}_T\mathbb P_T
\left(\bigoplus_{j=1}^{r_\alpha} L_{\alpha j}\right).
\tag{1}
$$
The product is a fibre product over a torsor $T$ under an abelian variety, and each $L_{\alpha j}$ is a line bundle on $T$. Use the quotient convention. Omit factors of rank one. There is no bound on ranks, the number of factors or the dimension of the base. In the number-field version the presentation (1), including its individual summands, is required to exist over the ground field.

**Theorem A.** Given projective equations over $\overline{\mathbb Q}$ with the promise that both varieties admit (1), abstract isomorphism is decidable. The answer also decides complex isomorphism. The projections, the group laws, the splittings and a polarization to be preserved need not be given. On positive instances one can find an isomorphism.

**Theorem B.** Over a number field $k$, isomorphism over $k$ with this promise is Turing equivalent to deciding solubility over $k$ of torsors under abelian varieties over $k$. The reductions are uniform in $k$. The lower bound already uses products with one projective line. When the bases are powers of a fixed non-CM elliptic curve with origin over $k$, with split presentations over $k$, no oracle is needed.

**Corollary.** In the class of Theorem A, containment of a fixed smooth projective variety as an abstract closed subvariety can be computably enumerable complete, even though isomorphism of any two members is decidable. The containment assertion is [*Undecidable containment of a fixed smooth projective variety*, Theorem A](https://github.com/Dugongue/MathProofs/blob/183b1e85cf441d042705dc08a61de19d8a14c574/ManinGanzProjectiveContainment/README.md). Its entire construction lies in (1) with just one factor. For its explicit presentations both the geometric and the rational isomorphism questions are decidable.

For context, [Yasuda](https://arxiv.org/abs/2107.09277) gives projective isomorphism algorithms including the cases of big canonical or anticanonical sheaf and K3 surfaces with finite automorphism group. [*The decidability frontier of Diophantine problems*, §9](https://hexagonmath.org/pdf/2612.00860v1#page=129) gives undecidability results for affine and quasi-affine varieties. We make no conclusion for unrestricted smooth projective varieties. The obstruction to applying our proof outside (1) is precise. The entire isomorphism condition here reduces to transporting finitely many Picard classes under an explicitly arithmetic action once translations are controlled. Choosing one column of a homomorphism to test a system of quadratic equations, as in the containment construction, does not impose this simultaneous transport.

## 2. The intrinsic criterion

Every morphism from a product of projective spaces to an abelian variety or a torsor under one is constant, by restriction to lines. Thus an isomorphism of two varieties (1) descends to an isomorphism of their bases. Indeed use the sections given by quotient onto a summand and check both compositions after descent.

Write the pulled-back target bundles over the source base. On geometric fibres an isomorphism permutes the factors, respecting their dimensions. The primitive generators of the nef cone of the product are its hyperplane classes, since their coefficients are measured by lines in the individual factors. They must be permuted. A morphism to one factor with the corresponding hyperplane pullback factors through that source factor by the same line test. The permutation is constant since the multidegrees are constant on the connected base. Thus each component descends to an isomorphism of projective bundles over the base, using the sections in the other factors. There are only finitely many permutations to try.

For a base isomorphism $f:T\to T'$ such a bundle isomorphism requires $f^*V'\simeq V\otimes M$ for some line bundle $M$. This follows by pulling back the relative hyperplane bundle and pushing forward, using the projective bundle formula. Conversely this suffices. The direct sums determine their line summands with multiplicities by Krull–Schmidt, since endomorphism spaces are finite dimensional over the field and idempotents split. Thus after trying summand permutations one can divide out the first line in each list. In additive Picard notation the entire question becomes
$$
f_*L_i=W_i\quad(1\le i\le m),\qquad f_*=(f^{-1})^* ,
\tag{2}
$$
where $L_i,W_i$ are the two lists of normalized differences. Over $k$ geometric equality in (2) already suffices once $f$ descends. A line bundle trivialized by scalar extension on a proper geometrically integral variety is trivial by base change of global sections.

Choose origins geometrically, or over a finite Galois extension $K/k$ in the rational case. In the latter case denote the descent actions by $z\mapsto a_\sigma+\sigma z$ and $z\mapsto b_\sigma+\sigma z$. An isomorphism of torsors as varieties is translation composed with an isomorphism of their abelian varieties, by rigidity. In the rational case the linear part is defined over $k$ by comparing descent actions. Section 3 decides existence of such an isomorphism of abelian varieties. Use one to identify both with $A$. All remaining candidates are $f(z)=u z+x$, where $u\in R^\times$ for $R=\operatorname{End}(A)$ over the chosen ground field, and $x\in A(K)$ in the rational case, $x\in A(\overline{\mathbb Q})$ geometrically. Write $\phi_W(x)=\tau_x^*W-W$ for translation by $x$. It is a homomorphism into the dual abelian variety by the theorem of the square.

The exact tests are
$$
\phi_{W_i}(x)=(u^{-1})^*L_i-W_i,\qquad
\sigma x-x=u a_\sigma-b_\sigma .
\tag{3}
$$
Omit the second group of tests geometrically. In particular the homomorphisms on the left are **fixed**. We will effectively confine the possible translations to a finitely generated module without computing the Mordell–Weil rank.

## 3. Effective preliminaries

Here are the inputs to the algorithms. We include details since a rank or saturation oracle would change the result.

**Equations and points.** Work with standard projective equations, morphisms on charts and line bundles by local trivializations. These objects and their identities are enumerable and checkable by polynomial ideal algorithms and elimination over algebraically closed fields. Line bundle triviality on a proper geometrically integral variety can be tested by asking for a nonzero section of both the line and its inverse. The two sections have nonzero constant product. Global sections are effective by graded modules on projective space. In families we need the constructible locus of fibrewise triviality. One can stratify into affine parameter pieces by ordinary Gröbner basis specialization and generic freeness. On each piece compute global section dimensions, for example from a graded free resolution of the pushforward to projective space. After shrinking the base the resolution specializes exactly by flatness of the successive quotients, and the cohomology dimensions agree with the generic ones on an effective open by computing ranks in the finite complexes for projective cohomology. Repeat on the complement by Noetherian induction. Equivalently, compute the fibrewise Hilbert polynomial and use the locus of a nonzero section when the polynomial agrees with that of the trivial line. See [Yasuda, §§2 and 5](https://arxiv.org/pdf/2107.09277) for effective projective operations.

If a presentation (1) is absent, enumerate presentations and isomorphisms in both directions to the input until one succeeds. Smoothness, geometric integrality, group axioms and the torsor identity $A\times T\simeq T\times T$ can be verified on proposed data. This is a promise algorithm. No recognition outside the class is used.

**Endomorphisms.** The integral endomorphism ring of an abelian variety over a number field is computable. For the geometric version first extend the field by all 3-torsion. Indeed Galois acts on the free finite-rank endomorphism lattice through a finite group, and any endomorphism killing the 3-torsion factors through $[3]$. Thus the remaining action is trivial modulo three and hence trivial by torsion-freeness of the principal congruence kernel at three. The latter follows by binomial expansion of a putative prime-order element at its first nontrivial 3-adic digit.

For completeness enumerate endomorphisms and compute their integral action on first singular homology by semialgebraic triangulation and simplicial approximation. In detail fix a triangulation with algebraic data over the real algebraic numbers. Search subdivisions and vertex maps satisfying the open star criterion, checkable in real closed fields. The resulting lattice representation is faithful by complex uniformization. Independently bound the rank from above by [Faltings's Tate theorem](https://math.stanford.edu/~conrad/mordellsem/Notes/L19.pdf) over the working number field. Compute the finite Galois actions on $3^j$-torsion by solving the division equations and taking splitting fields, choosing compatible bases. For matrices commuting with these actions, every nonzero minor modulo $3^j$ of the linear constraint matrix certifies a lower bound for the rank of the constraints over $\mathbb Q_3$. Lift the finitely many Galois elements arbitrarily to see this. Conversely the rank of all the constraints over $\mathbb Q_3$ is detected at finite precision by some such minor, since finitely many rows suffice. Subtract from the dimension of the matrix space. The upper bounds and enumeration lower bounds therefore meet.

Saturate this rational span inside the integral homology matrices. If an actual endomorphism acts by a matrix divisible by $m$, it kills the $m$-torsion by complex uniformization and therefore factors uniquely over the working field through $[m]$. This proves saturation. Enumeration now finds algebraic maps for the integral basis. Homomorphisms between different varieties are the off-diagonal corners for their product.

**Arithmetic orbits.** We use the Grunewald–Segal algorithms for explicit rational matrix groups, in particular orbit decision for rational representations of their integral points and computation of generators of integral points. See [the orbit theorem as stated in Dahmani–Touikan, Theorem 7.29](https://arxiv.org/pdf/1311.3937#page=70) and [the arithmetic generation discussion](https://publications.mfo.de/bitstream/handle/mfo/3541/OWR_2016_37.pdf#page=13). For an order $R$ the units of $R_\mathbb Q$ act by left multiplication on this algebra. In this explicit faithful realization the integral points are exactly $R^\times$, by applying the matrix and its inverse to one. Thus for $A_1\times A_2$ we may test conjugacy of the two factor projectors in the endomorphism ring under its units. This is equivalent to $A_1\simeq A_2$ by restriction in one direction and swapping isomorphic factors in the other. A successful transporter can also be found by enumeration.

**Relations on finitely many points.** Integral relations on a finite list of algebraic points of an abelian variety are computable. Work over one number field and use the Néron–Tate pairing for a symmetric ample bundle. Enumerate exact relations while detecting independent sublists by strictly positive determinants of height matrices. By the Mordell–Weil and canonical height theorems, the ranks meet. Saturating the relation lattice found at that time gives the relations modulo torsion. Evaluate each basis relation as an actual torsion point, find its order by search, then use finite group arithmetic to obtain the exact relations. This does not require finding generators of the ambient group.

The height approximations here are effective. Use an embedding by a symmetric very ample bundle. For a sufficiently large integer $b>1$ the map $[b]$ is represented by homogeneous forms of degree $b^2$ without common zeros on the variety, by symmetry and eventual surjectivity of restriction from ambient projective space. Search for such forms. Upper local height bounds follow from their coefficients, and lower bounds from homogeneous Nullstellensatz identities expressing powers of each coordinate in the ideal of the forms and the defining ideal. Summing gives an explicit bound for $|h([b]z)-b^2 h(z)|$. The telescoping series for $b^{-2j}h([b]^jz)$ therefore has a computable geometric tail. See [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf) for the abelian-variety facts used here.

**Picard calculations.** For any finite list of algebraic line bundles on $A$ one can compute its integral relation lattice, including torsion, and the subgroup of combinations in $\operatorname{Pic}^0$. Fix a symmetric very ample bundle $H$ and its polarization $\lambda=\phi_H:A\to\widehat A$, an isogeny. Find for each line $L$ a positive integer $m$ and endomorphism $v$ such that
$$
m\phi_L=\lambda v .
$$
Search using the test of fibrewise line bundle triviality for all arguments. Existence follows by inverting $\lambda$ rationally. Thus relations modulo $\operatorname{Pic}^0$ are integer linear algebra in the rational endomorphism algebra, since $\ker(L\mapsto\phi_L)=\operatorname{Pic}^0$. For a basis of those relations take lifts of the resulting classes through $\lambda$, using the same triviality test. Exact relations require that the combined point belong to $\ker\lambda$, a computable finite group. Apply the point procedure, including its finite kernel points in the list. This also provides a method to work with $\widehat A$ without requiring explicit projective equations for the dual.

## 4. The liftable subgroup lemma

Work over $F=\overline{\mathbb Q}$ or over a number field $F$ using the torsor oracle of Theorem B. Suppose $D,T_0$ are abelian varieties over $F$, $Z\subset D\times T_0$ a closed algebraic subgroup and $p_1,\ldots,p_l\in T_0(F)$. Then one can compute a basis of
$$
\{v\in\mathbb Z^l\mid \exists x\in D(F),\ (x,p(v))\in Z(F)\},
\qquad p(v)=\sum v_i p_i ,
\tag{4}
$$
and find witnesses for the basis.

Indeed let $J$ be the geometric projection of $Z$ onto $T_0$, a closed subgroup by properness. By Poincaré complete reducibility over the ground field there is an endomorphism of $T_0$ with image in $J^0$ and restriction to $J^0$ equal to $[m]$ for some positive $m$. Search for one by testing these identities. Subtracting it from $[m]$ gives an endomorphism $v_0$ with kernel identity component $J^0$. The condition $v_0(p(v))$ torsion is computed by §3. On the resulting lattice each basis image $p(v)$ has a positive multiple in $J^0$, found by enumeration. Checking the finitely many residue classes modulo these multiples gives the exact lattice with $p(v)\in J$.

There is an integer $b>0$ and a homomorphism $h:T_0\to D$ such that $(h(y),[b]y)\in Z$ for all $y\in J$. Indeed $Z^0\to J^0$ is onto and splits up to isogeny by complete reducibility. Precompose this splitting by the preceding map into $J^0$ and multiply by an exponent killing $J/J^0$. Take the first component. Such data can again be found by search.

Thus all $b$-multiples in the last lattice have rational lifts. For each remaining residue one must test a single fibre. Its geometric connected components are translates of the connected kernel, which is an abelian variety. In the geometric case every nonempty fibre works. In the number-field case compute the components by primary decomposition over the algebraic closure and keep only the Galois-invariant ones. They descend to torsors over $F$ under the connected kernel, with action by translation. The oracle decides each test. Successful points are found by enumeration over $F$. This proves the lemma.

## 5. Replacing the infinite translation group by a finite list

Let $M$ be the subgroup of the geometric Picard group generated by the pullbacks of the lists $L_i,W_i$ under **all** endomorphisms in $R$. This is an effectively presented finitely generated abelian group. In fact the function $u\mapsto u^*L$ on $R$ is quadratic with integral finite differences by the theorem of the cube. Its third mixed differences vanish for all arguments. Thus in additive basis coordinates for $R$ it has a formula with coefficients in the Picard group using $n_i$, $\binom{n_i}{2}$ and $n_i n_j$, obtained from values at the basis, twice the basis and sums of basis elements. This holds also for negative arguments by the difference recurrence. Compute all relations on these coefficients by §3. The group $M$ is preserved under pullback, and $M^0=M\cap\operatorname{Pic}^0$ is computable.

In (3), possible right sides of the first equation lie in $(M^0)^m$ whenever a solution exists. The right sides of the second belong to a known finitely generated subgroup since $R$ is a finite-rank lattice. Take generators of the product of these two groups. We need generators for the subgroup of right sides which lift, with lifts. Here is a detailed reduction to §4.

In the geometric case let $D=A$ and use $T_0=A^m$, choosing a lift through $\lambda$ of each component of each generator of the first group. Set $Z$ to be given by $\phi_{W_i}(x)=\lambda(y_i)$ on $D\times T_0$. It is a closed algebraic subgroup. Changing a chosen lift by an element of the kernel does not change the test.

In the number-field case choose a finite extension $K'/K$ containing the analogous lifts and put
$$
D=\operatorname{Res}_{K/k}A_K,\qquad
T_0=(\operatorname{Res}_{K'/k}A_{K'})^m
\times D^{|\operatorname{Gal}(K/k)|}.
$$
Use for the list $p_i$ the chosen lifted tuples and the generators of the second group. The first conditions on $Z$ are the same equalities as above evaluated over $K'$ on the image of $x$ by scalar extension. For the other coordinates impose $\sigma x-x=y_\sigma$ in the restriction of scalars. The automorphism $\sigma$ here is an actual $k$-morphism of the restriction of scalars since $A$ is over $k$. These are closed subgroup conditions over $k$, and on rational points they impose exactly the required equations. The restriction-of-scalars operations are effective. After Galois splitting take the product of conjugate projective embeddings and the Segre embedding, then descend by taking an invariant basis of the coordinate space under the semilinear permutation action. Ideals and graphs descend by linear algebra in finite generating degrees. Equality of the line classes defining $Z$ is tested as in §3, giving closed sets by taking the closure of the resulting constructible locus, already closed by the homomorphism description.

Apply the lemma. Include the finitely many resulting translations in a subgroup $\Gamma$ of the available points of $A$, adjoining $a_\sigma,b_\sigma$ in the number-field case, and closing under $R$ and the Galois action. This remains finitely generated, since $R$ is additively finitely generated, the Galois group is finite and the actions commute.

The restriction $x\in\Gamma$ loses no solution in (3). For a successful $u$, the tuple on the right is a combination of the chosen generators with a lift. Express that combination in the basis of (4). The corresponding combination of the chosen witnesses gives a replacement $x$ with exactly the same left sides. In particular one does not need generators for all rational points of an abelian variety.

## 6. The final orbit

Enlarge $M$ to $M'$ by the classes $\phi_L(z)$ for generators $L$ of $M$ and $z$ of $\Gamma$. Include also all pullbacks of these new classes under elements of $R$, effective by §3 and the same finite-difference formula. Translations by $\Gamma$ preserve $M'$ because they act trivially on $\operatorname{Pic}^0$. Pullback by a unit $u$ also preserves it, by
$$
u^*\phi_L(z)=\phi_{u^*L}(u^{-1}z).
$$
Represent $\Gamma$ by an equivariant surjection from a finite free left $R$-module $\Lambda=R^b$ using a list of generators. Thus
$$
R^\times\ltimes\Lambda
$$
maps onto the affine group of all the candidates retained, using $z\mapsto uz+x$ with $x$ the image of the translation variable. This covering group avoids any torsion in the translation lattice. It is exactly the integral points of the explicit rational group $R_\mathbb Q^\times\ltimes\Lambda_\mathbb Q$. Use block matrices consisting of the regular representation of $u$, its action on $\Lambda$ and the affine translation column ending with a one.

Use the orbit of the tuple $(L_i,a_\sigma,1)$ in
$$
(M')^m\oplus\Gamma^{|\operatorname{Gal}(K/k)|}\oplus\mathbb Z
$$
with the middle part omitted geometrically. The action pushes line bundles forward by $f$ and sends a descent entry $a_\sigma$ to $u a_\sigma+(x-\sigma x)c$ where $c$ is the last coordinate, which is preserved. This is an additive action by automorphisms by the affine composition law. Transport to $(W_i,b_\sigma,1)$ is precisely (3).

After tensoring this module of tuples with $\mathbb Q$ the action extends to an explicit rational representation of the indicated algebraic group. Here is a check that avoids any assumption of Zariski density of the unit group. Pullbacks on $M'$ by integral **endomorphisms** have polynomial coordinates modulo torsion by the cube formula. Translation pullback adds $\phi_L(x)$, linear in the translation variable. These pullbacks for arbitrary integral affine maps preserve $M'$, and satisfy the contravariant composition law there. Their polynomial composition identities extend from the full integer lattice to all rational parameters. On the group of units take inverse pullback, which is a rational representation. The descent action similarly extends by linearity, since the action of $R$ on $\Gamma$ commutes with Galois. All matrix entries are computable in the presentations above.

Apply arithmetic orbit decision to the two rationalized tuples. If successful take a transporter and compute generators of the arithmetic stabilizer of the rationalized target. Indeed its defining conditions are additional rational equations, and its integral points are exactly the required stabilizer. This group acts on the **finite** set of integral tuples with this rational image, a coset of the torsion subgroup. Compute the orbit on that finite set from the generators using actual pullbacks. This decides exact transport, including torsion. The tests cover the finitely many permutations of §2, proving Theorem A and the upper reduction in Theorem B. A zero-dimensional base just gives products of projective spaces and needs no arithmetic. Isomorphism over $\mathbb C$ of varieties over $\overline{\mathbb Q}$ descends in the sense of existence by finite presentation of the two inverse maps and specialization, or by the Isom scheme locally of finite type.

## 7. Arithmetic sharpness

For a torsor $T$ under $A$ over $k$, compare $T\times\mathbb P^1$ and $A\times\mathbb P^1$. A rational point of $T$ trivializes it. In the other direction an isomorphism supplies a rational point by evaluation. This proves the lower reduction, even with a trivial vector bundle and a geometrically isomorphic pair.

Finally suppose the bases are powers of the specified non-CM elliptic curve $E$ with origins, and the line splittings are over $k$. There are no descent entries and $K=k$. The only step requiring an oracle was the test of rational liftability in §4. Using the principal polarization of $E$, the map
$$
x\longmapsto (\phi_{W_i}(x))_i
$$
is an integral matrix between powers of $E$, since $\operatorname{End}(E)=\mathbb Z$. It is computable as in §3, now with an actual isomorphism $\lambda$ given by the product principal polarization. The right-side generators in $(M^0)^m$ correspond to $k$-points, recovered by the same identification. Put the matrix in Smith form. Zero rows impose exact point relations, computable by §3. A nonzero diagonal coefficient $d$ requires membership in $dE(k)$. On the remaining exponent lattice this depends only on residues modulo $|d|$, and on any one residue it is a finite division-point test over $k$. This computes (4) and lifts of its generators unconditionally. Thus Theorem B holds in full.

For the containment families one may therefore decide isomorphism without testing any instance of the encoded Diophantine relation, even when translations, changes of basis in the full power of $E$ and permutations of coincident summands are permitted. In this setting the transition from an embedding to an isomorphism changes the decision problem fundamentally.
