# Cycle indices distinguish forests of symmetric operations

Let $U$ be an integral quasi-projective variety of dimension $d\ge3$ over $\mathbb C$. Suppose a smooth projective model $X$ of $U$ has nonnegative Kodaira dimension.

**Theorem.** The class $[U]$ freely generates a normalized pre-lambda subring $R$ of the Grothendieck ring of varieties, even modulo the affine line. Write $K=\operatorname{Frac}(R)$. For $a_1,\ldots,a_r\in R$ the following are equivalent.

1. Their images in the additive quotient $R/\mathbb Z\cdot1$ are linearly independent over $\mathbb Z$.
2. Their symmetric power series $\sigma_t(a_i)$ are algebraically independent over $K(t)$.
3. Those series are differentially algebraically independent over $K(t)$ for $d/dt$.

The assertion also holds over any subfield of $\mathbb C$ if the geometric hypotheses hold after complex base change.

Our main combinatorial result is that the cycle index of the permutation action of a forest determines the entire forest with one leaf label. This strengthens the argument for [iterated symmetric powers](../IteratedSymmetricPowers/README.md) to arbitrary products inside the symmetric operations. It gives a different range of geometric hypotheses from [free symmetric operations](../FreeSymmetricOperations/README.md), which also treats surfaces with ample canonical bundle and multiple labels.

## 1. Forests and cycle indices

A tree is a single leaf or an expression $(m,F)$, where $m\ge2$ and $F$ is a finite nonempty multiset of trees. Such multisets, also allowing the empty one, are called forests. The leaf represents $U$, the forest represents the product of its tree varieties and $(m,F)$ represents the $m$-th symmetric power of that product. The empty forest gives a point.

The expanded size $N$ is one on the leaf, additive on forests and equal to $mN(F)$ on $(m,F)$. There is a permutation group on $N$ letters. Use the trivial group on one letter for a leaf, the direct product on disjoint letter sets for a forest and the wreath product $G_F^m\rtimes\mathfrak S_m$ on $m$ blocks for $(m,F)$. The variety of a forest is the corresponding quotient of $U^N$ by successive finite quotients.

For a permutation group $G$ write
$$
 C_G(x_1,x_2,\ldots)=\frac1{|G|}\sum_{g\in G}
                 \prod_{j\ge1}x_j^{c_j(g)}
$$
where $c_j(g)$ counts cycles of length $j$. Denote the resulting polynomials by $C_F$ and $C_T$ for forests and trees. They are homogeneous of weight $N$ for $\operatorname{wt}(x_j)=j$, have nonnegative rational coefficients and take value one at all ones. Their $x_1^N$ coefficient is $1/|G|$ by faithfulness. The forest polynomial is the product of its tree polynomials. Put $\psi_j(x_i)=x_{ij}$ and extend by substitution. If $P=C_F$, then
$$
 C_{(m,F)}=\frac1{m!}\sum_{\tau\in\mathfrak S_m}
               \prod_{j\ge1}(\psi_j P)^{c_j(\tau)}.
$$
Indeed around each cycle of $j$ blocks the composite internal permutation is uniform in $G_F$ when averaging independent uniform choices. Its cycles of length $i$ give cycles of length $ij$ on letters, and different block cycles involve independent choices.

## 2. Recovering the root and the child polynomial

For a non-leaf tree $T=(m,F)$ let $D$ be the largest index of a variable in $C_T$ and let $J$ be the largest index of a variable occurring in a monomial divisible by $x_1$. Count $x_1$ itself in this definition. Both indices can be read from the polynomial. If $L$ is the largest attainable cycle length in $G_F$, then
$$
 D=mL,\qquad J=(m-1)L,\qquad m=\frac{D}{D-J}.
$$
A cycle on letters traverses a cycle of blocks and its length is the product of that block cycle length with an internal cycle length. An outer $m$-cycle with composite attaining $L$ gives $D$. A fixed letter forces a fixed block, so the largest block cycle has length at most $m-1$. Equality for the second formula is attained by taking one block with identity internal action and cycling the other $m-1$ blocks with composite attaining $L$. This includes $m=2$. In particular no monomial contains both $x_1$ and $x_D$.

Once $m$ is known put $n=N(T)/m$. As a polynomial in $x_1$, $P=C_F$ has degree $n$ and positive rational leading coefficient. In the substitution formula above the identity term is $P^m/m!$. Every other term has $x_1$-degree at most $(m-2)n$ since at least two blocks move and $\psi_j P$ omits $x_1$ for $j>1$. Thus the top $n+1$ coefficients of $P^m$ are known, down through degree $(m-1)n$. They recover $P$ uniquely. Writing $P=\sum_{i=0}^n p_i x_1^{n-i}$, first take the positive $m$-th root to find $p_0$. For $1\le i\le n$ the coefficient of $x_1^{mn-i}$ in $P^m$ is $m p_0^{m-1}p_i$ plus a polynomial in earlier coefficients. This recovers the whole child forest polynomial.

## 3. Separating products by a complex root

We show that any finite list of **distinct tree polynomials** is multiplicatively independent. This statement concerns distinct polynomials, before deducing that different trees give different polynomials. We do not need the individual polynomials to be irreducible.

Suppose two products are equal and cancel all identical factors. If only $x_1$ occurs, equality is impossible for a nontrivial remaining relation. Otherwise choose the greatest variable index $D\ge2$ still occurring on either side. Among the remaining tree polynomials involving $x_D$ choose one, $C$, of greatest expanded size $N$. Exchange sides so it occurs on the left. Set $x=x_1$, $y=x_D$ and specialize the intervening variables to fixed positive real numbers algebraically independent over $\mathbb Q$. This specialization is injective on rational-coefficient polynomials viewed as polynomials in $x,y$ with coefficients in the intervening variables.

Divide each tree polynomial by its positive $x_1$-leading coefficient. The resulting products still agree since the original products have equal leading coefficients in $x_1$. By §2 the normalized specialization of $C$ has the form
$$
 A(x)+B(y),\qquad A(x)=x^N+\text{lower powers},\qquad
 B(y)=b y^s+\text{lower powers},\quad b>0,\quad s\ge1.
$$
Every other polynomial involving $y$ also separates in these two variables, since $D$ is largest for each of them.

As $y$ tends to positive infinity there are roots $x(y)$ of this chosen polynomial satisfying
$$
 \frac{x(y)}{y^{s/N}}\ \longrightarrow\
 b^{1/N}\exp(\pi\mathrm i/N).
$$
Indeed put $x=y^{s/N}z$ and divide by $y^s$. The resulting monic polynomials in $z$ converge coefficientwise to $z^N+b$, whose indicated root is simple. Continuity of simple roots gives the assertion.

Along an unbounded positive sequence of $y$ some fixed factor on the right must vanish at $x(y)$ since there are finitely many factors. It involves $y$ because $|x(y)|$ tends to infinity. Write the normalized factor $A'(x)+B'(y)$ with $A'$ monic of degree $N'\le N$, where primes here label the second pair of polynomials. If $N'<N$, the imaginary part of $A'(x(y))$ divided by $|x(y)|^{N'}$ tends to $\sin(\pi N'/N)>0$. This contradicts the reality of $B'(y)$. Thus $N'=N$.

Now $A-A'$ has degree less than $N$ or vanishes. If its degree were $k>0$, the same imaginary-part argument, with the nonzero real leading coefficient times $\sin(\pi k/N)$, would contradict the reality of $B-B'$. Hence $A-A'$ is constant. The difference of the two separated polynomials vanishes along infinitely many $y$, so it vanishes identically. By injectivity of the specialization the two original tree polynomials were proportional, hence equal by evaluation at all ones. This contradicts cancellation and proves multiplicative independence.

## 4. Recovering the forest

Induct on expanded size to prove that distinct trees have distinct polynomials. The leaf is the only tree of size one. Two trees with the same polynomial have equal size by weighted homogeneity. For size at least two, §2 gives the same root integer and the same child forest polynomial. All the child trees have strictly smaller expanded size. By induction their distinct types have distinct polynomials and by §3 the equality of products recovers all their multiplicities. This proves the induction. A final application of §3 separates all forests, including the empty one.

## 5. From the cycle index to a free subring

The [cycle-index recovery theorem, §§1–2](../IteratedSymmetricPowers/README.md) applies for the fixed smooth projective model $X$ of dimension at least three and nonnegative Kodaira dimension. The stable birational class of a smooth projective model of $X^N/G$ determines $N$ and $C_G$. The argument uses multigraded spaces of pluricanonically twisted differential tensors and the terminal discrepancies of permutation quotients. All the models are non-uniruled. By §4 distinct forests therefore have distinct stable birational classes of smooth projective models. The forest varieties built from $U$ have the same birational descriptions by passing to a common dense open.

It follows that all actual forest classes are linearly independent over $\mathbb Z$ even modulo $\mathbb L$. Indeed in a nonzero finite relation cut out common dense opens to replace each variety of greatest dimension by its smooth model up to errors of smaller dimension. Under the additive stable birational measure these models give distinct basis elements. All lower-dimensional terms give combinations of basis elements with representatives in smaller dimension, by resolution and induction. None can represent one of the greatest-dimensional models, since a dominant rational map from a smaller variety times projective space to a non-uniruled model would factor through that smaller variety. This is the [dimension argument of §4](../IteratedSymmetricPowers/README.md).

For clarity, in the symmetric convention a normalized pre-lambda ring has $\sigma_t$ taking addition to multiplication, $\sigma_t(a)=1+at+O(t^2)$ and $\sigma_t(1)=(1-t)^{-1}$. As in [free symmetric operations, §1](../FreeSymmetricOperations/README.md), the polynomial ring with one variable for each tree is free on the leaf. Its additive basis is the forests, and for each nonempty forest $F$ the operation sends it to
$$
 1+Ft+\sum_{m\ge2}(m,F)t^m.
$$
Extend by normalization and additivity. The universal property follows since the image of every tree is forced recursively once the image of the leaf is fixed. These operations agree with the symmetric powers of varieties and descend modulo $\mathbb L$ by the affine-line calculation in that reference. The linear independence just proved gives the desired injection in both rings.

## 6. A criterion for families of series

In $R$ write
$$
 a_i=c_i+\sum_{F\ne\varnothing}e_{iF}F
$$
with integral coefficients and only finitely many forests appearing across the family. Put $S_i=\sigma_t(a_i)$ and $Z_F=\sigma_t(F)$. Then
$$
 S_i=(1-t)^{-c_i}\prod_{F\ne\varnothing} Z_F^{e_{iF}}.
$$
If the rows of $(e_{iF})$ are dependent over $\mathbb Q$, an integral dependence gives a nontrivial Laurent monomial in the $S_i$ equal to an integral power of $1-t$. Clearing negative exponents gives algebraic dependence over $K(t)$.

Suppose the rows are independent. In $K((t))$ assume a nonzero polynomial relation over $K(t)$ in the finitely many jets of the $S_i$ and choose one of least total polynomial degree, denoted by $P$. Let $h$ bound the derivative orders and write $P_{i,k}$ for the partial derivative with respect to the $k$-th jet of $S_i$, evaluated at the series. For a fixed forest $F$ in the matrix, take sufficiently large integers $m$ and apply the coefficient derivation with respect to the tree variable $(m,F)$ in the rational function field $K$. It extends coefficientwise to Laurent series, commutes with $d/dt$ and kills the coefficients of $P$ for large $m$. Among the finitely many $Z_{F'}$ in the product it sends $Z_F$ to $t^m$ and all others to zero. Indeed the tree tails are disjoint, and taking $m$ large avoids their finitely many linear coefficients.

By the chain rule and division by $t^m$ we obtain
$$
 0=\sum_{i,k}e_{iF}P_{i,k}
       \sum_{j=0}^k \binom{k}{j}
       m(m-1)\cdots(m-j+1)t^{-j}
       \left(\frac{S_i}{Z_F}\right)^{(k-j)} .
$$
This is a polynomial identity in $m$ since it holds for all sufficiently large integers. The coefficient of $m^h$, after multiplying by $t^h Z_F$, gives
$$
 \sum_i e_{iF} S_i P_{i,h}=0 .
$$
It holds for every column $F$. Full row rank and invertibility of the $S_i$ force every $P_{i,h}$ to vanish. Descending through the orders gives the same conclusion for every partial derivative. In characteristic zero some formal partial derivative of the nonconstant relation is nonzero, contradicting minimality of its degree. Thus linear independence modulo constants implies differential algebraic independence. This implies algebraic independence, completing the equivalences.

Finally any integral linear relation among forests over a subfield would persist after complex base change. Once the polynomial subring is identified, the coefficient argument works over its own fraction field.
