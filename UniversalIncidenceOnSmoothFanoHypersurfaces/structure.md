# Arithmetic isomorphism loci in a pencil of rational cubic tenfolds

Consider the problem of finding a parameter at which one member of a family is abstractly isomorphic to a fixed variety. All varieties below can be taken to be rational Fano cubics. The parameter question has very different behavior from isomorphism of two given cubics.

## Results

1. One integral pencil in $\mathbb P^{11}$ has smooth rational members over $\mathbb Q$ at **every integer parameter**. A member at an integer is isomorphic to the distinguished member, even geometrically, exactly at zero. More generally several simultaneous parameters admit an exact test over arbitrary rings, including rings with two-torsion.
2. For every fixed bound $b$ and every system of rational polynomial equations, one polynomial substitution into that same pencil makes the isomorphism locus equal to the solution set on points over **every field of degree at most $b$ over any purely transcendental extension of $\mathbb Q$**. All specializations at those points of parameter space are smooth. A fixed finite set of good congruences at integer parameters may be imposed at the same time.
3. A fixed integral parameter problem for these tenfolds is complete among computably enumerable problems. It has a solution over every proper overring of $\mathbb Z$ in $\mathbb Q$ and over every local integer ring $\mathbb Z_p$. The parameter locus for linear comparison has the counts of affine space over every finite ring.
4. In characteristic two every parameter is smooth. There are families of these cubic tenfolds over affine space over $\mathbb F_2[t]$ for which even the **relative functors of points on all finite rings** agree with a constant family. Existence of an $\mathbb F_2(t)$-rational parameter giving a geometrically isomorphic fiber is undecidable. With more blocks one can instead prescribe an arbitrary closed subscheme as the isomorphism locus over a specified open base, keeping the same relative finite-ring property.

The proof starts with the four blocks of the [common-zeta hypersurface construction, Sections 1 and 3](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md) in characteristic two. An integral lift changes the signs of the appropriate terms. Its polarization has a particularly small centroid once a mixed term joins three blocks. This detects even infinitesimal variation at the distinguished member. None of these results uses an effective height conjecture.

## 1. The pencil and its exact test

Use coordinates $z_i,w_i,u_i,v_i$ for $1\le i\le 3m$, $m\ge1$, and put
$$
 \begin{split}
 B(z,w,u,v)&=zw(z+w)+uv(u+v)+z^2u,\\
 F_{\mathbf a}&=\sum_i B(z_i,w_i,u_i,v_i)
      +\sum_{j=1}^{m} a_j z_{3j-2} z_{3j-1} z_{3j}.
 \end{split}                                                        \tag{1}
$$
Write $X_{\mathbf a}$ for the projective cubic it defines. For $m=1$ write $X_a$ and $X_0$. The distinguished polynomial in any format is $F_{\mathbf 0}$.

**Proposition 1.** Over any commutative ring $R$ with identity, an invertible linear substitution and a unit multiplier identify $F_{\mathbf a}$ with $F_{\mathbf 0}$ if and only if all $a_j=0$. This remains true for abstract isomorphism of the relative hypersurfaces on the open base where both are smooth.

**Proof for linear substitutions.** Use the symmetric trilinear polarization, defined by the coefficient of $t_1t_2t_3$ on a sum of three vectors with coefficients $t_i$. Over the integers the polarization of every $B$ is twice an integral trilinear form. Reduce a proposed equivalence modulo $2R$. The polarization of the distinguished form vanishes and the polarization of each mixed term has a private entry equal to its coefficient. Hence $a_j=2b_j$ for some $b_j\in R$.

Now use $R'=R/\operatorname{Ann}_R(2)$. Cancelling the common factor two in the polarization identities gives equivalent trilinear forms over $R'$. On the deformed side the new form $T_{\mathbf b}$ has half the integral polarizations of the $B$ and the ordinary polarizations of mixed terms with coefficients $b_j$. The other side has $T_{\mathbf 0}$. Each $b_j$ is well defined in $R'$.

We compute the centroid, consisting of endomorphisms movable between any two arguments of the form. This works over *every* ring for $T_{\mathbf b}$, even if two is zero there. If $A(h)$ is the symmetric matrix obtained by inserting $h$ in one slot, an endomorphism $D$ belongs to the centroid precisely when $A(h)D$ is symmetric for every $h$.

Inserting $w_i$ or $v_i$, meaning the corresponding basis vector, gives the matrix
$$
             J=\begin{pmatrix}1&1\\1&0\end{pmatrix}
$$
on the pair $(z_i,w_i)$ or $(u_i,v_i)$ respectively, and zero elsewhere. Since $J$ is invertible, every row block of $D$ on one such pair vanishes off that pair. Inserting $u_i$ gives $E_{11}$ on the first pair and
$$
             K=\begin{pmatrix}0&1\\1&1\end{pmatrix}
$$
on the second. Inserting $z_i$ gives $K$ on the first pair and the off-diagonal link $E_{11}$ between the two pairs, with its transpose. The remaining contribution is between two other blocks in the triple. On the first pair, symmetry after multiplication on the left by $E_{11},J,K$ forces the matrix of $D$ to be scalar. Indeed the upper-right entry is zero, the diagonals agree and the lower-left entry is zero, in that order. The link then forces the first row on the second pair to equal the first row of that scalar matrix. Symmetry with $J,K$ forces the same scalar throughout. Finally the mixed terms require equality of the three scalars on a triple after multiplication by $b_j$. Thus the centroid is the diagonal block algebra
$$
 \{(c_i)\in (R')^{3m}: b_j(c_i-c_{i'})=0
                 \text{ for all }i,i'\text{ in triple }j\}.          \tag{2}
$$

The equivalence conjugates the $3m$ individual block projections for $T_{\mathbf 0}$ to mutually orthogonal idempotents in (2) summing to the identity. Localize at any maximal ideal of $R'$. Each idempotent is still nonzero, being conjugate to a nonzero standard projection. Over a local ring the coordinates of an idempotent in (2) are all zero or one individually. There are just $3m$ coordinates for these $3m$ disjoint nonempty supports. They must all be singletons. Therefore $b_j=0$ for every $j$ in every localization, hence in $R'$. This includes the vacuous case $R'=0$. Consequently $a_j=2b_j=0$ in $R$. The identity proves the converse.

**Passage to abstract isomorphisms.** We supply the base-ring argument since a statement on geometric points alone could miss nilpotents. All the cubics (1) are flat in families. For example use a monomial order with a private $w_i$ first, giving a monic leading monomial, so every graded piece of the homogeneous coordinate ring is free. The affine charts are then flat by localization and taking the degree-zero summand.

Over a field the hyperplane class is the ample generator of the Picard group by [SGA 2, Exposé XII, Corollary 3.7](https://arxiv.org/pdf/math/0511279#page=129). The dimension is $12m-2$. An isomorphism therefore preserves the geometric hyperplane bundle. The ratio bundle is trivial already over the ground field. Indeed flat base change for global sections gives a one-dimensional space of sections, and any nonzero section trivializes the bundle after extension and hence by faithful flatness. Over an Artin local base apply this first on the residue fiber. The ratio of the two line bundles is trivial there and remains trivial by induction along the successive powers of the maximal ideal. Indeed for a square-zero step with kernel $I$ killed by the maximal ideal, the kernel of the map of unit sheaves is additively $I\otimes\mathcal O$ on the residue fiber by flatness. Its first cohomology vanishes by the cubic ideal sequence and the cohomology of projective space. The units exact sequence therefore gives injectivity on Picard groups. Over the Artin base all hyperplane sections still come uniquely from ambient linear forms by the same ideal sequence twisted by one. The complete linear systems give a projective linear extension, and the degree-three ideal sections are free of rank one generated by the equations. The multiplier is a unit. The preceding argument gives $a_j=0$.

On any Noetherian local base apply this to every quotient by a power of its maximal ideal and use the Krull intersection theorem. Localization gives the Noetherian case. Finally the proposed isomorphism and its inverse descend to a finitely generated subring containing the coefficients. This finite-presentation step can be seen on the standard affine charts by using finite covers by principal opens on which the maps land in affine charts of the target. The formulas, certificates for the covers, overlap identities and inverse identities after clearing denominators use only finitely many coefficients. Smoothness can likewise be retained on the chosen subring using the finite Jacobian certificates on the charts. This proves the abstract assertion. $\square$

In particular, for a family obtained by substituting $a_j=f_j(x)$ on the smooth open, the relative isomorphism functor to the constant member is exactly the product over the base of the zero scheme $(f_j=0)_j$ with the automorphism functor of the constant member. On the zero scheme the two equations literally agree. This is an equality of functors, with no reduction of the zero scheme. For the integral embedded version one uses linear equivalence up to unit scalar and the corresponding group of similarities.

## 2. Smoothness, rationality and a uniform specialization

**Proposition 2.** In characteristic two (1) is smooth for all parameters. In characteristic zero the distinguished member is smooth, and all integer parameter values are smooth. Every smooth member over a field is geometrically integral, Fano and rational over that field.

**Proof.** Work over an algebraic closure. In characteristic two the $w_i,v_i$ derivatives give $z_i^2,u_i^2$ and the other derivatives then force $w_i=v_i=0$ in the common gradient zero set.

In characteristic different from two and three consider one triple with parameter $a$ and omit subscripts when no confusion results. The $w,v,u$ derivatives give
$$
                  z(z+2w)=0,\qquad u(u+2v)=0,\qquad
                  2uv+v^2+z^2=0.
$$
If $z\ne0$, one has $w=-z/2$ and either $u=0$ or $(u/z)^2=4/3$. Hence the remaining equation at that index is
$$
             a z_j z_k=c_i z_i^2,\qquad
             c_i\in\{3/4,\ 3/4+4/\sqrt3,\ 3/4-4/\sqrt3\},
             \tag{3}
$$
with $j,k$ the other two indices. None of the constants vanishes outside characteristics $2,3,229$, since $27-256=-229$. In these allowed characteristics any nonzero $z_i$ thus requires the other two to be nonzero and
$$
                            a^3=c_i c_j c_k .
$$
If all $z_i$ vanish, the equations first force $u_i=v_i=0$ and then $w_i=0$. This proves smoothness at zero in the indicated characteristics. In characteristic zero all the constants in (3) have valuation $-2$ for an extension of the two-adic valuation normalized by $v(2)=1$. Thus the only possible singular parameters in a triple have valuation $-2$. In particular all integer specializations are smooth.

Smoothness gives geometric integrality by intersection of positive-dimensional hypersurface components, since two distinct factors would intersect in the ambient projective space and a repeated factor would also give singularities. Adjunction gives the ample anticanonical bundle $\mathcal O(12m-3)$. To see rationality, put the first two $z$ coordinates of each triple on one side and the third on the other. Give $w,u$ the side opposite $z$ in each block and $v$ the same side as $z$. Every monomial uses both sides, of dimensions $6m$ each. The two complementary projective planes of dimension $6m-1$ are contained in the cubic. For generic directions $A,B$ on them, the points $[A:sB]$ satisfy
$$
                           sD(A,B)+s^2 E(A,B)=0.
$$
Both pieces are nonzero by the private terms. The residual intersection $s=-D/E$ gives the rational inverse to the pair of projections on dense opens, over the given field. $\square$

**Theorem 3.** Fix $b\ge1$. Given $m$ polynomial equations $f_1=\cdots=f_m=0$ over $\mathbb Q$, one may use the single pencil $m=1$ of (1), with parameter
$$
        a(x)=\sum_{i=1}^m 2^i f_i(x)^r,\qquad r>b(m+2).               \tag{4}
$$
In this formula $m$ counts equations, independently of the single triple in the pencil. Over any field $L$ of degree at most $b$ over a rational function field over $\mathbb Q$, at **every** $x\in L^d$ the resulting cubic is smooth and
$$
 \bigwedge_i f_i(x)=0
  \iff X_{a(x)}\simeq_L X_0
  \iff X_{a(x),\overline L}\simeq_{\overline L}X_{0,\overline L}.
 \tag{5}
$$
The same test works for every number of transcendental variables and does not add unknowns. With integral input and any prescribed positive modulus $M$ one can make all equations of cubics at integral $x$ congruent to the distinguished cubic modulo $M$.

**Proof.** Put the Gauss extension of the two-adic valuation on the rational function field, taking the minimum coefficient valuation on polynomials. Multiplicativity follows by reducing primitive polynomials. Extend to $L$. With the same normalization the value group lies in $\frac1e\mathbb Z$ for some $e\le b$. Indeed elements with valuations in distinct cosets modulo $\mathbb Z$ are linearly independent over the base field, by the unique term of least valuation. Hence the index is at most the extension degree. The valuation extends further to the algebraic closure.

Among nonzero summands of (4) the valuations $i+r v(f_i)$ are distinct. Equality for distinct indices would force $r\le e(m-1)$. Each valuation is either positive, or at most $m-r/e<-2$. Therefore the sum vanishes exactly when all $f_i$ vanish, and otherwise its valuation is different from $-2$. This excludes (3) even geometrically. Propositions 1 and 2 now give (5). To impose congruences, multiply (4) by $M$ and take $r>b(m+v_2(M)+2)$. The same argument applies. $\square$

For fields with a discrete valuation trivial on the prime field in characteristic outside $\{2,3,229\}$ one can use a uniformizer instead of $2$ in (4). The constants in (3) are units and the nonzero sum has nonzero valuation. In particular the argument also works for a variable-adic valuation on a rational function field over an algebraically closed field of characteristic zero. The function field variables in (5) play a different role from variables **allowed as coefficients** in the input. The latter can change the decision problem.

The construction is polynomial size on circuits for a fixed degree bound $b$, using repeated powers or multiplication gates. For a list of rational equations on one supplied tuple the result simultaneously preserves the entire set of solutions on the tested fields. It is a point-set assertion. In general (4) changes infinitesimal structure. For a scheme assertion use (1) with one triple per equation and restrict to the smooth open, which contains the entire zero scheme whenever the distinguished member is smooth.

## 3. The bilinear problem and integral parameters

For the actual [bilinear problem, Conjecture 7.2](https://arxiv.org/pdf/2007.10632#page=17), fix a nonzero integer bilinear map $B$ between finite free modules. The input consists of rows
$$
                        \sum_{i,j} A^q_{ij} B(x_i,y_j)=c_q
$$
with integer coefficients and integer target vectors. Use all scalar entries of the row residuals as the $f_i$ in (4). For example at $b=1$ the integer assignments making the rational cubic isomorphic to $X_0$ are exactly the solutions of the original system, with the same coordinates. The same formula handles rational assignments and assignments over purely transcendental extensions. No normalization of the $B$-variables is used. For boxes the same boxes work unchanged. Thus the fixed-$B$ completeness result, including its fixed-system version with varying right sides, transfers directly whenever one uses [Theorems A and D of the bilinear comparison paper](https://hexagonmath.org/pdf/2612.00484v2#page=3). The construction of the cubic uses none of the arithmetic dependencies of those theorems.

There is a direct unconditional completeness statement independent of the fixed-$B$ result. By [Diophantine representation of enumerable predicates](https://doi.org/10.1070/IM1971v005n01ABEH001004), choose a single integer polynomial $P(k,x)$ for which existence of an integral $x$ with $P(k,x)=0$ is computably enumerable complete in $k\in\mathbb N$. Use four squares for each nonnegative quantified variable if needed. The single integral pencil substitution $a=P(k,x)$ suffices by Propositions 1 and 2. The variables, coefficient formulas and dimension of the variety are fixed. Only $k$ is input.

One can also keep the parameter degree small independently of the degree of a polynomial being encoded. Pass to elementary arithmetic circuit equations of degree at most two, with unique intermediate coordinates. The sum of their squared residuals has degree at most four and over the integers tests their simultaneous vanishing. The same construction works over any ordered field. The coefficient list of the cubic then varies by polynomials of degree at most four. These statements concern **finding parameters**, with no undecidability conclusion for an individual pair of smooth cubics. In particular no assumption about Hilbert's tenth problem over $\mathbb Q$ is being made.

## 4. A local obstruction with exact finite counts

Use the [consecutive-integer construction, Theorem C and Section 6](../ManinGanzRestrictionAndArithmetic/Reductive.md) with the polynomial $P(k,x)$ above. Put
$$
 \begin{split}
 Q&=\sum_{i=1}^8 s_i(s_i-1)+8P(k,x)^2(2z-1)^2,\qquad H=Q(Q+1),\\
                         a&=H^2 v+H-w^2 .
 \end{split}                                                       \tag{6}
$$
Use (6) as the single parameter of the cubic tenfold. This gives the following properties together.

* At every integer parameter tuple the cubic is smooth and rational over $\mathbb Q$. For fixed $k,x$ integral, a choice of the eleven additional integers giving an abstract isomorphism to $X_0$ over $\mathbb Q$ exists exactly when $P(k,x)=0$.
* For the same fixed $k,x$ there is such a choice over every proper overring of $\mathbb Z$ in $\mathbb Q$, over every $\mathbb Z_p$ and over $\mathbb R$. In fact the resulting equations of cubics coincide.
* For each finite commutative ring $A$ and every fixed $k,x$ therein, exactly $|A|^{10}$ parameter tuples in $A^{11}$ give linear equivalence of the forms up to a unit. Over rings where the distinguished cubic is smooth the same count holds for abstract isomorphism on the smooth open. Each successful tuple has the same group of isomorphisms as the distinguished cubic. The count $|A|^{10}$ counts parameter tuples, without the group factor.

Here are direct checks. At an integral solution one has $a=0$ by Proposition 1. If $Q>0$, then $Q^2<H<(Q+1)^2$ but $w^2=H(1+Hv)$ forces $H$ to be a square by coprimality. Hence $Q=0$ and $P(k,x)=0$. Conversely set all added coordinates to zero. Inverting two allows $z=1/2$ with the other added coordinates zero. To invert any odd prime take $h$ a sufficiently large power of that prime. Set $z=v=0$ and
$$
             q=(h-h^{-1})^2/4,\qquad w=(h^2-h^{-2})/4.
$$
Then $w^2=q(q+1)$. For $D=P(k,x)$ the integer
$$
         (h^2-1)^2-32h^2D^2+8h^2=8L
$$
is positive and divisible by eight. Write $L-1=\sum_{j=1}^4 d_j^2$. The eight odd numbers $t_i=2d_j\pm1$ have square sum $8L$. Now $s_i=(h+t_i)/(2h)$ gives $Q=q$. The indicated fractions belong to the ring inverting the chosen odd prime. Any proper overring in $\mathbb Q$ contains the inverse of some prime by Bézout, and one may always invert a different prime in $\mathbb Z_p$.

For the finite count use the zero equation in (6), exact by Proposition 1 even in bad characteristics for the **linear** test. Over a finite field, for each value of the nine variables $s_i,z$, either $H\ne0$ and $v$ is determined by $w$, or $H=0$ and $w=0$ with $v$ free. This gives the tenth power. The relative gradient in the eleven added variables is nonzero on every geometric zero. At $H\ne0$ use $v$. At $H=0$ use $dH=(2Q+1)dQ$. In characteristic two a derivative in $s_i$ is one. In odd characteristic the vanishing of the derivatives in $s_i,z$ would force $s_i=1/2$ and $D^2(2z-1)=0$, giving $Q=-2$ instead of $0,-1$. On successive square-zero layers of a finite local ring this leaves ten freely lifted coordinates and determines the last one by a nonzero linear coefficient. Decomposing a finite ring into local factors proves the formula.

The local obstruction is about one family with a **moving member**. On the bad-prime fibers we make no smoothness assertion beyond the stated open. Passing from an integral witness to a parameter allowed in the inverted ring could change the decision completely, even if the original integer formula is unchanged.

## 5. Characteristic two and the full finite-algebra test

Work first with (1) over a finitely generated $\mathbb F_2$-algebra $C$. Impose
$$
                              a_j=h_j^4-h_j,\qquad h_j\in C.          \tag{7}
$$
The resulting smooth family has the same functor of points as the constant family on **finite commutative $C$-algebras**, naturally in those algebras. In fact (7) works for the four-block construction with any sum of squarefree cubic monomials in the $z_i$ having coefficients of the form (7). The isomorphism asserted here is on the restricted functors, and has no regularity implication on the parameter scheme.

**Proof.** First take any map $C\to K$ with $K=\mathbb F_{2^j}$. Compare the distributions of values of the affine forms by additive characters, as in [the common-zeta identity](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md). We include the change needed for coefficients that vary through arbitrary finite extensions. For nonzero character parameter $c\in K$ sum $(-1)^{\operatorname{Tr}_{K/\mathbb F_2}(c F_{\mathbf a})}$ over all four blocks. The sums over $w_i,v_i$ require each coordinate $b$ of $z,u$ to satisfy
$$
                             (cb^2)^2=cb,
$$
by adjointness of the square map and its inverse in the trace. Otherwise the sum on those two blocks vanishes. If there is a nonzero solution $b_0$, all the solutions are $b_0 E$ with $E=\mathbb F_{2^{\gcd(j,2)}}$. Also $c b_0^3=1$ by the equation. Each cubic monomial in the $z_i$ multiplied by $c$ therefore takes values in $E$ on the surviving terms. For $d\in E$ one has
$$
            \operatorname{Tr}_{K/\mathbb F_2}\big(d(h^4-h)\big)=0
$$
because $d^4=d$ and the trace is invariant under fourth powers. Thus all perturbations vanish in the surviving phases. When only zero solves the displayed equation the same conclusion is immediate. The trivial character sum is unchanged as well. This proves equality of the distributions, and removing the origin and dividing by $|K|-1$ gives equality of the projective counts. This works over every residue field and all of its finite extensions, even though the specialized coefficients can lie outside $\mathbb F_2$.

For the compatibility assertion fix each closed point of $\operatorname{Spec} C$ separately. The two geometric fibers there have equal point counts over each finite extension of the residue field. Match their Frobenius cycles length by length. Equality of the numbers of cycles of length $s$ follows by subtracting the contributions of the proper divisors of $s$ from the point count in degree $s$ and dividing by $s$. This gives an equivariant bijection of geometric points and thus bijections on all finite fields over that residue field, commuting with field embeddings by Frobenius equivariance.

For a finite local $C$-algebra $A$ with maximal ideal $\mathfrak m$ and residue field $K$, the residue image on the base is such a closed point. There is a unique coefficient-field lift of $K$ in $A$, by the roots of $t^{|K|}=t$ and nilpotence of $\mathfrak m$. These lifts commute with local homomorphisms. At each projective residue point choose the chart of its first nonzero coordinate, and on that chart the first variable with nonzero partial derivative. Smoothness guarantees the latter. The lifts of the point for the **specified base map** $C\to A$ are parametrized by $\mathfrak m^{12m-2}$. Add the free coordinates to the lifted residue coordinates in increasing order, then solve uniquely for the distinguished variable with the prescribed residue by successive lifting. This works even when the image of $C$ is not in the coefficient field. It commutes with local homomorphisms by uniqueness. Use the same tuple of free coordinates at the matched point of the constant family. For products of local rings use these bijections factor by factor. Any map from a finite product to a local ring factors through one component by the images of its idempotents. Thus the resulting isomorphism of restricted functors is natural. $\square$

### A fixed tenfold over a rational function field

Let $K=\mathbb F_2(t)$. Given a polynomial $f(x)$ over $K$, clear denominators and put
$$
                     h=t f(x)^2,\qquad a=h^4-h.
$$
This is a family over $\mathbb F_2[t,x]$ to which the relative finite-ring statement applies. For an assignment $x$ over $K$, if $f(x)\ne0$ then the $t$-adic valuation of $h$ is odd. It cannot be zero, whereas every nonzero solution of $h^4=h$ has valuation zero. Therefore
$$
           X_{a(x),\overline K}\simeq X_{0,\overline K}
           \iff X_{a(x)}\simeq_K X_0
           \iff f(x)=0 .
$$
The resulting rational-parameter existence question is undecidable by [the function-field theorem, Theorem 1.1](https://ems.press/content/serial-article-files/32226#page=2). This uses coefficients from the function field, with $t$ named, and says nothing equivalent for constant coefficients alone. To handle several equations simultaneously over all extensions of bounded degree $b$ over $K$ enlarged by any purely transcendental variables, take $h=\sum_{i=1}^m t^i f_i^r$ with $r>bm$. The argument for (4) now excludes valuation zero for every nonzero sum.

### Exact subschemes with the same finite-algebra behavior

Over $\mathbb F_2[t,1/(t^4-t)]$ take any list of functions $f_i$ and use two triples for each, with parameters
$$
                          f_i^4-f_i,\qquad (t f_i)^4-t f_i.
$$
Their ideal is precisely $(f_i)_i$ because subtracting $t^4$ times the first from the second gives $(t^4-t) f_i$. Hence Proposition 1 realizes the full prescribed closed subscheme as the isomorphism locus on every base change, including infinitesimal ones. The preceding relative finite-algebra comparison still holds. This last construction uses more than one triple in order to keep the scheme structure. The tenfold result with a valuation test only needs equality of sets of field-valued solutions.

## 6. Limits of the construction

The open or the arithmetic restriction in characteristic zero matters. At $a=3/4$ one triple is singular geometrically. Set $z_i=1,\ w_i=-1/2,\ u_i=0,\ v_i^2=-1$ in that triple and all other blocks to zero. All derivatives vanish and Euler's identity gives the equation. Any nonconstant polynomial substitution into the pencil attains this value somewhere over the algebraic closure, by restricting to a suitable affine line. Thus (4) does not produce an everywhere smooth morphism over the whole geometric affine parameter space. Its smooth open contains every point in the stated arithmetic range.

There is also an obstruction to eliminating the existential parameter completely. For two *given* smooth cubics of dimension at least four over $\mathbb Q$ or $\mathbb F_2(t)$, abstract isomorphism is decidable over the ground field and over its algebraic closure. To check this, work first geometrically. By the hyperplane argument any isomorphism is projective. A tangent vector to the projective stabilizer has a matrix representative $M$ satisfying
$$
                        \nabla F(x)^t Mx=cF(x).
$$
Subtract $(c/3)I$ using Euler's identity. The remaining vector of linear forms is a syzygy of the quadratic partial derivatives. They have no common projective zero because three is invertible and the cubic is smooth. Hence they form a homogeneous system of parameters in a polynomial ring and a regular sequence. By exactness of the Koszul complex the first syzygies are generated by the pairwise relations with quadratic coefficients, so a linear syzygy vanishes. The projective stabilizer thus has zero tangent space at the identity and is finite, since translation gives the same bound at every geometric point. Any nonempty geometric transporter is a translate of this finite group.

Normalize a nonzero ambient matrix entry to one, impose the coefficient equations and invert the determinant and multiplier. The resulting affine charts have finite-dimensional coordinate algebras, or are empty. Polynomial elimination tests geometric nonemptiness and gives a univariate annihilating polynomial for each coordinate on each nonempty chart. Enumerate its ground-field roots and test the finitely many coordinate tuples. For $\mathbb Q$ use the rational root theorem. For $\mathbb F_2(t)$ use the same divisibility test in $\mathbb F_2[t]$ after clearing denominators, removing any zero roots first. There are only finitely many candidate divisors of each nonzero coefficient, found by degree bounds. This proves decidability without giving a practical complexity bound.

The earlier bilinear and universal constructions transfer here through a parameter and, in the exact version, through the entire relative isomorphism functor. The finite-algebra bijections do not give regular isomorphisms. Confusing any of these notions would incorrectly turn a parameter problem into the decision problem for a single pair.
