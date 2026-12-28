# Tensor isomorphism among smooth Fano hypersurfaces with identical zeta function

Let $p$ be a fixed prime. Use $k=\mathbb F_p$. All construction costs refer to dense inputs. Polynomial forms here are formal, even over the binary field. Isomorphism over $k$ means isomorphism of varieties over $k$.

**Theorem.** There is a deterministic polynomial-time reduction of ordinary ordered three-tensor isomorphism, over all explicitly presented finite fields of characteristic $p$, to abstract isomorphism of smooth degree $p+1$ hypersurfaces over $k$. For a fixed input format the outputs have the following properties.

1. They are geometrically integral Fano hypersurfaces of dimension $4n-2$ in $\mathbb P^{4n-1}$ with the same point counts over **every** finite extension. Their point functors restricted to finite commutative $k$-algebras are naturally isomorphic. The integer $n$ depends only on the format. The normalized deviation from the point counts of projective space has period dividing $2p$.
2. They contain two complementary projective $(2n-1)$-planes and are dominated by projective space by a purely inseparable rational map of degree $p$. In characteristic two they are rational over $k$. The ambient gradient morphism is purely inseparable with an explicit inverse after Frobenius as described in Section 5.
3. With the Frobenius marking, isomorphism over any extension, even over the algebraic closure, is equivalent to the original **rational** tensor isomorphism. The assertion concerns existence. There can be additional geometric maps.
4. A rational projective comparison yields a tensor comparison by linear algebra, and every tensor comparison has exactly the same explicit number of rational projective lifts. Exact equality of the defining polynomials by determinant-one substitution is also equivalent on these outputs. Special-linear constraints on the original maps can instead be tested on recovered quotients as described in Section 6.

Conversely isomorphism over $k$ of arbitrary smooth hypersurfaces of this degree and dimension at least four reduces to ordinary TI over $k$. In particular the restricted construction gives the full TI degree for **smooth rational cubic hypersurfaces over the binary field** and for smooth quartic hypersurfaces over the ternary field. The hardness holds even when given the two planes as additional geometric information, with the decision question still abstract isomorphism. The upper bound does not require deciding rationality or recognizing the construction.

## 1. Equation and intrinsic polarization

Use the [polarized cubic construction](algebra.md), including its conventions for normalized comparisons. It produces a degree $p+1$ form $P$ in $n$ variables over $k$ whose full polarization $S_P$ has zero radical. It also supplies a partition of those coordinates into two colors for which $P$ has bidegree $(p,1)$. Increase the common padding parameter $L$ of the cubic construction uniformly in the format to ensure $4n>p+1$, $n\ge2$ and $4n-2\ge4$.

Use four columns $x,u,y,v$ of length $n$. Superscript $[p]$ denotes entrywise powering. Define
$$
 \begin{split}
 F_P(x,u,y,v)={}&P(x)+(x^{[p]})^t u\\
 &+(x^{[p]})^t y-(y^{[p]})^t x
       +(u^{[p]})^t v-(v^{[p]})^t u .
 \end{split}                                                     \tag{1}
$$
Write $X_P$ for the projective hypersurface $F_P=0$. The gradient, in the same variable order, is
$$
      (\nabla P(x)-y^{[p]},\ x^{[p]}-v^{[p]},\ x^{[p]},\ u^{[p]}).
$$
Its only affine zero is the origin, over every extension. Smoothness follows. A reducible hypersurface of these dimensions over an algebraic closure would have intersecting components, hence a singularity. Repeated factors likewise give singularities. Adjunction gives anticanonical class $\mathcal O(4n-p-1)$.

For these complete intersections the hyperplane class generates the geometric Picard group by [SGA 2, Exposé XII, Corollary 3.7](https://arxiv.org/pdf/math/0511279#page=129). An abstract isomorphism preserves the ample generator. By the hypersurface ideal sequence, restrictions of linear forms give the complete hyperplane linear system. Thus the isomorphism extends uniquely to a projective transformation. This argument applies over the algebraic closure. Over a finite field the unique projective matrix class is fixed by Frobenius and has a rational representative by normalizing its first nonzero entry. See also [Poonen, Theorem 1.1](https://math.mit.edu/~poonen/papers/projaut.pdf#page=1) for the automorphism statement.

A projective transformation carrying $X_P$ to $X_{P'}$ satisfies $F_{P'}(g-)=cF_P$ with $c\ne0$, by the principal homogeneous ideal. Every term of (1) beyond $P$ is killed by full polarization, since $p$-th powers are additive. The radical of the polarization is exactly $x=0$. Hence $x'=Ax$ with $A$ a similarity from $S_P$ to $S_{P'}$ of multiplier $c$. The two lemmas of the cubic construction recover an original comparison, over the same field for a projective comparison. With Frobenius marking its original entries are in $k$. This proves the difficult implication even over the algebraic closure.

In the reverse direction an original comparison gives an actual polynomial comparison $P'(Ax)=P(x)$ over $k$, by choosing the scalar maps, axis scalars and the additional scalar for odd characteristic to be one, using the hyperbolic lifts. Take
$$
             (x',u',y',v')=(Ax,A^{-t}u,A^{-t}y,Av).
$$
It preserves (1) exactly, because $A^{[p]}=A$, and its determinant is one. This proves the existence claims. The argument also works without the Frobenius marking for comparisons over $k$. For one three-tensor over $k$ that variant takes linear total variable count. The two versions have different guarantees after extending scalars.

For the upper bound, name an ambient space and its dual and the symmetric powers through $p+1$ with the spanning multiplication maps. Name the line spanned by the defining polynomial via an injection. Every extension of the original matrix to these new spaces is forced. Applying the ordinary [diagram-to-tensor reduction](../DisconnectedStabilizersAndTensorComparison/matrix.md) gives a polynomial-size TI instance. This only uses rational comparisons. The upper bound over a finite field does not decide arbitrary geometric isomorphism over its algebraic closure.

## 2. Exact lifting over the prime field

Full polarization in degree $p+1$ has kernel exactly the span of the monomials $x_i^p x_j$, including $i=j$. Indeed evaluating on a multiset of basis vectors recovers its monomial coefficient multiplied by the product of factorials of the exponents. Thus for any similarity $A$ of multiplier $c$ there is a unique matrix $D$ with
$$
                cP(x)-P'(Ax)=(x^{[p]})^t D x.
$$
This is a statement on polynomials. In particular in characteristic two this matrix need not be symmetric.

Use $z=(u,v)$, $L=(I\ \ 0)$ and $J=\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)$. The formal coefficient matrix for $w_i^p w_j$ beyond $P$ in order $w=(x,z,y)$ is
$$
                  M=\begin{pmatrix}0&L&I\\0&J&0\\-I&0&0\end{pmatrix}.
$$
Since $g$ is over $k$, the equation becomes $g^t M g=cM+\operatorname{diag}(D,0,0)$. Restrict to the intrinsic space $x=0$. Both radicals of the restricted matrix are the $y$ space. Thus all maps have shape
$$
                  x'=Ax,\quad z'=Gx+Rz,\quad y'=Bx+Ez+Ky .
$$
The $xy,zz,zx,xz$ blocks give exactly
$$
     K=c A^{-t},\qquad R^t J R=cJ,\qquad
     E^t A=R^t JG,\qquad A^t L R=cL,
$$
where the last equality uses $A^t E=-G^t JR$. It follows that
$$
        R=\begin{pmatrix}c A^{-t}&0\\ C&A\end{pmatrix},
            \qquad (c A^{-t})^t C\ \text{is symmetric}.
$$
This gives $p^{n(n+1)/2}$ choices, with $E$ forced once $G$ is chosen. For $G=(G_1^t,G_2^t)^t$ the remaining block is
$$
                  A^t G_1+G^t J G +A^t B-B^t A=D .
$$
The expression $A^t B-B^t A$ ranges over all alternating matrices, with kernel dimension $n(n+1)/2$, also for $p=2$. The second term is alternating. Choose $G_2$ freely and $A^tG_1$ in the coset of $D$ modulo alternating matrices. The total number of solutions for fixed $A,c$ is
$$
                          p^{(5n^2+n)/2}.                             \tag{2}
$$
Every solution is invertible. Its determinant is $c^{2n}$ by the triangular blocks. In particular **all** ambient rational linear similarities of these forms over $\mathbb F_3$ have determinant one.

Each projective comparison has exactly one representative normalized on the red scalar slots in the cubic lemma. The recovered comparison is unchanged by the auxiliary choices. Let $m,r,f_i,I_i$ be as in [the cubic proof](algebra.md), and $\varepsilon=1$ for odd $p$ and zero for $p=2$. The number of projective isomorphisms over $k$ per original comparison is
$$
         \boxed{\displaystyle
          p^{(5n^2+n)/2+\sum_i f_i}
          (p-1)^{m+1+r+\varepsilon}\prod_i|I_i|.}                     \tag{3}
$$
This counts actual isomorphisms of varieties because the ambient extension is unique. All factors depend only on format. Exact comparison counts and automorphism orders therefore transfer by one known factor. No analogous constant-fiber claim is needed for the ordinary packing in the upper bound.

## 3. The point counts

Let $K=\mathbb F_{p^j}$, $Q=p^j$, $g=\gcd(j,2)$ and $e=p^g$. For all homogeneous $P$ of degree $p+1$ over $k$, whether or not they came from a diagram, put
$$
 \eta_j=\begin{cases}2& p\mid (j/g),\\1& p\nmid (j/g).\end{cases}
 \qquad C_j=1+\frac{p-1}{e-1}\big(e^{\eta_j n}-1\big).
$$
Then
$$
             |X_P(K)|=\frac{Q^{4n-1}-1}{Q-1}+Q^{2n-1} C_j.           \tag{4}
$$
In particular $C_j$ depends only on $\gcd(j,2p)$, including $p=2$. At multiples of $2p$ its value is $(p^{4n}+p)/(p+1)$.

**Proof.** Let $\psi$ be a nontrivial additive character of $k$. For $a\in K^\times$ sum $\psi(\operatorname{Tr}_{K/k}(aF_P))$ over the four columns. The $y,v$ sums give a factor $Q^{2n}$ and require each coordinate $b$ of $x,u$ to satisfy
$$
                   (a b^p)^p=a b .                                \tag{5}
$$
Indeed in the trace the adjoint of Frobenius is inverse Frobenius. If only zero satisfies (5), the remaining sum is one. Otherwise its solutions are $b_0 E$ for a nonzero solution $b_0$ and $E=\mathbb F_e$, since ratios are fixed by the square of Frobenius. Moreover $\gamma=a b_0^{p+1}$ is fixed by Frobenius by (5), so belongs to $k^\times$. Substitute $x=b_0 X,u=b_0 U$. The remaining phase is the trace from $E$ to $k$ of
$$
               (j/g)\gamma\big(P(X)+(X^{[p]})^t U\big).
$$
If $p$ divides $j/g$, all $e^{2n}$ terms are one. Otherwise the sum over $U$ vanishes unless $X=0$, by nondegeneracy of the trace pairing. The remaining sum is $e^n$.

For each nonzero $b_0$ exactly $p-1$ values of $a$ solve (5), since this is equivalent to $a b_0^{p+1}\in k^\times$. Each eligible $a$ is counted $e-1$ times. Thus $(Q-1)(p-1)/(e-1)$ nonzero multipliers have a nonzero solution. Include $a=0$ with sum $Q^{4n}$ and divide the total by $Q$ by additive orthogonality. Removing the origin and dividing by $Q-1$ proves (4). $\square$

In fact the proof gives equality of the **entire distribution** of affine values of $F_P$ over every finite extension by additive Fourier inversion. The term $(x^{[p]})^t u$ disappears under polarization and cancels every contribution in which $P$ could alter the character sum.

For a product formula set $b_s=s^{-1}\sum_{d\mid s}\mu(s/d)C_d$ for $s\mid 2p$, using the arithmetic Möbius function. The zeta function is
$$
   \prod_{i=0}^{4n-2}(1-p^i T)^{-1}
     \prod_{s\mid 2p}(1-(p^{2n-1}T)^s)^{-b_s}.
$$
This equality of formal series over the rationals follows by taking logarithms, since $C_j=\sum_{s\mid\gcd(j,2p)} s b_s$.

### Identical point functors on all finite algebras

A stronger comparison than (4) holds. **For fixed $p,n$ the functors of points of all the $X_P$, restricted to finite commutative unital $k$-algebras, are naturally isomorphic.** In particular a compatible system including all finite extensions, all nilpotent thickenings and all ring maps still fails to distinguish the hard instances. We give the actual maps. This restriction of the test category is essential.

First let $K$ be any perfect extension and put $\Delta=P-P'$. There is a homogeneous bijection of the ambient $K$-vectors preserving the value of (1) from $F_P$ to $F_{P'}$. It fixes $x$. For $x=0$ do nothing. Otherwise put $z=x^{[1/p]}$.

* If $x^{[p]}$ and $z$ are independent, choose the first pair of coordinates on which the two rows are independent. On these coordinates solve for $d$, zero elsewhere, by
$$
                  (x^{[p]})^t d=\Delta(x),\qquad z^t d=0 .
$$
Replace $y$ by $y+d$. The second equation kills $x^t d^{[p]}$ and the first adds exactly the required difference. Uniqueness on the two coordinates gives $d(\lambda x)=\lambda d(x)$ for nonzero $\lambda$.
* Otherwise normalize at the first nonzero coordinate $i$, writing $x=\lambda a$ with $a_i=1$. Dependence implies $a^{[p^2]}=a$. Write $h=\Delta(a)$ so $h^{p^2}=h$. Replace $u_i$ by $u_i+\lambda h$ and $y_i$ by $y_i-h^p v_i$. The cross terms at $v_i$ from the two translations cancel, and the change in $(x^{[p]})^t u$ is $\lambda^{p+1}h$.

These substitutions are inverted by exchanging $P,P'$, descend to projective points and commute with every field embedding over $k$. They use the same cases on every extension. On each of finitely many locally closed strata they even give isomorphisms after adjoining inverse Frobenius to the coordinate functions. No global regular map is asserted.

For a finite local $k$-algebra $R$ with maximal ideal $\mathfrak m$ and residue field $K$, there is a unique coefficient field lifting $K$. Indeed the equation $T^{|K|}=T$ lifts each residue uniquely since its derivative is $-1$ and $\mathfrak m$ is nilpotent. These roots are closed under addition and multiplication. Their lifts commute with local homomorphisms between such rings by uniqueness, since the residue degree of the source divides that of the target.

For each projective residue point choose the first nonzero coordinate as affine chart and the first coordinate of the chart with nonzero partial derivative as the dependent coordinate. Smoothness and Euler's formula guarantee such a choice. Both choices commute with field embeddings. Subtracting the lifted residue coordinates on the remaining $4n-2$ coordinates identifies the fiber with $\mathfrak m^{4n-2}$ in increasing coordinate order. Indeed after choosing those entries the dependent coordinate is uniquely recovered by lifting the equation one nilpotent layer at a time with its invertible derivative. Transport the residue point by the preceding field bijection and keep this tuple unchanged in the corresponding target chart. This is a natural bijection because the coordinate lifts and each unique solution commute with local maps.

Every finite commutative ring is a finite product of local rings. A map from such a product to a local ring factors through a unique component by the idempotent equations. Hence the componentwise bijections are natural for all maps of finite $k$-algebras, as claimed. The zero ring, if permitted, has a singleton set of points. In particular the local count is (4) for the residue field multiplied by $|\mathfrak m|^{4n-2}$. The lifting argument works for any two smooth hypersurfaces of the same dimension with naturally matched finite field points. It supplies no identification of their global coordinate rings.

## 4. Two planes and purely inseparable parametrization

Use the colors of the cubic construction on $x$. Give $u_i$ and $y_i$ the other color from $x_i$ and give $v_i$ the same color as $x_i$. Each color has dimension $2n$. Every term of (1) has bidegree $(p,1)$ or $(1,p)$. Consequently both projective coordinate spaces lie on the hypersurface and are disjoint. This uses the displayed bases and does not assert the colors of the full padding are intrinsic.

Project away from these two planes to the product of the two projective spaces, retaining the two directions $[a],[b]$. On charts of this product use representatives $a,b$ with a designated coordinate one. A point over them is $[a:t b]$ with $t\ne0$. Its condition is
$$
                         t D(a,b)+t^p E(a,b)=0 ,
$$
where $D,E$ are the two bihomogeneous pieces, both nonzero because of the $y$ terms. On $DE\ne0$ this is a finite étale cover of degree $p-1$, with the roots of unity of that order acting by scaling $t$. It is generically connected by geometric integrality of the hypersurface. For $p=2$ this gives a rational inverse on dense opens, proving rationality even over $k$. For $p=3$ it gives a generically double cover. Choices in the elementary forward lift of Section 1 can preserve the two planes separately, because that lift is diagonal by logical slots, duals and padding.

A second parametrization works for every prime even without the color condition. On $x_1=1$ adjoin a $p$-th root $t$ of $x_2$. This extension of the function field has degree $p$. Indeed all coordinates except $x_1,y_1$ are independent and the resulting finite extension of their function field is separable since the equation for $y_1$ is monic up to sign with derivative one. Thus the $p$-th root of the independent variable $x_2$ is absent. Now set $x_2=t^p$ and $y_1=b-t y_2$. The $y_2^p$ terms cancel. The coefficient of $y_2$ is $t^{p^2}-t$, nonzero generically. Solving for $y_2$ gives a rational function field, with $t,b$ replacing $x_2,y_1$ and $y_2$ eliminated. The corresponding dominant map from projective space is purely inseparable of degree $p$. This does not assert that the odd-characteristic examples are rational.

## 5. Polynomial permutations with a common square

Reorder the gradient by swapping its first and last pairs of output blocks. This gives a homogeneous degree-$p$ map on affine $4n$-space
$$
     B_P(x,u,y,v)=\big(x^{[p]},u^{[p]},\nabla P(x)-y^{[p]}, x^{[p]}-v^{[p]}\big).
$$
Its square under composition is the entrywise $p^2$-power map, since all coefficients are in $k$. Hence on projective space $B_P$ is a finite purely inseparable morphism. Indeed its fibers are finite because those of its square are, it is proper, and on function fields the intermediate extension lies between the field and its $p^2$-powers. The same properties hold for the gradient up to the fixed output permutation.

**Theorem 2.** On the resulting pairs the following comparisons over $k$ are all equivalent to the original TI instance.

* Linear conjugacy of the maps $B_P$.
* Independent invertible linear changes on input and output, allowing also translations on both sides.
* The preceding tests interpreted as equality of functions on the prime-field points.

Nevertheless all these maps of a given format are conjugate as permutations over **every** finite extension. The conjugacy can be made compatible across the extensions.

**Proof of the common permutation type.** Over the algebraic closure define a matrix function $T$ by $T(0)=0$. For $z\ne0$ take the first index $i$ with $z_i\ne0$ and put
$$
                 T(z)=-\nabla P(z^{[1/p]})e_i^t/z_i .
$$
The inverse Frobenius is unique and restricts to each finite field. Then $T(x^{[p]})=T(x)^{[p]}$ and $T(x^{[p]})x^{[p]}=-\nabla P(x)$. The shear $S(x,u,y,v)=(x,u,y+T(x)v,v)$ is bijective and satisfies $S B_P=B_0 S$. This proves the assertion. On $k$ alone one may use a polynomial shear by writing $-\nabla P(x)=T(x)x$ monomial by monomial. No claim of a single polynomial conjugacy on the algebraic closure is needed.

**Centroid calculation.** For a symmetric multilinear form the centroid consists of endomorphisms that can be moved between any two arguments without changing the result. The centroid of $S_P$ is scalar. For $p\ge3$, use $P=s^{p-2}C$ and the notation of [Lemma 2](algebra.md). If $D$ is central in this sense, write $\ell$ for the scalar-coordinate projection of $D|_W$. Test $p-3$ scalar arguments and four vectors of $W$, moving $D$ between the first two vectors. This gives
$$
                   \ell(x) S(y,z,w)=\ell(y) S(x,z,w).
$$
A nonzero $\ell$ would put its kernel in the zero radical of $S$. Thus $D$ preserves $W$. Testing $p-1$ scalar arguments and two vectors of $W$ and moving $D$ from a scalar argument to a vector shows that the $W$ component of the image of the scalar basis vector is zero. Finally test $p-2$ scalar arguments and three vectors of $W$. Moving $D$ from a scalar to a vector shows by the zero radical that it acts by the same scalar throughout.

For $p=2$ use the cubic notation $E\oplus H$. On $e_i,e_j,v$ with $v\in H$, moving $D$ from the first to the last argument shows $B_j((De_i)_{H_j},v_j)=0$ for all $j$, including $j=i$. Thus $DE\subset E$. On $e_i,H_j,H_j$ with $j\ne i$ one finds that $De_i$ has no $e_j$ component. Write $De_i=c_i e_i$. The triples $e_i,H,H$ now show that $Dv$ has $H_i$ component $c_i v_i$ for $v\in H$. There is no residual $E$ component. Indeed on $v\in H_j$ and $w,z\in H_i$ with $j\ne i$, moving $D$ between $v$ and $w$ kills the coefficient of $e_i$ in $Dv$ since the slot tensor vanishes on two equal slots. For $j=i$ the same identity says that this coefficient $\ell_i(v)$ satisfies
$$
                 \ell_i(v)B_i(w,z)=\ell_i(w)B_i(v,z),
$$
forcing $\ell_i=0$ by nondegeneracy and dimension. Every nonzero trilinear table on distinct slots now equates their scalars. The incidence system is connected through the scalar triples, evaluation terms and private pairs, even if the original data vanish. This proves the claim.

**Proof of the comparison equivalences.** The forward lift of Section 1 has $P'(Ax)=P(x)$ and acts on $y$ by $A^{-t}$. The chain rule and the displayed formula for $B_P$ prove linear conjugacy. Conversely take any left-right affine equivalence. The $p$-fold additive difference of a function $f$ is obtained by successively applying $f(z)\mapsto f(z+h)-f(z)$ in the $p$ directions. For a polynomial of total degree at most $p$ this is constant in the base point, kills lower terms and gives the full polarization of its degree-$p$ part. This follows by expansion and inclusion-exclusion. Thus the argument works also for equality of functions over $k$.

Here the Frobenius terms disappear. What remains in the $y$ output is the covector
$$
              S_P(x_1,\ldots,x_p,-)
$$
by the formal derivative formula, where the $x_i$ are the first blocks of the directions. The input radical is $x=0$ and the span of the outputs is the whole $y$ block by the zero radical. Therefore the induced input map $A$ and output map $D$ are invertible and obey
$$
 S_{P'}(Ax_1,\ldots,Ax_p,Aw)=S_P(x_1,\ldots,x_p,D^t A w).
$$
The left side is symmetric in all arguments. Hence $D^t A$ belongs to the centroid, so is a nonzero scalar. This is exactly a similarity of $S_P$, which recovers the tensor comparison.

For the reverse complexity bound on these homogeneous maps, linear conjugacy and linear left-right equivalence as polynomials are ordinary diagram questions by symmetric powers. Over $k$ for polynomial functions of degree at most $p$ one may additionally take the quotient by the span of $x_i^p-x_i$ in degrees at most $p$. These are all the relations, by reducing individual powers and interpolating on the field. Affine changes act on this quotient, realized by homogenization with a pinned last coordinate covector and the indicated quotient projection. Concretely use the vector of outputs augmented by the constant one, so an affine output change is also linear in the augmented space. Pin the corresponding polynomial map as a tensor in output space times the input polynomial module. For polynomial identities use the same construction before the quotient. This gives the ordinary TI upper bounds at fixed $p$. $\square$

## 6. Intrinsic orientations and complexity consequences

Over $k=\mathbb F_3$ use the original three linear vertices in Section 1 of the cubic construction, retaining their based coordinates. Each has a corresponding red primal slot. The polar radical, scalar axis, contracted ranks and successive radicals in the two proofs recover the slot quotients intrinsically. In the cubic part $H$ is recovered by the contraction ranks of $S$, obtained for $p\ge3$ by inserting $p-2$ copies of a lift of a nonzero element modulo $W$ and restricting to $W$. This restriction is well defined up to a common scalar. For any chosen red scalar line $L_0$, take each measured red primal quotient tensored with $L_0^\vee$. This removes the common projective scalar and gives exactly the corresponding original map. The quotient coordinates for the test can be supplied by the construction. No algorithm to recognize an unknown hypersurface as an output of the construction is required.

Consequently, asking for a rational projective isomorphism with prescribed determinant one on these three based subquotients captures the original special-linear comparison. Conversely for hypersurfaces with supplied flags and quotient coordinates and the indicated orientation conditions, impose the ambient comparison, the marked inclusions and projections, the dual and tensor operations and the determinant conditions in a diagram. This is a special-linear TI problem under the [single-product reduction](../IntermediateProblemsInTensorOrientation/fourteen-signs.md) over this field. The promise that the flags are intrinsic holds on the hard instances. A single designated diagram determinant, fixed-sign promise or self-reversal test is preserved in the same way. Thus the subquotient signs can retain the full difficulty even though the ambient determinant is automatically positive here. There is no deduction of unrestricted special-linear comparison from ordinary TI.

The ordinary comparison upper bounds transfer any valid deterministic many-one upper bounds for TI under composition, including the proposed [finite-field power-of-two witness bound](../FiniteFieldTensorEPAudit/README.md) via ordinary diagram packing. These geometry and permutation reductions do not depend on that counting theorem. The count in (3) also gives the reverse transfer for exact counts by explicit division, in the spirit of the [Universal Engine](../UniversalEngineReductions/README.md).

Finally there are large sets of different varieties with the same counts in (4). Use all $m_0$ by $m_0$ by $m_0$ tensors over the prime field. There are at least $p^{m_0^3-3m_0^2}$ orbits by the order bound for three general linear groups. For the linear variable count construction this gives $p^{\Omega(n^3)}$ pairwise nonisomorphic varieties over $k$ in one zeta class along the constructed dimensions. With the Frobenius marking the same orbit lower bound in $m_0$ holds even for geometric isomorphism, now with polynomially many variables in $m_0$ for fixed $p$. In the binary case every member is rational. This is a counting consequence of the explicit reduction, without any assertion about the generic hypersurface.
