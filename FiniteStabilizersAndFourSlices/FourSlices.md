# Four symmetric slices in arbitrary characteristic

Let $n\ge4$, $D=\binom{n+1}3$, and let $M(x)$ be a symmetric $n$ by $n$ matrix of linear forms in four variables over a field $k$. Denote its projective corank-at-least-two scheme by $Z_M$, defined by the cofactors.

**Theorem.** There is an invariant open set of such matrices on which $Z_M$ is finite étale of degree $D$, with no equation of degree $n-2$. The complement over $\mathbf F_q$ has density at most

$$
\frac{3D+6D(n-2)}q .
$$

On this open set, pairs $(A,C)\in\mathrm{SL}_n\times\mathrm{SL}_4$ satisfying $A M(C^{\mathsf T}x)A^{\mathsf T}=N(x)$ admit an exact finite comparison by seven marked points on each scheme, a linear intertwiner space and a scalar compatibility condition. Over finite fields this gives deterministic polynomial bit complexity for decision. The proof uses only algebraic arguments.

## 1. A free chart

Write $R_j$ for the space of degree $j$ forms and $B$ for the monomial basis of $R_{n-2}$. For a nonzero linear form $\ell$ take the determinant $W_\ell$ in $R_{n-1}$ with columns the upper triangular entries of $\operatorname{adj} M$ followed by $\ell B$. The dimensions match and the degree in the slices is $3D$.

Where $W_\ell\ne0$, the scheme misses $\ell=0$ since every degree $n-1$ form vanishes at a common zero there. In the chart $\ell=1$ all monomials of degree $n-1$ reduce to lower degrees. Inductively $B/\ell^{n-2}$ spans the affine coordinate algebra. Here one can use coordinates starting with $\ell$, since basis changes preserve the determinant test.

To see nonvanishing in every characteristic work over an algebraic closure. Take $n+1$ planes $L_i$ together with $\ell$ in linear general position and put

$$
M=\operatorname{diag}(L_1,\ldots,L_n)+L_{n+1}{\bf1}{\bf1}^{\mathsf T}.
$$

The cofactors span the products of all $L_i$ except two. Indeed each off-diagonal entry is the negative product omitting its two indices, and the diagonal entries give the products omitting one index and $n+1$ after elimination. On $\ell=0$ these products are independent by evaluation at the pair intersections. Thus $W_\ell\ne0$. Their common scheme consists of the $D$ triple intersections, each simple since the three corresponding linear equations occur locally up to units. The rank there is exactly $n-2$, since at lower rank every cofactor has zero differential.

Over the universal coefficient space localized at $W_\ell$ the spanning map from the free module of rank $D$ is an isomorphism. Here are details justifying specialization. At each displayed point an invertible principal block of size $n-2$ exists by choosing coordinate vectors projecting to a basis modulo the radical. The three entries of the symmetric two by two Schur complement generate the cofactor ideal locally by block elimination. Their Jacobian in the three affine coordinates is invertible by simplicity. Over the formal power series ring in all coefficient perturbations each point therefore lifts uniquely, by solving one homogeneous degree at a time with that Jacobian. The $D$ lifts remain distinct over the fraction field, so the spanning map has generic rank $D$. The parameter ring embeds in the power series ring and a submodule of a free module over a domain is torsion free. Hence the kernel vanishes throughout the chart.

## 2. Cancelling the chart denominator

Let $\Delta_\ell$ be the trace-pairing determinant in the displayed basis. On the overlap with the $h$ chart,

$$
W_h/W_\ell=\operatorname{Norm}(h/\ell).
$$

Indeed modulo the cofactor columns, replacing $\ell B$ by $hB$ is the matrix of multiplication by $h/\ell$ in the affine algebra via division by $\ell^{n-1}$. This argument holds for every $h$ when $W_\ell\ne0$. Changing the affine basis multiplies by $(\ell/h)^{n-2}$, so

$$
\mathcal D=\Delta_\ell W_\ell^{2(n-2)}
$$

is independent of the chart. It is a polynomial. In the factorial coefficient ring every irreducible denominator would divide all four coordinate determinants $W_{x_i}$. But $W_{x_i}$ is independent of the $i$-th slice by restriction to $x_i=0$, so a common divisor would be independent of all the slices. The polynomial is nonzero by the simple example. Scaling $M$ preserves the affine algebra and basis, so its degree is $6D(n-2)$. No assertion of squarefreeness is needed in characteristic two.

Take the union of charts with nonzero $W_\ell$ and nonzero trace determinant, allowing geometric $\ell$. This is invariant under congruence and coordinate changes since the cofactor span transforms invertibly. The trace criterion gives étaleness, and the basis gives injective evaluation in degree $n-2$, hence also in lower degrees. The zero bound for the product $W_{x_1}\mathcal D$ proves the stated probability. By the norm formula any hyperplane missing the points works on this open set.

## 3. Seven labels and a scalar

The points span projective three-space. Choose four giving a vector basis. For each $j=2,3,4$ there is a further point with both first and $j$-th basis coordinates nonzero, since otherwise their product is a quadratic equation. Repetitions among these three labels are allowed. A projectivity carrying these seven points to prescribed images is unique. After matching the first four, it is diagonal in the chosen bases and each extra point fixes one diagonal ratio. More explicitly, if the extra coordinates are $z,y$ before and after, the ratio to the first entry is $y_j z_1/(z_j y_1)$. Check all incidences after setting the ratios.

Every possible transporter gives such a projectivity $P$ from $Z_N$ to $Z_M$. Normalize the first nonzero matrix entry to one and require that $P$ be defined over $k$. Write $M'=M(Px)$. Consider the linear space of solutions of $A M'=N Y$.

For any matrix on our open set the strict endomorphisms $X M=M Y$ are just scalar pairs. Indeed the coefficient matrices of $\operatorname{adj} M$ span all symmetric matrices by independence of its entries on and above the diagonal. If $\det M$ is nonzero as a polynomial, then $(\operatorname{adj} M)X=Y(\operatorname{adj} M)$ and the assertion follows by testing the identity, diagonal units and symmetric off-diagonal units. Otherwise the generic rank is $n-1$. The left null line is preserved by right multiplication by $X$ and the right null line by $Y$. Their eigenvalues are constants over the algebraic closure since the matrices are constant. Thus $(\operatorname{adj} M)X=a\operatorname{adj} M$ and $Y(\operatorname{adj} M)=b\operatorname{adj} M$. The span again makes both scalar and the original equation equates them.

An invertible pair therefore forces the solution space to have dimension one by composing with its inverse. Require dimension one and an invertible generator $(A_0,Y_0)$. Then $A_0M'A_0^{\mathsf T}=N Y_0 A_0^{\mathsf T}$ is symmetric, so strict scalarity for $N$ forces $Y_0 A_0^{\mathsf T}=\mu I$. Putting $A=\lambda A_0$, $C^{\mathsf T}=\mu^{-1}\lambda^{-2}P$ gives exactly the two conditions

$$
\lambda^n=u=(\det A_0)^{-1},\qquad \lambda^8=v=\mu^{-4}\det P .
$$

For $sn+8t=g=\gcd(n,8)$ set $w=u^sv^t$. Equivalently $w^{n/g}=u$, $w^{8/g}=v$ and $w$ is a $g$-th power. Over $\mathbf F_q$ the last condition is $w^{(q-1)/\gcd(g,q-1)}=1$. This uses existence only.

## 4. Descent of the finite comparison

Over $\mathbf F_q$ take a field $K$ of degree at most four with more than $3D$ elements. If an extension is needed then $q\le3D$, so even enumeration of monic polynomials and possible proper factors in these bounded degrees costs polynomially many field operations in $n$. For each matrix try $3D+1$ distinct forms with coefficients $(1,t,t^2,t^3)$. Each geometric point rules out at most three, proving coverage. Multiplication matrices come from the degree reductions of Section 1 by multiplying the basis by affine coordinates. If the source is accepted and the target fails, equivalence is impossible.

For accepted inputs form the tensor product over $K$ of seven copies of each affine algebra. This finite étale algebra of rank $D^{14}$ represents all ordered pairs of seven-tuples after scalar extension. Work with their universal coordinates. Any zero versus nonzero test on an element splits the algebra into the kernel and image of multiplication by that element. These are complementary ideals with their own identities, and the element is a unit on the latter. Thus ordinary elimination, including pivot choices and normalization, works componentwise by linear algebra. At each stage the ranks of disjoint branches sum to at most $D^{14}$. Restrict the normalized projectivity entries by $z^q=z$ and choose the linear generator by a fixed pivot rule with one entry one. On surviving geometric points both the projectivity and this generator are then rational over the base field. Apply the scalar conditions there. A nonzero surviving factor is equivalent to existence, since its geometric labels give actual rational matrices up to the demonstrated scalar existence condition. Conversely every equivalence supplies geometric labels. The depth per branch and all ranks are polynomial in $n,\log q$ in the usual explicit finite-field representation.

The result concerns symmetric bilinear matrices. Passing to an annihilator in characteristic two gives a dual representation of quadratic forms, so this argument alone does not prove the same statement for that complementary format. The argument is independent of factorization of a rational point algebra and does not construct a transporter from a decision. Background for the corank ideal is T. Józefiak, *Ideals generated by minors of a symmetric matrix*. The chart proof here derives the required freeness directly.
