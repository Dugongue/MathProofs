# Canonical characters and signed sums of bielliptic surfaces

Work over the complex numbers in the [monoid ring of maximal rationally connected bases](../MRCOperations/README.md). Suppose the top dimensional part of the input is a nonzero sum $\sum c_i e_{S_i}$ of distinct minimal bielliptic surfaces with integer coefficients. For each such surface use the following data.

* Its type in the seven-type classification.
* The isomorphism class of the pointed elliptic curve $(\operatorname{Pic}^0 E,L)$, with $E=\operatorname{Alb}(S)$ and $L$ the unique line bundle in $\operatorname{Pic}^0 E$ whose pullback is $K_S$. Isomorphisms here are group isomorphisms preserving the extra point.
* The isogeny class of the elliptic fibre $F$ of the Albanese map.

**Theorem.** If the coefficients have nonzero sum at some common value of these three data, the input freely generates a normalized pre-lambda subring. The assertion persists under lifting through a homomorphism respecting the operations.

In particular any occurrence of a surface of canonical order greater than two suffices, with no sign restriction. For canonical order two the test leaves open cancellations among surfaces with the same type and pointed base and isogenous fibres. The distinction between isogeny and isomorphism in the third datum matters.

We use the [classification and torsion table, Table 1 and §2](https://ems.press/content/serial-article-files/26651). Write $S=(A\times F)/D$ with $D$ a group of translations of $A$ acting faithfully by automorphisms of $F$, and $E=A/D$. The action on a volume form is the character on a differential of $F$. Descent from $A\to E$ therefore gives the asserted line bundle $L$, with uniqueness by Albanese duality. Its order is the canonical order $r$. The two integers $r$ and $t=|\operatorname{tors}H_1(S,\mathbb Z)|$ distinguish the seven types by the table and universal coefficients. For each $r$ there are at most two possible values of $t$.

## 1. Recovering marked factors in a product

Use the [forest basis](../FreeSymmetricOperations/README.md). At maximum expanded weight $N$ of a relation, retain dimension $2N$ so only the bielliptic terms occur. Expand the total symmetric series on sums by multiplication, allowing negative integer powers. At a node of order $m$ a single positive part contributes one repeated presentation with its original coefficient. A split uses several positive parts totalling $m$. By the [torsion surface comparison, §§1–4](../TorsionSurfaceOperations/README.md) each resulting presentation is birational to
$$
 Y/G,\qquad Y=\prod_i H_{a_i}(S_i),\qquad H_a(S)=\operatorname{Hilb}^a(S),
$$
with indices now denoting occurrences. A letter is a part at a node directly over one input or a bare input of weight one. All remaining repetitions act by the permutation group $G$. The argument works with distinct surfaces on different letters, choosing identical covers on repeated copies. These quotients are terminal with torsion canonical class, hence retain full dimension.

We give details of the comparison needed for the markings. In a birational comparison of two quotients take the Galois compositum of the fields of the ordered products of splitting covers, with group $J$. On either side $J$ surjects onto the product of the individual deck groups extended by $G$. The common cover extends étale over each smooth splitting product by purity, and the two smooth models agree in codimension one. Their one-forms $V$ and the tangent projectors of their simply connected nonflat factors are identified equivariantly. Each $a>1$ letter has a unique such projector, of rank $2a-1$, and one descending one-form. A bare letter has two one-forms on its canonical abelian cover, one descending and the other carrying the nontrivial canonical character.

The common fixed space $V_0$ of all elements of $J$ fixing the projectors individually and having difference from the identity of rank one on $V$ is the span of the descending forms. Indeed a nontrivial permutation of bare letters moves both descending and extra lines, and independent deck elements remove every extra line. Thus $V_0$ is the full permutation representation on letters. Its kernel $J_0$ cuts out precisely the field of $Y$, recovering $Y$ birationally with its $G$-action.

On restriction to $J_0$ the extra lines in $V/V_0$ have pairwise distinct nontrivial characters by independence of the deck groups. Their characters identify the bare letters as a $G$-set, since conjugation permutes their character spaces. For every higher letter take the line of top forms on its nonflat factor. It is intrinsic on the common cover by the associated tangent projector, taking the top exterior power of the projected cotangent bundle and then global sections. Its $J_0$-character is the character on the whole letter's volume because the remaining one-form descends. These lines and characters are also matched equivariantly. Use pullback conventions consistently on both sides, or invert every character together.

These identifications match the individual canonical line bundles pulled back to $Y$. Indeed the trivializations on the common cover transform by the indicated characters and descend on the common open under $J_0$. Line bundles on the smooth ordered products are determined on this open with complement of codimension at least two. For $H_a(S)$ the canonical bundle equals the pullback of $L$ by the Albanese sum map to $E$. On the distinct-points open this follows by taking the product of the volume forms, with even surface dimension giving no permutation sign, and using the sum law for $\operatorname{Pic}^0$. The two bundles are torsion. Their difference is supported on the irreducible Hilbert–Chow exceptional divisor for $a>1$, which has infinite order by intersection with an ample complete intersection curve. For $a=1$ the identity is immediate. The Albanese assertion follows by pulling back maps to abelian varieties to $S^a$, where symmetry forces the sum of identical coordinate maps up to translation.

We have recovered the individual points $L_i$ in $\operatorname{Pic}^0(Y)$ inserted in their own coordinates, with their orbits and weights. In particular one may select only presentations with every $r_i$ equal to a chosen $r$. Also
$$
 |\operatorname{tors}H_1(Y,\mathbb Z)|=\prod_i t_i
$$
by [Beauville's fundamental group formula, recalled in §3](https://onlinelibrary.wiley.com/doi/10.1002/mana.70186) for $a\ge2$, and trivially for $a=1$. The left side is birationally invariant for smooth projective varieties. Since there are at most two possibilities at fixed $r$, requiring the product to be a chosen value raised to the number of letters selects exactly the presentations entirely of that type.

## 2. Detecting the fibre up to isogeny

For $r>2$ the fibre has an automorphism fixing the origin of order three, four or six after translating a fixed point to zero, so its isomorphism class is determined by $r$. Let $r=2$. We show that the isogeny class of $F$ is determined individually for each matched letter, even after multiplication by other letters.

For a smooth projective variety use the series $\sum_d [H^d(-,\mathbb Q)]z^d$ in the Grothendieck ring of polarizable rational Hodge structures. The ordered product and its individual étale double covers defined by the marks of §1 are birationally matched. These are smooth projective varieties with torsion canonical class. They are $K$-equivalent because a nowhere vanishing common pluricanonical generator agrees up to scalar on the common open and hence has identical divisor on a common resolution. They have the same graded rational Hodge structures by [the Hodge realization of motivic integration, Theorem 1.7](https://arxiv.org/pdf/1711.02015#page=3).

Divide the difference between the series of an individual double cover and of the ordered product by the series of the ordered product. This formal division is valid because the constant term of the denominator is one. By Künneth the result is
$$
 R_a(z)=P_a^-(z)/P_a^+(z),
$$
the ratio of the anti-invariant cohomology series of the canonical cover of that letter to its ordinary cohomology series downstairs. Thus other letters disappear entirely.

Put $U=H^1(E,\mathbb Q)$, $W=H^1(F,\mathbb Q)$ and $T=\mathbb Q(-1)$, writing products for tensor products. The canonical double cover of $S$ is isogenous to $A\times F$ with involution acting as $+1$ on $U$ and $-1$ on $W$. Hence the twisted cohomology for the sign local system starts with $W$ in degree one and $UW$ in degree two. The ordinary series starts with $1+Uz$.

Use [Nieper-Wißkirchen, Theorem 1.2 and Remark 2.7](https://ems.press/content/serial-article-files/26068). The sign system induced on the Hilbert scheme is the one in §1 by the sum description. In the graded symmetric algebra for $P_a^-$, a part $j$ contributes the cohomology of $S$ twisted by the $j$-th power of the sign system, shifted up by $2(j-1)$ and tensored with $T^{j-1}$. The formula respects rational Hodge structures here because the sign projector is rational and the creation correspondences are algebraic with rational coefficients on these systems. Repeated parts take graded symmetric powers, so odd classes anticommute.

Every part contributes degree at least its size. Only sizes one and two can contribute within one of that minimum, since odd $j\ge3$ starts at $2j-1$ and even $j\ge4$ at $2j-2$. At the minimum a singleton contributes $W$ and a doubleton $T$. At most two singletons can occur there since $\dim W=2$. Consequently for odd $a=2k+1$ the coefficient of $z^a$ in $R_a$ is $WT^k$, determining $F$ up to isogeny.

For even $a=2k$ the leading numerator coefficient is $2T^k$, from zero and two singletons. At degree $a+1$ the coefficient is
$$
 (1+\mathbf1_{k\ge2})UT^k+UW^{\otimes2}T^{k-1}.
$$
The first term changes one doubleton to its next degree where available. The second changes one singleton to $UW$, paired with the remaining $W$. Four or more singletons would require at least three minimum-degree singleton entries and vanish. Since $P_a^+=1+Uz+\cdots$, division gives
$$
 [z^{a+1}]R_a=
 \begin{cases}
 U\operatorname{Sym}^2 W & k=1,\\
 UW^{\otimes2}T^{k-1} & k\ge2 .
 \end{cases}
$$
Here $\bigwedge^2 W=T$.

These expressions determine the isogeny class of $F$ even with $E$ unknown. We include the group argument. For a finite set of pairwise nonisogenous complex elliptic curves the connected Hodge group of their first cohomologies is the product of the individual groups. Indeed take the smallest rational algebraic group containing the simultaneous Hodge circle. It is connected and reductive by polarizability, and projects onto each individual group. The individual groups lie in $\operatorname{SL}_2$ by polarization. A connected reductive subgroup containing the Hodge circle is either the full group or a torus, the latter exactly for complex multiplication by the endomorphism centralizer description. Here Hodge morphisms of first cohomology are precisely rational homomorphisms up to contravariance by the complex lattice description. In the torus case the group is the norm-one torus of the imaginary quadratic field.

A semisimple Lie subalgebra projecting onto each simple $\mathfrak{sl}_2$ factor is a sum of simple ideals, each mapping isomorphically onto the factors it meets. An ideal serving two factors would identify their standard modules, since a split $\mathfrak{sl}_2$ has a unique two-dimensional irreducible rational representation. The connected center acts trivially on these factors. This would give a Hodge isomorphism and hence an isogeny. The torus factors have pairwise distinct quadratic Galois characters on rational character spaces, since curves with the same imaginary quadratic field are isogenous. A subtorus projecting onto all of them must therefore be the full product. This proves the group assertion.

Apply it to representatives of the isogeny classes occurring on both sides of the comparison. Restrict to a complex maximal torus of each individual factor, with exponents $1,-1$ on its first cohomology. Tate twists have exponent zero. In either even formula exactly the factor of $W$ has maximum exponent at least two, including when $U$ belongs to that same factor. Equality in the Hodge ring preserves these weights by semisimplicity and the defining property of the Hodge group. This proves the claimed detection.

## 3. The signed coefficient

Fix the type and fibre isogeny class from a nonzero aggregate in the theorem. Sections 1–2 select exactly presentations entirely from this subsum. In a forest minimize $\dim V$ and then maximize $|G|$. The first condition forces all nodes directly above a single input to be unsplit, because one higher letter costs one dimension and a bare letter costs two. For higher nodes of order $m$, splitting into parts $j_h$ changes the maximum order from $M^m m!$ to $M^m\prod j_h!$ for maximum child order $M$ at minimal dimension. Higher repetitions act faithfully on blocks. Thus exactly the entirely unsplit presentations attain both extrema.

The recovered permutation action on letters with their weights determines the original forest on these presentations. Expand each weight-$a$ letter by an independent symmetric group on $a$ symbols, permuted in blocks by $G$. This recovers the ordinary forest action, hence the forest by the [cycle-index theorem](../CycleIndexForests/README.md).

The fixed connected Albanese of the ordered product is the product of diagonals, one per $G$-orbit. Restricting an individual mark from each orbit to this fixed variety gives exactly one inserted copy of its point $L$, without multiplying it by the orbit length. Thus we recover an element of the commutative monoid of abelian varieties with an unordered list of points, up to group isomorphism preserving the list. The product concatenates lists by coordinate inclusions. Use the dual of the fixed Albanese as the marked abelian variety.

In this monoid distinct pointed elliptic curves cannot have equal powers in two consecutive degrees $n,n+1$. For the underlying curves this follows from the elliptic lattice argument in [signed elliptic operations, §6](../SignedEllipticOperations/README.md). Identify the elliptic curves and write $O$ for their common commutative endomorphism ring and $p,q$ for their marks. Reorder the target coordinates to match the marks. The two matrices over $O$ have off-diagonal entries killing $p$ and diagonal entries sending $p$ to $q$. Their inverses show that $p,q$ have the same annihilator $I$. Modulo $I$ the matrices are scalar with the same scalar $u$, a unit. The ratio of the larger determinant to the smaller is a unit of $O$ reducing to $u$, so it carries $p$ to $q$ as required.

It follows that any nonzero signed sum $b$ of singleton pointed elliptic classes has every positive power nonzero in the integral monoid ring. For completeness, the divisors of positive powers of $x$ form a submonoid $D_x$ whose indicator is multiplicative. If $D_x\ne D_y$ one such indicator separates the two elements. If they agree and $x,y$ have equal images in its group completion, then $xu=yu$ for some common divisor $u$ of powers of both. Multiplying by complements gives $x^{h+1}=x^hy$ and $xy^l=y^{l+1}$, forcing equal powers in all degrees above $h+l$ by replacing one factor at a time. This is impossible for distinct singleton classes. A complex multiplicative character of the group completion therefore separates them, by extending a character from the cyclic subgroup of their ratio using divisibility of $\mathbb C^\times$. Extend by zero outside the submonoid. On a finite set the linear span of separating multiplicative characters contains every function by interpolation, so some character evaluates $b$ nontrivially and does the same for all powers.

Take $b$ to be the selected subsum mapped to the pointed elliptic classes. It is nonzero by hypothesis. Mapping the extremal terms additively to the marked monoid ring gives exactly $b^k$, with $k$ the number of input occurrences before repetition. Indeed these occurrences correspond to the orbits and the coefficient of a repeated choice enters once. Consequently some extremal basis class survives. At largest weight in a relation take the global least dimension of forms and then greatest group order there. Each contribution at those bounds is extremal for its own forest. The disjointness of the recovered forests and the nonvanishing just proved exclude any relation.

## 4. Canonical orders greater than two

We justify the stronger assertion in this range. The line bundle $L$ specifies the finite unitary character of the lattice $\Lambda=\pi_1(E)$ on fibre differentials, up to the fixed inverse convention for descent. This follows from the Kummer sequence since constants have roots. Write the character as $\chi$. The translation covering $A\to E$ corresponds to a sublattice $\Lambda_0$ of $\ker\chi$ containing $r\Lambda$, since the groups in the classification have exponent $r$. Its index in $\ker\chi$ is $|D|/r$. The quotient $\ker\chi/r\Lambda$ is cyclic of order $r$ by primitivity of the surjection onto the cyclic group of order $r$. Thus $\Lambda_0$ is unique for the specified type.

In $D=\Lambda/\Lambda_0$ choose a lift of a generator of the character image. It has order $r$ and splits off the cyclic kernel of order $|D|/r$. Translate the origin of $F$ so this lift fixes zero, possible because its linear part differs from one. Its action is now determined by the differential. The kernel acts faithfully by translations fixed by that linear part. For orders four and three the fixed groups have orders two and three respectively, by the norms of $1-i$ and $1-\zeta_3$. For order six the fixed group is trivial. Hence every possible faithful kernel action is unique up to the automorphism $-1$ of $F$. This determines the entire quotient surface. Distinct surfaces of the same type with $r>2$ therefore have distinct pointed bases, proving the assertion.
