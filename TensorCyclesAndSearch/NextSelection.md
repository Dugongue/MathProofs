# Isolated six-cycles as intrinsic anchors for three-tensor isomorphism

**Research draft.** Let $k=\mathbb F_q$, let $K$ be an algebraic closure, and let $A$ be a trilinear form on three copies $X,Y,Z$ of $k^n$. Six projective points in a closed walk can supply the ordered bases needed to recover a transporter. They have only $6(n-1)$ unknown coordinates, even though a transporter has three full matrices.

**Theorem.** For $n\ge4$ there is a deterministic source test and comparison algorithm of bit cost
$$
                         2^{O(n)}q^{O(1)} .
$$
On acceptance it lists, against every target $B$, exactly the invertible triples over $k$ satisfying $A(x,y,z)=B(fx,gy,hz)$. Acceptance is invariant under changes of bases over $k$. For a uniform source the decline probability is at most
$$
                         n^{O(1)}3^{6(n-1)}/q .
$$
The cost is $q^{o(n)}$ whenever $q$ tends to infinity with $n$, and the acceptance probability tends to one if $q\ge(729+\epsilon)^n$ for any fixed $\epsilon>0$. A second test in §5 uses only rational cycles and allows more flexible normalization. See [the companion paper](SixCycles.md) for a separate analysis of rational cycles. The geometric density estimate here alone gives no information for fixed $q$. This concerns [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14).

## 1. The cycle and its Jacobian

Use indices modulo two. Take two distinct points in each mode over $K$, represented by $x_i,y_i,z_i$ for $i=1,2$, satisfying
$$
 A(x_i,y_i,-)=0,\qquad A(-,y_i,z_i)=0,\qquad A(x_{i+1},-,z_i)=0.
 \tag{1}
$$
These are the cyclic kernel steps of [the singular-slice method](../TensorSearchAndDeterminants/SingularSlices.md), now closed. A cycle is simple if the differential of all the equations in the six projective variables has trivial kernel.

There are $d=6(n-1)$ local coordinates, obtained by setting one nonzero coordinate of each point to one. Keep the last equations of (1) in full. In each middle equation omit a coordinate corresponding to a nonzero coordinate of $x_{i+1}$. Its contraction with $x_{i+1}$ is already zero by the last equation. In each first equation omit two coordinates given by a nonzero two-row minor of $[z_1,z_2]$. Both contractions with $z_i,z_{i-1}$ already vanish. Thus we have $d$ equations of degree at most two, equivalent on the chart even for the differentials at their zeros. Polynomially many charts suffice.

For any fixed tuple of points the equations on $A$ have rank $d$. Extend each pair to a basis. The six coordinate lines of forced zeros have six pairwise intersections and no triple intersection. The incidence variety is irreducible of dimension $n^3$, being the total space of a vector bundle of rank $n^3-d$ over the open set of pairs.

We verify that simple cycles exist in every characteristic. Use the first two coordinate lines for the marked points in every mode. Set the two allowed inner entries $A(x_i,y_{i+1},z_i)$ equal to one. Set every entry with exactly one external index to zero. On the external spaces of dimension $r=n-2$, let the slices at $x_i,y_i,z_i$ be respectively
$$
 A_i:Y_{\rm ext}\to Z_{\rm ext}^*,\quad
 B_i:X_{\rm ext}\to Z_{\rm ext}^*,\quad
 C_i:X_{\rm ext}\to Y_{\rm ext}^*.
$$
Take $A_i=B_i=I$. Upon differentiating, the inner equations force all six inner projective variations to vanish. Evaluating the third equation at $y_i,y_{i+1}$ kills the variations of $z_i,x_{i+1}$ respectively, and evaluating the middle one at $x_i$ kills that of $y_i$. For external variations $u_i,v_i,w_i$ the equations become
$$
 u_i+v_i=0,\qquad C_i^{\mathsf T}v_i+w_i=0,\qquad
 w_i+C_i u_{i+1}=0 .
$$
It suffices to make $(C_2^{-1}C_2^{\mathsf T})(C_1^{-1}C_1^{\mathsf T})$ have no eigenvalue one. The matrix with rows $(0,1),(a,0)$ has inverse times transpose $\operatorname{diag}(a^{-1},a)$. In dimension two use this matrix with $a\ne0,1$ for $C_1$ and identity for $C_2$. In dimension three use such blocks on coordinates $1,2$ and $2,3$ respectively, with parameters $a,b$ distinct and outside $\{0,1\}$, and identity on the remaining coordinate. The product has diagonal $(a^{-1},a/b,b)$. Direct sums cover all $r\ge2$.

Consequently the projection to tensor space is dominant. Indeed at this point the square Jacobian in the point coordinates is invertible, so a formal perturbation in all the tensor entries lifts successively to all orders by solving that same linear system. A polynomial relation on the image would vanish under the formal perturbation and thus be zero.

## 2. Recovering bases

For the first pair write $M_i=A(x_i,-,-)$ as maps $Y\to Z^*$. Take the coefficients $c_1,c_2$ of $a^{n-1}b,a^{n-2}b^2$ in $\det(aM_1+bM_2)$. Require both nonzero and replace $x_2$ by $(c_1/c_2)x_2$. Do the same independently in the other modes. Rescaling the original representatives by $\alpha,\alpha'$ multiplies the ratio by $\alpha/\alpha'$. The determinant factor from changing the other two coordinate systems cancels. Thus each normalized pair transports up to a common scalar, denoted by $\alpha,\beta,\gamma$ respectively.

Take the slices at the sums of the normalized pairs, requiring them invertible, and write them as
$$
 D:Y\to Z^*,\qquad E:X\to Z^*,\qquad F:X\to Y^* .
$$
Put $I=E^{-1}D$, $H=FI:Y\to Y^*$ and $T=D^{-1}M_1$. View $H^{-1}$ as an element of $Y\otimes Y$ and apply $I$ in the first factor to form $J\in X\otimes Y$. Set
$$
 v=A(x_1,y_2,z_1)\,D^{-1}A(J,-)\in Y,
$$
where contraction with $J$ uses the first two slots. Require that
$$
                y_1,\ y_2,\ v,\ Tv,\ \ldots,\ T^{r-1}v
                \tag{2}
$$
be a basis. Use its image under $I$ as the $X$ basis and the basis dual to its $D$ image as the $Z$ basis.

After pulling everything back to the original spaces the three slices scale by $\alpha,\beta,\gamma$. Thus $I,H,J$ scale by $\alpha/\beta,\gamma\alpha/\beta,1/\gamma$ respectively. The vector $v$ scales by $\beta$ and $T$ is unchanged. The resulting bases scale by $\alpha,\beta,(\alpha\beta)^{-1}$.

These conditions hold on a nonempty open subset of the incidence variety. Use again the two unit inner entries and zero entries with one external index. Choose the two external matrices of each pair diagonal and invertible with generic entries. Up to a nonzero factor the determinant for each pair is
$$
                     ab\prod_{j=1}^r (a+b t_j)
$$
for freely chosen nonzero ratios $t_j$. Thus normalization uses $1/\sum_j t_j$. The sum and each $\sum_j t_j+t_i$ can be made nonzero even in characteristic two since $r\ge2$. Choose all ratios in each pair distinct. This gives invertible sums, and $T$ is diagonal with distinct eigenvalues on the external space. The tensor $J$ is block diagonal with invertible external block. The completely external entries of $A$ are still free, so their contraction with this block can prescribe all external coordinates of $v$ arbitrarily. Giving them all nonzero values yields (2) by the Vandermonde determinant. By irreducibility the recovery open set intersects the simple-cycle open set, even though the two examples were chosen separately.

## 3. A geometric density estimate

Work on the chart in §1 containing the marked coordinate points, with the indicated first two coordinate rows used for the minor. Put $N=n^3$. There is a polynomial $G$ in tensor and chart coordinates of degree $n^{O(1)}$ whose nonvanishing on the equations ensures all chart restrictions, simplicity and recovery, and which is nonzero somewhere on the incidence variety. Include the coordinate minors, Jacobian determinant and all required numerators and denominators. For the two pairs not tested by the chart minor one can also require the first two rows to give nonzero minors. The matrix inverses can use adjugates with a common denominator for each matrix. The powers in (2) then multiply the degree of a common numerator and denominator by at most $n$, and a final determinant costs another factor at most $n$.

Take the closure of the incidence on this chart inside $\mathbb A^N\times\mathbb P^d$, compactifying the $d$ point coordinates together by a homogenizing coordinate $s$. Its projection to $\mathbb A^N$ is surjective, by dominance and [closedness of projective projections](https://stacks.math.columbia.edu/tag/01WC). In each affine chart of $\mathbb P^d$ meeting the closure, the closure there is an irreducible component of the equations homogenized in the point coordinates. This follows by restriction back to the dense open chart where the omitted equations are redundant and the incidence is a vector bundle. The homogenized equations have total degrees at most three including the tensor variables. The affine Bézout bound therefore gives degree at most $3^d$ per chart.

Intersect with $s=0$ or the vanishing of the homogenization of $G$. Each intersection is proper, of dimension at most $N-1$. Summed over the $d+1$ charts the component degrees are at most $n^{O(1)}3^d$ by Bézout. Their images in tensor space lie in a hypersurface of at most that degree. Indeed the degree of an image closure under linear projection is at most the degree of the original component. Pull back a generic complementary linear section of the image and cut the resulting fibers by further generic hyperplanes to obtain at least one point per fiber. Projecting the image closure further to one more than its dimension gives a hypersurface whose equation pulls back to a polynomial vanishing on the original image. Multiply these polynomials over components.

Outside this exceptional hypersurface a good cycle exists over $K$. The polynomial zero bound on the grid $k^N$ works even for coefficients in $K$, proving the probability estimate.

## 4. Listing isolated simple solutions without genericity assumptions

Here is a deterministic elimination argument for arbitrary equations $P_1,\ldots,P_d$ of degrees at most two in $d$ affine coordinates $U_i$. It suffices to produce all simple zeros over $K$, possibly with extra candidates to discard by direct tests. Put $R=3^d$. We describe finite lists over $K$ using finite reduced $k$-algebras. Their geometric points are the homomorphisms to $K$.

Over $k(s)$ use the equations
$$
                       U_i^3=sP_i(U).
$$
The monomials with each exponent below three form a basis of the quotient. The leading monomials are pairwise coprime in a graded monomial order, or one can see confluence directly by replacing two different available cubes first in either order, reaching the same product of two right sides. Total degree decreases at each replacement. The multiplication matrices $L_i$ for $U_i$ are computable over $k[s]$ by reducing monomials of total degree at most $2d+1$ in increasing order. Their entries have degree at most $2d+1$ in $s$. There are at most $\binom{3d+1}d$ monomials to process.

Form the nonzero polynomial
$$
              \det\left(t\,\mathrm{Id}_R-\sum_{i=1}^d u^i L_i\right)
$$
in $s,t,u$ and retain its highest coefficient in $s$, denoted by $P(t,u)$. Degrees are at most $(2d+1)R$ in each variable. This costs polynomial time in $R,\log q$ using division-free determinants over polynomial rings.

For a simple zero $a$ of the original equations, lift it formally to a solution of $P_i(U)=s^{-1}U_i^3$ in $K[[s^{-1}]]$ by solving with the invertible Jacobian at every positive order. Evaluation on this solution is a simultaneous left eigenvector of the multiplication matrices, nonzero since it sends one to one. Substitution of $t=\sum_i u^i U_i$ at that lift makes the determinant vanish. Taking the top coefficient proves
$$
                       P\left(\sum_i u^i a_i,u\right)=0 .
$$
This argument uses only the simple solutions. The original equations may have other components of positive dimension.

To recover every polynomial root of $P(t,u)$ of degree at most $d$ in $u$, first remove the common power of $u$ from its coefficients. For each root $b$ of $P(t,0)$ branch by replacing $t$ by $b+ut$, removing the largest common power of $u$ again. Repeat through the constant coefficient and the next $d$ coefficients. If the multiplicity of $b$ was $m$, the removed power is at most $m$ since the coefficient of $t^m u^m$ after substitution is nonzero. Thus the next specialization at $u=0$ has degree at most $m$ in $t$. At each depth there are at most $R$ geometric branches by summing multiplicities. Degrees in $u$ increase by at most $R$ per step. Discard candidates with nonzero constant coefficient, and check the remaining tuples against the original equations and the Jacobian.

For clarity, a branch over a finite reduced algebra can be split whenever an element is tested for zero. Multiplication by that element has kernel and image giving complementary ideals with their own identities, since the algebra is a product of finite fields. These are obtained by linear algebra. On the image the element is invertible. Thus degrees and orders in $u$ can be made constant on each part. For a univariate specialization of positive degree, divide by its leading unit and adjoin a root by the monic quotient. Take the reduced quotient by killing the kernel of $z\mapsto z^{q^j}$ with $q^j$ at least the algebra dimension. This linear map has exactly the nilradical as kernel by the nilpotency bound in finite dimension. The resulting algebra represents all distinct geometric choices of the coefficient. No factoring over an exponentially large extension is needed.

Apply this construction on all charts to source and target. Retain only simple cycles satisfying §2, splitting the algebras on every test. Accept the source precisely when its list is nonempty. For each pair of lists work over the tensor product of their reduced algebras, again reduced since finite fields are perfect. This represents all pairs of geometric points, including every possible choice of relative embeddings. In each mode form the target basis matrix times the inverse source basis matrix. Divide it by its first nonzero entry and test every resulting entry by $z^q=z$. Discard failures. On the rest, splitting by equality with each scalar of $k$ gives constant projective matrices over $k$. Try all nonzero scalar multiples over $k$ in the three modes and verify the original equations. Remove duplicates. Every genuine transporter carries any good source cycle to a good target cycle by simplicity and the transport law of §2. That pair recovers its three projective matrices, which suffices for completeness.

## 5. Rational cycles and explicit cost

There is an alternative source test. Restrict to **simple rational cycles** and try all scalings of all six representatives in $k^\times$, omitting the determinant coefficient normalization. Require invertible sums $D,E,F$ and (2), where now one can use just
$$
                  v=D^{-1}A(J,-).
$$
Since $T y_1=0$ and $T y_2=y_2$, (2) means precisely that $v$ is cyclic on the quotient by the two marked lines. A nonzero additional scalar multiplying $v$ makes no difference. Accept if some such choice works. Every transporter carries all six actual representatives to a choice tried on the other side, so the resulting bases transport exactly. Rationality is tested coordinatewise by Frobenius in the projective charts. In particular this version works under the rational-cycle assumptions alone. The two source tests can be used together by accepting if either succeeds.

For both versions the preceding operations take polynomial time in $R,q$ and hence $2^{O(n)}q^{O(1)}$ bit operations in standard field coordinates. To indicate an intentionally loose absolute bound, $3^{600n}q^{O(1)}$ suffices. Here are details of the slack in that estimate.

* Polynomial factors in $d$ and $\log q$ aside, the monomial table has $O(R^2)$ rows of length $R$, each entry of degree $O(d)$ in $s$. The determinant can use the division-free characteristic polynomial recursion by principal submatrices, computing the row times successive powers of the trailing block times the column in each step. This recursion follows by expanding the block determinant with a formal inverse at infinity. It needs $O(R^5)$ ring operations, with intermediate degrees $O(dR)$ in three variables by homogeneity. Naive coefficient multiplication costs $O((dR)^6)$ field operations per product.
* Before reduction each root adjunction has dimension at most $R^2$. Multiplication tables, Frobenius kernels and ideal splitting need only linear algebra and repeated squaring. Even constructing tables by a separate product for each basis pair and changing all coordinates by dense substitution takes at most $O((R^2)^8)$ field operations per such algebra up to polynomial factors in $d,\log q$. The same bound covers the product algebra in matching. Polynomial substitution and zero tests can use dense bivariate coefficient arrays of size $O(d^2 R^2)$. Trying each substitution term separately and testing coefficients individually takes fewer than $R^{10}$ algebra operations up to polynomial factors in $d$.
* At each depth there are at most $R$ geometric branches per chart, and at most $R^2$ pairs per chart pair. Each split partitions this set. Even recomputing whole tests separately after each split adds only polynomial factors in $d,q$ and at most $O(R^4)$ in the number of branches and pairs. Scalar enumeration contributes $q^{O(1)}$.

These bounds fit within $R^{100}$ times polynomial factors in $d,q$, with room to absorb polynomial factors in $d$ into the stated bound. The explicit constant is meant only to make the exponential dependence independent of the field. The test can decline, and the argument supplies no deterministic polynomial-time algorithm for general tensor isomorphism.
