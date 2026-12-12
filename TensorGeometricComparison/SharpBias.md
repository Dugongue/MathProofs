# Fourier decay from the ranks of two matrix coefficients

**Research draft.** Fix a finite field $k=\mathbb F_q$ of characteristic two. Take a uniform tensor $T$ of side $n$ and the [mixed discriminant gradient](../TensorGradientRanks/Gradient.md) $U=\nabla D(T)$. For matrices $C,B$ put
$$
      F(C,B)=\langle U,(C\otimes B\otimes I)T\rangle,\qquad
      \rho(C)=\min_{a\in k}\operatorname{rank}(C-aI).
$$
Fix a nontrivial additive character $\chi$. Write $\lambda=2.01$.

**Theorem.** For nonscalar $C,B$ put $r=\max(\rho(C),\rho(B))$. Uniformly in those matrices and in $\alpha\in k$,
$$
  \left|\mathbb E\chi(F(C,B)+\alpha D(T))\right|
       \le
       \begin{cases}
          O_q(q^{-n}) & r=1,\\
          O_q(q^{-2n}) & r=2,\\
          O_q(n^2 q^{-\lambda n}) & r\ge3 .
       \end{cases}
       \tag{1}
$$
The first line is from [the first Fourier estimate](../TensorTraceExtensions/Orthogonal.md). Its order can occur for two rank-one tests by [the transverse product formula](../TensorTraceExtensions/GradientBias.md). The improvements use a quadratic phase in one fresh slice, the [third moment of gradient ranks](../TensorTraceExtensions/ThirdMoment.md) and a higher moment in the shear argument.

For fixed nonscalar $B$ write
$$
     M(B)_{ij}=\operatorname{tr}(B T_i U_j^{\mathsf T}).
$$
Then $F(C,B)=\operatorname{tr}(CM(B))$ and $\operatorname{tr}M(B)=\operatorname{tr}(B)D(T)$. Adding a scalar to either matrix coefficient only shifts $\alpha$, by cofactor expansion. We can interchange the first two modes and make arbitrary basis changes there, compensating in the third mode so the determinant product is one. This conjugates the corresponding coefficients and leaves $D$ fixed. In particular the joint law of $(M(B),D)$ is invariant under conjugating $M(B)$ with $D$ unchanged.

## 1. Two consequences of the gradient bounds

Expose $T_3,\ldots,T_n$. Pair their product in the tensor product of the two exterior algebras with fixed volume forms to get an alternating form $\Omega$ of bidegree $(2,2)$ on the row and column spaces $V,W$. Define a symmetric bilinear form $L$ on matrices by
$$
           L(x\otimes y,u\otimes z)=\Omega(x,u;y,z).
$$
Thus $D(T)=L(T_1,T_2)$ and $\langle A,U_1\rangle=L(A,T_2)$ for every matrix $A$, directly by expansion in characteristic two.

For fixed independent $y,z\in W$ put $G=\Omega(-,-;y,z)$. We will use
$$
                            \mathbb E|\ker G|^2=O_q(1).
                            \tag{2}
$$
Indeed $G$ is the alternating matrix of maximal minors of an $(n-2)\times n\times(n-2)$ array after choosing coordinates along $y,z$. For two prescribed independent row directions to lie in its kernel, use them as the two extra rows outside a cube of side $a=n-2$. Both extra rows must independently pass the gradient tests on the cube, since omitting either one and any other row gives zero. Given the cube the cost is at most $q^{-2R}$ for $R$ its row-mode gradient rank. The expectation of that quantity is $O_q(q^{-2a})$. Indeed take two independent uniform coefficient vectors. Both being zero costs $q^{-2a}$. For any other fixed pair, at least one nonzero vector must annihilate the gradient flattening, of probability $O_q(q^{-2a})$ by [the fixed-cofactor estimate](../TensorGradientRanks/Gradient.md). Sum over ordered independent pairs in dimension $n$. For kernel dimension at least two the number of such pairs bounds a constant times the squared kernel cardinality from below. For smaller dimensions the latter is bounded. This proves (2).

Next define the matrix $K(A)$ by $\langle K(A),A'\rangle=L(A,A')$. For a fixed matrix $A$ of rank $j=1,2,3$,
$$
           \Pr[K(A)=0]\le
              \begin{cases}
                   O_q(q^{-2n})& j=1,2,\\
                   O_q(n^2q^{-\lambda n}) & j=3.
              \end{cases}
              \tag{3}
$$
By averaging over $T_2$ the probability equals $\mathbb E\chi(\langle A,U_1\rangle)$. For $j=1,2$ use [the single-slice bias estimate, §1](../TensorTraceExtensions/GradientBias.md). For $j=3$ use the same paper's group average. The law of $U_1$ is invariant under left multiplication by a uniform invertible matrix, giving the expectation of
$$
             \frac{(-1)^t}{\prod_{i=0}^{t-1}(q^{n-i}-1)},
                 \qquad t=\operatorname{rank}(U_1 A^{\mathsf T}).
$$
For $t=0$, three prescribed independent vectors are killed by $U_1$. This costs $O_q(n^2q^{-\lambda n})$ by the fixed triple estimate in [the third moment, §4](../TensorTraceExtensions/ThirdMoment.md), transposing the slice if necessary. For $t\le1$ a prescribed three-space contains a plane in that kernel. There are boundedly many planes and each costs $O_q(q^{-2n})$ by [the two-row estimate, §5](../TensorGradientRanks/Gradient.md). Likewise $t\le2$ costs $O_q(q^{-n})$ by the single-row estimate in [the single-slice bias proof](../TensorTraceExtensions/GradientBias.md). Multiplying by the displayed character averages for $t=1,2,3$ proves (3).

## 2. One fresh slice and a kernel test

Since $C$ is nonscalar, choose coordinates with $Ce_1=e_2$. Expose $T_2,\ldots,T_n$. As a polynomial in $T_1$ the phase $F(C,B)+\alpha D$ has quadratic part exactly
$$
                            L(BT_1,T_1).
$$
Indeed the only input term using $T_1$ in the transformed tensor is at label 2, paired with $U_2$. Every gradient entry is at most linear in $T_1$ and $U_1$ is independent of it. The polar bilinear form is
$$
                    P(A,A')=L(BA,A')+L(A,BA').
$$
For a quadratic with polar rank $d$, the absolute character average is at most $q^{-d/2}$. Squaring the absolute mean and averaging translated differences gives this by orthogonality outside the radical.

We first prove the required bounds whenever $B$ has actual rank $b=2,3,4$. Put $a=\min(b,3)$ and $H=\ker B$. Choose $x_i$ with the $u_i=Bx_i$, $1\le i\le a$, independent. The space $H\otimes W$ is totally isotropic for $P$. On the other side take $\langle x_i:1\le i\le a\rangle\otimes W$. If the cross pairing has rank $s$, the polar rank is at least $2s$, by retaining a nonsingular $s$-rowed cross minor and its transpose. Hence the absolute average is at most $\mathbb E q^{-s}$. For independent uniform $y_i\in W$, put
$$
           A=\sum_{i=1}^a u_i\otimes y_i,\qquad
           Z=K(A)=\sum_{i=1}^a\Omega(u_i,-;y_i,-).
$$
By rank-nullity $q^{-s}$ is the conditional probability that the row forms of $Z$, obtained by testing its column argument throughout $W$, all kill $H$.

By invariance of the exposed array under row changes we may randomize the whole tuple $(u_1,\ldots,u_a,H)$ by an independent uniform common change of basis. The accompanying determinant multiplier on $\Omega$ does not affect the vanishing test. The $u_i$ now form a uniform frame. Conditional on them, $H$ is uniform subject to its specified intersection $J$ with their span. Indeed maps fixing that span pointwise act transitively on such spaces, by extending compatible bases. Given $\Omega,u_i,y_i$, let $t=\operatorname{rank}Z$. With $h=\min(t,3)$, the chance that the row forms kill $H$ is at most
$$
                              O_q(q^{-hn}).
                              \tag{4}
$$
To see this, extend $J$ by $n-b-\dim J$ vectors sampled independently conditional on independence modulo the span of the $u_i$. The conditioning costs a constant since the probability is bounded below by $\prod_{i\ge1}(1-q^{-i})$. Each unconditioned sample must satisfy at least $h$ independent linear equations, and $b+\dim J$ is bounded.

## 3. The small coefficient ranks

Condition on the $y_i$ having span of dimension $j$. This costs at most $O_q(q^{-(a-j)n})$ by choosing a basis among the $a$ vectors. By changing coordinates on the summation index we can write $A$ with just $j$ independent $y_i$ and $j$ columns of a uniform frame $u_i$. Indeed the change on the frame is independent of its original values. The intersection condition used in (4) can still be imposed using the full original span.

For $j\ge1$, (3) bounds the probability $t=0$ after fixing $A$, since $\Omega$ is independent of it. We need the following additional estimates.

* If $j=2,3$ then $\Pr[t<j]\le O_q(q^{-n})$ conditionally on these column vectors. Some nonzero vector in their span must kill the column argument of $Z$. Take that vector as the first $y_1$ by a fixed basis change and sum over the boundedly many choices. At $y_1$ the vanishing equation involves $u_2$ through $G(u_2,-)$, where $G=\Omega(-,-;y_2,y_1)$. With the remaining frame columns fixed, $u_2$ is uniform outside their span. The conditional cost is at most $O_q(q^{-n})|\ker G|$. Use (2).
* If $j=3$ then $\Pr[t\le1]\le O_q(q^{-2n})$. Take two independent vectors in that kernel in the three-space and use them as $y_1,y_2$, again at bounded cost. The equation at $y_1$ uses $u_2$ and $u_3$, and the equation at $y_2$ uses $u_1$ and $u_3$. Conditional on $u_3$ and $\Omega$ these prescribe the two images of $u_1,u_2$ under the same $G$. The probability is at most $O_q(q^{-2n})|\ker G|^2$ by counting frames. Average using (2).

When $j=3$ combine these estimates with (4). For $t=1,2,\ge3$ the total is $O_q(q^{-3n})$, while $t=0$ contributes $O_q(n^2q^{-\lambda n})$. When $j=2$ the corresponding total is $O_q(q^{-2n})$ before the cost of $j$. At $j=1$ use (3) for $t=0$ and (4) otherwise, at cost $O_q(q^{-n})$ before the cost of $j$. Finally $j=0$ itself costs $q^{-an}$. We have proved (1) with bound $O_q(q^{-2n})$ for $b=2$ and $O_q(n^2q^{-\lambda n})$ for $b=3,4$, against **every** nonscalar $C$. Scalar shifts are allowed throughout.

## 4. Three eigenspace moments

Fix an arbitrary nonscalar coefficient in the first mode and regard $F$ as $\operatorname{tr}(BJ)$ on the second, with $J$ the random matrix from the introduction after interchanging modes. Put
$$
           Q(J)=\max_{\mu\in k}|\ker(J-\mu I)|.
$$
We claim
$$
       \mathbb E Q(J)^2=O_q(1),\qquad
       \mathbb E Q(J)^3=O_q(n^2 q^{(3-\lambda)n}).
       \tag{5}
$$
For $i=2,3$, fix $i$ independent vectors $x_j$ and a scalar $\mu$. The equations $J x_j=\mu x_j$ have $in$ independent scalar coefficients on $J$. In their Fourier expansion the frequencies give matrices $\sum_j x_j a_j^{\mathsf T}$, of rank equal to the dimension $h$ spanned by the $a_j$. The rank-$h$ fraction is at most $O_q(q^{-(i-h)n})$. For $h=1$ use the first Fourier estimate $O_q(q^{-n})$ and for $h=2,3$ use §3. The zero frequency gives $q^{-in}$. Thus the probability is $O_q(q^{-2n})$ for $i=2$ and $O_q(n^2 q^{-\lambda n})$ for $i=3$. Sum over all ordered independent tuples and $\mu$. The number of ordered independent $i$-tuples in any space of dimension at least $i$ is at least a constant times the $i$th power of its cardinality. Smaller dimensions contribute a bounded amount. This proves (5).

## 5. A fifth moment for the shear

Set $m=\lfloor n/2\rfloor$. Choose a uniform $m$-space $W_0$ independently and put
$$
         H_0=|\{x\in W_0:Jx\in W_0\}|.
$$
Then
$$
                     \mathbb E H_0^5=O_q(n^2q^{(5/2-\lambda)n}).
                     \tag{6}
$$
Group five vectors by the dimension $l\le5$ of their span, choosing a basis among them. The number of ways of filling in the remaining vectors is bounded in terms of $q$. For a basis matrix $X$ of $l$ columns let $l+j$ be the dimension spanned by $X,JX$. Containment in $W_0$ costs at most $O_q(q^{-(l+j)(n-m)})$.

For fixed $J$, after one of boundedly many column changes write $X=(X_0,X_1)$ with the $k_0=l-j$ columns of $X_0$ mapped by $J$ into the span of $X$. Choose $X_1$ in at most $q^{nj}$ ways. For one of boundedly many small coefficient matrices $A,B_0$ we have
$$
                      J X_0=X_0 A+X_1 B_0.
$$
The homogeneous solution dimension is at most $k_0\max(\log_q Q(J),n/2)$. Extend to the algebraic closure, preserving the rank of the system, triangularize $A$ and solve one column at a time. Every non-ground eigenvalue of $J$ has geometric multiplicity at most $n/2$ because it has at least two conjugates.

Thus the expected number of tuples is at most a constant times
$$
           q^{nj}\left(q^{k_0 n/2}+\mathbb E Q(J)^{k_0}\right).
$$
For $k_0\le2$ use (5), and for $3\le k_0\le5$ use $Q(J)\le q^n$ on the factors beyond the third. After multiplying by the containment probability, the cost is at most $O_q(1+n^2q^{(k_0/2-\lambda)n})$. This proves (6).

### A test subspace

Suppose $\rho(B)\ge5$ and $n$ is sufficiently large. There is an $m$-space $W_0$ on which $B$ modulo $W_0$ has rank $r_0=5$ or $6$. First choose five vectors $v_i$ with all $v_i,Bv_i$ independent. To justify this, if a maximal list has size $t<5$, let $H$ span its $2t$ vectors. Every $x\notin H$ has $Bx\in H+kx$ by maximality. Comparing $x$ with $x+h$ for $h\in H$ shows $BH\subseteq H$. The induced operator on the quotient is scalar, say $\mu$. Thus $R=B-\mu I$ has image in $H$ and rank at least five.

Choose five classes independent modulo $H$ whose lifts have independent $R$-images. Indeed take as many as possible up to five with independent images modulo $R(H)$. If more are needed use independent classes in the kernel of the induced map into $H/R(H)$, and adjust their lifts to have independent images in $R(H)$. The rank bound supplies the requisite images, and the quotient domain has dimension at least five. These lifts contradict maximality.

Project along the five $Bv_i$ onto a complement containing all $v_i$. The projected operator on the complement kills the $v_i$ and hence acts on its quotient by their span. Take an $(m-5)$-space there whose image adds at most one dimension, by building a basis in successive cyclic spans and taking an initial segment. Lift by full preimage in the complement. This gives $W_0$ of the required rank.

### Final averaging

Apply [the shear calculation, §1](../TensorTraceExtensions/Orthogonal.md) with this $r_0$. In block coordinates beginning with the fixed test space $W_0$, let $s$ be the rank of the lower left block $J_{21}$. Average over conjugation by upper unit block shears with free block $X$. The multiplier $\chi(\alpha D)$ is unchanged. The only quadratic term in the trace is $\operatorname{tr}(B_{21} X J_{21} X)$. Put $B_{21}$ in rectangular rank normal form. Fix the leading $r_0$-square and opposite trailing block of $X$. The two remaining off-diagonal blocks enter bilinearly through the submatrix of $J_{21}$ deleting $r_0$ rows and columns, with rank at least $s-2r_0$. Orthogonality therefore bounds the absolute average by $q^{-r_0(s-2r_0)}\le q^{72}q^{-5s}$.

By conjugation invariance we may average this last expression with $W_0$ uniform independently of $J$. Then $H_0=q^{m-s}$, and (6) gives
$$
      \mathbb E q^{-5s}=q^{-5m}\mathbb E H_0^5
                               =O_q(n^2q^{-\lambda n}).
$$
This proves (1) at distance at least five. Using scalar shifts and interchanging modes covers every case. Bounded dimensions can be absorbed in the constants. $\square$

## 6. Simultaneous separation of a prescribed matrix space

For a fixed nonscalar $B$ with $\rho(B)\ge3$, conditional on any specified value of $D$, every affine system of $a$ independent equations on $M(B)$ inside its trace hyperplane has probability
$$
                    q^{-a}+O_q(n^2q^{-\lambda n}).
$$
Indeed each nonconstant character uses a nonscalar coefficient $C$ and the indicator of the determinant fiber expands into the $q$ scalar shifts in (1). Divide by the fiber probability $q^{-1}+O_q(q^{-2n})$ from the gradient distribution. For $\rho(B)=2$ the same conclusion holds with error $O_q(q^{-2n})$.

In fact, fix **any** subspace of the matrix space modulo scalars of dimension at most $2n$. The induced linear contraction $B\mapsto M(B)$ modulo scalars is injective on it except with probability $O_q(n^2q^{-0.01n})$, even conditional on $D$. The map on the quotient is defined by cofactor expansion.

Indeed for a fixed nonzero class of $B$, the condition that $M(B)$ be scalar has codimension at least $n^2-2$ in the trace hyperplane if consistent. The character expansion uses at least $q^{n^2-2}$ distinct frequencies modulo scalars. Among these, at most $q^{4n}$ classes have a representative of rank at most two, by factoring through a two-space. Their fraction is at most $q^{4n+2-n^2}$ and the trivial bound suffices for them. Every other frequency has scalar distance at least three, so (1) gives the improved bound regardless of the scalar distance of $B$. Sum over the at most $q^{2n}$ nonzero classes of the prescribed subspace. No simultaneous assertion over all choices of that space is used.

For dimension at most $n$ there is a stronger conclusion. Every nonzero class in the prescribed subspace maps to a matrix at distance greater than $n/3$ from the scalars except with probability $O_q(n^2q^{-0.01n})$. This includes the classes of **all nonscalar polynomials in a fixed operator**, by Cayley–Hamilton. To see this use (5) after interchanging modes. For any fixed nonscalar $B$, the event $\rho(M(B))\le b$ implies $Q(M(B))\ge q^{n-b}$, so its probability is $O_q(n^2q^{3b-\lambda n})$. Take $b=\lfloor n/3\rfloor$ and sum over the prescribed classes. Conditioning on any determinant fiber costs only a constant factor.
