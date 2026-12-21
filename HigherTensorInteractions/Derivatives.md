# Higher derivatives of arbitrary secant equations

Let $h_k(P)$ be the dimension of the linear span of all order-$k$ constant-coefficient partial derivatives. Take $P\ne0$ over $\mathbb C$ vanishing on all three-tensors of border rank at most $r$, including zero. There is no assumption of homogeneity or minimal degree. For $0\le k\le r+1$ define
$$
 H(r,0)=1,\quad H(r,1)=\max\{r+1,b(r+1)\},\quad
 H(r,k)=H(r-1,k)+H(r-1,k-1)\quad(k\ge2)
$$
with out-of-range entries zero. Here $b$ is the inverse bound in [the projection theorem](Projection.md). Then
$$
 h_k(P)\ge H(r,k)\ge\binom{r+1}k .
$$
In particular for each fixed $k\ge1$,
$$
 h_k(P)\ge
 \left(\frac{\sqrt{12}}{\prod_{j=1}^{k-1}(j+3/2)}-o(1)\right)
 r^{k+1/2}.
$$
For $k=1$ the product is empty. The central orders require exponentially many independent derivatives.

## Splitting the derivative space

Choose a simple direction $v$ with $D_vP\ne0$, possible because simples span and $P$ is nonconstant. Let $a\ge1$ be maximal with $D_v^aP\ne0$. For $r\ge1$, every positive derivative in this direction vanishes on the preceding secant cone. Indeed adding any multiple of $v$ to a sum of $r-1$ simple tensors remains a sum of at most $r$, and the vanishing extends to the closure.

Apply $D_v^a$ to the space of order-$k$ partials of $P$. Its image has dimension $h_k(D_v^aP)$. Its kernel contains all order-$(k-1)$ derivatives of $D_vP$ by commutation and maximality. Consequently
$$
 h_k(P)\ge h_k(D_v^aP)+h_{k-1}(D_vP).
$$
This proves the recurrence by induction, using the projection theorem for order one. For the alternative order-one bound, iterate the same inequality starting with $h_1\ge1$ at $r=0$. Pascal's identity gives the binomial bound. For each fixed $k\ge2$ sum the order-$(k-1)$ estimate over smaller $r$, using $\sum_{i<r} i^{k-1/2}\sim r^{k+1/2}/(k+1/2)$.

In any fixed number $d$ of tensor factors the same recurrence, using the last section of the projection theorem, gives $\Omega_{d,k}(r^{k+1/(d-1)})$ at fixed positive derivative order. The recurrence also applies to symmetric tensors with pure-power directions.

## What is exponential and what is polynomial

Suppose $P$ is a sum of $s$ arbitrary polynomials, each computed from at most $w$ affine linear observations of the tensor. Different terms may choose different observations. Inside each term all operations and sharing are unrestricted. By the chain rule,
$$
 s\binom{w+k-1}{k}\ge H(r,k)
$$
for $w\ge1$. This persists under coefficientwise limits by minors. At $k=\lfloor(r+1)/2\rfloor$ and $w=o(r)$ it forces $s\ge2^{r-o(r)}$, since $\log\binom{w+k-1}k=o(r)$ by the elementary binomial estimate. One can also optimize the order. Write $N=r+1$ and $\Delta=N-w\ge2$. Take $k=\lfloor\Delta/2\rfloor$. Comparing binomial factors gives
$$
 s\ge\prod_{i=0}^{k-1}\frac{N-i}{w+k-1-i}
 \ge\left(\frac{N}{N-\Delta/2}\right)^k
 \ge\exp\left(\frac{k\Delta}{2N}\right).
$$
Thus $w\le(1-\epsilon)N$ for fixed $\epsilon>0$ forces exponentially many terms, and even $\Delta/\sqrt{N\log N}\to\infty$ forces superpolynomially many terms.

This exponential bound needs the stated sum representation. An unrestricted circuit may compute the product of $r+1$ independent variables with $r$ multiplications and still have $\binom{r+1}k$ independent derivatives. The product illustrates the defect of inferring circuit size from derivative count alone. The unrestricted multiplication bound proved here is the polynomial one in the projection theorem.
