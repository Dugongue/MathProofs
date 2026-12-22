# Universal affine sections of invariant cubic varieties

Work over the complex numbers. Ideals of varieties are reduced, but all sections below retain their scheme structures.

Let $V$ have dimension $n$. Let $Z\subseteq\operatorname{Sym}^3 V^*$ be irreducible and invariant under linear changes of variables, of dimension $D$. Suppose some cubic in $Z$ has a nonsingular contraction, i.e. $F(b,-,-)$ is nondegenerate for some $b$. For $m\ge1$ assume
$$
                    \binom{n-m}{3}>D.
$$

**Theorem.** There is an injective affine-linear family of concise cubics parametrized by $u,q,h$ in the first three symmetric powers of an $m$-space, on which the ideal of $Z$ pulls back to exactly
$$
                   (q-u^2,\ h-u^3).
$$
All points of the section are equivalent under changes of variables. Consequently every affine scheme presented by quadratics in $m$ variables is an affine-linear section of $Z$. One can pass from a circuit presentation to quadratics with one new variable per gate. For instance $D=O(n^2)$ permits $n=m+O(m^{2/3})$.

For the closure of sums of $r\ge n$ cubes one can take the dimension bound $rn$, by parametrization. The Fermat cubic belongs and has nonsingular contraction. At $r=n$ we give a deterministic rational construction with just $n=m+3$, working simultaneously for several different rank loci. For cubic Gorenstein smoothability we obtain a randomized polynomial-time construction over the rationals with the near-linear dimension bound above.

The starting point is the shear and moment method of [Cubic smoothability sections](../CubicSmoothabilitySections/Proof.md). The improvements come from triangular degeneration of the tangent space, low-degree control of bad parameter choices, and a separate diagonal slice calculation. Scheme universality says nothing by itself about hardness of testing a given point. The sections are allowed to lie in smooth charts.

## 1. A large space of missed perturbations

For any $D$-dimensional linear subspace $T$ of the cubic space, put $c=n-m-2$. There exists an $(m+2)$-plane $E\subseteq V^*$ with
$$
                  T\cap\operatorname{Sym}^3 E=0 .
$$
Indeed apply the Borel fixed point theorem to the closure of the upper triangular group orbit of $T$ in the Grassmannian. A fixed subspace is spanned by monomials since the diagonal weights are distinct. If any monomial involves only the final $n-c$ variables, upper triangular substitutions (sending a basis vector to itself plus earlier ones) and weight projection give every cubic monomial on the first $c$ variables. This would require dimension at least $\binom{c+2}3>D$. Thus the fixed subspace misses the third symmetric power of the final coordinate plane. Disjointness is open, so transporting back from a point of the orbit proves the assertion.

Apply this to a smooth tangent space of $Z$. Projection modulo $\operatorname{Sym}^3 E$ now has full differential rank somewhere, hence is generically finite onto its image. Invariance makes this true for every $E$ of that size. For general $(F,E)$ the fibre is finite and the tangent intersection zero. Indeed both conditions are constructible by fibre dimension and rank, and for each $E$ they hold on a dense open in $Z$.

Shrink $E$ by one dimension to a general $E'$. Each of the finitely many nonzero differences from $F$ is excluded from $\operatorname{Sym}^3 E'$ by a general hyperplane, since a nonzero cubic on $E^*$ is nonzero at some functional. Thus for a general pair $(F,E')$ the scheme
$$
                     (F+\operatorname{Sym}^3 E')\cap Z
$$
is the single reduced point $F$. Reducedness follows from zero tangent space by Nakayama's lemma. Generality follows by projection from the flag incidence.

Choose $F$ general and $a\in V$ general, set $\ell=F(a,a,-)$, $s=F(a)\ne0$, and span $E'$ by $\ell$ and $m$ general additional vectors in $V^*$. This produces a general pair since $a\mapsto F(a,a,-)$ has invertible differential at any point with nonsingular contraction. A general $E'$ also has an annihilator containing some $b$ with nonsingular contraction, by the vector-plane incidence. Put $U=E'\cap a^\perp$.

## 2. Recovering all products

Use
$$
 P=F+3u F(a,x,x)+3\ell q+s h,
 \qquad u\in U,\ q\in\operatorname{Sym}^2 U,\ h\in\operatorname{Sym}^3 U.
$$
Differentiating the variable part along $b$ gives $6u F(a,b,x)$, which determines $u$ since $a\ne0$. The remaining terms separate by their degree in $\ell$. Under $x\mapsto x-u(x)a$ the cubic becomes
$$
 F+3\ell(q-u^2)+s(h-3uq+2u^3).
$$
This substitution is invertible over the parameter ring since $u(a)=0$. The transformed cubic retains the nonsingular contraction at $b$, so the whole family is concise. Linear invariance preserves the ideal under parameter-dependent invertible substitutions, by applying the group action and its inverse on the reduced product of the group with $Z$. The point intersection above therefore yields precisely the claimed equations. On that graph every member is a transform of $F$. Imposing affine-linear conditions on $(u,q)$ now imposes any quadratics on $u$, including nonradical ideals. For the empty scheme one may take a single point off the graph.

## 3. Explicit minimal rank, including ordinary tensors

Take $n=m+3$, $F=\sum x_i^3$, $a=(1,\ldots,1)$, $b=(1,\ldots,1,-(n-1))$. Set $d_i=i$ for $i<n-1$, $d_{n-1}=10n^2$ and $d_n$ the mean of the first $n-1$ entries. All are distinct. Put $v_i=b_i d_i$, $E'=\langle b,v\rangle^\perp$. This contains $\ell=\sum x_i$, and $s=n$. These choices in Section 2 work for **each** of the following reduced loci at threshold $n$:

* symmetric border rank and border cactus rank in the cubic space,
* ordinary border rank and border cactus rank in the full three-tensor space, restricting the family by polarization.

For the latter, use the closure of spans of schemes of length at most $n$ on the three-factor Segre variety. The Veronese embeds diagonally, so it suffices to prove the point intersection for this largest locus. All four contain $F$.

Write $M_y$ for first-factor contraction. On the chart with $M_b$ invertible the matrices $M_b^{-1}M_y$ commute throughout the largest locus. Indeed on a finite scheme each of the three line bundles can be trivialized, so a tensor in its span is given by applying a linear functional to products of three coordinate functions in the finite coordinate algebra. The invertible pairing supplied by $b$ forces length exactly $n$, both remaining coordinate maps to be isomorphisms, and multiplication by the function for $b$ invertible. The normalized matrices are thus conjugate to multiplications by the corresponding ratios. These regular identities persist on the reduced closure in the chart.

For $F+H$, $H\in\operatorname{Sym}^3 E'$, the normalized matrix for $v$ is the constant diagonal matrix with entries $d_i$. The commutator equations therefore kill every off-diagonal entry of every $M_y$ linearly, including scheme structure. By symmetry only diagonal cubes could remain in $H$, and $M_b(H)=0$ kills these too. Hence the point intersection is reduced, as needed. Rational bases for $U$ and all coefficients are obtained by ordinary polynomial-time linear algebra. The section construction uses the group action on the ambient tensor loci directly, so requires no equality of their scheme intersections with the symmetric space.

## 4. Polynomial-bit random choices

Suppose $Z$ has a dominant rational parametrization $F(z)$ over $\mathbb Q$ from affine space. For a uniform family assume polynomial bounds in $n$ on parameter count, numerator and common denominator degrees and coefficient bit lengths, and a polynomial-time exact evaluator on rational inputs of polynomial bit length. Then the choices in Sections 1–2 can be made in randomized polynomial time with failure probability at most $2^{-n}$. This is a probability of correct section construction, without any oracle for checking success.

Here are degree details. Put $M=\binom{n+2}3$ and take $B\ge10$ bounding $M$, parameter count, parametrization degrees and $n$. The degree of $Z$ is at most $(B+2)^{2B+2}$ by taking the graph with an inverse denominator variable and projecting. We use affine Bézout, and the fact that degree does not increase under affine-linear projection followed by closure, seen by cutting by general linear spaces in the target and, if needed, additional hyperplanes in the source on the generic fibres.

There exist $M-D$ equations of degree at most $\deg Z$ with independent gradients generically on $Z$. Choose $D$ algebraically independent coordinate functions. For each remaining coordinate take the irreducible equation of the projected hypersurface in those $D+1$ coordinates. Its derivative in the extra coordinate is nonzero generically by characteristic zero. These gradients are independent by their private coordinates and span the conormal space at general smooth points.

Sample $z,a$ and the $m$ additional vectors independently. Write $H(w)$ for the linear combination of the cubic monomials in the resulting $m+1$ vectors spanning $E'$, using free coefficients $w$. Clear denominators. The bad event that the above gradients restricted to these monomials fail to have full column rank is contained in the zero set of one nonzero maximal minor after substitution. Nonvanishing follows from Section 1. In particular it enforces independence of the spanning vectors. Also exclude denominator zeros, $s=0$, and failure of the nonsingular contraction condition. For the last, take a generically nonzero basis minor of the spanning vectors and use Cramer's rule to produce $b$ in the annihilator with fixed general free coordinates. Its determinant test is generically nonzero. The algorithm need not construct $b$.

For an unwanted second point impose $F(z)+H(w)\in Z$ and $\sum t_i w_i=1$ for auxiliary variables $t_i$, with a variable inverting the denominator. The projection to the sampled coordinates is not dense by Section 1. Its closure has sum of component degrees bounded by $\deg Z$ times $(20B)^{10B}$: start with $Z$ times affine space and impose the $M$ coordinate equalities, inverse and scalar equation, of degrees below $20B$ after clearing denominators. A proper closed subset lies in a hypersurface of degree at most this sum, by projecting each component onto a hypersurface and multiplying pullbacks.

Combining these tests gives a nonzero polynomial of degree below $2^{B^5}$: the gradient minor has at most $B$ rows with cleared entries of degree at most $20B(\deg Z+1)$, and the auxiliary determinant tests use at most $B$ rows of polynomial degree after clearing the common minors. Sampling integers of $B^6$ bits suffices by Schwartz–Zippel. On evident failure of a required division or basis computation return failure. To obtain $U$ subtract from each additional vector $y$ the term $y(a)\ell/s$. All subsequent arithmetic uses only polynomial bit lengths. None of the auxiliary equations used for probability estimates has to be computed.

## 5. Local Gorenstein algebras

Use the moment locus of [Cubic smoothability sections, Sections 1–2](../CubicSmoothabilitySections/Proof.md), with $L=2(n+1)$. We use its scheme comparison (2), irreducibility, dimension bound $2(n+1)^2$ and nonsingular contraction example. Thus take any $n$ with $\binom{n-m}3>2(n+1)^2$, possible for $n=m+O(m^{2/3})$. The tables have length $2n+2$ and Hilbert function $(1,n,n,1)$ throughout, with multiplication of degree-one vectors supplied by the cubic and the degree-one by degree-two product given by evaluation. The scheme comparison identifies the pullback of the reduced smoothable locus along these tables with the moment locus. Thus Sections 1–2 give the desired section, with all smoothable tables isomorphic.

For the rational parametrization, use the split bilinear form with diagonal matrix $J=\operatorname{diag}(I,-I)$ of size $L$. Start with the row frame $(I\ I)$. Right multiply by
$$
                (I-JA)(I+JA)^{-1}
$$
for a general skew-symmetric matrix $A$. This Cayley chart is dense in the special orthogonal group for $J$: the inverse produces $JA=(I-g)(I+g)^{-1}$, skew-adjoint for $J$, on the open where $I+g$ is invertible. The group is irreducible over the complex numbers. Its orbit is one of the two maximal isotropic frame components. The other is obtained by a single column sign change. For each column $(r_j,y_j)$ with top entry $r_j$ use the weight $J_{jj}r_j^2$ and the linear form $y_j/r_j$. The recovered cubic is
$$
                    \sum_j J_{jj} y_j^3/r_j.
$$
The sign change preserves it. Over the complex numbers rescaling the negative columns by a square root of $-1$ identifies this with the full moment parametrization. The open requiring all $r_j\ne0$ is nonempty by that parametrization and the sign change. Hence our rational map is dominant. Clearing the matrix determinant and the product of the top-entry numerators gives polynomial degrees and coefficient bit lengths by determinant expansion. Matrix inversion and the indicated sum give the required exact evaluator. This proves the randomized rational form of the result, including nonreduced intersections after base change. For rational presentations the ideal equalities descend to the rationals by faithful flatness.
