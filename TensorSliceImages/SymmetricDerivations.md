# Derivations of symmetric powers of a general trilinear form

Let $k$ be algebraically closed of characteristic zero or characteristic $p>d$, and let $X,Y,Z$ be $n$-dimensional spaces. Assume $2\le d$ and $d+2<n$. A trilinear form $T$ defines a trilinear form $F$ on $S^d X,S^dY,S^dZ$ by
$$
 F(x^d,y^d,z^d)=T(x,y,z)^d .
$$
Indeed pure powers span these symmetric powers and polarization is valid in this characteristic. A derivation of $T$ is a triple $(A,B,C)$ of endomorphisms with
$$
 T(Ax,y,z)+T(x,By,z)+T(x,y,Cz)=0
$$
identically. Write $\rho_d(A)x^d=d x^{d-1}Ax$ for the differential of the symmetric power action.

**Theorem.** On a nonempty Zariski open set of trilinear forms, every derivation of $F$ has the form $(\rho_d(A),\rho_d(B),\rho_d(C))$ for a unique derivation of $T$.

The argument gives explicit sufficient conditions on each of the three slice pencils. It applies over other ground fields when the conditions hold after scalar extension. It gives no probability estimate over fixed finite fields, and makes no claim for the modular range $p\le d$.

## A regularity condition

Write $M(x)$ for the matrix of $T(x,-,-)$ with rows indexed by $Y$ and columns by $Z$. Require $\det M(x)$ irreducible and, at a general point of its zero locus, $\operatorname{rank}M(x)=n-1$. Write $y,z$ for nonzero vectors on the left and right kernel lines. Set
$$
 T_c b=T(-,b,c)\in X^*,\qquad U b=T_z b,\qquad V c=T_c y,\qquad a=T_z y .
$$
We require $U,V$ of rank $n-1$, so both have image $x^\perp$. Take $0\ne c_0\in\ker V$.

For general $c\in Z$ require $T_c$ invertible and $H=T_c^{-1}T_{c_0}$ to have $n$ distinct eigenvalues. Zero is an eigenvalue since $H y=0$. Require also that $U$ map the direct sum of the nonzero eigenspaces onto $x^\perp$, equivalently $\operatorname{rank}(UH)=n-1$. Impose the analogous conditions after cycling the three spaces.

## The two kernel lines force tangency

Let $(P,Q,R)$ be a derivation of $F$. Fix a point $x$ as above and view $P(x^d)$ as a homogeneous degree-$d$ polynomial $w$ on $X^*$. For $b\in Y,c\in Z$ set $t=T_c b$. Then
$$
 F(Px^d,b^d,c^d)=w(t).
$$
Differentiate the derivation identity once in $b$ along $y$ and once in $c$ along $z$. The term containing $Q$ vanishes because the last argument is differentiated along the right kernel of $M(x)$. Likewise the term with $R$ vanishes by the left kernel. With $D_v$ denoting directional derivative, this gives
$$
 D_a w(t)+D_{Ub}D_{Vc} w(t)=0. \tag{1}
$$

Fix general $c$ and $t$ and make the substitution
$$
 c\longmapsto c+\lambda c_0,\qquad
 b=(I+\lambda H)^{-1}T_c^{-1}t .
$$
This keeps $t$ and $V c$ fixed. Write $T_c^{-1}t$ as the sum of its eigencomponents $b_\mu$ for $H$. Then
$$
 U b=U b_0+\sum_{\mu\ne0}\frac{U b_\mu}{1+\lambda\mu} .
$$

Taking the coefficients at the distinct simple poles in (1) gives $D_{U b_\mu}D_{Vc}w(t)=0$ for all $\mu\ne0$. For general $t$ the $b_\mu$ span their respective eigenlines. By the rank condition their images span $x^\perp$. Varying $c$ now gives
$$
 D_uD_v w(t)=0 \quad\text{for all } u,v\in x^\perp,\ t\in X^*. \tag{2}
$$
Here the identities first hold on dense open sets and then extend polynomially.

Condition (2) extends to **all** $x\in X$, with $w=P(x^d)$ depending on $x$. Indeed $x^\perp$ is spanned for nonzero $x$ by the forms $x_i e_j^*-x_j e_i^*$ in coordinates. Using two such forms in (2) gives polynomials of degree $d+2$ in $x$. They vanish on a dense subset of the irreducible degree-$n$ hypersurface. Since $d+2<n$ they vanish identically.

In coordinates with $x$ the first basis vector, (2) means that each monomial of $w$ contains at most one factor among the remaining coordinates. This uses the characteristic assumption. Thus $w(t)$ is divisible by $t(x)^{d-1}$. Treating $x$ as indeterminates gives the same divisibility over $k(x)$, and Gauss's lemma gives it in the full polynomial ring since $t(x)$ is primitive over $k[x]$. The quotient has bidegree $(1,1)$, so it is $d\,t(Ax)$ for a unique $A$. This proves $P=\rho_d(A)$. The other two modes give $Q=\rho_d(B)$ and $R=\rho_d(C)$.

Substituting into the derivation identity and canceling the nonzero polynomial $d\,T(x,y,z)^{d-1}$ gives the original derivation identity. Conversely every original derivation induces one by the same formula. This proves the theorem under the stated pencil conditions.

## Genericity

The condition that the determinant polynomial be nonzero and irreducible is open. Reducible forms of fixed degree lie in the finite union of the closed images of projective multiplication maps for the possible degree splits. An example has $x_1$ on the diagonal, $x_2$ immediately above the diagonal, $x_3$ in the lower left corner, and zero elsewhere. Its determinant $x_1^n+(-1)^{n-1} x_2^{n-1}x_3$ is irreducible by primitivity and linearity in $x_3$. On any irreducible determinant hypersurface the general point has corank one, since all first derivatives vanish at corank at least two and a nonconstant irreducible polynomial over a perfect field cannot have all partial derivatives zero.

For the remaining open conditions consider the incidence of $T,[x],[y],[z]$ satisfying $T(x,y,-)=T(x,-,z)=0$. It is irreducible. It is a vector bundle over the product of three projective spaces because the linear conditions on $T$ have constant rank $2n-1$. It dominates tensor space, since every nonzero positive-degree homogeneous determinant vanishes somewhere in projective space and a singular matrix has both kernel lines. The additional conditions are open on this incidence. Indeed on the rank-$n-1$ locus the kernel line of $V$ is given locally by minors, and existence of a general $c$ satisfying the required nonvanishings amounts to requiring that the relevant polynomials in $c$ are not identically zero.

Here is an incidence point verifying nonemptiness. Use the same coordinate symbols in the three spaces and their duals. Set $x=y=z=e_1$, $c_0=e_2$, $c=e_3$. Specify the first three matrices $T_{e_i}$ by their columns as follows.
$$
\begin{aligned}
 T_{e_1}&=(e_3,e_2,e_3,e_4,\ldots,e_n),\\
 T_{e_2}&=(0,e_1,e_3,\lambda_4 e_4,\ldots,\lambda_n e_n),\\
 T_{e_3}&=(e_2,e_3,e_1,e_4,\ldots,e_n).
\end{aligned}
$$
Choose the $\lambda_j$ distinct and outside $\{0,1,-1\}$. For $j\ge4$ let $T_{e_j}$ have first column $e_j$, column $j$ equal to $e_1$, and all others zero. Then $M(x)=\operatorname{diag}(0,1,\ldots,1)$, and $U,V$ have image $x^\perp$ with $\ker V=k e_2$. The operator $H$ kills $e_1$, exchanges $e_2,e_3$, and acts by $\lambda_j$ on $e_j$ for $j\ge4$. Its nonzero eigenspaces span the last $n-1$ coordinates and $U$ is injective on their sum.

The nonempty open subset thus projects dominantly, and its constructible image contains a nonempty open subset of tensor space. Intersect this with the open condition on the determinant. For each tensor in the intersection, over the corank-one locus the two kernel lines are uniquely determined and vary regularly. Hence the additional conditions hold at a nonempty open subset of its irreducible determinant hypersurface, as required. Intersecting the three corresponding dense open subsets of tensor space finishes the proof. $\square$

## A modular consequence for spans of pure powers

Now allow arbitrary $d\ge1$ in characteristic $p>0$. Put
$$
 L_d(X)=\operatorname{span}_k\{x^d:x\in X\}\subseteq S^d X
$$
over an algebraically closed field. Define the lifted form on $L_d(X),L_d(Y),L_d(Z)$ by the same formula on pure powers.

**Corollary.** For $n\ge17$ there is one nonempty Zariski open set of forms $T$ on which every such lift has only scalar derivations, simultaneously for all $d$ whose base-$p$ digits are at most $n-3$. Scalar derivations are triples of scalar operators whose scalars sum to zero. The digit condition holds for all sufficiently large $n$ in any family with $\dim L_d(X)$ polynomially bounded in $n$.

The result concerns these particular subspaces of symmetric powers. Other subquotients, including exterior powers, are outside the assertion.

### A scalar-derivation example in every characteristic

Index all bases by $\mathbf Z/n$. Give $T$ coefficient one on the triples $(i,i+a,i+b)$ for
$$
 (a,b)\in\{(0,0),(1,7),(3,4),(7,5)\},
$$
and zero elsewhere. Each pair of modes has a set of four offsets, up to a common sign, from among
$$
 \{0,1,3,7\},\quad \{0,7,4,5\},\quad \{0,6,1,-2\}.
$$
In each set the twelve ordered differences between distinct elements are distinct modulo $n$ for $n\ge17$. Indeed the positive differences are distinct and at most eight.

For two distinct labels $u,v$ of one mode, in either other mode they have at most one common neighbor, by the difference property. Among the four supported triples through $u$ choose one in which neither other label is adjacent to $v$. Evaluating the derivation identity after changing $u$ to $v$ isolates the $(u,v)$ entry of the derivation operator, since the unchanged two labels occur together in only one triple. Thus the three operators are diagonal.

Write their diagonal lists as $x,y,z$, and write $t$ for the invertible shift on lists, $(t y)_i=y_{i+1}$. The diagonal equations are $x+t^a y+t^b z=0$. Subtract the first equation and put $m_j=1+t+\cdots+t^{j-1}$. Then the following matrix kills the column with entries $(t-1)y,(t-1)z$.
$$
 \begin{pmatrix}
 1&m_7\\
 m_3&m_4\\
 m_7&m_5
 \end{pmatrix}.
$$
Its two minors on adjacent rows generate the unit ideal over $\mathbf Z[t,t^{-1}]$. Indeed, putting $f=(m_4-m_3m_7)/t$ and $g=(m_3m_5-m_7m_4)/t^3$, direct expansion gives
$$
 (t^3+t^2+t)f-(t^4+t^3+t^2+1)g=1 .
$$
Each minor annihilates both entries by the adjugate identity. Thus $y,z$ are constant, and so is $x=-y-z$. This witness proves by a maximal rank condition that having only scalar derivations holds on a nonempty open set, in every characteristic.

### Products of forms

For any nonzero form $A$ let $I_i(A)$ denote the image of the linear map sending an endomorphism of mode $i$ to its action in that slot on $A$. Having only scalar derivations is equivalent to injectivity of these three maps and a direct sum of the subspaces $I_i(A)/kA$ in the quotient of the tensor space by $kA$. Indeed a relation modulo the line can be adjusted by a scalar operator in one mode to become a derivation.

For two forms $A,B$ write $A\boxtimes B$ for the tensor product with corresponding modes merged. Then
$$
 I_i(A\boxtimes B)=I_i(A)\otimes I_i(B),
$$
since endomorphisms of the merged space are spanned by simple tensors of endomorphisms. Injectivity is preserved. If $A,B$ each have only scalar derivations, split their ambient tensor spaces into the form line, one complementary summand for each $I_i$ modulo that line, and any remaining complement. In the product decomposition the three displayed image spaces occupy disjoint summands except for the common form line. Thus the merged product again has only scalar derivations.

### Frobenius digits

Write $d=\sum_j d_j p^j$. There is a natural isomorphism
$$
 L_d(X)\cong \bigotimes_{j:d_j>0}(S^{d_j}X)^{[p^j]},
$$
where brackets indicate Frobenius twist. In coordinates the map from right to left multiplies the basis monomials after multiplying their exponent vectors by the respective $p^j$. The resulting monomials are distinct by base-$p$ expansion. The image contains every pure power by the binomial theorem in characteristic $p$. Conversely these powers span the whole image because their coefficient functions are distinct monomials times nonzero constants, using $d_j<p$ and the infinitude of the field. Evaluation on pure powers identifies the lifted form with the merged product of the corresponding Frobenius twists of the smaller lifts. In particular the prescribed lift is well defined.

Intersect the open set for scalar derivations with those of the theorem for the finitely many digit values between $2$ and $\min(p-1,n-3)$. The digit-one lift is the original form. On this intersection all the factors have only scalar derivations, and the same is true after Frobenius twists by invariance of matrix rank. The product argument proves the corollary. Finally
$$
 \dim L_d(X)=\prod_{j:d_j>0}\binom{n+d_j-1}{d_j}.
$$
Even one digit at least $n-2$ makes this exponential in $n$. $\square$
