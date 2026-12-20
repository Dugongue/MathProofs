# The cubic small tangent space condition in every characteristic

## Result and background

Let $U$ be an $n$-dimensional vector space and $S=\operatorname{Sym} U$. A cubic here is a functional $F$ on $S_3$, equivalently a symmetric trilinear form. In coordinates we list monomials with their values under $F$. Thus $ax^2$ with coefficient one means $F(a,x,x)=1$, with no factorial. Let $I_F$ denote the apolar ideal, whose degree $i$ part is the kernel of the pairing with $S_{3-i}$, taking the whole space for $i>3$.

**Theorem.** Over any algebraically closed field, for $n=6$ or $n\ge8$, a general cubic has apolar Hilbert function $(1,n,n,1)$ and
$$
 \operatorname{Hilb}_{S/I_F^2}
   =\left(1,n,\binom{n+1}2,\binom{n+2}3,n\right).
$$
Here general means a nonempty Zariski open condition. Over a finite field this need not supply a rational point of the open set. In dimension nine we give a single zero-one example that works over every field.

This concerns the cubic case of the Iarrobino–Kanev small tangent space conjecture in [R. Szafarczyk, *New elementary components of the Gorenstein locus of the Hilbert scheme of points*, §1 and §4](https://arxiv.org/abs/2206.03732). That paper proves the result in all characteristics for $n\ge18$ and treats the smaller dimensions in characteristics zero, two and three. We give a uniform two-variable induction with small initial cases. Higher odd degrees are outside the theorem.

## 1. What to check

Write $K_F=\ker(S_2\to U^*)$ for the quadratic kernel. We work with concise forms, meaning that this map is onto, or equivalently $I_F$ has no linear part. It is enough to show
$$
 \dim S_4/K_F^2\le n,\qquad S_5=S_1 K_F^2,
 \tag{1}
$$
where the square denotes the span of products. Indeed every $\ell\in U^*$ gives a functional on quartics
$$
 D_\ell F(u_1u_2u_3u_4)=
 \sum_i\ell(u_i)F\left(\prod_{j\ne i}u_j\right).
$$
It annihilates $K_F^2$ by the product rule. In the examples below these $n$ functionals are independent. Independence, concision and (1) are open conditions by minors, since on a chart of full rank the quadratic kernel has a basis varying regularly. Call the conjunction of these conditions good. The Hilbert function follows immediately, including vanishing in every degree above four.

## 2. The operation adding two variables

Fix $n\ge6$. Let $Z$ have basis $x,y$ and choose a surjection $M:U\to\operatorname{SymBil}(Z)$ onto the symmetric bilinear forms, with kernel $W$. Denote the matrix at $u$ by $M_u$. On $U\oplus Z$ form the cubic
$$
 G|_{U^3}=F,\qquad G(u,z,z')=M_u(z,z'),\qquad
 G(U,U,Z)=G(Z,Z,Z)=0.
$$
This is concise when $F$ is. We will need two generic properties of $F$ for this fixed $M$.

* The map $\operatorname{Sym}^2 W\to U^*$ given by $F$ is onto.
* Suppose $H$ is a $Z^*$-valued symmetric trilinear form on $U$. Assume that for every $R\in K_F$ there exists $z_R\in Z$ with
$$
                     H(R,u)=M_u z_R\quad(u\in U).
                     \tag{2}
$$
Then $H=\ell F$ for some $\ell\in Z^*$.

Here and below a matrix maps $Z$ to $Z^*$. We prove both generic properties in §3.

**Extension lemma.** If good cubics exist in dimension $n$, they exist in dimension $n+2$.

**Proof.** By irreducibility take a good $F$ satisfying the two generic properties. For a quartic functional $B$ vanishing on $K_G^2$, its restriction to old variables annihilates $K_F^2$ since $K_F\subset K_G$. Subtract $D_\ell G$ for a functional on $U$ extended by zero, so that the restriction is zero.

Group evaluations of $B$ by their number of arguments in $Z$. With one new argument they give $H$ of (2). Indeed the mixed quadratic kernel is the kernel of $U\otimes Z\to Z^*$ sending $uz$ to $M_u z$. Pairing it with $R\in K_F$ gives exactly (2) by duality. Subtract a translation with $\ell$ supported on $Z$ to kill this part as well.

For $z,z'\in Z$ choose $q\in\operatorname{Sym}^2 W$ representing $u\mapsto M_u(z,z')$ under $F$. Then $zz'-q\in K_G$. With two new arguments, $B(zz',R)=B(q,R)=0$ for $R\in K_F$. Also $B(zz',ww')=0$ for $w,w'\in W$ because $zw,z'w'$ are in $K_G$. The first generic property now kills the whole two-argument part.

With three new arguments, pairing $zz'-q$ with the mixed kernel shows
$$
 B(z,z',z'',u)= (M_u A(z,z'))(z'')
$$
for a symmetric bilinear $Z$-valued map $A$. For fixed $z$, symmetry in $z',z''$ says that $M A(z,-)$ is a symmetric matrix for every symmetric matrix $M$. Testing the two coordinate projections and the swap matrix forces $A(z,-)$ to be scalar. Symmetry in $z,z'$ then forces zero since $\dim Z=2$. With four new arguments use a product of two relations $zz'-q$. All other terms have already vanished.

The translations are independent by restriction first to $U^4$ and then to $U^3 Z$. Finally let a quintic functional $P$ vanish on $(U\oplus Z)K_G^2$. Every first contraction $P_v$ is a translation. The restriction to $U^5$ vanishes by (1) for $F$. Thus for $u\in U$, $P_u$ is a translation supported on $Z$. Fix $z\in Z$. Then $P(z,u,v,w,t)=l_z(u)F(v,w,t)$ on old variables, with $l_z$ linear. Symmetry implies $l_z=0$, since otherwise every $u\in\ker l_z$ contracts $F$ to zero. Hence $P_u=0$ for every old $u$. Now $P_z$ vanishes on $U^4$ and $U^3Z$, which detect all translations. This proves (1). $\square$

## 3. Why the two generic properties hold

Here no goodness assumption is made. The properties are open on the concise locus. In (2) one takes the map from $H$ to the restrictions on $K_F\otimes\ker(U\otimes Z\to Z^*)$. Its kernel always contains $Z^* F$. It suffices to exhibit one example attaining dimension two.

First suppose $n=6$. Give $W$ basis $w_1,w_2,w_3$ and take lifts $v_1,v_2,v_3$ of the two diagonal units and the swap matrix, in that order. Use the cubic with values one on
$$
 w_i^3,\quad v_i^3,\quad v_iw_jw_k\quad(\{i,j,k\}=\{1,2,3\})
$$
and zero elsewhere. The six pairs in $W$ give the six dual basis vectors. For each scalar component $H_0$ of $H$, (2) implies
$$
                 H_0(w,u,u')=F(Aw,u,u')\quad(w\in W)
$$
for a linear map $A:W\to U$, by annihilation of $K_F$ and concision. Write $Aw_i=\sum_l(a_{li}w_l+b_{li}v_l)$.

For distinct $i,j,k$, compare the two orders of $w_i,w_j$ with third argument $v_i$. This gives $a_{ki}=0$. With third argument $v_k$ we get $a_{ii}=a_{jj}$. On $w_i,w_j,w_j$ symmetry gives $a_{ji}=b_{kj}$, so the off-diagonal entries of $b$ vanish too. On $w_1,w_2,w_3$ all diagonal entries of $b$ agree. Subtract a multiple of $F$ in each component. We have reduced to $Aw_i=b_0v_i$ componentwise.

The pair $w_1 v_1$ belongs to $K_F$. Its evaluations under $H$ on $v_1,v_2,v_3$ are respectively the vector of remaining coefficients $b_0$, zero and zero. By (2) the invertibility of $M_{v_3}$ forces all three evaluations to vanish. Thus $H$ vanishes whenever one slot lies in $W$.

For arbitrary $u,v\in U$ replace $uv$ by a pair combination from $\operatorname{Sym}^2 W$ with the same image under $F$. Equation (2) now says $H(u,v,t)=M_t z(u,v)$ for a bilinear $z$. For fixed $u$ choose $e$ with $M_e=1$ (the identity matrix). Symmetry gives $z(u,v)=M_v z(u,e)$ in coordinates. Hence every commutator $M_tM_v-M_vM_t$ kills $z(u,e)$. The commutator of the first diagonal unit and the swap matrix is invertible even in characteristic two. This finishes the base case.

For the induction enlarge $W$ and $U$ by one vector $r$, with $M_r=0$. Use $F_0=F+r^3$ and deform to $F_s$ by setting
$$
                 F_s(r,u,v)=s B(u,v)\quad(u,v\in U)
$$
while leaving all other entries fixed. Choose the symmetric form $B$ so its restriction to $W\times U$ is outside the space of restrictions of $F(a,-,-)$ for $a\in U$. Such a choice exists since the restrictions of symmetric forms have dimension $\binom{n+1}2-6>n$. Surjectivity from pairs in the enlarged kernel of $M$ holds already at $s=0$.

At $s=0$, (2) restricts on $U$ to the old condition, so each scalar component on $U$ is $\lambda F$. The representation by $A$ on the enlarged kernel gives $Aw=\lambda w$ modulo $r$ for $w\in W$. Symmetry on $r,w,v$ for $v\in U$ gives $F((Ar)_U,w,v)=0$, hence $(Ar)_U=0$ by surjectivity from $W$ pairs. Symmetry on $w,r,r$ then removes the $r$ part of $Aw$. Write $Ar=\mu r$.

If there were extra solutions over the Laurent series field, subtract multiples of $F_s$ to set both components to zero on a fixed old triple of nonzero $F$ value. Multiply by a power of $s$ to get integral series with nonzero reduction. All kernel conditions specialize since the contraction map has a unit maximal minor. The representations $A_s$ are integral series as well by that same minor. At zero we have $\lambda=0$ in both components. Compare coefficients of $s$ in
$$
 F_s(A_s w,r,v)=F_s(A_s r,w,v).
$$
Writing $A_s=A+s A_1+\cdots$ gives $0=\mu B(w,v)+F((A_1r)_U,w,v)$. By choice of $B$, $\mu=0$. All tuples involving $r$ are controlled by $Ar$ and the old tuples by $\lambda F$. The entire reduction therefore vanishes, a contradiction. A nonzero minor over the Laurent series field is a nonzero polynomial after clearing chart denominators, so the generic condition follows over the original algebraically closed field. This proves both properties for every $n\ge6$.

## 4. Six variables

Use pairs $(a,x),(b,y),(c,z)$ and take
$$
 abc+ax^2+by^2+cz^2+txyz,\qquad t\ne0,\quad t^2\ne1.
$$
All simultaneous permutations of the pairs are allowed. The quadratic kernel is spanned by the permutations of
$$
 a^2,\quad ay,\quad x^2-bc,\quad yz-t ax.
$$
This follows immediately by contraction, which is onto. All reductions below are modulo **products** of two kernel elements. A quadratic relation can be used when multiplied by another kernel element.

Grade by $(\mathbb Z/2)^2$, giving $x,y,z$ the three distinct nonzero grades and the other variables grade zero. We reduce grade zero and the grade of $x$.

**Grade zero.** The quartics in $a,b,c$ reduce to permutations of $a^2bc$. Indeed $a^4,a^2b^2$ vanish and $a^3c=a^2 y^2=0$. Among the terms with $x^2$ and two old letters only $a^2x^2=a^2bc$, $abx^2$ and $acx^2$ need be retained since both $bx,cx$ are in the kernel. Also
$$
 x^4=0,\quad cxyz=t acx^2=t bcy^2,\qquad
 x^2y^2=acx^2+bcy^2-abc^2=2t cxyz-t^2 c^2z^2 .
$$
Use successively $(x^2-bc)^2$, the products of $cx,cy$ with $yz-t ax,xz-t by$ respectively, then $(x^2-bc)(y^2-ac)$ and $(xy-t cz)^2$. Since $c^2z^2=abc^2$ and $1-t^2\ne0$, we get $abc^2=2cxyz/t$. Hence only $axyz,bxyz,cxyz$ are needed.

**Grade of $x$.** With three old letters and $x$ only $a^3x,ab^2x,ac^2x,abcx$ can survive by the monomial relations. With two old letters and $yz$ only $b^2yz,c^2yz$ can survive. Multiplying $yz-t ax$ by each old square gives $a^3x=0$ and $c^2yz=t ac^2x$ with the corresponding $b$ identity. Next
$$
 cxy^2=ac^2x=t c^2yz=t^2 ac^2x ,
$$
where $cx(y^2-ac)$ and $cy(xy-t cz)$ give the first two comparisons. Thus $ac^2x=0$ and likewise $ab^2x=0$.

The remaining mixed terms satisfy
$$
 bx^3=cx^3=0,\quad bxy^2=cxz^2=abcx,\quad
 axy^2=axz^2=0 .
$$
Use $bx,cx$ times the square relations and $ay(xy-t cz)$ with its permutation. Finally $y^3z=yz^3=0$ by $(y^2-ac)(yz-t ax)$ and its permutation, and
$$
 x^2yz=t ax^3-t abcx=2t abcx
$$
by $(x^2-bc)(yz-t ax)$ and $(xz-t by)(xy-t cz)$. This leaves only $abcx$ in this grade.

We have six representatives, each a different variable times one of the two triples $abc,xyz$ in which it does not occur. They pair diagonally and nontrivially with the six translations. Every representative times any variable vanishes. For $abcx$, the old letters use $a^2bx=ab^2x=ac^2x=0$, and the new ones use $bcx^2=acxy=abxz=0$. For $axyz$, the old letters use $a^2yz=abyz=acyz=0$, while multiplication by $y,z$ uses $axy^2=axz^2=0$. For multiplication by $x$ write $axyz=t aby^2$ and use $axy^2=0$. This proves (1).

## 5. Nine variables

Place nine variables in a three by three array. Take the six row and column triples as monomials of the cubic, all with value one. Call two occurrences adjacent when their cells are distinct and in a common row or column. Nonadjacent pairs, including squares, are in the quadratic kernel. The two complementary pairs to any cell in its row and column have equal contraction, the corresponding dual basis vector, so their difference also lies in the kernel. This proves concision.

A quartic with two disjoint nonadjacent pairs of occurrences vanishes modulo $K_F^2$. Otherwise the graph of nonadjacent pairs on the four positions is intersecting, hence contained in a star or a triangle. Therefore the adjacency graph contains a triangle or a star on all four positions. A triangle is a row or column triple. In the star case without a triangle, among the three neighbors of the center $a$ at least two are in the same direction. They must coincide, say at $b$, since otherwise there is a triangle. Write the word as $abbd$. The pair $bd$ is nonadjacent. Replace $ab$ by the complementary pair $xy$ in the perpendicular line through the third cell of the line $ab$, using the kernel factor $bd$. Both $x,y$ are nonadjacent to $b$ and at least one is nonadjacent to $d$ (which is either $b$ or on the perpendicular through $a$). Thus $xybd=0$.

For fixed $d$, the four triples avoiding $d$, multiplied by $d$, all agree. Any avoiding row meets any avoiding column at a cell $e$ nonadjacent to $d$, so use the difference of the complementary pairs times $ed$. Denote the common class by $E_d$. For a triple $abc$ the relation
$$
                 (ac-xy)(bc-zw)=0
$$
uses the perpendicular pairs at $b,a$ respectively. The word $xyzw$ vanishes by pairing opposite corners of the resulting rectangle. Each cross term represents $E_c$. Thus $abc^2=2E_c$. The nine classes $E_d$ span and pair as the identity with translations. To kill $E_d e$ choose a row avoiding both $d$ and $e$. Each of the two cells has at least two nonneighbors on that row. Choose different ones and use the two kernel pairs. This proves (1) over every field.

The six-variable and nine-variable cases with the extension lemma cover exactly the dimensions claimed. $\square$


## 6. A fixed negative instance and a reduction without an associativity promise

The array in §5 supplies the fixed negative instance discussed after Proposition 9.27 of [D. Ganz, *Minimal border rank of concise tensors is NP-hard in every characteristic*, pp. 78–79](https://hexagonmath.org/pdf/2612.04058v1#page=79). We give the argument directly. Over any algebraically closed field consider two decisions.

* Given a symmetric trilinear form $T$ and $e$ with $B=T(e,-,-)$ invertible, is its symmetric border rank equal to the dimension?
* Given a commutative associative unital algebra with a functional $\phi$ for which $\phi(xy)$ is nondegenerate, is the algebra smoothable?

They are polynomial-time equivalent under field operations and equality tests, without promising associativity on the form side. The reductions also work over rational input with geometric decisions over the algebraic closure. Smoothability means being a limit of split reduced algebra laws. Symmetric border rank uses limits of sums of tensor cubes.

**The fixed algebra.** For §5 take $A=k\oplus U\oplus U^*\oplus k s$. Give it unit in the first summand. Multiply $u,v\in U$ to $F(u,v,-)$, multiply $u$ by $\eta\in U^*$ to $\eta(u)s$, and set remaining products of positive degrees to zero. Symmetry gives associativity and the coefficient of $s$ gives a perfect pairing. This is $S/I_F$ by contraction. Its length twenty table uses just zeros and ones.

We include the negative tangent argument following [J. Jelisiejew, *Elementary components of Hilbert schemes of points*, Theorem 4.5](https://arxiv.org/abs/1710.06124). Write $I=I_F$. Embedded tangent vectors are $\operatorname{Hom}_S(I,A)$ by lifting relations over the dual numbers and taking their first corrections modulo $I$. Conversely a module map gives compatible corrections by the same rule. These maps factor through $I/I^2$. Taking the socle coefficient identifies them with the full linear dual of $I/I^2$. For a linear functional $l$ the inverse sends $f$ to the element paired against $a$ by $l(af)$. Thus degree $-j$ maps for $j>0$ are dual to $(I/I^2)_{3+j}$. By §5 there are exactly nine dimensions, all in degree $-1$, spanned by translations by the formula for $D_\ell F$.

Use the affine chart with a fixed homogeneous monomial basis of $A$ including the unit and variables. Coordinates are multiplication table entries. Impose unit, commutativity, associativity and identities evaluating the basis monomials to their indicated vectors. Each entry has weight equal to output degree minus the sum of input degrees. All equations respect this grading and the given point is fixed by scaling. Slice by setting nine linear combinations of weight $-1$ entries to zero, chosen to give independent differentials on translations. For any formal deformation over a complete discrete valuation ring with that special fiber, translate the generators into the slice order by order. At each step the correction to these coordinates uses the same invertible matrix. The basis remains a basis since its determinant is a unit.

In the slice every negative-weight entry vanishes in the local ring. Its class modulo the square of the maximal ideal is zero since no negative tangent remains. Every successive quotient of powers of the maximal ideal has only nonnegative weights since products of first-order classes span it. Induction and Krull intersection give the assertion. Consequently products of positive-degree basis vectors have output degree at least the sum of their degrees. Their span is a nilpotent ideal of codimension one even on the generic fiber. This excludes a smoothing. Indeed any smoothing would give a formal one by taking a curve through the point meeting the reduced locus, normalizing and completing. For an abstract smoothing the old generators can be lifted and the monomial basis persists by the determinant test.

**The reductions.** From $T,e$ recover $x*y$ by $B(x*y,z)=T(x,y,z)$. The element $e$ is the unit and the law is commutative. If $T$ is a sum of as many cubes as the dimension, invertibility forces the linear forms to be a basis, all nonzero on $e$. Dividing each form by its value on $e$ gives coordinates in which the law is coordinatewise multiplication. Recovery is regular on the open set of invertible slices, so a limit of such sums gives an associative smoothable law. Test associativity, outputting the fixed algebra above if it fails. Otherwise output the recovered algebra with $\phi=B(e,-)$, for which $\phi(x*y)=B(x,y)$.

In the other direction send a law to $T(x,y,z)=\phi(xyz)$ with its unit. In a smoothing extend the functional in a fixed basis. In idempotent coordinates the generic form is a sum of scalar multiples of coordinate cubes. Scalars can be absorbed after extending the field. Thus the special form has symmetric border rank at most the dimension and equality follows from the invertible slice. Recovery returns the original law. All steps are linear algebra and polynomial identities of bounded degree. This proves the equivalence. It does not establish hardness of Gorenstein smoothability.
