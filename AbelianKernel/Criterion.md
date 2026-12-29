# A central-kernel criterion for realization by abelian varieties

[ProofAtlas 27](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) asks for a smooth projective realization of an irreducible geometric Galois representation, allowing any Tate twist. We isolate exactly which representations can be realized using **abelian varieties**, conditional on the arithmetic statements in Section 1. The test is on the simply connected cover of connected algebraic monodromy. It applies to arbitrarily high weights and arbitrary tensor degrees.

Work over a number field $K$ with coefficients $\overline{\mathbf Q}_\ell$. Geometric here means continuous, unramified outside a finite set and de Rham at all places above $\ell$. Number Hodge–Tate weights by the indices of the de Rham filtration, so $\mathbf Q_\ell(1)$ has weight $-1$. Let $V$ be irreducible geometric. Pass to a finite extension $F/K$ over which its algebraic monodromy group $H$ is connected. Thus $H$ is the identity component of the Zariski closure of the original image in $\operatorname{GL}(V)$. It is reductive. Indeed the connected unipotent radical is normal in the full closure and has a nonzero fixed space, hence acts trivially by irreducibility. Write
$$
S=\prod_i S_i\longrightarrow H^{\mathrm{der}},\qquad Z=\ker(S\to H^{\mathrm{der}})
$$
for the simply connected semisimple cover, with simple factors $S_i$. Its center is finite. Passing to larger finite extensions retains $H$.

Every irreducible algebraic representation $U$ of a factor $S_i$ gives a projective representation of $H$ by
$$
H\longrightarrow H^{\mathrm{ad}}\longrightarrow S_i^{\mathrm{ad}}
 \longrightarrow \operatorname{PGL}(U).
$$
The last arrow exists since the center acts by scalars. Call $U$ admissible for this test if the associated linear representation on $\operatorname{End}(U)$ has Hodge–Tate weights only in $\{-1,0,1\}$ at every embedding. This is unchanged on further finite extension. These endomorphism representations are geometric since every representation of $H$ is a subquotient of sums of tensor products of $V$ and $V^\vee$.

**Theorem.** Under the arithmetic inputs of Section 1 the following are equivalent.

1. $V$ occurs in $H^j_{\mathrm{et}}(A_{\overline K},\overline{\mathbf Q}_\ell)(m)$ for some abelian variety $A/K$, $j\ge0$ and $m\in\mathbf Z$.
2. There are finitely many admissible representations $U_a$, each extended trivially over the other simple factors, such that
$$
\bigcap_a\ker(S\to\operatorname{GL}(U_a))\ \subseteq\ Z .
\tag{1}
$$

Occurrence can mean subquotient or direct summand here. The implication from 1 to 2 is unconditional. For example, if the simple factors are all of type $A$, $B$ or $C$, it suffices that the adjoint representation on $\operatorname{Lie}(H^{\mathrm{der}})$ have Hodge–Tate weights in $\{-1,0,1\}$. Section 6 also treats type $D$ and explains the role of (1). The general smooth projective case of problem 27 remains open in this argument.

## 1. Arithmetic hypotheses and standard inputs

We use the following statements over finite extensions of $K$.

* For an irreducible geometric representation there is a common integer $w$ such that the multiset $D_\tau$ of labeled Hodge–Tate weights satisfies
$$
D_{c\tau}=w-D_\tau
\tag{2}
$$
for every embedding $\tau$ into the algebraic numbers and every complex conjugation $c$ on them. Fix an identification of the algebraic numbers with their image in $\overline{\mathbf Q}_\ell$ to label the weights.
* An irreducible geometric representation with all labeled weights in $\{0,1\}$ occurs in the first cohomology of an abelian variety, or has finite image after a Tate twist.

The first is the symmetry in [IsGeometricTrace.symmetric](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Automorphy/Weights/HodgeSymmetry.lean) as passed to irreducible geometric representations by [descend_of_isComplete](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Automorphy/Weights/GeometricTraces.lean) and [hodgeTateWeightsDescend](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Automorphy/Weights/Main.lean). The quantifier over complex embeddings matters. The second is the classical reading of FontaineMazurWeightsZeroOne at lines 29367–29370 and 37686–37690 of the [statement file](https://math.mit.edu/~drew/gln/challenge/Challenge.lean), using duality of the Tate module and first cohomology. See the [weight-one assembly](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Motives/AbelianVarieties/ClassicalResults/GaloisRepresentations/WeightOneSystems/Main.lean) for its upstream hypotheses. We take these two classical statements as assumptions. The arithmetic twists of lines 31250–31257, by themselves, only supply information about Frobenius polynomials.

For the general framework of geometric central lifts see [Conrad, Section 6 and Appendix B](https://math.stanford.edu/~conrad/papers/locchar.pdf), [Patrikis, Variations on a theorem of Tate](https://arxiv.org/abs/1207.6724) and [Generalized Kuga–Satake theory](https://arxiv.org/abs/1604.05821). We detail the lift needed here. We use standard de Rham comparison for smooth proper varieties, stability of de Rham representations under tensor operations and subquotients, and the Tate–Sen facts $\mathbf C_\ell^{G_L}=L$ and $\mathbf C_\ell(j)^{G_L}=0$ for $j\ne0$ over a finite extension $L/\mathbf Q_\ell$.

All representations involved can be handled over finite coefficient extensions. Indeed the inverse images in a profinite source of the general linear groups over the countably many finite extensions of $\mathbf Q_\ell$ are closed subgroups covering the source. There are only finitely many extensions of each degree up to isomorphism, and finitely many embeddings of each. Baire's theorem makes one subgroup open and finitely many coset representatives finish the argument.

## 2. Characters and their weights

An integer profile $(a_\tau)$ on the embeddings of $F$ with
$$
a_\tau+a_{c\tau}=w\qquad\text{for every complex conjugation }c
\tag{3}
$$
is realized by a geometric character. Indeed on units of $F$ the product $\prod_\tau \tau(u)^{a_\tau}$ is an algebraic unit with absolute value one at every archimedean place. For that place use its associated conjugation and (3) to compute the squared absolute value as $|N_{F/\mathbf Q}(u)|^w$. The values are roots of unity and lie in a fixed number field. Hence on a sufficiently small open subgroup of the local units at $\ell$ the corresponding product character kills the closure of global units intersected with that subgroup.

Use arithmetic reciprocity, under which the cyclotomic character on local units is the inverse norm. Global class field theory identifies the local units modulo the closure of global units with an open subgroup in the abelian quotient unramified away from $\ell$ with the real places split, since the remaining class group is finite. Thus the character on the small subgroup descends and extends to the full quotient by adjoining roots of finitely many values. This extension is continuous because its restriction to an open subgroup is continuous. It is locally algebraic at $\ell$, hence de Rham with the specified labeled weights by the local character theorem, or by the Lubin–Tate characters in Conrad's Appendix B.

After adjoining an imaginary quadratic field we can decompose every geometric character satisfying (2) into tensor products of characters of weights in $\{0,1\}$, a Tate twist and a finite order character. To see this, add a common integer to make the weights nonnegative. Write $w'$ for the resulting common pair sum. The subgroup generated by products of two complex conjugations preserves the weights. Its orbits on embeddings occur in pairs interchanged by any complex conjugation. They are distinct since the subgroup fixes the imaginary quadratic field pointwise. For a pair with weights $a,w'-a$ choose $a$ out of $w'$ slots to have weight one on the first orbit and zero on the second, and interchange these assignments in the other slots. Doing this on every pair gives $w'$ profiles satisfying (3) with sum one.

Realize each such profile as above. The quotient after undoing the common Tate shift has zero labeled weights. A geometric character of weight zero at all embeddings is finite order. Its inertia image at $\ell$ is finite by local algebraicity, and away from $\ell$ finite by local class field theory and the existence of a torsion-free open pro-$\ell$ subgroup of the coefficient units. Now use finite ramification and finiteness of the ideal class group. By the second arithmetic hypothesis these characters are generated by first cohomologies, finite order representations and Tate twists.

## 3. Recovering the determinant weights from the projective representation

Fix an admissible $U$ of dimension $n$. Its projective representation of $G_F$ is denoted by $\bar R$. Enlarge $F$ to contain $\sqrt{-1}$. Alongside $\operatorname{End}(U)$ use
$$
T=\operatorname{Sym}^n U\otimes(\det U)^{-1}.
$$
This too is a representation of $\operatorname{PGL}(U)$, since scalar matrices act trivially. Its pullback is geometric. Every irreducible summand as an $H$-representation has trivial determinant because it factors through $H^{\mathrm{ad}}$, which is semisimple. Its weights therefore sum to zero at every label. In (2) this forces $w=0$ by summing over the weights, so $D_{c\tau}(T)=-D_\tau(T)$.

We give the local comparison explicitly. Fix a label and a sufficiently large finite local extension $L$ at the associated place above $\ell$. We work in one coefficient component of $B_{\mathrm{dR}}$ with the chosen embedding of the coefficients, enlarging $L$ to contain their images. Varying the label and coefficient embedding covers all components. Write $B=B_{\mathrm{dR}}$, $B^+=B_{\mathrm{dR}}^+$, and use the valuation with $v(t)=1$ for the cyclotomic period $t$.

For a de Rham representation the elementary divisor exponents over $B^+$ of a matrix of invariant comparison columns equal the filtration indices with multiplicity. Indeed choose an invariant basis adapted to the filtration, with indices $h_i$. The columns divided by $t^{h_i}$ have independent residues over $\mathbf C_\ell$. In a minimal dependence the ratios of coefficients transform by the corresponding differences of cyclotomic powers. Tate–Sen forces the indices to be equal and the ratios in $L$, contradicting independence in the graded piece. Thus the divided columns give an invertible integral matrix. Changing the invariant basis has no effect since invertible constant matrices are integral with integral inverses.

The invariant algebra of the de Rham representation $\operatorname{End}(U)$ becomes $M_n(B)$ over $B$. It is central simple and splits over a further finite extension of $L$. After this extension its comparison isomorphism is conjugation by a matrix $P\in\operatorname{GL}_n(B)$, since all automorphisms of a matrix algebra over a field fixing its scalars are inner. Equivalently for each local Galois element $g$ and any matrix lift $R_g$ of $\bar R(g)$,
$$
R_g\,g(P)=a_g P\qquad (a_g\in B^\times).
\tag{4}
$$
The equality follows because conjugation by the left and right sides agrees on matrix units. Denote the elementary divisor exponents of $P$ by $\lambda_1,\ldots,\lambda_n$.

The exponents on endomorphisms are all $\lambda_i-\lambda_j$, by applying conjugation to an elementary divisor decomposition. The previous comparison and admissibility show $\max\lambda_i-\min\lambda_i\le1$. On $T$ the matrix $T(P)$ also has invariant columns by (4), since the scalar cancels. Its exponents are
$$
\sum_i b_i\lambda_i-\sum_i\lambda_i,\qquad b_i\ge0,\quad \sum_i b_i=n .
$$
Consequently either every weight on $T$ is zero or its minimum and maximum are $-r_\tau,n-r_\tau$, where $0<r_\tau<n$ is the number of occurrences of the higher exponent on $P$. This reads the orientation of the two adjacent exponents from a linear representation. The endomorphism weights alone need not distinguish the two possible orientations.

The symmetry of $T$ gives $r_{c\tau}=n-r_\tau$ wherever its weights are nonzero. The remaining labels are preserved as a set under every complex conjugation. On them let $r_\tau$ be $0$ or $n$ according to which value $\tau$ takes on the chosen square root of $-1$. This gives the same sum rule at all labels. We have obtained
$$
r_\tau+r_{c\tau}=n,\qquad
\sum_i\lambda_i\equiv r_\tau\pmod n .
\tag{5}
$$
In the case of equal exponents the congruence follows because their sum is a multiple of $n$.

## 4. A geometric lift with weights zero and one

Take the geometric character $\chi$ of weights $r_\tau$ from Section 2. The central isogeny
$$
\operatorname{GL}_n\longrightarrow \operatorname{PGL}_n\times\mathbf G_m,\qquad
g\longmapsto ([g],\det g)
$$
admits an inverse on sufficiently small open subgroups of the local coefficient groups. Indeed the differential is invertible over the characteristic-zero coefficient field. The local analytic inverse function theorem gives an identity neighborhood of injectivity, and a sufficiently small compact open subgroup inside it maps isomorphically onto an open subgroup. Restrict $(\bar R,\chi)$ to the preimage of this last subgroup, corresponding to a finite extension. The inverse then gives a continuous lift $R$ with determinant $\chi$. It is unramified outside a finite set. This construction uses a single prime $\ell$.

Return to a local component as in Section 3, with $R_g=R(g)$. Write $\det P=bD$ in determinant coordinates, with $D$ a nonzero invariant column for $\chi$. Then
$$
a_g^n=g(b)/b,\qquad v(b)=\sum_i\lambda_i-r_\tau\in n\mathbf Z.
$$
The first equality follows by taking determinants in (4). The valuation uses (5) and $v(D)=r_\tau$. Since $B^+$ is a complete discrete valuation ring of residue field $\mathbf C_\ell$ of characteristic zero, $b$ has an $n$-th root $b_0$ in $B$ by Hensel's lemma. The columns of $P/b_0$ now transform by a continuous character with values in $\mu_n$, since the $n$-th power of the scalar cocycle is one. Enlarge the local field to contain $\mu_n$ before making this assertion, so that the action on those roots is trivial. A final finite local extension makes the columns invariant.

Their exponents are $\lambda_i-(\sum_j\lambda_j-r_\tau)/n$. They are zero and one with multiplicities $n-r_\tau,r_\tau$, also when all are equal. Finite Galois descent of the invariant comparison space gives de Rhamness over the original local field of definition of $R$, with the same labeled weights. Indeed after making the auxiliary extension Galois, its invariant basis space has the usual semilinear descent action, and the filtration descends too. This checks every coefficient component.

The lift is irreducible. A stable subspace would be stable under the projective image and its Zariski closure, hence under the simple factor acting through $U$. The second hypothesis therefore places $R$ in the category generated by first cohomologies, Tate twists and finite order representations.

## 5. The central kernel and descent to the original field

Assume (1). Make the lifts of Section 4 simultaneously by passing to a common finite extension. Take the connected joint algebraic monodromy $J$ of $V$ and these lifts, passing to another finite extension if necessary. It maps onto $H$ with kernel contained in the product of the scalar tori of the lifts, by their projective definitions and Zariski density. In particular $J$ is reductive, since a unipotent radical would map trivially to $H$ and cannot live in a torus. Its derived group maps onto $H^{\mathrm{der}}$ by a central isogeny. Identify their simply connected covers with $S$.

On $S$ the lift indexed by $a$ is exactly $U_a$ up to basis. The projective actions agree and $S$ has no nontrivial characters. Adjoin to the lifts a basis of the character lattice of the torus $J/J^{\mathrm{der}}$. Their common kernel together with the lifts is inside $J^{\mathrm{der}}$, and its preimage in $S$ is precisely the left side of (1). Thus it acts trivially on $V$. This is the use of the central-kernel condition.

The added characters are geometric, being obtained from the faithful joint representation by tensor operations and subquotients. Section 2 applies to them. Consequently $V$ on the new base lies in the tensor category generated by first cohomologies, Tate twists and finite order representations. For the tensor generation step, a representation faithful on the relevant quotient realizes it as a closed linear subgroup. Matrix coefficients of that representation and its dual generate the coordinate algebra, since the inverse determinant is among their polynomials. Matrix coefficients of any other representation lie in the span of bounded products of these generators. Using the regular coaction embeds the other representation into a finite sum of such coefficient spaces, which are quotients of tensor powers. Reductivity in characteristic zero gives complete reducibility.

Kill the finitely many finite order factors by another finite extension $F'/K$. Every irreducible summand of the restriction of $V$ is now a summand of a tensor product of first cohomologies and a Tate twist. Duals are absorbed using polarizations. By Künneth such a summand $U$ occurs in $H^j(A)(m)$ for a product of abelian varieties $A/F'$. We may take $j>0$ by using the second cohomology of an elliptic curve and a compensating twist for a pure Tate factor.

Frobenius reciprocity gives a nonzero map
$$
V\ \longrightarrow\ \operatorname{Ind}_{G_{F'}}^{G_K} U ,
$$
injective by irreducibility. The induced cohomology is a direct summand of $H^j(\operatorname{Res}_{F'/K} A)(m)$ by the Künneth decomposition over $\overline K$, taking the degree $j$ component from one conjugate factor and degree zero from every other factor, summed over all choices. The Weil restriction is an abelian variety. This proves realization over $K$. Semisimplicity of first cohomology by Faltings, hence of all its tensor constructions by reductivity, makes occurrence equivalent to being a summand.

Conversely, suppose $V$ occurs in the stated cohomology. Use the connected monodromy $M$ of $H^1(A)$ together with the cyclotomic character after finite extension. It is reductive by Faltings, and maps onto $H$ by the exterior power description of abelian cohomology. On simply connected derived covers this map identifies a subproduct of the simple factors of $M_{\mathrm{sc}}$ with $S$, killing the remaining factors. This follows from the decomposition into simple ideals of the semisimple Lie algebras and the uniqueness of the simply connected covers.

Decompose $H^1(A)$ into irreducible constituents for $M$. Restricted to the simply connected cover each such constituent is a tensor product of simple-factor representations. Select the individual tensor factors on the subproduct $S$, omitting trivial ones. Their endomorphism representations are subrepresentations of $\operatorname{End}(H^1(A))$ by inserting identity matrices in the other factors. These inclusions respect $M$ because the connected center acts by scalars on each constituent. The endomorphism weights therefore lie in $\{-1,0,1\}$ by the Hodge weights of $H^1(A)$. Finally an element of $S$ killing all selected representations acts trivially on first cohomology and on the cyclotomic character. Its image in $H$ is trivial, so it belongs to $Z$. This proves (1) and necessity without either arithmetic hypothesis.

## 6. The test on simple factors

We give the root calculation so the test does not require searching over arbitrary representations. Each label gives a cocharacter of $H$ up to conjugacy. Indeed the associated graded de Rham functor on representations of $H$ at that label is an exact tensor functor to graded vector spaces. Forgetting the grading yields a fiber functor isomorphic to the usual one over the algebraically closed coefficient field, since the torsor of tensor isomorphisms for a linear algebraic group over such a field has a point. The grading action of $\mathbf G_m$ under that identification gives the cocharacter. Project to each adjoint simple factor and take a dominant representative $\mu$.

If all projected cocharacters on a factor are zero, any representation on it is admissible and a faithful finite family may be used. Otherwise an admissible nontrivial representation has injective differential on the simple Lie algebra. Since that Lie algebra lies in its endomorphisms, every root pairs with each $\mu$ in $\{-1,0,1\}$. Thus every nonzero $\mu$ is minuscule.

The highest weight $\lambda$ of an admissible nontrivial representation must also be minuscule. If $\langle\lambda,\gamma^\vee\rangle\ge2$ for some positive root $\gamma$, choose a Weyl element $w$ with $\langle w\gamma,\mu\rangle\ne0$ for a nonzero $\mu$. This is possible since the orbit spans the reflection representation. The weights $w\lambda$ and $w s_\gamma\lambda$ then differ by at least two on $\mu$. Here the pairings of individual weights with an adjoint cocharacter may be rational, but their differences are integral and are precisely the weights on endomorphisms.

For a dominant $\mu$ the required width is
$$
\langle\lambda-w_0\lambda,\mu\rangle
$$
with $w_0$ the longest Weyl element, since the two extremal weights give the maximum and minimum. Require this number to be at most one for every occurring $\mu$. We use the standard root data as in Bourbaki, *Groupes et algèbres de Lie*, Chapters IV–VI, Plates I–IX. The possible nodes for $\mu$ have coefficient one in the highest root, and for $\lambda$ coefficient one in the highest coroot. The following list assumes the adjoint weights have passed the test and at least one projected cocharacter is nonzero on the factor.

* In type $A_r$ the standard representation works and is faithful. Its weight differences are roots or zero.
* In type $B_r$ the only possible nonzero $\mu$ is $e_1$ in orthogonal coordinates. The spin weights $(\pm e_1\pm\cdots\pm e_r)/2$ have width one, and the spin representation is faithful since the nontrivial central element acts by $-1$.
* In type $C_r$ use the faithful standard representation with weights $\pm e_i$. The nonzero $\mu$ is $(e_1+\cdots+e_r)/2$, so the width is one.
* In type $D_r$, $r\ge5$, the three possible nodes are the vector node and the two spin nodes. The vector cocharacter is $e_1$ and the spin cocharacters are $(e_1+\cdots+e_{r-1}\pm e_r)/2$. If only the vector node occurs, both half-spin representations work and are jointly faithful. If only spin nodes occur, the vector representation is the only choice. Its order-two kernel must be contained in $Z$ as a subgroup supported on this factor. If both kinds of nodes occur, no choice works.
* In type $D_4$ take the representations at precisely the outer nodes that do not occur as cocharacters. Two such representations are jointly faithful. A single one requires its kernel to lie in $Z$, and no remaining node means failure.
* Types $E_6,E_7$ admit no choice. In $E_6$ the two minuscule weights are $\omega_1,\omega_6$ and the corresponding coweights occur at the same two nodes. For either weight the difference from its lowest weight is $\omega_1+\omega_6$. Its pairing at either node is $4/3+2/3=2$ by the inverse Cartan matrix. In $E_7$ the only node is 7, and the analogous pairing is $2(3/2)=3$. In types $E_8,F_4,G_2$ even a nonzero minuscule cocharacter is unavailable.

For the $D_r$ assertions, vector weights $\pm e_i$ have width two on the vector node and width one on the spin nodes. Half-spin weights are the half-signed sums with parity of the number of minus signs fixed. They have width one on the vector node. On a spin cocharacter one can match at least $r-1$ signs and then reverse four matching signs if $r\ge5$, giving width at least two. At $r=4$ the same-parity choice has width two and the opposite-parity choice width one. The two half-spin central characters generate the character group of the center, since the spin weights generate the weight lattice modulo the root lattice. At $r=4$ any two of the three nonzero classes do. This proves the list. Because the selected representations each use a single simple factor, (1) is exactly the requirement that each individual common kernel, supported on its factor, lie in $Z$.

Finally for an irreducible representation over a finite coefficient field extension of $\mathbf Q_\ell$ one may apply the sufficient test to any absolutely irreducible constituent after scalar extension. Scalar extension is semisimple here by separability in characteristic zero applied to the finite-dimensional image algebra acting irreducibly. A nonzero equivariant map into cohomology descends in the sense that the space of equivariant maps commutes with extension of coefficients. Indeed it is cut out by linear equations in a finite-dimensional space, finitely many of which suffice. Any nonzero map over the original coefficient field is injective. Thus the same variety and twist work with the coefficient convention of problem 27.

