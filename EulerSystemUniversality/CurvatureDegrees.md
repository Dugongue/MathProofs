# Degrees of relations among the coordinates of a logarithmic p-curvature

Let $k$ be any field of characteristic $p>0$. Fix square matrices $A,B$ over $k$, and assume that $A,B,A+B$ are nilpotent and $A^p=B^p=0$. Set
$$
 \mathfrak g=\operatorname{Lie}_k\langle A,B\rangle,\qquad r=\dim\mathfrak g\ge2
$$
using ordinary brackets. On the three-punctured line use
$$
 \nabla=d-A\frac{dt}{t}-B\frac{dt}{t-1}.
$$
Let $\partial=d/dt$, $q=t(t-1)$ and
$$
 P(t)=q(t)^p\psi(\partial),\qquad
 \psi(\partial)=\nabla_\partial^p-\nabla_{\partial^{[p]}}.
$$

**Theorem.** $P$ is a polynomial with coefficients in $\mathfrak g$ and degree at most $p$. Its degree-$p$ homogenization has no common zero of its coordinates on the geometric projective line. In a constant basis of $\mathfrak g$, the $r$ coordinate forms define a surjection
$$
 \mathcal O^r\longrightarrow \mathcal O(p).
$$
Write the kernel as $\bigoplus_{i=1}^{r-1}\mathcal O(-d_i)$ with $d_1\le\cdots\le d_{r-1}$. Then
$$
 d_i\ge0,\qquad \sum_i d_i=p,\qquad d_{i+1}-d_i\le1.
 \tag{1}
$$
In particular the minimum degree $D$ of a nonzero polynomial row relation among these coordinates satisfies
$$
 \frac p{r-1}-\frac{r-2}{2}\ \le D\le\
 \left\lfloor\frac p{r-1}\right\rfloor.
 \tag{2}
$$
The degree is the largest degree of a row entry. The statement is about relations inside the generated Lie algebra. In the full matrix space one must first remove the constant annihilator of $\mathfrak g$.

Consequently for $p>\binom{r-1}{2}$ the coefficient matrices of $P$ already span $\mathfrak g$ **linearly**. For fixed $r$ the least relation degree is $p/(r-1)+O_r(1)$ whenever these hypotheses hold. For $r=2$ the degree is exactly $p$, and for $r=3$ the two degrees are $\lfloor p/2\rfloor,\lceil p/2\rceil$.

The question combines the saturation of differential subspaces from the anonymous project *gln*, [stable subspaces](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/ZeroEstimate/Exponents/StableSubspace.lean), its [matrix formulation of curvature](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/PCurvature/GrothendieckKatz/Basic/Matrix.lean), and the nilpotent triples of [three unipotent monodromies](UnipotentTriples.md). We use an elementary determinant argument for ordinary logarithmic connections.

## 1. Polynomial coordinates

Write $M=A/t+B/(t-1)$, so $\nabla_\partial=\partial-M$. The derivation $\partial^{[p]}$ is zero on $k(t)$, since its $p$th iterate is a derivation killing $t$ and the constants. The operator $\nabla_\partial^p$ is $k(t)$-linear by the iterated Leibniz rule.

It takes values in $\mathfrak g\otimes k(t)$. Here is an elementary justification in the associative algebra of operators. For any $X,Y$ in characteristic $p$ the mixed terms in $(X+Y)^p$ are Lie polynomials. Indeed
$$
 \frac{d}{dz}(X+zY)^p
 =\sum_{i=0}^{p-1}(X+zY)^iY(X+zY)^{p-1-i}
 =(\operatorname{ad}(X+zY))^{p-1}Y.
$$
The second equality uses $\binom{p-1}i=(-1)^i$ in the field. Comparing coefficients recovers each mixed coefficient since its degree in $z$ is invertible. Apply this twice to the three summands of $\partial-M$. The individual $p$th powers vanish, and bracketing with $\partial$ differentiates scalar coefficients of matrix terms.

Applying the operator repeatedly to the constant frame gives
$$
 C_0=I,\qquad C_{j+1}=C_j'-MC_j,\qquad P=q^p C_p .
$$
Thus $q^j C_j$ has degree at most $j$ by induction. The leading pole coefficient at zero for $C_p$ is
$$
 \prod_{i=0}^{p-1}(-A-iI)=(-A)^p+A=A.
$$
The corresponding coefficient at one is $B$. Hence $P(0)=(-1)^p A$ and $P(1)=B$. These are linearly independent, since otherwise $r\le1$. Finally $P$ is horizontal for the adjoint connection in the rational function field. The operator $\nabla_\partial$ commutes with its $p$th power and the derivative of $q^p$ vanishes.

## 2. Two degree facts

It suffices to argue over an algebraic closure of $k$. Splitting degrees and the ranks of all finite systems testing for polynomial relations are unchanged by field extension. The adjoint connection on the trivial $\mathfrak g$-bundle has logarithmic poles at $0,1,\infty$ and nilpotent residues, since the commutator with a nilpotent matrix is nilpotent. Its dual has the same properties.

Any subbundle invariant generically under such a connection inherits a logarithmic connection with nilpotent residues. The second fundamental form into the bundle quotient is regular with values in logarithmic differentials and vanishes generically, hence vanishes. On the determinant the residues are zero by trace, so the determinant has a connection without poles. Its degree is divisible by $p$. Indeed in a rational section the resulting connection form has at each point residue equal to the order of the section in the field. The residue theorem gives degree zero in $k$.

Apply this to the saturated line of $P$ in the trivial $\mathfrak g$-bundle, which is generically invariant by horizontality. Its degree is $-e$ where $e$ is the degree after removing common homogeneous factors from the degree-$p$ coordinates. We have $e\le p$ and $e>0$ since the two displayed endpoint values are independent. Hence $e=p$. In particular the forms have no common zero, even at infinity.

## 3. No gap wider than one

Let $K$ be the annihilator of that line inside the trivial dual bundle. This is the kernel in the theorem. It is invariant under the dual connection, has degree $-p$, and splits as stated by the splitting theorem for bundles on the projective line. Its summands have nonpositive degree since they inject into a trivial bundle. This gives nonnegativity and the sum in (1).

Suppose $d_{j+1}\ge d_j+2$, and let $U$ be the sum of the first $j$ summands. Its second fundamental form in $K$ maps
$$
 U\longrightarrow (K/U)\otimes\Omega^1_{\mathbb P^1}(\log\{0,1,\infty\}).
$$
The differential bundle is $\mathcal O(1)$. There are no nonzero maps across the indicated gap, so $U$ is invariant. The sum $d_1+\cdots+d_j$ is divisible by $p$ by Section 2 and is strictly less than $p$ since the tail contributes positively. Therefore $U$ is a trivial nonzero subbundle, given by a constant subspace of $\mathfrak g^*$ since its inclusion into a trivial bundle is constant.

Its annihilator in $\mathfrak g$ is a proper constant subspace containing the values of $P$. Invariance makes it stable under bracketing with $A$ and $B$ by taking residues. But it contains both $A$ and $B$ by the endpoint values, so contains all their iterated brackets, a contradiction.

Finally, homogeneous syzygies of degree $D$ are global sections of $K(D)$, and dehomogenization identifies them with polynomial relations of degree at most $D$. The first degree is $d_1$. The average of the splitting degrees is $p/(r-1)$ and their maximum possible excess over the minimum, averaged over all indices, is $(r-2)/2$. This proves (2).

## 4. Characteristic-zero consequence

Take fixed rational matrices with all three residues nilpotent. For all sufficiently large primes the reduced Lie algebra has the same dimension and a basis obtained by reducing any fixed rational basis. Indeed choose a basis of iterated brackets and exclude the primes of denominators, of one nonzero basis minor and of the bracket structure constants and generator coordinates. For all other primes the reduced basis is independent, spans a bracket-closed space and is generated by the reductions of $A,B$.

For $r\ge2$ the theorem thus identifies the reduction of the rational Lie algebra, for every sufficiently large prime, with the linear span of the coefficients of a single polynomial curvature matrix. Moreover any rational row on the ambient matrix space, with coefficients in $\mathbb Q(t)$, annihilating the curvature at infinitely many primes must annihilate the entire generated Lie algebra. Clear the row denominators and restrict to the bracket basis. A nonzero restriction has fixed degree and stays nonzero outside finitely many primes, contradicting (2). The same argument applies to varying rows of degree $o(p)$ in the respective characteristics. This is a statement about a specific nilpotent-residue family on the three-punctured line. It uses no assertion about general differential systems.

All arguments are informal.
