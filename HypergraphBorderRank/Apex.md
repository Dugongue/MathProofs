# Multiplication by the distinguished variable fixes all four border ranks

Over the complex numbers let $m\ge1$, $k_i\ge3$, $h=\max_i(k_i-1)$ and $d\ge2h$. Take any symmetric $m$ by $m$ matrix $Q$, scalars $c_{ij}$ with $c_{i,k_i}\ne0$, and arbitrary $b_0,b_1,\ldots,b_m$. Consider the symmetric tensor specified by the form

$$
 F=b_0 z^d+d z^{d-1}\left(w+\sum_i b_i x_i\right)
 +\binom d2 z^{d-2} x^\top Q x
 +\sum_{i=1}^m\sum_{j=3}^{k_i}\binom dj c_{ij}z^{d-j}x_i^j.
$$

**Theorem.** The ordinary and symmetric border ranks, as well as the ordinary and symmetric border cactus ranks, all equal

$$
 L=2+\sum_i(k_i-1).
$$

The threshold $d\ge 2h$ ensures that the two sides of one flattening can each see a full basis. The same upper bound holds already at $d\ge \max_i k_i$.

## A smoothable algebra of dimension L

Use a common unit $1$, a socle element $s$, and one chain $a_i,a_i^2,\ldots,a_i^{k_i-1}$ per index. Products between different chains are zero. Products with $s$ in the radical are zero, including $s^2$. Within a chain use the power law with $a_i^{k_i}=s$ and all higher powers zero. These rules give a commutative associative algebra $A$. They are the connected sum construction for truncated univariate algebras.

Here is a smoothing proof which also permits relations $a_i^{k_i}=u_i s$ for arbitrary nonzero $u_i$ and $k_i\ge2$. Pick a chain $a=a_i$, write $k=k_i$, $u=u_i$, and deform only the law of this chain by

$$
 a^k=u s+t a^{k-1},\qquad as=0.
$$

Reduce all higher powers accordingly. This gives polynomial structure constants in the fixed basis. For associativity inside the chain, the algebra with unit and socle included is the univariate quotient by $a^{k+1}-t a^k$, with $s=(a^k-t a^{k-1})/u$. The relation $s^2=0$ follows from $as=0$. Mixed products are compatible since every positive power still lies in the span of this chain and $s$.

For $t\ne0$ the vector $e=a^k/t^k$ satisfies $ae=te$ and $e^2=e$. It splits off a copy of the field. In the remaining factor with unit $1-e$, the projected generator $a'=a-te$ satisfies

$$
 (a')^{k-1}=-u s/t .
$$

Indeed $(a')^j=a^j-t^j e$ for $j\ge1$. The powers through $k-2$ survive independently together with the other chains and the socle, by the original basis and the nonzero $a^{k-1}$ coefficient of $e$. At $k=2$ the generator is absorbed into the socle and the chain disappears. Thus induction on the number of chain basis elements reduces to the dual numbers, which smooth via $s^2=t s$. Products with the field preserve smoothability and the smoothable locus is closed by its definition as the closure of split laws. This proves the claim.

## Realizing the form

Use $u_i=1$ and choose $\alpha_i$ with $\alpha_i^{k_i}=c_{i,k_i}$. Define a functional $\lambda$ by

$$
 \lambda(1)=b_0,\qquad \lambda(s)=1,\qquad
 \lambda(a_i)=\lambda(a_i^2)=0,\qquad
 \lambda(a_i^j)=c_{ij}/\alpha_i^j\quad(3\le j<k_i).
$$

Interpret the coordinate symbols as elements of $A$ by the linear map

$$
 z\mapsto1,\qquad w\mapsto s,\qquad
 x_i\mapsto X_i=\alpha_i a_i+\sum_j\frac{Q_{ij}}{2\alpha_j}a_j^{k_j-1}+\beta_i s,
$$

where $\beta_i$ is chosen to make $\lambda(X_i)=b_i$. Products of the penultimate powers are zero. Hence

$$
 X_i X_j=\delta_{ij}\alpha_i^2 a_i^2+Q_{ij}s.
$$

All mixed products of at least three $X$'s vanish and $X_i^j=\alpha_i^j a_i^j$ for $j\ge3$. In this last expression the power is zero for $j>k_i$. The tensor is then exactly the functional applied to the product of the $d$ inputs.

The pairing $(p,q)\mapsto\lambda(pq)$ is perfect. A nonzero constant part is detected by $s$. For an element of the radical with a nonzero chain projection, take its lowest nonzero exponent in that chain and multiply by the complementary power to reach a nonzero multiple of $s$. A nonzero pure socle element is detected by $1$.

Products of $h$ inputs span $A$, using $z$ for padding. The unit and socle are visible. The powers of $X_i$ of order at least two supply all chain powers from two through $k_i-1$ after subtracting the known socle terms. The $X_i$ then supply the first powers. Thus the flattening with groups of sizes $h,d-h$ has rank $L$. This bounds both border cactus ranks from below because a flattening of a tensor spanned by a length-$r$ scheme factors through the sections of the first group's line bundle on that scheme, a space of dimension $r$. The bound persists under closure by minors.

For the upper bound vary the algebra law toward $A$ through split laws while keeping the input vectors and functional fixed. Forming the product tensor is polynomial in the law. On a split algebra the functional is a linear combination of the $L$ coordinate characters, giving a sum of at most $L$ weighted powers. This proves the symmetric border upper bound and finishes the proof.

## Exact change on crossing the degree threshold

Use the [odd-order formula](../CubicBorderGap/OddDegree.md) for degree $2p+1$ with $p\ge1$ and the moment vector $\mu_j=\mathbf1_{j=p-1}$. Its Hankel matrix is antidiagonal and invertible. In ordinary polynomial coordinates the form is

$$
 T=\binom{2p+1}{p-1}z^{p-1}\sum_i x_i^{p+2}
 +\binom{2p+1}2 z^{2p-1}x^\top Qx+(2p+1)z^{2p}w.
$$

All four ranks are $mp+2+b(Q)$, with

$$
 b(Q)=\min_{S,D}\big(m-|S|+\operatorname{rank}(Q_{SS}-D)\big)
$$

over subsets $S$ and diagonal matrices $D$ on them. For every $j\ge1$ the form $z^jT$ fits the theorem after a nonzero rescaling of $w$ and adjustment of the scalar coefficients, with $k_i=p+2$ and $d=2p+1+j$. All four ranks therefore equal $m(p+1)+2$. In particular the first multiplication increases each rank by **exactly** $m-b(Q)$ and all subsequent increases are zero. The cubic case starts at $p=1$. The NP-hard rank comparison from [the graph reduction](../CubicBorderGap/CubicGap.md) is thus replaced by a constant rank at fixed format under this particular padding. No conclusion about other even-degree families follows.

The odd-degree hardness context is [Ganz, Finite tests for computational universality, NP-hard border rank on smooth cubics and a universal five-manifold](https://hexagonmath.org/2612.05202v1). For smoothable multiplication tensors see also [Bläser and Lysikov](https://arxiv.org/abs/1606.04253). The algebra deformation and the paired rank calculation above are direct arguments.
