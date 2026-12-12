# A characteristic-two operator from the quadratic trace pairing

**Research draft.** Over a fixed field $k=\mathbb F_q$ of characteristic two let $T\in X\otimes Y\otimes Z$ with the three spaces of dimension $n\ge4$. Put $D=D(T)$ and $U=\nabla D(T)$ as in [intrinsic endomorphisms, §1](../TensorIntrinsicSubspaces/Intrinsic.md). For basis changes $(a,b,c)$ put $\delta=\det(a)\det(b)\det(c)$. Denote entrywise squaring of a matrix by $a^{[2]}$.

**Theorem.** There is a matrix $N(T)$ computable in deterministic time $2^n\operatorname{poly}_q(n)$ and polynomial space such that
$$
 N((a\otimes b\otimes c)T)
      =\delta^{n(n+1)} a^{[2]} N(T) (a^{[2]})^{-1}.
$$
The matrix $N(T)$ is generically nonscalar and fails to commute generically with the entrywise square of the cube operator of [intrinsic endomorphisms, §2](../TensorIntrinsicSubspaces/Intrinsic.md). Over $k$ its entrywise square root transforms by ordinary conjugation on $X$ and weight $\delta^{n(n+1)/2}$. Genericity here means a nonzero polynomial over the algebraic closure. No fixed-field probability estimate is asserted.

## 1. Two degree-$n$ forms

For a dual label $x$ set $T_x=\sum_i x_i T_i$, with $T_i$ the first-mode slices, and similarly write $U_i$ for the dual slices. Define
$$
  f(x)=\det(T_x),\quad
  G(x)_{ij}=\operatorname{tr}(T_x U_i^{\mathsf T} T_x U_j^{\mathsf T}),
  \quad g(x)=\sqrt{\det G(x)} .
$$
The entries of $G$ can also be read from the [matrix-space operator, §4](../TensorTraceExtensions/Orthogonal.md) by pairing its values on $e_i x^{\mathsf T}$ with $e_j x^{\mathsf T}$. The matrix $G$ is symmetric and has diagonal entries $D^2 x_i^2$ since $\operatorname{tr}(M^2)=\operatorname{tr}(M)^2$ and cofactor expansion gives $\operatorname{tr}(T_x U_i^{\mathsf T})=D x_i$. In the determinant sum inverse permutations cancel except for involutions. Each surviving term is a square. Thus $g$ is a polynomial, explicitly the sum over all matchings on $[n]$ of the product of $G_{ij}$ on the matched pairs and $D x_i$ on the unmatched vertices.

Put $[F]=[x_1\cdots x_n]F$ for any homogeneous form $F$ of degree $n$. In particular $[f]=D$. Define
$$
                            H=[g]f+[f]g.
$$
Then $[H]=0$. Under basis changes, $f$ becomes $\delta\det(a)^{-1} f(a^{\mathsf T}x)$, and $G$ becomes $\delta^2 a^{-\mathsf T}G(a^{\mathsf T}x)a^{-1}$. Hence $g$ becomes $\delta^n\det(a)^{-1}g(a^{\mathsf T}x)$. Taking the squarefree coefficient after linear substitution multiplies it by $\det(a)$, as seen by working modulo the squares of the variables. It follows that $H$ becomes
$$
                       \delta^{n+1}\det(a)^{-1}H(a^{\mathsf T}x).
                       \tag{1}
$$

## 2. An exterior-square map

Take the mixed ordinary derivatives of $H$ in $n-2$ distinct variables. Each resulting quadratic is a sum of squares of variables with scalar coefficients. Indeed an ordinary derivative in characteristic two removes an odd exponent and leaves an even exponent. A surviving mixed quadratic in distinct variables would therefore have to use the two omitted variables, coming from the missing squarefree term. For the omitted pair $a,c$ define
$$
     L(T)_{j,\{a,c\}}
         =\left[x_j^2\prod_{i\ne a,c} x_i\right] H .
         \tag{2}
$$
This is exactly the coefficient of $x_j^2$ in the derivative. Exponent three in the original polynomial contributes with coefficient one.

The partial derivatives of order $n-2$ are alternating in their directions because twice differentiating in one direction gives zero. Thus the collection belongs to $\bigwedge^{n-2}X\otimes X^{[2]}$, where $X^{[2]}$ denotes the space of squares of linear forms with the squared basis action. In the chosen bases the complementary-index identification $\bigwedge^{n-2}X=\det(X)\otimes(\bigwedge^2 X)^*$ has no signs. Consequently (1) gives
$$
           L(T')=\delta^{n+1} a^{[2]} L(T)(\bigwedge^2 a)^{-1},
           \qquad T'=(a\otimes b\otimes c)T .
$$
Apply the **entire** construction to the dual tensor $U$, using its own determinant gradient in §1. Its basis changes can be written as $(\delta a^{-\mathsf T}, b^{-\mathsf T},c^{-\mathsf T})$, with determinant product $\delta^{n-1}$. Scalar multiples in the first position cancel between the squared and exterior-square actions. Thus
$$
                             N(T)=L(T)L(U)^{\mathsf T}
$$
has precisely the transformation law in the theorem.

There are polynomially many coefficients required in (2). The [homogeneous grid rule, §3](../TensorSingerSearch/Singer.md) evaluates each coefficient of degree $n$ with exponents $u_i$ in at most $\prod_i (u_i+1)\le2^n$ evaluations. In this application no exponent exceeds three, so a fixed extension of size at least four suffices. Evaluate $g$ by taking the unique field square root of the determinant. The two gradient computations also take $2^n\operatorname{poly}_q(n)$ time and polynomial space. Only polynomially many accumulators are needed.

## 3. Leading coefficients

Let $I$ be the diagonal tensor with entries one on equal triples and zero elsewhere. Put $T=I+tP$ with $P$ supported on triples of distinct labels. In the following calculation indices $i,j,l$ denote labels, independently of the earlier basis change notation. From [the complementary matching expansion, §3](../TensorIntrinsicSubspaces/Intrinsic.md) we have
$$
 \begin{aligned}
   U&=I+t^2R+t^3S+O(t^4),\qquad D=1+d t^3+O(t^4),\\
   R_{ijk}&=P_{jki}P_{kij},\\
   S_{ijj}&=d\,\mathbf 1_{i=j}+M_{ji},\qquad
   M_{ji}=\sum_{a,b}P_{jab}P_{abi}P_{bia}.
 \end{aligned}
$$
Write $X_0=\operatorname{diag}(x_i)$ and $A=\sum_i x_i P_i$, so $T_x=X_0+tA$ and $A$ has zero diagonal.

For $i\ne j$, $G_{ij}$ starts at order two with coefficient $A_{ij}A_{ji}$. Indeed any lone contribution of $R_i$ or $R_j$ uses a repeated label and vanishes. Thus $g$ and $f$ agree through order two by the matching formula and the transpositions in the determinant. At order three only matchings with at most one pair can contribute to $g$. The coefficient of $t^3$ in $G_{ij}$ is
$$
    x_j^2 S_{ijj}
       +x_j\sum_l ( A_{jl}R_{ijl}+A_{lj}R_{ilj})
       +\text{the same terms with }i,j\text{ exchanged}.
$$
This follows by expanding the two factors $T_x$ and the two factors $U_i^{\mathsf T},U_j^{\mathsf T}$ in the trace. After multiplying by $\prod_{b\ne i,j}x_b$ and summing over pairs, the terms with $A,R$ cancel. For fixed $i$ the common monomial outside that sum is $\prod_{b\ne i}x_b$, and exchanging $j,l$ pairs the two summands since $R$ is supported on distinct triples. Apart from the squarefree monomial the coefficient in $g$ is therefore
$$
              \sum_{i\ne j} M_{ji} x_j^2\prod_{b\ne i,j}x_b .
              \tag{3}
$$

The order-three part of $f$ comes from directed three-cycles. The coefficient at each monomial in (3) is also $M_{ji}$. Indeed $i$ must belong to the cycle since its variable is missing, and $j$ cannot belong to it since then only one edge could supply $x_j$. Writing the cycle as $a\to b\to i\to a$, the three labels used on the edges must be $j,a,b$ respectively. This proves cancellation on those monomials. In $H$ the order-three corrections from the two scalar squarefree coefficients affect only the squarefree monomial.

It remains to consider $j\notin\{a,c\}$ in (2). The variable $x_j$ is cubed, so $j$ must be outside the cycle. The cycle contains $a,c$ and a third label $b$. In the orientation $a\to b\to c\to a$, the edge labels must be $j,j,b$ respectively. Thus $L(T)=t^3 L_3(P)+O(t^4)$ where
$$
     (L_3(P))_{j,\{a,c\}}
       =\sum_{b\notin\{a,c,j\}}
           \big(P_{jab}P_{jbc}P_{bca}
               +P_{jcb}P_{jba}P_{bac}\big)
               \qquad(j\notin\{a,c\}),
$$
and all entries for $j\in\{a,c\}$ are zero.

## 4. A witness

Take $P$ equal to one on all cyclic rotations of
$$
                        (4,1,2),\qquad(4,2,3),\qquad(2,3,1)
$$
and zero elsewhere. Then $R=P$. In the formula for $L_3$, row $4$ uses the path $1\to2\to3$ and the closing coefficient $P_{231}=1$. The edges of row $1$ have the same tail, and those of row $3$ have the same head. The only length-two path in row $2$ is $3\to4\to1$, with closing coefficient $P_{413}=0$. Thus the sole nonzero entry is at row $4$, column $\{1,3\}$.

For the dual evaluation we justify use of the leading formula despite possible repeated labels at order three and higher in $U$. Given a perturbation $I+t^2P+O(t^3)$, basis changes equal to the identity modulo $t^3$ can remove all repeated-label perturbation entries through order six. At each order $r=3,\ldots,6$ the changes $I+t^r C$ on the three modes add the separate actions of the three $C$ on the diagonal tensor. Their off-diagonal matrix units give all triples having exactly two labels equal, and diagonal units give all equal triples. Earlier coefficients are unchanged. The formula of §3 applies to the resulting distinct-label perturbation, since it is a polynomial identity in all those entries. Its first contribution is $t^6 L_3(P)$. The basis changes preserve this leading coefficient by the transformation law. Consequently
$$
                   N(T)=t^9 E_{44}+O(t^{10}).
$$
This is generically nonscalar. The cube operator has expansion $I+t^3 C+O(t^4)$ with off-diagonal entries of $C$ equal to $M_{ji}$ in row $j$, column $i$. In the present witness rows $4$ and $1$ of $P$ share exactly the ordered pair $(2,3)$, so $M_{41}=1$ by cyclic symmetry. The commutator of $N(T)$ with the entrywise square of the cube therefore has a nonzero coefficient in order fifteen. Padding by diagonal singleton entries works in every dimension $n\ge4$. $\square$

## 5. The raw determinant on a random tensor

We give a probability estimate for a related map, using $f$ itself in place of $H$. Write
$$
       \ell_{j,\{a,c\}}=\left[x_j^2\prod_{i\ne a,c}x_i\right]f ,
                 \qquad a\ne c,
$$
and denote this rectangular matrix by $L_f$. Evaluating the ordinary $(n-2)$-fold derivatives at a dual vector $y$ gives an alternating form $B(y)$ on $X$. In coordinates it has off-diagonal entries
$$
             B(y)_{ac}=D\, y_a y_c+
                              \sum_j \ell_{j,\{a,c\}} y_j^2 .
             \tag{4}
$$
Indeed the squarefree term now contributes the first summand. The same complementary-index identification as in §2 gives
$$
                    B'(y)=\delta a^{-\mathsf T}
                                 B(a^{\mathsf T}y) a^{-1}
$$
for the basis changes of §1. On the fiber $D=0$ this says $L_f$ itself is a covariant $\bigwedge^2 X\to X^{[2]}$ of weight $\delta$.

**Proposition.** For $T$ uniform conditional on any $D(T)=b$, and for every prescribed $w\in X$, $y\in X^*$ with $y(w)\ne0$,
$$
                     \Pr[B(y)w=0\mid D(T)=b]=O_q(q^{-n}).
                     \tag{5}
$$
On the zero fiber it follows that
$$
                  \mathbb E\big[|\ker L_f^{\mathsf T}|\mid D(T)=0\big]
                           =O_q(1).
$$
In particular the probability that $L_f$ has rank less than $n/2$ there is $O_q(q^{-n/2})$. If the kernel is nonzero of dimension at most $n/2$, the square roots of its entries form an intrinsic dual subspace of the same dimension.

To prove (5) take $y,w$ at the first coordinate up to scalars. We can compensate the determinant of the first basis change on a different mode to preserve $b$. The relevant vector then has entries $\ell_{1,\{1,c\}}$ for $c>1$. Expose all slices except the fresh uniform $T_1$. These entries are homogeneous quadratic forms of $T_1$.

For each $c>1$, their polar forms on two matrices $R,S$ are
$$
           (R,S)\longmapsto
              D(R,S,T_2,\ldots,\widehat T_c,\ldots,T_n).
              \tag{6}
$$
The hat indicates omission. In fact, the coefficient of the product of two new variables in the expansion replacing the repeated slice by $rR+sS$ is exactly the mixed discriminant with $R$ and $S$ each used once. This also proves the formula in characteristic two. Any prescribed nonzero combination of these polar forms has the same rank law as one of them. The missing-position combination is a nonzero element of the $(n-2)$nd exterior power of the $(n-1)$-dimensional space of old slice coefficients. Each such element is decomposable, by duality with a covector up to a volume factor. A basis change on the old slices therefore reduces the combination to a single omission up to a nonzero scalar.

Let $r$ denote this random polar rank. Conditional on the old slices, a fresh uniform matrix $R$ lies in the radical with probability $q^{-r}$. In (6) that event means that all order-$(n-1)$ minors of the array consisting of $R$ and the $n-2$ indicated old slices vanish. Hence by [the fixed cofactor theorem](../TensorGradientRanks/Gradient.md),
$$
                    \mathbb E q^{-r}=O_q(q^{-2n}).
$$
For a nontrivial additive character the average on a quadratic form plus any affine function has magnitude at most $q^{-r/2}$. Indeed square the absolute value, difference in a uniform direction and use character orthogonality on the remaining variable. Only directions in the radical survive. Cauchy–Schwarz then gives $\mathbb E q^{-r/2}=O_q(q^{-n})$.

Consequently the same bias bound holds for the vector of quadratic entries even after adding any vector of affine functions of $T_1$ with coefficients depending on the old slices. Conditioning on $D(T)=b$ preserves this bound up to a constant factor, since $D(T)$ is linear in the fresh slice and each fiber has probability bounded below by [the determinant distribution](../TensorGradientRanks/Gradient.md). Expand the fiber indicator in additive characters to see this explicitly. Fourier expansion of the zero indicator on $k^{n-1}$ proves (5). Finally, on the zero fiber a nonzero squared dual vector in $\ker L_f^{\mathsf T}$ forces $B(y)=0$. For each such $y$ fix any transverse $w$ in (5) and sum over $y$. Markov's inequality gives the rank tail. $\square$

## 6. A distinguished binary covector

When $q=2$ and $D(T)=0$, $X^{[2]}$ is the original ground representation and the determinant weight is trivial. The bracket
$$
                         [x,z]=L_f(x\wedge z)
$$
is an intrinsic alternating bilinear multiplication on $X$. It need not satisfy a Jacobi identity. Take the linear functional
$$
                 \tau(z)=\operatorname{tr}(x\longmapsto[x,z]),
            \qquad \tau_c=\sum_{j\ne c}\ell_{j,\{j,c\}} .
$$
Then
$$
                        \Pr[\tau=0\mid D(T)=0]=O(2^{-n}).
$$
For $c>1$ the summand with $j=1$ is exactly the quadratic of §5. Each other summand involves $T_1$ once and is linear in that slice after the old exposure. The affine-perturbation version of the proof of (5) gives the result.

The formula extends to both binary fibers by a scalar correction in coordinates. For all $T$ put
$$
                   \tau'_c=D+\sum_{j\ne c}\ell_{j,\{j,c\}} .
$$
Indeed $\tau'=\sum_{x\in\mathbb F_2^n}x\,\det(T_x)$ as a column of dual coordinates. In the $c$th component the surviving degree-$n$ monomials of $f$ must contain every variable other than $x_c$. They are precisely the squarefree monomial and those missing $x_c$ and doubling one of the other variables. This proves the identity. The sum is intrinsic since the dual labels are permuted by basis changes and all binary invertible determinants are one. The added $D$ is linear in $T_1$, so the same proof gives $\Pr[\tau'=0\mid D=b]=O(2^{-n})$ for either binary value $b$.

The evaluation bound for this construction is still $2^n\operatorname{poly}(n)$, which exceeds the binary square-root budget. The binary trace argument uses the ground-field identification $X^{[2]}=X$ and does not provide the same covector over larger fields.
