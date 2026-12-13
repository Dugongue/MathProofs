# Rigid rank-metric codes with identical ideals of minors

## Theorem

Fix any finite field $k=\mathbb F_q$, an odd $r\ge3$ and a prime $d\ge11$ coprime to $q^r-1$. There are
$$
 q^{3dr^2}
$$
pairwise geometrically inequivalent linear codes in the space of $(11d+1)\times11rd$ matrices, each of dimension $rd$, with the following properties.

* Using the same label space $V$ for all the codes, each size $t$ gives exactly the same **linear span of the polynomial $t$-minors** in $\operatorname{Sym}^t(V^*)$. Hence all affine determinantal ideals agree, including their scheme structures.
* The column spaces of corresponding words agree over every extension field. In particular the label identifications are rank isometries after every scalar extension.
* Over $\mathbb F_{q^f}$ with $d\nmid f$, every nonzero word has full row rank. Over the splitting field $\mathbb F_{q^d}$ the smallest nonzero rank is 15.
* Despite the common rank data, no two codes become equivalent by invertible left and right multiplications even over an algebraic closure. Each stabilizer for these multiplications consists exactly of scalar pairs. Equivalence over $k$ to an arbitrary target, with simultaneous determinant constraints if desired, is decidable in deterministic polynomial time for fixed $q$.

The examples address matrix-code equivalence and the extension of linear isometries. See [Couvreur, Debris-Alazard and Gaborit](https://arxiv.org/abs/2011.04611), [Gorla and Salizzoni](https://arxiv.org/abs/2304.13341) and the tensor viewpoint of [Alfarano, Borello and Neri](https://arxiv.org/abs/2605.19691). Ambient linear rank isometries in this rectangular format have the left-right form by the classification recalled in Gorla and Salizzoni, Theorem 1.3. These maps thus fail to extend even though their ranks agree universally. This is separate from the rank-one generated examples.

## Modifying the construction

Use the notation and private rows of the appendix below. Set $s=\lfloor d/10\rfloor$. Each step $s,2s,3s$ generates $\mathbb Z/d$. In step-$s$ order the graph is still the third power of a cycle. All short-distance and degree-22 arguments there use only this graph, the invertibility of the endpoint maps and the private rows.

Choose $c\in\mathbb F_{q^r}$ of degree $r$ with nonzero trace. Such an element exists. Trace one has $q^{r-1}$ solutions and the union of proper subfields has size at most $\sum_{j=1}^{\lfloor r/3\rfloor}q^j<q^{r-1}$ since $r$ is odd. Write $C$ for multiplication by $c$ in a $k$-basis. Take $S=I+E_{12}$ and $D=SCS^{-1}$. Choose $\alpha$ of degree $d$ in $E=\mathbb F_{q^d}$. Use the endpoint matrices
$$
 H_{i,1}=C,\qquad H_{i,2}=\alpha^{q^i} D,\qquad H_{i,3}=C .
$$

Choose arbitrary parameters $T_1,T_2,T_3\in\operatorname{Mat}_r(E)$. On the input block of edge $e:i\to j=i+ms$ put the following two rows, displayed before transposing:
$$
 \text{own row}\quad x_i+H_{i,m}^{-1}x_j,\qquad
 \text{common row}\quad T_m^{[q^i]}x_i+N H_{i,m}^{-1}x_j.
$$
Brackets indicate entrywise powering and $N$ is the Jordan shift in the companion construction. The fixed nonscalar matrix on the head contribution will remove the scaling freedom on each edge. Frobenius compatibility gives the common rational coordinate spaces. Each label map is injective by the private rows.

## Identical polynomial minors

It suffices to work in split coordinates because equality of spans descends by linear algebra. Each own row is supported on its own input block. A $t$-minor involving the common row can be expanded along that row. Each term of the difference between two parameter choices is zero or a scalar multiple of a product
$$
 x_{i,a}\prod_{b\in B} \ell_b,
$$
where $B$ is a set of $t-1$ distinct own blocks and each $\ell_b$ is an entry of its own row. The factor $x_{i,a}$ comes from the varying tail contribution. We show each such product belongs to the span of the $t$-minors for **every** parameter choice.

If some private block at $i$ is absent from $B$, use its own row and column $a$ in addition to the chosen entries. The resulting minor is the product up to sign. Otherwise all eight private rows at $i$ occur and their entries give a degree-eight monomial in $x_i$. Together with $x_{i,a}$ we must realize a degree-nine monomial. The quadrics from Section 4 of the companion construction span every quadratic on this vertex. For a term involving $J_l$, use two columns of private block $l$, its own row and the common row. The seven remaining private blocks can furnish any seven prescribed linear coordinate factors at $i$. Take one column in every other block of $B$. Expansion along the own rows leaves just the indicated two by two determinant times those factors. This proves the claim and hence both inclusions of spans, with no saturation needed.

## Ranks

At a nonzero split label some $x_i\ne0$. On that vertex the common row is independent of all own rows by the private $N,N^{\mathsf T}$ tests. Each nonzero own row adds one independent coordinate to the image, which is precisely the span of the common output and those coordinates. This description is independent of all $T_m$. Equality after splitting implies equality over any field of definition. A word supported on a single vertex has rank 15. A word with at least two active vertices has rank at least 17 by the private rows.

For $d\nmid f$ the $q^f$-Frobenius is transitive on the vertices. Thus a nonzero rational word over this extension has every vertex active. If a single own edge row vanishes, all rows of its step type vanish by the same transitivity. Following
$$
 x_{i+ms}=-H_{i,m}x_i
$$
around a cycle would then give eigenvalue one for a $k^\times$-multiple of $C^d$ or $D^d$. In the second case the product of the scalar factors is $\operatorname{Norm}_{E/k}\alpha$. Since $d$ is coprime to $q^r-1$, $c^d$ still has degree $r$. Neither matrix has an eigenvalue in $k$, a contradiction. This proves full row rank.

## Separating all parameters

The recovery of the blocks, the spaces $K_{ij}$ and the geometric cycle or reflection alternatives in Sections 1–5 of the companion construction work unchanged. In particular, on a single component all fourteen own rows and the common row are independent. The extra terms in the common row do not enter the graph equations since the private rows force the coefficient of that row to vanish in $T_{ij}$.

The step-one graphs exclude a reflection. Going around the cycle would give similarity of $C^d$ to $C^{-d}$. A conjugate of $c^d$ cannot equal its inverse since the degree $r>1$ is odd. Squaring such a field automorphism would fix $c^d$, forcing the automorphism already to fix it and giving $(c^d)^2=1$.

For a rotation the label blocks satisfy $F_{i+s}=C F_i C^{-1}$. They commute with $C^d$ and hence with $C$ since $k[C^d]=k[C]$. They are therefore one common matrix $F$. The step-two equations make $\alpha^{q^i}D$ similar to the corresponding matrix at the rotated vertex. The trace of $D$ is nonzero, so full degree of $\alpha$ forces the rotation to be trivial. Now $F$ commutes with both $C$ and $D$.

This common commutant consists of scalars. Work first over $k$. Commuting with $C$ means multiplication by some element of $\mathbb F_{q^r}$, since the space has dimension one over $k[C]$. Thus $F=M_a=SM_bS^{-1}$ for field multiplication operators $M_a,M_b$. The difference $M_a-M_b$ has rank at most two by $\operatorname{rank}(S-I)=1$. If $a\ne b$ it has rank $r>2$, impossible. Hence $M_a$ commutes with $S-I$ and preserves its image line, forcing $a\in k$. The commutant remains scalar after any extension by linearity of the equations. This proof also applies to component-preserving endomorphisms without assuming invertibility.

Remove the scalar label factor from an alleged transporter, leaving $H A_T=A_{T'}G$. Use the fixed-label endomorphism calculation in Section 5 of the companion construction through the comparison of the private rows. The common output has scalar $b$ and each edge dual block scalar $c_e$ on the input. Write $u_e$ for the coefficient from that edge to the common output. Comparing the head terms on this block gives
$$
 (bN+u_e I)H_{i,m}^{-1}=c_eN H_{i,m}^{-1}.
$$
Thus $u_e=0$ and $c_e=b$ since $N$ is nonscalar. Comparing tail terms now gives $b T_m^{[q^i]}=b(T'_m)^{[q^i]}$. For an isomorphism $b\ne0$, so $T=T'$. The private coefficient calculation gives $G,H$ scalar, also for endomorphisms of a fixed pencil. Both linear source tests follow. The number of choices of $T$ is $q^{3dr^2}$, as claimed.

---

# Appendix

# Recovering tensor isomorphisms from distant Frobenius components

## Result and scope

Let $k=\mathbb F_q$ be fixed. Write a three-tensor as a pencil $A:V\to\operatorname{Hom}_k(X,Y)$. A transporter from $A$ to $B$ consists of three invertible maps satisfying
$$
 hA(v)=B(fv)g .
$$
We give a deterministic polynomial-time test on the source alone. For every accepted source and every target we can count transporters and construct one when possible, with or without prescribed values of all three determinants.

For every $r\ge3$, $s\ge1$ and $d=10s+1$ the test accepts examples of dimensions
$$
 (\dim V,\dim X,\dim Y)=(rd,11rd,11d+1).
$$
Their geometric automorphisms are exactly $(aI,bI,abI)$ with $a,b\ne0$. Even the infinitesimal automorphisms are scalar. No decomposition, field action or auxiliary marking is supplied. The examples have a single orbit of $d$ geometric label spaces. Individual nonzero slices within any one space have constant rank 15. Two such slices at any cyclic Frobenius distance below $s$ have constant vertical and horizontal stack ranks, even when their two nonzero directions vary independently. The informative comparisons span distances $s,2s,3s$.

This concerns a restricted case of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135). A related use of Lie algebras for tensor isomorphism appears in [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/2005.04046). Here we differentiate a space of quadrics obtained from the minors. The tensor's own infinitesimal stabilizer can be as small as possible. For related determinant questions under different group actions see [Isometry of quadratic tuples in characteristic two](https://hexagonmath.org/2612.01549v1). No unrestricted reduction or average-case claim is intended.

## 1. Recovering the blocks

Use formal polynomials over $k$, including in small characteristic. In $S=\operatorname{Sym}(V^*)$ form the ideal $I$ generated by the size-16 minors of $A(v)$ and calculate
$$
 U=\{Q\in S_2: Q S_{20}\subseteq I_{22}\},\qquad
 L=\{P\in\operatorname{End}(V):D_P U\subseteq U\}.
$$
Here $D_P Q$ is the coefficient of $t$ in $Q(v+tPv)$. All degrees are constant. Spanning $I_{22}$ by products of minors and degree-six monomials and solving linear equations suffice. This bound is polynomial with a large exponent. Cauchy–Binet in both directions and the chain rule transport $U$ by substitution and $L$ by conjugation.

Require that $L$ be a unital associative algebra whose center $Z$ is a field. To test the field condition, require $z\mapsto z^q$ injective with fixed space of dimension one. Indeed injectivity excludes nilpotents, and a finite reduced commutative algebra is a product of fields with one fixed dimension per factor. Write $d=\dim_k Z$ and $E=Z$. Over $E$ the primitive idempotents of $Z\otimes_k E\simeq E^d$ cut $V_E$ into $d$ components $V_i$, permuted cyclically by $q$-Frobenius on the extension factor. One can split this algebra by a basis of the $q$-power fixed vectors. They span the copy of $k^d$ and separate the components. For each basis element $z$ use the idempotents $1-(z-c)^{q-1}$ for $c\in k$ to refine the decomposition. This also works on the target with the same $E$ once its center has the same degree. A rational transporter can induce only one of $d$ shifts between the two cyclic orderings.

## 2. Extracting exact linear relations

Write $A_i$ for the restriction to $V_i$. For every pair $i\ne j$ define
$$
 R_i=\sum_{x\in V_i}\operatorname{row} A_i(x),\qquad W_{ij}=R_i\cap R_j ,
$$
$$
 T_{ij}=\{u\in Y_E^*:u A_i(V_i)\subseteq W_{ij},\ u A_j(V_j)\subseteq W_{ij}\},
$$
$$
 K_{ij}=\{(x,y)\in V_i\oplus V_j:u A_i(x)=u A_j(y)\text{ for every }u\in T_{ij}\}.
$$
These are linear calculations using bases. The same covector on the two slices makes the final equality exact. Indeed the substitution $u\mapsto uh$ sends target covectors back to source covectors and right multiplication by $g$ transports both row spaces back together.

Require that the space of $k$-endomorphisms preserving each $V_i$ and each $K_{ij}$ after extension be exactly $kI$. Require also that
$$
 \{(G,H):H A(v)=A(v)G\text{ for all }v\}=k(I,I).
$$
This completes the source test. Against a target of the same format check the algebra conditions and for each shift solve the linear inclusions sending every $V_i,K_{ij}$ into its partner. Use rational unknowns, expanding the equations over $k$. If an invertible transporter exists for this shift, composition with its inverse identifies the solution space with the source space of dimension one. Discard any shift failing this dimension or invertibility test. For each of the $q-1$ remaining nonzero multiples $f$ of a generator solve $hA(v)=B(fv)g$ linearly for $(g,h)$. The second source condition again implies dimension one whenever an invertible solution exists. Check invertibility and enumerate all nonzero multiples. The shifts are disjoint, so counting and imposing simultaneous determinants are immediate. Isomorphisms preserve all tests.

## 3. Construction

Over $E=\mathbb F_{q^d}$ index vertices by $\mathbb Z/d$. Use label vectors $x_i\in E^r$. At every vertex put eight private blocks and also put directed edges $i\to i+ms$ for $m=1,2,3$. Every block or edge has its own $r$ input coordinates and one output coordinate. There is one further common output coordinate $*$. All indices are cyclic. Frobenius advances each vertex by one and fixes $*$.

Let $N$ be the size-$r$ Jordan shift with ones immediately above the diagonal. Choose $J_1=N,J_2=N^\mathsf T,J_3=E_{11}$ and extend to $J_1,\ldots,J_8$ over $k$ independent modulo the scalar matrices. This is possible since $r^2-1\ge8$. Choose $\alpha\in E$ of degree $d$ over $k$. For an edge $e:i\to j=i+ms$ put
$$
 H_{i,1}=I,\qquad H_{i,2}=\alpha^{q^i}(I+N),\qquad H_{i,3}=I+N^\mathsf T.
$$
The following table lists the two potentially nonzero rows on the indicated input block, written as columns before transposing.

| Input block | Own output | Common output $*$ |
|---|---|---|
| Private $(i,l)$ | $x_i$ | $J_l x_i$ |
| Edge $e:i\to j$ | $x_i+H_{i,m}^{-1}x_j$ | $N x_i$ |

The formulas commute with Frobenius, so they descend to $k$. Explicitly the fixed vectors on any vertex cycle have successive conjugate coordinates, giving a rational space of the claimed dimension.

For $x_i\ne0$ alone the fourteen private and incident rows are independent, having distinct input supports. The common row is independent of them since $N,N^\mathsf T$ have no common eigenline. The image is exactly the span $S_i$ of these fourteen outputs and $*$. The row support $R_i$ is the full sum of the corresponding fourteen input dual blocks. At cyclic distances from 1 through $s-1$ the two supports are disjoint and $S_i\cap S_j=E*$. Hence vertical and horizontal stack ranks are 30 and 29. For rational nonzero labels every vertex is nonzero, so the rank is at least $8d$ by the private rows alone.

## 4. The degree-22 calculation

Work in split coordinates, which is legitimate since the linear calculations commute with extension. A monomial is mixed if it uses at least two vertices. We claim $I_{22}$ is precisely the span of all mixed monomials of degree 22. One inclusion follows from the single-vertex rank bound.

First, private rows on distinct blocks give every degree-16 monomial using at most eight factors per vertex as a minor. Consequently a degree-22 monomial with largest vertex degree at most 14 belongs to the ideal. Indeed if no vertex degree exceeds eight any sixteen factors work. Otherwise take eight from a largest vertex and eight from the rest.

Next, the quadrics
$$
 x_a(J_lx)_b-x_b(J_lx)_a\qquad(a<b,\ l=1,2,3)
$$
span all quadrics on a vertex. A functional annihilating them gives a symmetric matrix $C$ with $C_{ab}$ its value on $x_ax_b$. Then $J_l C$ is symmetric for each $l$. The two shifts force $C$ constant on antidiagonals, zero off the main antidiagonal. Indeed the upper shift gives $C_{a+1,b}=C_{a,b+1}$ with out-of-range entries zero, and the lower shift gives the opposite boundary zeros. The $E_{11}$ condition kills the last antidiagonal. This works in characteristic two as well.

Suppose the degree on vertex $i$ is $m\ge15$, with at least one outside factor. Choose fifteen of its factors and one outside factor at $j$. Use a size-16 minor with all fourteen own rows at $i$, the common row and one private row at $j$. Take one column in each of their fifteen own blocks and a second column in a private block $(i,l)$ for $l\in\{1,2,3\}$. Expansion gives, up to sign, the displayed quadratic times seven private linear forms at $i$, six incident edge forms and the outside variable. In top $i$-degree each edge form can supply any linear coordinate by taking linear combinations of columns, since both endpoint maps are invertible. The quadratic spanning result now expresses the chosen product modulo the ideal by terms of lower $i$-degree. At most six factors leave $i$, so at least nine remain. Thus no other vertex can acquire degree above 13. Multiplying by the unchosen factors and descending in the largest degree proves the claim.

It follows that $U_E$ consists exactly of mixed quadrics, by testing pure restrictions and multiplying by a pure twentieth power. Therefore $L_E=\bigoplus_i\operatorname{End}(V_i)$. Indeed a cross term $u_i v_j$ differentiated on $V_i$ gives $u_i(x)v_j(Px)$, forcing every off-diagonal block to vanish. Conversely block diagonal maps preserve the mixed quadrics. The center descends to a field because Frobenius cycles the blocks. This recovers precisely the indicated components.

## 5. Linear rigidity and geometric automorphisms

For nonadjacent vertices $W_{ij}=0$ and $K_{ij}=V_i\oplus V_j$. For an edge $e:i\to j$ the intersection $W_{ij}$ is exactly its input dual block. A covector in $T_{ij}$ has zero common coefficient, since otherwise a nonscalar private $J_l$ would have to cancel against a scalar matrix. Every own coefficient incident at either vertex other than $e$ then vanishes. The edge coefficient is free. Hence $K_{ij}$ is precisely the graph of $H_{i,m}$.

A component-preserving endomorphism preserving the graphs has blocks $F_i$ satisfying
$$
 F_{i+ms}H_{i,m}=H_{i,m}F_i.
$$
Since $s$ is coprime to $d$, step one makes all $F_i$ equal. Steps two and three force commutation with $N,N^\mathsf T$, which generate the full matrix algebra by their shifts and the projection $I-N^\mathsf T N$. Only scalars remain.

To check the second source condition, write $HA=AG$. Then $H$ preserves each $S_i$ and hence their common line, on which it acts by $b$. It sends every edge output into that output plus the common line by intersecting the endpoint spaces. Each private output at $i$ can contribute only to $S_i$. For an edge output row compare the coefficients of the two endpoint labels in $HA=AG$. Both invertible endpoint maps force $G$ on the edge dual block, by right action, to have image in the intersection of that edge block plus the tail private blocks with that edge block plus the head private blocks. Thus it acts there by the diagonal edge coefficient $c_e$ of $H$, and no private output contributes to an edge output. In the common row on that edge block the head variable forces the edge-to-common coefficient to be zero, and the tail gives $bN=c_eN$. Here the private rows of $AG$ also show that $G$ acts on each private dual family by the corresponding private matrix $M$ of $H$ tensored with $I_r$, with no other entries. Comparing the common row on private block $l$ gives
$$
 bJ_l+u_l I=\sum_a M_{al}J_a ,
$$
where $u_l$ is the private-to-common coefficient. Independence modulo scalars yields $M=bI$ and $u_l=0$. Thus $G,H$ are the same scalar.

Over an algebraic closure a transporter permutes the recovered blocks and preserves adjacency by the graph test. In step-$s$ cyclic order adjacent vertices at distances one, two and three have respectively four, three and two common neighbors since $d\ge11$. Hence the permutation preserves the cycle and is a rotation or reflection. The step-one graphs still force a single invertible block $F$ even with reversed orientation. Step two now makes $H_{i,2}$ similar to $H_{j,2}$ for a rotation, or to its inverse for a reflection, at the corresponding target edge. Comparing sole eigenvalues forces the identity rotation because $\alpha$ has full degree. A reflection would make $\alpha^{-1}$ a Frobenius conjugate of $\alpha$. Squaring that Frobenius power fixes $\alpha$, impossible for odd $d>1$ unless $\alpha=\alpha^{-1}$, also impossible. The two linear rigidity calculations give exactly the stated scalar automorphisms.

Finally the same equations detect first-order automorphisms. Over the dual numbers, Cauchy–Binet transports the minor space, and differentiating its induced action on $U$ forces the infinitesimal label map into $L$. Thus the blocks are preserved. All images, intersections and kernels in Section 2 commute with this scalar extension because they are obtained from split vector-space calculations. The graph equations force a scalar infinitesimal label map. Removing it leaves the second linear rigidity calculation. This proves the infinitesimal assertion.
