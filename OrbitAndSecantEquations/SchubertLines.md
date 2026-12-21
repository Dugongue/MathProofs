# Schubert intersections yielding many distinct values of a moving linear test

Let $k$ be a positive multiple of 32. Put $U=\mathbb C[z]_{<2k}$ and
$$
          E_j(u)=\{p\in U: \operatorname{ord}_u p\ge j\}.
$$
Here the zero polynomial belongs to every $E_j$. Use either of the following parameter rows.

| Number of flags $a$ | Height $h$ | Width $w$ |
|---|---|---|
| $64$ | $k/2$ | $k/32$ |
| $2k$ | $1$ | $k/2$ |

**Lemma.** Consider the $k$-planes $P\subset U$ satisfying
$$
                 \dim(P\cap E_{k-h+w}(i))\ge h,\qquad i=1,\ldots,a.       \tag{1}
$$
For either row the solution set is finite of cardinality $N\ge\exp(\Omega(k^2))$. All the displayed dimensions are exact and $P\cap E_{k+w}(i)=0$ at the specified points. For each $s\notin\{1,\ldots,a\}$, every solution has
$$
         R_P(s)=P\cap E_{k-1}(s)\text{ a line},\qquad
         P\cap E_k(s)=0.
$$
Add the test
$$
           p^{(k-1)}(s)-\theta H(p)=0\qquad (p\in R_P(s)),             \tag{2}
$$
where $H\in U^*$. For general $s,H$ it is solvable at exactly $N$ distinct values of $\theta$. At $\theta=0$ it is impossible for **every** permitted $s$ and **every** $H$.

## Transversality and vanishing orders

Condition (1) is the rectangular Schubert condition $(w^h)$ for the osculating flag at $i$ in the polynomial model of the Grassmannian. Indeed its last essential rank condition is the one displayed, and the smaller ranks follow by nesting and codimension. The codimensions sum to $ahw=k^2$. The theorem of [Mukhin, Tarasov and Varchenko, Corollary 6.3](https://arxiv.org/pdf/0711.4079) on transversality at distinct real points shows that the points in the indicated Schubert cells are counted without multiplicity.

To check that no boundary cells contribute, use the Wronskian of a basis of $P$. This is a nonzero polynomial of degree at most $k^2$. Indeed a basis of distinct degrees gives a nonzero Vandermonde leading factor, and the maximal sum of the degrees less $k(k-1)/2$ is $k^2$. At any finite $u$ take a basis adapted to vanishing order with orders $e_1<\cdots<e_k$. The same Vandermonde argument gives Wronskian order $\sum_j(e_j-j+1)$. At the points of (1), the largest $h$ orders start at least at $k-h+w$, hence this sum is at least $hw$. The full degree budget is used. Thus those $h$ orders are precisely $k-h+w,\ldots,k-1+w$ and the others $0,\ldots,k-h-1$. At every other point the orders are $0,\ldots,k-1$. This proves the stated rank conclusions and shows that the intersection consists of the indicated cells alone. By the Schubert intersection rule its cardinality is
$$
               N=\int_{\operatorname{Gr}(k,2k)}\sigma_{(w^h)}^{a}.
$$

## Exponential count with 64 conditions

Use Schur polynomials in $k$ variables and ordinary Grassmannian Schubert calculus, as in Fulton, *Young Tableaux*. For $\lambda=((k/32)^{k/2})$ write
$$
                    s_\lambda^{32}=\sum_\mu c_\mu s_\mu .
$$
Every partition occurring is in the $k$ by $k$ square, by the highest-weight bound on its first part. Complementing $\lambda$ with a half-turn in the $k$ by $k/32$ rectangle gives $\lambda$ itself. Thus $c_\mu=c_{\mu^c}$ for complement in the square, by duality $s_\lambda(x)=(x_1\cdots x_k)^{k/32}s_\lambda(x^{-1})$. Schubert duality gives $N=\sum_\mu c_\mu^2$.

We compare representation dimensions using Weyl's formula with natural logs. For each $\mu$ in the square, grouping the positive roots by index difference $j$ gives
$$
 \begin{aligned}
 \log s_\mu(1^k)&=\sum_{j=1}^{k-1}\sum_{i=1}^{k-j}
     \log\left(1+\frac{\mu_i-\mu_{i+j}}{j}\right)\\
    &\le\sum_{j=1}^{k-1}(k-j)\log(1+k/(k-j))\\
    &\le k^2\int_0^1 x\log(1+1/x)\,dx=k^2/2.
 \end{aligned}
$$
Indeed $\sum_{i=1}^{k-j}(\mu_i-\mu_{i+j})\le jk$ by telescoping, and the last integrand is increasing.

For $\lambda$ only pairs with first index in the upper half and second in the lower half contribute. Split both halves into equal quarters of the full index range. On the four resulting rectangles the mean positive index differences are $k/4,k/2,k/2,3k/4$ in some order. By convexity of $x\mapsto\log(1+(k/32)/x)$,
$$
   32\log s_\lambda(1^k)
       \ge 2 k^2\big(\log(1+4/32)+2\log(1+2/32)+\log(1+4/96)\big)
       >0.55 k^2 .
$$
The strict inequality follows already from $\log(1+x)\ge x-x^2/2$. There are at most $\binom{2k}{k}$ shapes. Evaluation at $1^k$ therefore forces some $c_\mu\ge \exp(0.05k^2)/\binom{2k}k$, proving the claimed asymptotic.

## Exponential count with line conditions

For the second row Pieri's rule counts chains of $2k$ horizontal strips of size $k/2$ reaching the square. Equivalently $N$ is the weight multiplicity of $(k/2,\ldots,k/2)$ in the representation of $\mathrm{GL}_{2k}$ of highest weight $(k^k)$, by the semistandard tableau rule. This balanced weight maximizes the multiplicity. Indeed when two entries differ by at least two, transferring one unit from the larger to the smaller cannot decrease multiplicity, by restricting to the corresponding $\mathfrak{sl}_2$ and holding the remaining entries and the pair sum fixed. The lowering operator is injective on positive weights by the finite-dimensional $\mathfrak{sl}_2$ decomposition. Repetition reaches the balanced weight. Weyl's dimension formula gives dimension at least $(3/2)^{k^2}$ from the $k^2$ cross pairs. At most $(k^2+1)^{2k}$ weights are possible, which proves the assertion.

## Separation and specialization

The lines $R_P(s)$ depend rationally on $s$ and span $P$ as $s$ varies. Indeed locally choose an analytic generator $p_s(z)$ by solving the full rank jet conditions, normalizing its derivative of order $k-1$ at $s$ to one. It is divisible by $(z-s)^{k-1}$ with a residual factor nonzero at $s$. Its derivatives with respect to $s$ of orders $0,\ldots,k-1$ thus have distinct orders of vanishing in $z$ at that $s$. These $k$ independent vectors lie in the span of the lines as asserted.

Consequently no two distinct $P$ give identical line curves. For general $s$ all the lines are pairwise distinct, and general $H$ takes different nonzero values on their normalized generators. Their reciprocals are exactly the parameters in (2). At $\theta=0$ the test contradicts the order statement at every permitted $s$.

In particular, suppose a polynomial map of $s,H,\theta$ to an ambient space is affine in $\theta$, and for general $s,H$ maps those $N$ parameters into a closed set $Y$. Every polynomial of degree below $N$ vanishing on $Y$ then vanishes identically after substitution, first for general $s,H$ by the root count and then for all parameters by polynomial identity. This permits an explicit special choice, for example $s=0$, $H=0$, $\theta=0$, even though the separated values of the test were obtained using general parameters.
