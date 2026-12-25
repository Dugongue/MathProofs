# Three sufficient conditions for the sharp entropy law

Let $\mathcal S$ be a family of $m\ge2$ distinct subsets of a finite set $V$, with $V$ their union. Put $a=\log_2 m$. Write $H$ for entropy in nats and $h$ for binary entropy in nats. The aim is to prove for every random member $X$ of $\mathcal S$ that

$$
H(X)\le a h(p),\qquad p=\max_{i\in V}\Pr(i\in X)\le 1/2.
$$

The following criteria each give this conclusion. In a union-closed family it implies the frequent-element assertion for the uniform law, because then $H(X)=\ln m$. None of the criteria is assumed to hold for general union-closed families.

For a nonnegative vector $w$ of sum $a$, write $w(A)=\sum_{i\in A}w_i$. It suffices to prove

$$
\sum_{A\in\mathcal S} q^{w(A)}\le(1+q)^a\qquad(0<q\le1). \tag{1}
$$

Indeed relative entropy against the normalized weights on the left gives $H(X)\le a\ln(1+q)-ap\ln q$. Take $q=p/(1-p)$, or pass to the limit for $p=0$. In each criterion one vector works simultaneously at every $q$.

## 1. Fractional covers of cost at most two

**Theorem 1.** Suppose $V\in\mathcal S$ and there is a probability vector $v$ on $V$ with $v(A)\ge1/2$ for every nonempty member. Then the sharp entropy law holds. This includes any family with a transversal of size at most two.

**Proof.** Take $w=av$. If the empty set is absent then the left side of (1) is at most $m q^{a/2}\le(1+q)^a$ by the arithmetic-geometric mean inequality. If the empty set is present and $m\le3$, all nonempty members share an element. Give it all the weight and use $1+(2^a-1)q^a\le(1+q)^a$ for $a\ge1$. This follows because $(1+s)^a-s^a$ is nondecreasing for $s\ge1$, with $s=1/q$.

Otherwise $a\ge2$. The empty and full rows give the estimate

$$
\sum_A q^{w(A)}\le1+(2^a-2)q^{a/2}+q^a.
$$

The function $q^{-a/2}((1+q)^a-1-q^a)$ is nonincreasing on $(0,1]$. Its derivative has the sign of $1-q^a-(1-q)(1+q)^{a-1}$. With $r=q/(1+q)$ the desired sign follows from $(1-r)^a-r^a\le1-2r$, since the left side is convex on $[0,1/2]$ and the right side is its endpoint chord. Evaluating at $q=1$ proves (1). $\square$

## 2. A second moment and a one-sided support bound

Here rows may lie below half the total weight. Let $A$ be uniform on $\mathcal S$, regardless of the distribution of $X$ in the entropy assertion.

**Theorem 2.** Suppose $m\ge8$ and both $\varnothing,V$ belong to $\mathcal S$. For a probability vector $v$ define

$$
Y=a(1-2v(A)),\qquad L=\sqrt{\frac{am-2a^2}{m-2}}.
$$

If $\mathbb E Y\le0$, $\mathbb E Y^2\le a$ and $Y\le L$ on every row except the empty and full rows, then (1) holds with $w=av$.

**Proof.** The number $L$ is positive since $2^a>2a$ for $a\ge3$. Set $b=2/m$. Conditional on the interior rows, the mean of $Y$ is nonpositive and the second moment is at most $L^2$, because the two excluded values are $\pm a$.

For $x>0$, interpolate $\exp(xz)$ by a quadratic $Q(z)$ agreeing at $-L,L$ and in first derivative at $-L$. The interpolation error is $x^3\exp(x\xi)(z+L)^2(z-L)/6$ for some intermediate $\xi$ off the nodes, by repeated Rolle's theorem. Thus $Q$ majorizes the exponential for $z\le L$. Its linear and quadratic coefficients are respectively

$$
\frac{\sinh(xL)}L,\qquad
\frac{\sinh(xL)-xL\exp(-xL)}{2L^2}.
$$

Both are nonnegative. The conditional mean of $Q(Y)$ therefore cannot exceed its expectation under the uniform law on $\{-L,L\}$. Consequently

$$
\mathbb E\exp(xY)\le b\cosh(ax)+(1-b)\cosh(Lx). \tag{2}
$$

To compare this expression to $\cosh(x)^a$, put $R(x)=\cosh(x)^a-b\cosh(ax)$. We claim $R(x)\ge(1-b)\cosh(x)^{a-2}$. Indeed, the function

$$
s\longmapsto 2^{-a}\big((1+\sqrt s)^a+(1-\sqrt s)^a\big)
$$

is convex on $[0,1]$. For $f(t)=(1+t)^a+(1-t)^a$, the second derivative is nondecreasing on $[0,1]$ because $a\ge3$. Hence $f'(t)/t$ is nondecreasing, being the average of $f''$ on $[0,t]$. The chord bound at $s=\tanh^2 x$ gives $b\cosh(ax)/\cosh(x)^a\le b+(1-b)\tanh^2 x$, proving the claim.

Differentiating twice now gives

$$
R''-L^2 R=a(a-1)\left(\frac{R}{1-b}-\cosh(x)^{a-2}\right)\ge0.
$$

Since $R(0)=1-b$ and $R'(0)=0$, the difference $R(x)-(1-b)\cosh(Lx)$ is the integral from $0$ to $x$ of $(R''(s)-L^2R(s))\sinh(L(x-s))/L$, hence nonnegative. In (2) this yields $\mathbb E\exp(xY)\le\cosh(x)^a$. Setting $q=\exp(-2x)$ gives (1). $\square$

When $\mathbb E Y=0$ the second moment bound is necessary for this particular vector to satisfy (1), by comparing the second derivatives of the two moment generating functions at zero.

**Example beyond Theorem 1.** Take three disjoint blocks $B_i$ of sizes $3,4,4$, each with a distinguished point. Include the empty and full rows and each whole block alone. For each $i$, also include the union of the other two blocks with any initial segment of the nondistinguished points of $B_i$, in a fixed order, including the empty segment. This gives $16$ rows. Unions within one list remain in it, unions across lists are full, and adjoining a whole block to a list member either does nothing or gives the full row. Two different single blocks unite to a list member. Thus the family is union-closed. The three disjoint blocks preclude Theorem 1. Put weight $1/3$ on each distinguished point. The interior values of $Y$ are three copies of $4/3$ and eleven of $-4/3$. Their mean is negative and their squared magnitude $16/9$ is smaller than $L^2=16/7$. Hence Theorem 2 applies.

## 3. Successive growth of the family

Choose distinct coordinates $c_1,\ldots,c_k$. Let $\mathcal S_i$ consist of rows avoiding $c_{i+1},\ldots,c_k$, and let $M_i=|\mathcal S_i|$. Suppose $\mathcal S_0=\{\varnothing\}$. Define $w_{c_i}=\log_2(M_i/M_{i-1})$ and set all other weights to zero. Their sum is $a$. Write $D_i(A)=\sum_{j<i,\,c_j\in A} w_{c_j}$.

**Theorem 3.** Suppose $M_i\ge2M_{i-1}$ at each step and, for every real $s$,

$$
\Pr_{\mathcal S_i\setminus\mathcal S_{i-1}}(D_i\le s)
\le \Pr_{\mathcal S_{i-1}}(D_i\le s),
$$

where each probability uses the uniform law on the indicated rows. Then (1) holds.

**Proof.** Put $Z_i=\sum_{A\in\mathcal S_i}q^{w(A)}$. The distributional comparison says that the average of the decreasing function $q^{D_i}$ on new rows is at most its average on old rows, by expanding it into a constant and a nonnegative combination of lower-level indicators. Writing $d=w_{c_i}\ge1$ gives

$$
Z_i\le Z_{i-1}\big(1+(2^d-1)q^d\big)\le Z_{i-1}(1+q)^d,
$$

where the second inequality is the power inequality in the proof of Theorem 1. Multiply from $Z_0=1$. $\square$

**Corollary.** Every finite family containing the empty set and closed under both unions and intersections satisfies the sharp entropy law.

**Proof.** For each point $x$ let $I_x$ be the intersection of all rows containing it. Identify points having the same $I_x$ and order the resulting classes by inclusion of their $I_x$. Since $y\in I_x$ exactly when $I_y\subseteq I_x$, the rows are precisely the order ideals of this poset. Indeed each ideal is the union of the $I_x$ for its classes.

Choose one coordinate from each minimal class, in any order. Every nonempty ideal contains a minimal class. At step $i$ adjoining the class of $c_i$ injects old ideals into new ones, so sizes at least double.

To prove the distributional comparison take a pair $(A,B)$ of a new and an old ideal. Group pairs by their intersection $I$ and union $U$. The connected components of the comparability graph on $U\setminus I$ are each entirely in $A\setminus B$ or entirely in $B\setminus A$. Otherwise two comparable points in opposite differences would violate downward closure. Conversely every allocation of these components gives two ideals after adjoining $I$, since points of $U$ below any component lie in that component or in $I$. The component containing the class of $c_i$ must go to $A$ and all others are free. Swap the ownership of every free component. This involution maps $(A,B)$ to $(A',B')$ with $A'\supseteq B$. For a uniform random pair, $A'$ is therefore uniform on new ideals and contains a uniformly distributed old ideal. This gives the required comparison for $D_i$ and proves the corollary. $\square$

In the corollary, if the poset has a nonminimal class then some size ratio exceeds two. Indeed at the last step the full ideal has no preimage under adjoining the last minimal class if that class has an element above it. One may order the minimal classes so that such a class comes last. The power inequality is then strict for $0<q<1$, so the entropy bound is strict for $0<p<1/2$ in this case.
