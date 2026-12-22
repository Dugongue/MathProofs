# Full fourth-moment fibres and the exact cost of fifth-moment recovery

These informal results concern generic complex mixtures of $k$ Gaussians in $n$ variables with unrestricted symmetric covariances and nonzero weights summing to one. We count mixtures up to permutation. We use the [fourth-moment symmetry](../FourthMomentsNeverIdentifyNPlusTwoGaussians/README.md), [reconstruction by a Grassmannian differential](../ThresholdResults/Gaussian.md), [exponential tilting](../TransferTheorems/Moments.md) and [directional separation](../ThresholdResults/Tensors.md). The large block range uses Peter Graham's [Gaussian mixture moment varieties through order four, proof of Proposition 5](https://hexagonmath.org/2612.00437), a preprint. The finite seeds and their propagation are independent of that block computation.

Put $m=k-n-1$ and $d=\binom m2$. Assume $n\ge8$, $k\ge n+2$ and **either** of the following bounds.

* For any row $(a,b)$ in the table below with $n\ge a$, take $k\le b+n-a$.
* Take $k+1\le 11\binom{\lfloor n/8\rfloor}{2}$, using Graham's block ranks.

In particular this covers every $n\ge8$ at $k=n+3$ and the entire parameter-count range $k\le\lfloor(n+3)(n+4)/12\rfloor$ for $n\ge944$. For the latter claim, in dimensions 944 through 949 the block count is 75933, exceeding 75604. For $n\ge950$ subtract the parameter bound before rounding from $11(n-7)(n-15)/128$. The difference is $(4n(n-950)+12324)/1536>1$.

**Results.** The full generic fourth-moment fibre is one free orthogonal orbit, isomorphic after matching labels by means to $O_m(\mathbb C)$. A single fixed nonzero direction $v$ suffices for recovery if one adds the mixed fifth moments with one slot fixed at $v$. If instead one adds only pure directional fifth moments, the exact minimum for generic recovery is $d+1$. Generic choices of that many directions work.

## 1. The tangent calculation in the presence of continuous ambiguity

Let $R_j$ denote homogeneous polynomials of degree $j$ in $x$, with $R_{\le j}$ allowing lower degrees. Work on the cone with unrestricted weights and include the zeroth moment. This adds just the total weight on the nonzero-total open set. Write

$$
L_i=\mu_i^t x,\quad C_i=x^t\Sigma_i x/2,\quad E_i=\exp(L_i+C_i),
\quad Q_i=C_i+L_i^2/2,\quad Z_i=1+L_i+Q_i.
$$

Use ordinary series coefficients, so the data are $f=[\sum w_i E_i]_{\le4}$. Define

$$
W=\sum_i [E_i R_{\le2}]_{\le4},\qquad
J=\{Z\in R_{\le2}: Z R_2\subset W\}.
$$

Here $W$ is the differential image. In our ranges, generically the jets $Z_i$ are independent and

$$
\dim W=k\binom{n+2}{2}-d,\qquad J=\langle Z_1,\ldots,Z_k\rangle. \tag{1}
$$

Independence follows from generic quadrics, which are free parameters. For the upper rank bound let $V$ have rows $(1,\mu_i^t)$ and let $D$ be diagonal with entries $w_i$. In coordinates $(w,L,Q)$ take $\delta w=\delta L=0$, $\delta Q=D^{-1}A Q$ for a skew matrix $A$ with $AV=0$. These are $d$ independent kernel vectors since the $Q_i$ are independent. Indeed the cubic and quartic parts of each exponential are $L_i Q_i-L_i^3/3$ and $Q_i^2/2-L_i^4/12$. Thus attaining the bound also describes every tangent relation.

### The extra quadric argument

Graham's block calculation gives the following conditions for $k+1$ general pairs $(Q_i,L_i)$ up to the block count. His shifted quadrics are twice ours. In the proof of Proposition 5 the ranks are first obtained for the entire block list, before discarding components, and persist after adding unused variables and deleting pairs.

1. The quadrics are independent, as are all their linear monomial multiples.
2. Every relation $\sum Q_i U_i=0$ with quadratic coefficients is skew, meaning $U=AQ$ for a constant skew matrix.
3. The cubes $L_i^3$ are independent modulo the ideal of the quadrics, and all their linear monomial multiples are independent modulo that ideal in degree four.

Write $q=Q_{k+1}$ and use only the first $k$ components in $W$. For $Z\in J$ write $Z=H+l+c$ in descending homogeneous degrees. The degree-four part of $qZ$ lies in $\sum Q_i R_2+\sum L_i^3 R_1$ with $i\le k$. Modulo the enlarged ideal the cube coefficients vanish by condition 3. Condition 2 on the enlarged list forces $H$ into the span of the first $k$ quadrics. Subtract the corresponding jets. We can now suppose $Z=l+c$.

For clarity normalize tangent coefficients by writing $a_i=\delta w_i$, $h_i=w_i\delta L_i$, $G_i=w_i\delta Q_i$. Vanishing of the quartic part of a tangent vector means

$$
\sum_i Q_i(G_i+a_i Q_i/2)-\tfrac13\sum_i L_i^3(h_i+a_i L_i/4)=0.
$$

Thus $h_i=-a_i L_i/4$ and $G=AQ-\operatorname{diag}(a)Q/2$ with $A$ skew. The cubic part becomes

$$
\sum_i Q_i(a_i L_i/4-(AL)_i)-\tfrac1{12}\sum_i a_i L_i^3 .
$$

For $q(l+c)$ this equals $ql$. Condition 3 on the enlarged list kills every $a_i$ and condition 1 then forces $l=0$ and $AL=0$. The quadratic part now lies in the old quadratic span, so $cq$ forces $c=0$. This proves the jet assertion. For a zero relation the same steps give $A\mathbf1=0$ by independence of the quadrics, proving the rank assertion too.

### Finite seeds and propagation

Put $B=\langle x_j Q_i,L_i^3\rangle_{i,j}$. The last two columns check independence of these cubic generators and $\{l\in R_1:lR_2\subset B\}=0$. The test rank for $J$ is its codimension.

| $a=n$ | $b=k$ | $\dim W$ | test rank for $J$ | $\dim B$ | linear test rank |
|---:|---:|---:|---:|---:|---:|
| 8 | 11 | 494 | 34 | 99 | 8 |
| 9 | 13 | 712 | 42 | 130 | 9 |
| 10 | 15 | 984 | 51 | 165 | 10 |
| 11 | 17 | 1316 | 61 | 204 | 11 |
| 12 | 20 | 1799 | 71 | 260 | 12 |
| 13 | 22 | 2282 | 83 | 308 | 13 |

**Reproduction.** Restart the state at 43 per row. Each draw first updates the state to its product with 16807 modulo 2147483647, then returns the state modulo 1009. Fill a $k\times n$ array and then a $k\times n\times n$ array in row-major order for the coefficients of $L_i$ and matrices $M_i$ with $C_i=x^t M_i x$. Use ordinary monomials through degree four in increasing degree and lexicographic order of nondecreasing index lists. All elimination is modulo 1009.

~~~text
For each i truncate sum_{a=0}^4 (L_i+C_i)^a/a! through degree four.
Stack its products with all monomials through degree two, truncated again, for W.
Stack the listed generators of B in the homogeneous cubic basis.
For each space take a matrix N whose columns are a basis of the right kernel
of its stacked rows. For every degree-two monomial t take the rows of N
indexed by t times each test monomial in order. Concatenate these submatrices
horizontally and compute the rank. Test monomials have degree at most two
for W and exactly one for B.
~~~

Full ranks lift by minors. For $W$ the skew bound gives the matching upper bound in characteristic zero. Kernel tests lift on the pivot chart by clearing denominators, and the jet span gives the matching lower bound on nullity.

Here is why the induction of [the identification threshold, Section 1](../ThresholdResults/Gaussian.md) still works with relations. Pass from $(n,k)$ to $(n+1,k+1)$, keeping $m$ unchanged. The auxiliary cubic tests propagate as there by adding $y^2$ and $(y+l)^3$ as new quadric and new cube, with $l^2$ outside the old quadratic span. In a relation the coefficient of $y$ kills the new cube and the products of $y$ with old quadrics. For the linear test, multiply a candidate $l_0+uy$ by all old quadrics. The $y$ coefficient puts $uR_2$ in the proper span of the old $Q_i$ and $l^2$, so $u=0$. The same coefficient kills the new cube in each representation and the old test then kills $l_0$.

For the other tests keep the old exponentials and append $e^y$. Write a tangent vector as the truncation of

$$
\sum_i E_i(A_i+yB_i+y^2 c_i)+e^y(A+yB_0+y^2 c)
$$

with the three coefficient degrees at most two, one and zero. For a candidate jet $Z_0(x)+yZ_1(x)+y^2 z$ represent its products with every old quadratic monomial $t$. The coefficient of $y$ in old degree three lies in $B$, so $Z_1=u$ is constant. Writing $B_i=b_i+M_i'$ with $M_i'$ linear homogeneous, this coefficient now reads $\sum Q_i(M_i'+b_i L_i)-\sum b_i L_i^3/3=0$, killing every $B_i$. The coefficients of $y,y^3,y^4$ give $A+B_0=ut$, $[A/6+B_0/2+c]_{\le1}=0$ and $[A/24+B_0/6+c/2]_0=0$. Hence $A=ut,B_0=c=0$. The quadratic coefficient in $y$ puts $(z-u/2)t$ in the old jet span, forcing $z=u/2$ as that span cannot contain all old quadrics. The constant coefficient gives $Z_0-u$ in the old jet span. This proves the required kernel test at the specialization. For a zero tangent relation the same steps give only old relations, since the old jets are independent and hence all $c_i$ vanish. Thus the old nullity $d$ persists, making this a maximal-rank specialization. The open conditions obtained from the two specializations intersect by irreducibility.

Finally delete components if necessary. Relations on a sublist extend by zeros, so the deleted rows of the skew matrix vanish by independence of the $Q_i$, and skew symmetry kills the corresponding columns. This gives the exact smaller nullity. A candidate jet for a sublist lies in the full span. Multiply its jet expansion by a quadric outside the span of all $Q_i$. Comparing with a representation on the sublist gives a tangent relation, whose quadratic multipliers must belong to the span of the $Q_i$ by the skew description. Thus the deleted jet coefficients vanish. This proves (1) throughout.

## 2. Exact classification of the generic fibre

At a general data point $f$, $W$ is the tangent space to the image closure and $J$ is a rational function of $f$ on a smooth constant-rank open set. For any preimage there, even a potentially exceptional one, all its jets lie in $J$, since varying a covariance produces every quadratic multiple of its jet in the image tangent space.

Choose $q\in R_2$ outside $J$. For any such preimage vary only $C_i$ at speed $q/w_i$. The resulting data velocity is $qZ_i$. Along the variation each $Z_j$ remains in the moving $J$, so the Grassmannian differential satisfies

$$
(dJ_f(qZ_i))(Z_j)=\delta_{ij}[q]/w_i
\quad\text{in } R_{\le2}/J .
$$

This forces independence of every preimage's jets, since the classes on the diagonal are nonzero. As $\dim J=k$, they form a basis. Taking the coefficient of $[q]$ with a linear functional sending it to one gives a bilinear form on $J$ with diagonal entries $1/w_i$ in this basis. Inverting gives the intrinsic tensor

$$
M=\sum_i w_i Z_i\otimes Z_i .
$$

This argument does not require finite fibres. By the cubic and quartic formulas in Section 1, subtracting the known products from the corresponding moments recovers $\sum w_i L_i^3$ and $\sum w_i L_i^4$. Lower moments of the discrete means come directly from $M$. Hence we know $\sum w_i v_i^{\otimes4}$ with $v_i=(1,\mu_i)$.

**Recovering the means.** For $k\le\binom{n+1}2$ generic points in projective $n$-space, their squares are independent and the only square lines in their span are the original ones. To see this specialize to any $k$ vectors $e_i+e_j$ with $i<j$. Off-diagonal entries prove independence. The quadrics $x_i(\sum_j x_j-2x_i)$ vanish on these points. No common projective zero has coordinate sum zero, and in the chart with sum two every coordinate is zero or one, scheme-theoretically. Exactly two are one. Adding $x_i x_j$ for the omitted pairs cuts out precisely the selected reduced points. On the independent locus the annihilating quadrics form a vector bundle, so their common projective zero scheme is a proper family. Near this finite fibre it is finite by upper semicontinuity and properness. Fibre length is at most $k$ nearby by upper semicontinuity for the finite module, and the marked points already give $k$. This proves the generic claim. All stated ranges meet this bound.

The middle flattening of the recovered fourth tensor has rank $k$ and image spanned by those squares. Every decomposition into $k$ terms must therefore use those same lines. Normalizing the first coordinate recovers the means, and independence of the squares recovers the weights from second moments.

**Recovering the orbit.** Order by matching the distinct means. The coefficient matrix with rows $Z_i$ has full row rank. Two such matrices with the same weighted Gram matrix $M$ have the same kernel and are related by a unique left transformation preserving $D$. It fixes the constant and mean columns pointwise. Conversely all such transformations preserve $M$ and the fourth data by the formulas above, and arbitrary new quadrics give valid complex covariances. The fixed column space is generically nondegenerate, as seen by taking positive real weights and affinely spanning means. Thus the group is $O_m(\mathbb C)$. The orbit map is linear in the group entries and its inverse uses a fixed right inverse of the original row matrix. This proves the asserted isomorphism for the reduced fibre with matched labels.

## 3. Mixed fifth moments in one fixed direction

Fix any nonzero $v$. In addition to the fourth data take all moments of $(v^t X)X^\alpha$ for $|\alpha|=4$. These determine a generic mixture up to relabeling.

**Proof.** Tilt by $\exp(t v^t X)$ and normalize. The derivative of each moment of a polynomial $P$ is the moment of $(v^t X)P$ minus the product of the two separate expectations. Thus the data determine the fourth-data velocity and hence the velocity of $J$. The matched means are also differentiable locally at general data. Indeed the finite reduced square lines above can be followed on an étale chart, or by the implicit function theorem at each simple point. Their velocities therefore agree for any competing lifts after matching. Gaussian tilting fixes covariance and moves the mean at velocity $\Sigma_i v$. Put $M_i'(x)=x^t\Sigma_i v$. Differentiating the jet gives

$$
\dot J(Z_i)=[M_i'+L_i M_i'] .
$$

The right sides are known. We show they are independent in the quotient, so this one linear map recovers every $Z_i$.

Choose coordinates with $v=e_1$. Restrict to $x_1=0$ and take only quadratic parts. The $k$ products $L_i M_i'$ so restricted are generically independent, since the restricted factors are arbitrary pairs of linear forms and products span all quadrics. Conditional on these factors, the $k$ restricted $Q_i$ are still arbitrary by the free lower covariance blocks. Thus the two lists together are independent whenever $2k\le\binom n2$. This inequality holds in all the stated ranges, directly from the table and the block bound. Hence no nontrivial combination of the right sides lies in $J$. This proves recovery. Generic uniqueness yields rational recovery on the unordered model in characteristic zero.

## 4. Sharp count for pure fifth moments

For fixed directions chosen independently of the unknown parameters, at least $d+1$ pure fifth moments are necessary for generic recovery in addition to fourth data. A generic list of $d+1$ suffices.

**Proof.** For a general mixture the previous theorem excludes every distinct competitor up to relabeling when all fifth moments agree. For each distinct competitor the difference of directional fifth moments is therefore a nonzero polynomial in the direction. On the open set of such first mixtures, the family of competitors over each first mixture has dimension at most $d$ by Section 2. Imposing equality at $d+1$ independently variable directions costs at least $d+1$ dimensions, so the collision incidence projects into a proper closed subset after closure in the product of first mixtures and direction lists. This gives the upper bound.

Fewer than $d$ scalars fail by dimension. With exactly $d$ scalars, the fibre has two irreducible components of dimension $d$, the two determinant classes of the complex orthogonal group (for $m=1$ these are two points). On a general fourth fibre, any dense open subset of the parameter space used for generic recovery meets both components densely after matching labels. Indeed the omitted proper closed set has generic fibre dimension strictly less than $d$ by the dimension theorem, or misses a general fibre. If the map to the $d$ scalars is nondominant on either component, it has positive-dimensional generic fibres there. If dominant on both, the two dense open pieces have images containing overlapping open sets of affine $d$-space by constructibility. Either way uniqueness fails. Distinct matched points cannot be permutations since the means are distinct. This proves optimality.
