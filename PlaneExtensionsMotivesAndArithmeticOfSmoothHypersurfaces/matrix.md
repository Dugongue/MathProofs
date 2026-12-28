# Partial derivatives on smooth hypersurfaces and border rank on planes in a smooth cubic

Two different operations on a smooth hypersurface lead to genuine transfers. The first uses the equation itself and degrees growing with the input. The second uses the equation of an incidence divisor obtained by varying a plane on a fixed cubic. The transfers use no circuit separation conjecture.

## 1. Which derivative problem?

For a form $F$ let $h_j(F)$ be the dimension over the ground field of the span of all order-$j$ ordinary partial derivatives. This is the degree-$j$ Hilbert function of the graded algebra of constant-coefficient differential operators modulo those annihilating $F$. Write $H(F)=\sum h_j(F)$. We also use $h_j^{\rm H}$ and $H^{\rm H}$ for the corresponding Hasse derivatives, defined by coefficients in $F(X+T)$ with respect to $T$. These numbers are unchanged by invertible linear coordinate changes and nonzero scalar multiples. In positive characteristic the two derivative conventions can differ. For example ordinary derivatives kill a $p$-th power in positive orders. The Jacobian ring is yet a third object.

In **fixed degree** $D$, on an explicit list of coefficients or monomials in $n$ variables, all these derivative ranks are computable in deterministic polynomial time over a fixed finite field or over the rationals. There are at most $(n+1)^D$ monomials of each relevant degree. Form each matrix and take its rank. The annihilating operators through order $D$ are the corresponding kernels, and all operators in higher orders annihilate the form. For the ordinary polynomial ring of differential operators one may adjoin all monomials of order $D+1$ to generate the ideal. Thus the general hardness theorem for derivatives does not imply PSPACE hardness of these tests for explicit cubics, or for degree $p+1$ at a fixed prime, unless $\mathsf P=\mathsf{PSPACE}$.

## 2. A growing-degree theorem

**Theorem.** Fix any prime $p$. For forms given by sparse lists with polynomially bounded total degree, each of the following comparison problems is PSPACE-complete under polynomial-time many-one reductions, even with the promises below.

* Equality of the entire ordinary derivative Hilbert functions, of total dimensions, or of the dimensions in order $\lfloor D/2\rfloor$ alone.
* The same comparisons using Hasse derivatives.

Each pair consists of smooth geometrically integral Fano hypersurfaces of the same degree $D=p^a+1$ over $\mathbb F_p$, differing in **one variable occurrence of a single monomial**. At fixed format their point functors on all finite commutative $\mathbb F_p$-algebras are naturally isomorphic, their zeta functions coincide and their Jacobian rings have the same Hilbert function. The same comparisons are PSPACE-complete for the integral equations viewed over $\mathbb Q$, with smooth Fano hypersurfaces and good reduction at the chosen prime. The same instances give the same answers in both characteristics. For order supplied as input one can arrange a difference of zero or exactly two.

This uses [Ganz, Theorem 5.3 and Proposition 4.1](https://hexagonmath.org/pdf/2612.05789v1#page=24) for sparse multilinear forms and polynomial-space rank. We give the transfer, including the effect of the extra monomials.

Take the pair $P_0,P_1$ of degree $2m$ in that theorem. Their order ranks agree except for a difference $2w$ in degree $m$, where $w$ is a bit encoding the decision and the sign can be fixed by ordering the pair. Their derivative matrices are totally unimodular, hence the same assertion holds in every characteristic. We take $m\ge2$ as in the construction with a padded tape. Choose $s=p^a$ the least such power with $D=s+1\ge2m$. Multiply each form by the product of $b=D-2m$ fresh variables, obtaining squarefree-in-each-variable forms $Q_i$. Use empty product one. For either derivative convention,

$$
 \sum_j h_j(Q_i)t^j=(1+t)^b\sum_j h_j(P_i)t^j .
$$

Indeed differentiating a chosen subset of the new variables leaves a distinct complementary monomial. Repetition kills a multilinear monomial. Thus the difference of the generating polynomials is exactly $2wt^m(1+t)^b$.

Place the variables of $Q_i$ in the $x$ column of four columns $x,u,y,v$ each of length $n$, padding as necessary so $4n>D$ and $4n-2\ge4$. Take

$$
 F_i=Q_i(x)+R,\qquad R=\sum_l(x_l^s u_l+x_l^s y_l-y_l^s x_l+u_l^s v_l-v_l^s u_l).
 \tag{1}
$$

The number of variables, monomials and the degree remain polynomial. In characteristic $p$ the four blocks of the gradient are
$$
 (\nabla Q_i-y^{[s]},\ x^{[s]}-v^{[s]},\ x^{[s]},\ u^{[s]}).
$$
Only the origin annihilates all of them. The projective singular locus over $\mathbb Z_{(p)}$ is proper and misses the closed fiber, proving smoothness in characteristic zero too. Smoothness in the indicated dimensions gives geometric integrality by projective intersection. Adjunction gives an ample anticanonical bundle. The gradient entries form a homogeneous system of parameters, hence a regular sequence, in either characteristic. Consequently the Jacobian ring has Hilbert series $(1+t+\cdots+t^{s-1})^{4n}$.

For $2\le j\le D-2$ the derivative matrix in each convention splits into blocks for $Q_i$ and $R$ up to zero rows and columns. Indeed the row and column monomials for $Q_i$ are squarefree in the $x$ variables alone. Every divisor of degree at least two of any monomial of $R$ either repeats a variable or uses some variable outside $x$. Thus the two supports are disjoint on both sides. The difference at every such order is inherited exactly. In particular the middle difference is $2w\binom b{\lfloor b/2\rfloor}$ and the difference at order $m$ is $2w$.

At order zero the rank is one. At order one it is $4n$, by linear independence of the gradient entries. At order $D$ it is one by the multilinear terms. At order $s$ the Hasse derivatives in the individual pure directions $X_l^s$, for $X=x,u,y,v$, give the independent linear forms $u_l+y_l,v_l,-x_l,-u_l$. In characteristic zero ordinary and Hasse ranks agree. In characteristic $p$ the ordinary order-$s$ derivatives of $R$ are all zero since $s\ge3$ and each first derivative is a sum of $s$-th powers. The order-$s$ ordinary rank of $Q_i$ equals its first rank by transposition of squarefree matrices, and is the same for the two inputs. This proves total difference $2^{b+1}w$ and establishes all the equivalences.

Membership in PSPACE follows by the cited polynomial-space rank procedure. The monomial indices use polynomially many bits, and any entry is obtained by scanning the list and applying integer binomial or falling-factorial coefficients. Their bit lengths are polynomial for unary degree bounds. Sum or compare the ranks with polynomially many bits. No recognition of smoothness or the other promises is required.

**Single-equation thresholds.** Total dimension at least a binary threshold is also PSPACE-complete on these smooth forms. Apply [Ganz, Corollary 4.2](https://hexagonmath.org/pdf/2612.05789v1#page=21) for total dimension to one $P$ and use the same construction. In orders $2$ through $D-2$ add the ranks of $R$ to those of $Q$ as above. Their sum for $Q$ is $2^b H(P)-2-2h_1(Q)$ by squarefree symmetry. The first rank is found by ordinary polynomial-size linear algebra on the first derivatives of a sparse list. All the $R$ ranks are easy since each monomial supported on two variables has only $O(D)$ divisors of a given order. The four endpoint ranks are as above. This gives an affine change of threshold with slope $2^b$ and a polynomial-time computable offset.

### Common point data

Extend the [four-column argument](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) to $s=p^a$. Let $K=\mathbb F_{p^j}$ and sum a nontrivial additive character of the absolute trace of $cF_i$ over the affine columns, with $c\ne0$ in $K$. The two sums over $y,v$ require each coordinate $z$ of $x,u$ to satisfy
$$
                    (cz^s)^s=cz
$$
by adjointness of Frobenius and its inverse for the trace. If there are nonzero solutions they constitute, together with zero, $z_0 E$ for one such solution $z_0$ and $E=\mathbb F_{p^{\gcd(j,2a)}}$, by taking ratios. Moreover $\gamma=cz_0^{s+1}$ is fixed by $s$-power Frobenius, so belongs to $E^\times$. Substitution $x=z_0 X,u=z_0 U$ leaves the trace from $E$ to $\mathbb F_p$ of

$$
             [K:E]\gamma(Q_i(X)+\textstyle\sum_l X_l^s U_l).
$$

If $p$ divides $[K:E]$ this trace is zero. Otherwise summation in $U$ forces $X=0$. Both cases give independence of $Q_i$, as does the case with only the zero solution. Additive orthogonality and projectivization give equal counts over every finite extension.

For finite-algebra naturality, match geometric points in Frobenius cycles of each length using the counts over extensions and induction on that length. At a representative of each cycle choose a projective affine chart and all but one of the affine coordinates as local parameters, with the remaining partial derivative nonzero. Transport choices by Frobenius. Over a finite local algebra, each lift of the residue point is uniquely determined by the increments in the chosen parameters from their residue-field lifts. The residue field embeds canonically by lifting the roots of $T^{|k|}-T$ where $k$ is that residue field. These lifts are compatible under residue extensions by uniqueness. The remaining coordinate lifts uniquely by the simple-root condition through nilpotent layers. Use the same increments at the matched point. This is natural under local maps, and extending over products gives the required bijections because a map to a local ring factors through one component.

### Stronger common invariants for the hard pairs

**Corollary.** The same PSPACE-complete comparisons in characteristic $p$ hold on pairs having isomorphic Chow motives as algebra objects with hyperplane class and trace, with coefficients $\mathbb Z[1/p]$. They have the same class in the modified Grothendieck ring and satisfy the integral Tate cycle isomorphism away from $p$ on every product. The complexity input is still the sparse pair. There is no augmented input containing a list of cycles.

**Proof.** The decomposition in [the motivic note, Sections 1–2](structure.md) applies with the Frobenius power $s=p^a$ throughout in place of $p$. To make this precise put $d=2n-1$ and $R_i(x,u)=Q_i(x)+\sum x_l^s u_l$. The exceptional scheme is now the fixed scheme of coordinatewise $s^2$-power on $\mathbf P^d$, and the cover of it is

$$
                  c^s-c=R_i(x,u).
$$

Its degree is $s$, a unit in the coefficient ring. On the complement the radicial change of base has degree $s^d$. The two linear rows there are $W$ and $W^{[s^2]}$. The excess-intersection calculation uses $(1-(-s)^{j+1})/(s+1)$ in dimension $j$, so the two middle generators have determinant $-(-s)^{d+1}$ and the augmented block has pairing scaled by $(-s)^d$. All needed inverses exist. The proof of the motivic splitting, multiplication rules and modified class therefore carries over, without using the first-two-count criterion of that note for this larger Frobenius power.

In fact the two covers are explicitly isomorphic over a permutation of the exceptional base. Keep the part $x=0$ fixed. Elsewhere normalize at the first nonzero $x_l=1$. On these finite reduced strata replace $u_l$ by $u_l+Q_0(x)-Q_1(x)$ and leave $x,c$ and all other entries unchanged. This preserves the $s^2$-fixed base since the coefficients lie in $\mathbb F_p$. The target right hand side becomes the source right hand side. The inverse uses the opposite translation. The formulas commute with $p$-power Frobenius and thus descend to the prime field. The incidence correspondences give the claimed isomorphism, and tensoring the split finite étale summands gives the assertion on products. In particular it would be incorrect to deduce equality of the derivative Hilbert functions from these common motivic invariants. The pairs with nonzero middle difference already have distinct Hilbert functions. These pairs are even geometrically nonisomorphic. In dimension at least four the geometric Picard group of a smooth hypersurface is generated by the hyperplane class by [SGA 2, XII, Corollary 3.7](https://arxiv.org/pdf/math/0511279#page=129). Any abstract isomorphism respects that ample generator and extends to a linear projective one by the hypersurface ideal sequence twisted by one. Scalar extension preserves matrix ranks, and the derivative ranks are invariant under linear changes and scalar multiplication.

### Integral refinement

The block argument also preserves an integral summand. Given a homogeneous multilinear $P$ of degree $D=2m\ge6$, use (1) with $Q=P$ and $s=D-1$, now without requiring $s$ to be a prime power. The gradient argument works modulo every prime divisor of $s$, and the generic fiber is smooth Fano. The integral order-$m$ derivative cokernel contains the corresponding cokernel for $P$ as a direct summand up to free summands. The other block is the explicit correction for $R$, of polynomial support in each order. With [Ganz, Theorem 7.1](https://hexagonmath.org/pdf/2612.05789v1#page=29) this realizes the torsion of the polynomial-space accessible symmetric integer matrices with even diagonal under the size bounds there as a summand. The tape sizes in that construction can be padded to make $m\ge3$.

One can remove the extra torsion for the *coefficient* matrix with entries $[X^{\alpha+\beta}]F$ for $|\alpha|=|\beta|=m$, equivalently contraction after replacing each individual monomial by its divided-power counterpart in the given coordinates. For $P$ this matrix agrees with the derivative matrix up to zero rows and columns. In each four-variable correction the coefficient matrix couples pure powers of order $m$ to monomials of type $X^{m-1}Y$, one for each directed monomial $X^sY$ of $R$ with $X,Y$ individual variables. The four rows for the pure powers have disjoint nonempty supports in the mixed columns, each with a unit entry. The opposite block is the transpose and the diagonal blocks vanish. All nonzero Smith factors of this correction are therefore units. This last assertion concerns the specified coefficient matrix. For ordinary integral differentiation there are additional factorials.

## 3. Five slices from planes in one fixed smooth cubic

Let $r\ge1$. Take spaces $A,B,C,Z$ of dimensions $5,r,5r,r$, with $C=A^*\otimes B^*$. Inside the $x$ column of (1) place coordinates $(a,b,c,z)$ on their direct sum. Take $s=2$ and

$$
             Q(x)=c(a,b)=\sum_{i=1}^5\sum_{j=1}^r a_i b_j c_{ij}.
$$

This cubic $X$ is smooth over $\mathbb F_2$ and over $\mathbb Q$ by the gradient and lifting argument. It is rational over both fields. Indeed color $a,b$ red and $c$ blue, and color the remaining $x$ coordinates arbitrarily. Give $u,y$ the opposite colors from $x$ and $v$ the same colors as $x$. Every monomial uses both colors, so two complementary coordinate planes of equal dimension lie on $X$. Given generic directions in these planes the joining line has a unique third intersection, rational in the directions by the two nonzero bidegree pieces $(1,2),(2,1)$. This inverts the pair of projections on dense opens.

The following three linear spaces lie on $X$, with unused coordinates zero.
$$
 \mathbb P(A\oplus B),\qquad
 \mathbb P(A\oplus C\oplus Z),\qquad
 \mathbb P(B\oplus C\oplus Z).
$$
Their pairwise intersections identify $\mathbb P(A),\mathbb P(B)$ and $\mathbb P(C\oplus Z)$. Vary an $(r-1)$-plane $\mathbb P(W)$ in the last intersection. For a point in each of $\mathbb P(A),\mathbb P(B),\mathbb P(W)$, ask if their spanning plane lies in $X$. This incidence on their product is defined by one trilinear form $T_W$. Indeed on the span the restriction is just $\lambda\mu\nu\,c(a,b)$ with $(c,z)\in W$ and $\lambda,\mu,\nu$ the three independent scalar coordinates. This also identifies the incidence scheme, including the case of an identically zero equation.

On the Grassmannian chart where $W$ projects isomorphically to $Z$, write $W$ as the graph of $f:Z\to C$. Using that projection for the frame gives
$$
                 T_W(a,b,z)=f(z)(a,b).
$$
Thus **the entire chart is linearly identified with the full five-slice tensor space**. There is no loss of parameters or extra factor. The cubic and all three displayed planes stay fixed at each size. Only $W$ moves. The ambient projective dimension is $O(r)$.

The same incidence construction exists over any infinite field if the explicit smooth cubic is replaced by a general completion. To see this, put $S=A\oplus B\oplus C\oplus Z$ in two equally sized color spaces of dimension $N=\dim S$ each as above, and add all mixed-color cubic perturbations vanishing on $S$. Outside the two color planes and $\mathbb P(S)$ some product of coordinates of opposite colors is nonzero with one coordinate outside $S$. Its multiples by all linear forms supply arbitrary first jets. Along a color plane outside $\mathbb P(S)$ the square of a nonzero extra coordinate times each opposite-color coordinate supplies $N$ independent derivatives, exceeding the point dimension $N-1$. On $\mathbb P(S)$ with both colors present, the product of two nonzero coordinates of opposite colors times every extra coordinate supplies $N$ independent derivatives. On its red part alone, a nonzero red square times all extra blue coordinates supplies $\dim S_{\rm red}$ independent derivatives, and the blue case is symmetric. Thus in each stratum the incidence of a singular point projects to a proper subset by dimension. The good open has a rational point over an infinite field. The two color planes give rationality as before, as both mixed pieces are generically nonzero.

### Defining degree and scheme structure

Work geometrically over an algebraically closed field. On $G=\operatorname{Gr}(r,C\oplus Z)$ let $Y_r$ denote the locus where this trilinear incidence equation has border rank at most $r$. Use the ideal of the reduced secant cone in local frames of $W$. The ideals agree on overlaps by basis invariance. Equivalently this is the pullback along the section of the corresponding bundle of tensors. The preceding chart identifies its scheme with the five-slice secant cone.

Subject to [Ganz, Theorems 1.1–1.3](https://hexagonmath.org/pdf/2612.05634v1#page=5), the following hold.

1. The least degree bound for homogeneous equations defining $Y_r$ set-theoretically in the Plücker embedding of $G$ is $\exp(\Theta(r^2))$. For the lower bound restrict to the graph chart. Each Plücker coordinate has degree at most $r$ in the matrix entries. Hence equations of degree $D$ there would give equations of degree at most $rD$ for the full cone. For the upper bound use homogeneous cone equations of degree at most $\exp(O(r^2))$ on every standard chart. Each entry of a pivot-normalized frame is a ratio of Plücker coordinates or a constant, by Cramer's rule, and the tensor is linear in that frame. Clear the pivot denominators and multiply once more by the pivot to vanish outside the chart. The resulting collection cuts out precisely $Y_r$ on $G$. If desired include the Grassmannian quadrics.
2. Every affine scheme given by a division-free arithmetic circuit system of size $l$ is the scheme-theoretic pullback of $Y_r$ along an affine-linear embedding in this chart with $r=O(l+1)$. Compose the embedding of Theorem 1.2 with the graph map. Likewise the collision pencils of Theorem 1.3 give curves of Plücker degree at most $r$ whose affine portions meet $Y_r$ in one point of length $\exp(\Omega(r^2))$ or that many simple points. The degree bound follows by homogenizing the minors of an affine-linear pencil and cancelling common factors.
3. The same affine pullbacks and lower bound for defining degree hold for border cactus rank, using its reduced cone as in that paper. All assertions about scheme structure here concern pullback ideals. Taking radicals after restriction would lose the length statements.

This gives a geometric interpretation of tensor families, with every moving graph an actual plane of the same cubic. A matrix over a power-series ring gives the corresponding family directly, and the graph identification preserves congruences to every order on the chart. An assertion that these are degenerations of the **ambient cubic** would be substantially different.

## 4. Two limits on transfers

**Smooth endpoints.** Let two projective hypersurfaces of the same degree $d\ge3$ over a discrete valuation ring have smooth special fibers. A projective linear comparison over the fraction field extends over the ring. Indeed lift its matrix and use elementary divisors, absorbing the two integral changes of basis into the two equations. Rescale the matrix so the exponents have minimum zero and maximum $a$. With uniformizer $\pi$ and after absorbing a unit the equations satisfy
$$
             G(X)=\pi^{-b}F(\pi^{a_i}X_i).
$$
Every monomial present after reduction of $F$ has weight at least $b$ by integrality of $G$. Every one present after reduction of $G$ has weight at most $b$ by integrality of $F$. At a coordinate of weight zero smoothness of the first special fiber requires a monomial $X_i^{d-1}X_j$ including possibly $j=i$, so $b\le a$. The same test on the second fiber at weight $a$ gives $b\ge(d-1)a$. Hence $a=b=0$. In particular one cannot deduce a new smooth special projective orbit from an isotrivial generic equation by allowing poles in the coordinate change.

**Lines on a smooth cubic.** The full scheme of lines on a smooth cubic in $\mathbb P^N$ is smooth of dimension $2N-6$ wherever nonempty. At a geometric line the normal partials are binary quadrics with no common zero. Two linear combinations are coprime, since one may first choose a nonzero quadric and then avoid its finitely many roots. The multiples of this pair by binary linear forms span all binary cubics. Indeed no linear syzygy is possible and both spaces have dimension four. These products lie in the image of the differential of restriction to a line, by substituting first-order graphs in the Grassmannian chart. The four defining coefficients thus have independent differentials. Consequently arbitrary singularities in the affine pullbacks of Section 3, or on [schemes of larger planes](../UniversalIncidenceOnSmoothFanoHypersurfaces/circuits.md), do not yield such singularities on the full line scheme of a smooth cubic.

The exponential bound in Section 3 measures degrees of equations for a specified incidence condition. It gives no general lower bound on Boolean running time or on arithmetic circuits, and no such bound for distinguishing isomorphism classes of hypersurfaces.
