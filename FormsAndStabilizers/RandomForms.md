# The typical projective symmetry of an exceptional homogeneous form

Fix a degree $d\ge 3$. Let $V$ be the space of linear variables over $\mathbb F_q$, of dimension $n$, and take $F$ uniformly from $\operatorname{Sym}^d V$. Equality of forms always means equality of coefficients. Write $G_F$ for the group of projective linear changes over $\mathbb F_q$ carrying $F$ to a nonzero scalar multiple of itself. Count the zero form as stabilized by the whole group.

Set

$$
B(m,j)=\binom{m+j-1}{j},\qquad
K=B(n,d)-\sum_{j=0}^{\lfloor d/2\rfloor} B(n-1,d-2j)
=\sum_{\substack{1\le i\le d\\ i\ \mathrm{odd}}} B(n-1,d-i).
$$

Write $P_m=(q^m-1)/(q-1)$ and put

$$
R=P_n
\begin{cases}
q^{n-1} & q \text{ odd},\\
q^{n-1}-1 & q \text{ even}.
\end{cases}
$$

**Theorem.** As $n$ tends to infinity, uniformly over finite fields,

$$
\Pr(G_F\ne 1)=R q^{-K}\left(1+O_d(q^{-c_d n^{d-2}})\right)
$$

for some $c_d>0$. Conditional on this event, with probability $1-O_d(q^{-c_d n^{d-2}})$ the group has order two. The generator has a representative fixing a hyperplane pointwise and is a reflection in odd characteristic or a transvection in characteristic two.

In particular for cubics over any fixed odd field the main term is

$$
\frac{q^n-1}{q-1}\,q^{n-1-\binom n2-1}.
$$

This gives the exponent $-n^2/2+O_q(n)$ and identifies the source of the symmetry. No smoothness assumption is imposed. Sampling uniformly from nonzero forms or their projective classes gives the same asymptotic since the zero form has probability $q^{-B(n,d)}$.

## Matrices far from a scalar

For $g\in\mathrm{GL}(V)$ let $r$ be the minimum rank of $g-\lambda I$ over scalars in the algebraic closure. It depends only on the projective class. For $a\in\mathbb F_q^\times$ the probability of $(\operatorname{Sym}^d g)F=aF$ is $q^{-b}$, where $b$ is the rank of $\operatorname{Sym}^d g-aI$.

First suppose $r>n/(20d)$. Choose a maximal list $x_1,\ldots,x_s$ over the algebraic closure such that all the $x_i,gx_i$ together are linearly independent. Then $s\ge r/2$. In fact, let $U$ be the span of these pairs and $\pi$ the quotient map. If the quotient has dimension at least two, maximality implies that $\pi gx$ lies in the span of $\pi x$ whenever $\pi x\ne 0$. Replacing such $x$ by $x+u$ for $u\in U$ shows that $\pi gu$ lies on every line, so $U$ is invariant. The induced operator preserves every line and is scalar. Hence $r\le 2s$. For quotient dimension at most one use $r\le n-1$.

With $X$ the span of the $x_i$, the spaces $\operatorname{Sym}^d X$ and $\operatorname{Sym}^d(gX)$ are disjoint by extending the pairs to a basis. Thus $b\ge B(s,d)=\Omega_d(n^d)$. This estimate over the algebraic closure is valid over the original field by rank invariance. Summing over at most $q^{n^2+1}$ choices of $g,a$ still gives $q^{-\Omega_d(n^d)}$.

## Small distance from a scalar

Now suppose $1\le r\le n/(20d)$. The eigenvalue with eigenspace dimension $n-r$ is unique, hence fixed by Frobenius. Normalize it to one and put $H=\ker(g-I)$. There are at most $q^{2nr}$ such normalized matrices since a rank $r$ matrix factors through a space of dimension $r$. For $a\ne1$ we have $b\ge B(n-r,d)$ by restriction to $\operatorname{Sym}^d H$. The total contribution of these cases is again $q^{-\Omega_d(n^d)}$.

For $a=1$ and $r\ge 2$ take a complement $W$ in $H$ of $H\cap (g-I)V$. Then $W$ is disjoint from $(g-I)V$ and has dimension at least $n-2r$. Applying $\operatorname{Sym}^d g-I$ to products of one arbitrary variable and a degree $d-1$ monomial in $W$ gives every such product with that variable replaced by its image under $g-I$. Independence in a joint basis gives

$$
b\ge r B(n-2r,d-1)\ge \tfrac9{10}r B(n,d-1).
$$

The second inequality follows from the product formula and $(1-1/(10d))^{d-1}\ge 9/10$. Since $2n=o(B(n,d-1))$ and $K\sim B(n,d-1)$, summation over these $r$ with the preceding matrix count contributes at most $q^{-3K/2}$ for large $n$.

## Rank one and its invariant ring

It remains to count exact invariance when $r=1$. The normalized map fixes $H$ pointwise. If its eigenvalue on $V/H$ is $\lambda\ne1$, take an eigenvector $x$ outside $H$. The invariant ring is $(\operatorname{Sym} H)[x^k]$ with $k$ the multiplicative order of $\lambda$, by comparing powers of $x$.

Otherwise $gx=x+u$ for $x$ outside $H$ and some nonzero $u\in H$. In this case $k$ is the characteristic, and the invariant ring is $(\operatorname{Sym} H)[Z]$ with

$$
Z=\prod_{i\in\mathbb F_k}(x+iu).
$$

Indeed $Z$ is monic in $x$ and invariant. Division by $Z$ preserves invariance of both quotient and remainder by uniqueness. An invariant of $x$-degree less than $k$ is constant in $x$, since subtracting its value at zero gives a polynomial vanishing at all $k$ distinct translates of zero over the fraction field of $\operatorname{Sym}H$. Iteration proves the formula.

Consequently the dimension of the invariant space is $\sum_{j=0}^{\lfloor d/k\rfloor}B(n-1,d-jk)$. For $k=2$ its codimension is $K$. For $k\ge3$ its codimension is at least

$$
K+B(n-1,d-2)-O_d(n^{d-3}).
$$

As there are at most $q^{2n}$ rank-one perturbations and $R\ge q^{2n-2}$ for large $n$, their contribution for $k\ge3$ is $R q^{-K} q^{-\Omega_d(n^{d-2})}$ at most.

There are exactly $R$ normalized maps of rank distance one and order two. For each of the $P_n$ hyperplanes, in odd characteristic choose a complementary line for the negative eigenvalue, giving $q^{n-1}$ choices. In even characteristic choose a nonzero displacement in the hyperplane for a fixed complementary vector, giving $q^{n-1}-1$ choices. The normalized representative is unique for $n>2$.

## Controlling double counting

Let $g,h$ be distinct maps from this list. Suppose first they have different fixed hyperplanes. Their common fixed subspace $C$ has dimension $n-2$. Let $D=(g-I)V+(h-I)V$ and choose $W$ complementary to $C\cap D$ in $C$. Extend $D$ to a complement $A$ of $W$ in $V$. Then $\dim W\ge n-4$ and $A$ is invariant under both maps since it contains both displacement spaces.

The direct summands of $\operatorname{Sym}^d V$ of given degree in $A$ are invariant under both. On the summand $A\operatorname{Sym}^{d-1}W$ common invariance alone costs $2 B(\dim W,d-1)$ dimensions since the common fixed space in $A$ has codimension two. Even after summing over at most $q^{4n}$ ordered pairs the intersection probabilities total at most $q^{-3K/2}$ for large $n$.

For the same fixed hyperplane $H$, fix $g$ and a complementary variable $x$. In odd characteristic the two maps act by $x\mapsto -x+u$ and $x\mapsto -x+v$ for distinct $u,v\in H$. Their product is a nonzero translation of order at least three on this variable. Every common invariant belongs to its invariant ring, so for this pair its degree $d$ dimension is at most $B(n-1,d)+O_d(n^{d-3})$. In even characteristic the two translations generate four distinct translates of zero. The same division argument with the monic product over those four translates gives the same dimension bound.

For $d\ge4$ this suffices, as each $g$ has at most $q^{n-1}$ partners with the same hyperplane and the dimension loss compared to fixing $g$ alone is at least $B(n-1,d-2)-O_d(n^{d-3})$. For $d=3$ a little care avoids the cost of counting those partners. In even characteristic all common invariant cubics belong to $\operatorname{Sym}^3 H$. In odd characteristic the same holds if the characteristic exceeds three. In characteristic three the only extra term allowed by the translation is a scalar multiple of a monic polynomial of $x$-degree three. Its leading coefficient must vanish since $g$ negates that coefficient. Hence for each fixed $g$ the entire event of also being fixed by some other listed map with hyperplane $H$ costs at least $B(n-1,1)=n-1$ additional dimensions.

The sum of probabilities of the $R$ exact involution events is $R q^{-K}$. The estimates on intersections show that the sum over these events after removing all other exact involution events is at least $R q^{-K}(1-O_d(q^{-c_d n^{d-2}}))$ for sufficiently small $c_d>0$. These trimmed events are disjoint. All remaining ways of having projective symmetry were bounded above by the same order of error in the preceding sections. This proves both claims.

## Context

The parameter tending to infinity here is the number of variables. For the distinct problem of smooth projective hypersurfaces in fixed dimension and growing degree see Vlad Matei, *Average size of the automorphism group of smooth projective hypersurfaces over finite fields*, arXiv 1910.09145. The proof above is self-contained and makes no priority claim.
