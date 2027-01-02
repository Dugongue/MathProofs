# Trace tests without an invertible slice

Use the convention $T(x,y,z)=y^tA(x)z$ and $g^tA'(fx)h=A(x)$ on cubes of odd side $n$ over an explicitly represented finite field $k$. The earlier [trace construction](../TensorDeterminantsFromTraceIterations/README.md) started with a transported invertible slice. Here even the entire slice space can be singular over the algebraic closure. This note proves two sufficient criteria. The [unmarked application](Singular.md) works over the ternary field and contains graph isomorphism.

## 1. Matrix substitutions on a parameter space

Use a bounded-dimensional parameter space $L$ with a transported action $B:L\to L'$ forced by the ordinary data. Assume given an equivariant linear family of tuples $u\mapsto(x_1(u),\ldots,x_a(u))$ of vectors on the first axis. Thus $x'_i(Bu)=fx_i(u)$. For example take $L=L_0^s$ for a transported subspace $L_0$ of fixed dimension $s$ and use its $s$ projections. Fix the same coefficient matrices $B_i$ of polynomial size $d$ on both inputs, and form
$$
 P(u)=\sum_i A(x_i(u))\otimes B_i,\qquad D(u)=\det P(u).
$$
The list and $d$ may grow polynomially. The matrices can be chosen using the source. The tests below are deterministic when the coefficients are supplied or obtained deterministically. With bounded $s,d$, all coefficient choices on $L_0$ can be treated at once by taking $d^2$ independent vectors in $L_0$ and the elementary matrices as $B_i$.

Assume $D$ formally nonzero. Over $k(u)$ define
$$
 M(x)=P(u)^{-1}(A(x)\otimes I_d),\quad
 Q(x,y)=\operatorname{tr}(M(x)M(y)),\quad b(x)=\operatorname{tr}M(x).
$$
Require $Q$ nondegenerate on the entire first space. Use its dual bases $e_i,e^i$ and define
$$
 C_0=I,\qquad C_{j+1}=\sum_i M(e_i)C_jM(e^i),\qquad
 \omega_j(x,y)=\operatorname{tr}(C_j[M(x),M(y)]).
$$
For a prescribed polynomial bound $r\ge1$ put $\omega=\sum_{j=1}^r z^{j-1}\omega_j$ in one extra variable $z$, and set
$$
 F(u,z)=\operatorname{Pf}
 \begin{pmatrix}\omega&b\\-b^t&0\end{pmatrix}
$$
with $b$ written as a column in the chosen basis. Require $F$ formally nonzero. All nonvanishing conditions concern rational functions or polynomials, with no requirement for a base-field point.

**Covariance.** Write $c=(\det g\det h)^{-d}$. Then
$$
 D'(Bu)=cD(u),\qquad
 M'(fx;Bu)=(h\otimes I_d)M(x;u)(h\otimes I_d)^{-1}.
$$
Thus the trace pairing transports exactly. The Casimir recurrence is independent of the dual bases, so the $C_j$ conjugate in the same way. Congruence by $f\oplus1$ gives $F'(Bu,z)=(\det f)^{-1}F(u,z)$.

**One-instance conclusion.** Over $\mathbb F_3$ these hypotheses suffice to test $\det f=1$ by one ordinary comparison. For the full product also require nonzero $D$ tests of sizes whose gcd with $q-1$ is one. Only one size needs to pass the $Q,F$ tests, and it can be different from the sizes used for the product. Then $\det f=1$ and $\det g\det h=1$ can be imposed together over $k$. On cubes with $\gcd(n,q-1)=1$ this gives special-linear comparison. Rescale $g,h$ by opposite scalars to correct both remaining determinants. The same scalar correction works with the parameter data above when those data are intrinsic to the tensor or depend only on $f$. For arbitrary extra constraints retain the two tests without assuming this correction.

### Encoding the rational functions

Put $R(x)=DM(x)$, $Q_0(x,y)=\operatorname{tr}(R(x)R(y))$ and $S=\det Q_0$. Then $S'(Bu)=s S(u)$ with $s=c^{2n}(\det f)^{-2}$. Use polynomial matrices
$$
 C^*_0=I,\qquad
 C^*_{j+1}=\sum_{i,l}(\operatorname{adj} Q_0)_{il}R(e_i)C^*_jR(e_l).
$$
Here $e_i$ are coordinate vectors. Thus $C^*_j=S^j C_j$. With
$$
 W(x,y)=\sum_{j=1}^r z^{j-1}S^{r-j}
 \operatorname{tr}(C_j^*[R(x),R(y)]),\qquad b^*(x)=\operatorname{tr}R(x)
$$
we have $W=D^2S^r\omega$ and $b^*=Db$. The bordered Pfaffian $N$ using $W,b^*$ equals $D^n S^{r(n-1)/2}F$ since exactly one entry from the border is used. Consequently its nonzero polynomial transforms with multiplier
$$
                     c^n s^{r(n-1)/2}(\det f)^{-1}.
$$
All degrees are polynomial. One can compute coefficients by evaluating these polynomial formulas, including at singular specializations, on a grid over a sufficiently large extension. The number of variables is fixed. If $q$ is too small, the required extension has polynomial cardinality and can be constructed by exhaustive monic search. Alternating elimination computes each Pfaffian in arbitrary characteristic.

Attach each of $D,S,N$ to a named line recording its relative multiplier, using the individual homogeneous parts in $u$ and coefficients of $z$ with the same line. Use polynomial coefficient vectors in symmetric powers of $L^*$, with action forced by the dual pairing and successive symmetric multiplications. Their dimensions are polynomial because $\dim L$ is bounded. This uses the symmetric algebra, without division by factorials. In the convention $p'(Bu)=c_p p(u)$ the attached line scalar is $c_p$, using the line tensored with the polynomial. Nonzero polynomials force unique multipliers. Products and inverse powers of line scalars are ordinary bilinear constraints by tensor product and pairing. Thus the ratio of the multiplier of $N$ to $c^n s^{r(n-1)/2}$ enforces the first determinant, and the $D$ multipliers impose the remaining product by the gcd condition. Compile once by the [ordinary tensor construction](../TensorDeterminantsOnCubes/Cycles.md). No images of parameter vectors need be listed.

## 2. A projective version

Suppose instead that a single invertible $P$ in the above format is transported only up to a scalar $\lambda$ given by
$$
 (g^t\otimes I_d) P' (h\otimes I_d)=\lambda P .
$$
Use $M,Q,C_j,\omega,b,F$ as before, now requiring only formal nonvanishing in $z$ for $F$. The formula for $M'$ gains $\lambda^{-1}$, so the trace metric gains $\lambda^{-2}$ and its inverse cancels the two factors in each Casimir step. The alternating forms gain $\lambda^{-2}$ and the border gains $\lambda^{-1}$. Therefore
$$
 \frac{F'}F=\lambda^{-n}(\det f)^{-1},\qquad
 \frac{\det P'}{\det P}=\lambda^{nd}(\det g\det h)^{-d}.
$$
The product of the second ratio and the $d$-th power of the first is $(\det f\det g\det h)^{-d}$. Reject a nonconstant first ratio. If $\gcd(d,q-1)=1$, comparison with product one is exactly ordinary comparison and equality of this product to one. In particular **no generator of the transported line has to be respected**. This is a pairwise decision reduction when the projective covariance holds for all ordinary comparisons.

## 3. Replacing the trace metric

For the parameter version there is an alternative if the trace metric degenerates. Take another independent parameter $v$ and the matrix $P(u)^{-1}P(v)$. It transforms by the same conjugation as $M$. Ordered words of polynomial length in such ratios for a fixed number of independent parameters can replace the $C_j$ in the commutator traces. One can likewise use a bordered functional $\operatorname{tr}(C M(x))$ with such a word $C$. The same conclusion follows when the resulting bordered Pfaffian is formally nonzero. Indeed, if the maximum word length is $l$, multiply every entry of the bordered matrix by $D^{l+2}$ to obtain polynomials. The Pfaffian gains exactly $D^{(l+2)(n+1)/2}$, so its multiplier divided by the corresponding power of the multiplier of $D$ again gives $(\det f)^{-1}$. This condition supplies a separate test and is not implied by invertibility of a matrix substitution alone.
