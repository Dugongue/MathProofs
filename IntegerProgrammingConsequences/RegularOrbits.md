# Distortion of the regular representation quotient for every finite group

Let $G$ be a finite group of order $N\ge2$. On real functions on $G$ use the Euclidean norm, and identify functions up to left translation. Give the quotient the distance

$$
d([f],[g])=\min_{s\in G}\|f-sg\|_2,\qquad (sg)(x)=g(s^{-1}x).
$$

**Theorem.** Suppose a subgroup of $G$ surjects onto an abelian group of order $M\ge2$. Then

$$
c_2(\mathbb R^G/G)\ge c\sqrt{\log M}.
$$

Consequently every finite abelian group has lower bound $c\sqrt{\log N}$ in its own real regular representation. For all finite groups, [Sabatini's theorem on abelian sections](https://arxiv.org/abs/2107.13506) yields

$$
c_2(\mathbb R^G/G)\ge c'\sqrt{\frac{\log N}{\log(2+\log N)}}.
$$

Here $c_2$ is the least distortion of an embedding into Hilbert space. For abelian groups the lower bound is already attained up to constants on the quotient of an invariant product of circles and two-point sets in a subspace of dimension $O(\log N)$. The matching upper bound for that subset follows from [the finite Clifford translation theorem](CliffordQuotients.md).

The problem concerns invariant representations of signals under a prescribed group of shifts. For background see [Mixon, Qaddura and Vose](https://arxiv.org/abs/2506.04425). We use the Fourier approach of [Khot and Naor](https://arxiv.org/abs/math/0510547). The main issue with a general abelian group is that short relations can be forced by small orders. We find a single prime that makes all such relations invisible to a test translation.

## 1. A common divisor for all short relations

Let $A$ be an abelian group of order $M$, written additively, and take $m=\lceil 100\log M\rceil$. We may assume $M$ sufficiently large, since for bounded $M$ the theorem follows from distortion at least one. Pick independent uniform characters $\chi_1,\ldots,\chi_m$ in $\widehat A$. For a nonzero integer vector $z$ put $g(z)=\gcd_i |z_i|$. Its chance of being a relation is

$$
\Pr\left(\sum_i z_i\chi_i=0\right)=\frac1{|g(z)\widehat A|}.
$$

Indeed this homomorphism of character tuples has image $g(z)\widehat A$ by Bézout's identity.

Fix a sufficiently small constant $\epsilon>0$. We claim there is a choice of distinct nontrivial characters up to inversion and a prime $p$ such that

$$
\sum_i z_i\chi_i=0,\quad |z|_2\le\epsilon\sqrt m
\quad\Longrightarrow\quad z\in p\mathbb Z^m.
\tag{1}
$$

For $1\le g\le\epsilon\sqrt m$ the number of candidate nonzero vectors of gcd $g$ is at most $\exp(Cm\epsilon/g)$. Indeed $z/g$ is integral of squared norm at most $m(\epsilon/g)^2$. Weight integer vectors $v$ by $\exp(-g|v|_2^2/\epsilon)$. Each counted vector contributes at least $\exp(-m\epsilon/g)$, and the one-coordinate sum is at most $1+2/(e^{g/\epsilon}-1)$.

With probability tending to one, every gcd occurring in a short nonzero relation has

$$
\log |g\widehat A|\le 2Cm\epsilon/g.
\tag{2}
$$

The union bound for violations is at most $\epsilon\sqrt m\exp(-C\sqrt m)$. Also the chance of a trivial character or a repeated inverse pair is $O(m^2/M)$.

Suppose a minimal subfamily $g_1,\ldots,g_l$ of the occurring gcds has gcd one. Then $\widehat A$ is the sum of the subgroups $g_i\widehat A$, so

$$
\log M\le\sum_i\log|g_i\widehat A|\le 2Cm\epsilon\sum_i 1/g_i.
$$

For $l=1$ the reciprocal sum is one. Otherwise for each $i$ there is a prime dividing all the other $g_j$ but not $g_i$, by minimality. Those primes are distinct. It follows that $g_i\ge 2^{l-1}$ and the reciprocal sum is again at most one. This contradicts the choice of sufficiently small $\epsilon$ since $m\le 102\log M$. Thus some prime divides every occurring gcd. If the family is empty take any prime. This proves (1).

## 2. An invariant test space in one real copy

In the real regular representation take the mutually orthogonal character subspaces for the chosen inverse pairs. A character of order two gives a line with the sign action. Each other pair gives a real plane with rotation action, using normalized real and imaginary parts. Take in each line the two unit vectors and in each plane the unit circle. Their product $X$ with Euclidean product distance is preserved by $A$.

Parametrize these factors respectively by $\mathbb Z/2$ and $\mathbb R/\mathbb Z$ with the usual unit-circle phases. A frequency on $X$ has integer coordinates, using just $0,1$ in the order-two factors. With a consistent choice of orientation it is invariant under $A$ precisely when it gives a relation in (1).

In each circle use the subgroup of $p$th roots of unity. If any sign factor occurs then $p=2$ by applying (1) to $2e_i$ for large enough $m$, and use both signs there. Denote this product subgroup by $H$. Every invariant frequency nontrivial on $H$ has squared length greater than $\epsilon^2m$ by (1).

For independent uniform $x\in X$ and $h\in H$ we have

$$
\mathbb E\, d([x],[x+h])^2\ge cm
\tag{3}
$$

with additive notation for phases. Indeed, for any fixed shift in $A$, the coordinate squared chord distances are independent in $[0,4]$ with mean two, since the roots in each factor average to zero. By Hoeffding the probability that the sum is below $m$ is at most $e^{-m/8}$. A union bound over $M$ shifts proves (3).

Lift any noncontracting embedding of $X/A$ of Lipschitz constant $D$ to an invariant map $F$ on $X$. Parseval gives

$$
cm\le\mathbb E_{x,h}\|F(x+h)-F(x)\|^2
=2\sum_{z\text{ nontrivial on }H}\|\widehat F(z)\|^2 .
$$

Only invariant frequencies contribute. On the other hand,

$$
\sum_z |z|_2^2\|\widehat F(z)\|^2\le mD^2.
$$

Indeed for a circle coordinate, divide the squared difference under a phase shift $t$ by $4\pi^2t^2$ and use Parseval and Fatou as $t\to0$. For a sign coordinate divide the squared flip difference by four. Each coordinate contributes at most $D^2$ by the Lipschitz bound. Comparing the last two estimates gives $D\ge c'\sqrt m$. Since $X$ is invariant, its orbit metric is the restriction of the full quotient metric.

## 3. Passing from a section to the whole group

If $J\le G$ maps onto $A$, pull functions on $A$ back to $J$, divide by the square root of the kernel size, and extend by zero off $J$. This is an isometry and the action of $J$ induces exactly the required action. On the test space just used, all functions have norm $\sqrt m$. Add to each pulled-back function the same $J$-invariant vector $4\sqrt m\,{\bf1}_J/\sqrt{|J|}$. This preserves distances modulo $J$. Every resulting vector has norm at least $3\sqrt m$. A translation outside $J$ has disjoint support from the untranslated vector, so cannot shorten a distance, since distances within the translated test space before quotienting are at most $2\sqrt m$. Thus the test quotient embeds isometrically in $\mathbb R^G/G$. Applying Sabatini's abelian section bound $\log M\ge c\log N/\log(2+\log N)$ gives the final assertion.

