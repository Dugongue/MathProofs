# A sharp entropy inequality for unions of $k$ independent samples

We prove, for every integer $k \ge 2$ and every mean, the optimal constant in the inequality
$\mathbb E\, h(X_1 X_2 \cdots X_k) \ge c\, \mathbb E\, h(X)$ for independent identically distributed random
variables $X, X_1, \dots, X_k$ in $[0,1]$ with prescribed mean. The set form is a sharp lower bound for the
entropy of the union of $k$ independent samples of a random set. For $k = 2$ both statements are due to Sawin
[S, Lemma 3 and Theorem 2]; the proof below follows his calculus-of-variations method.

## Section 1. Notation

All logarithms are natural. The binary entropy is
$h(x) = -x\log x - (1-x)\log(1-x)$ for $x \in [0,1]$, with $h(0) = h(1) = 0$. It is continuous on $[0,1]$,
symmetric about $1/2$, strictly concave, and
$$h'(x) = \log\frac{1-x}{x}, \qquad h''(x) = -\frac{1}{x(1-x)} \qquad (0<x<1).$$

Fix an integer $k \ge 2$.

* $x^*_k$ denotes the unique root in $(0,1)$ of $x^k + x = 1$. It exists and is unique because $x \mapsto x^k + x$
  increases strictly from $0$ to $2$ on $[0,1]$, and $x^*_k > 1/2$ because $(1/2)^k + 1/2 < 1$. For example
  $x^*_2 = (\sqrt5 - 1)/2$. Note that $x \ge x^*_k$ if and only if $x^k \ge 1 - x$.
* $\alpha_k := (x^*_k)^{k-1}$.
* $\psi_k(x) := \dfrac{h(x^k)}{x^{k-1} h(x)}$ for $x \in (0,1)$.
* For $x_0 \in (0,1)$,
  $$c_k(x_0) := x_0^{k-1}\, \psi_k\big(\max\{x_0, x^*_k\}\big)
  = \begin{cases} \big(x_0/x^*_k\big)^{k-1} = x_0^{k-1}/\alpha_k, & x_0 \le x^*_k,\\[4pt]
  h(x_0^k)/h(x_0), & x_0 \ge x^*_k. \end{cases}$$
  The two expressions agree at $x_0 = x^*_k$ (both equal $1$), because $h((x^*_k)^k) = h(1-x^*_k) = h(x^*_k)$.

## Section 2. The shape of $\psi_k$

**Lemma 1.** Let $U(x) = \dfrac{\log x \cdot \log(1-x)}{h(x)}$ for $x \in (0,1)$. Then $U$ is positive and
symmetric about $1/2$, and for $x, y \in (0,1)$ we have $U(x) < U(y)$ if and only if $|x - \tfrac12| < |y - \tfrac12|$.

*Proof.* Since $\int_0^1 x^t\,dt = (x-1)/\log x = (1-x)/(-\log x)$, and similarly with $1-x$ in place of $x$,
$$\frac{1}{U(x)} = \frac{-x\log x - (1-x)\log(1-x)}{\log x \,\log(1-x)}
= \frac{1-x}{-\log x} + \frac{x}{-\log(1-x)} = \int_0^1 \big(x^t + (1-x)^t\big)\,dt .$$
For each $t \in (0,1)$ the functions $x \mapsto x^t$ and $x \mapsto (1-x)^t$ are strictly concave on $(0,1)$, so
$1/U$ is positive, strictly concave and symmetric about $1/2$. A strictly concave function symmetric about $1/2$
is strictly increasing on $(0,1/2]$ and strictly decreasing on $[1/2,1)$, so $1/U(x)$ is a strictly decreasing
function of $|x - \tfrac12|$. Hence $U(x)$ is a strictly increasing function of $|x-\tfrac12|$. ∎

**Lemma 2.** $\psi_k$ is strictly decreasing on $(0, x^*_k]$ and strictly increasing on $[x^*_k, 1)$. Its minimum
is $\psi_k(x^*_k) = 1/\alpha_k$. Equivalently, $\alpha_k h(x^k) \ge x^{k-1} h(x)$ on $[0,1]$.

The inequality $\alpha_k h(x^k) \ge x^{k-1}h(x)$ is Boppana's inequality for $k = 2$ [B] and was proved for all
real $k > 1$ by Ho [H]; we include a short proof.

*Proof.* For $y \in (0,1)$ we have $y h'(y) = y\log(1-y) - y\log y = h(y) + \log(1-y)$, so
$y h'(y)/h(y) = 1 + \log(1-y)/h(y) = 1 + U(y)/\log y$. Differentiating $\log \psi_k(x) = \log h(x^k) - (k-1)\log x - \log h(x)$
and multiplying by $x$,
$$\frac{x\,\psi_k'(x)}{\psi_k(x)} = k\Big(1 + \frac{U(x^k)}{\log x^k}\Big) - (k-1) - \Big(1 + \frac{U(x)}{\log x}\Big)
= \frac{U(x^k) - U(x)}{\log x}.$$
Since $\log x < 0$, $\psi_k'(x)$ has the sign of $U(x) - U(x^k)$, which by Lemma 1 is positive exactly when
$|x^k - \tfrac12| < |x - \tfrac12|$, negative exactly when the reverse strict inequality holds, and zero otherwise.

Now $0 < x^k < x < 1$. If $x \le 1/2$, then $x^k < x \le 1/2$, so $x^k$ is farther from $1/2$ than $x$, and
also $x^k < 1/2 \le 1 - x$. If $x > 1/2$, then $|x^k - \tfrac12| < x - \tfrac12$ holds if and only if
$x^k > 1 - x$ (the other side, $x^k < x$, being automatic), and equality of distances holds if and only if
$x^k = 1-x$. In all cases: $\psi_k' > 0$ if $x^k + x > 1$, $\psi_k' < 0$ if $x^k + x < 1$, i.e. $\psi_k'<0$ on
$(0, x^*_k)$ and $\psi_k' > 0$ on $(x^*_k, 1)$. Finally
$\psi_k(x^*_k) = h(1 - x^*_k)/\big((x^*_k)^{k-1} h(x^*_k)\big) = 1/\alpha_k$. ∎

**Lemma 3.** $c_k$ is continuous and strictly increasing on $(0,1)$.

*Proof.* $c_k(x_0) = x_0^{k-1}\,\psi_k(\max\{x_0,x^*_k\})$. The first factor is positive and strictly increasing;
by Lemma 2 the second is positive, continuous and nondecreasing in $x_0$. ∎

## Section 3. The sharp $k$-sample inequality

**Theorem 1.** Let $k \ge 2$ and $x_0 \in (0,1)$. For every Borel probability measure $\mu$ on $[0,1]$ with
$\int x\,d\mu(x) = x_0$, and $X, X_1, \dots, X_k$ independent with law $\mu$,
$$\mathbb E\, h(X_1 X_2 \cdots X_k) \;\ge\; c_k(x_0)\,\mathbb E\, h(X). \tag{1}$$
The constant is best possible and is attained: if $x_0 \ge x^*_k$, equality holds for $\mu = \delta_{x_0}$; if
$x_0 < x^*_k$, equality holds for $\mu = (1-w)\delta_0 + w\delta_{x^*_k}$ with $w = x_0/x^*_k$. Moreover, if only
$\int x\,d\mu \ge x_0$ is assumed, (1) still holds.

In particular, if $x_0^k \ge 1 - x_0$, then $\mathbb E\,h(X_1\cdots X_k) \ge \dfrac{h(x_0^k)}{h(x_0)}\,\mathbb E\,h(X)$.

*Proof.* Let $\lambda$ be any real number with
$$\lambda \le x_0^{k-1}\,\psi_k(b) \quad \text{for all } b \in [x_0, 1). \tag{2}$$
By Lemma 2, $\inf_{b \in [x_0,1)} \psi_k(b) = \psi_k(\max\{x_0,x^*_k\})$, so $\lambda = c_k(x_0)$ satisfies (2).
We show $\mathbb E\,h(X_1\cdots X_k) \ge \lambda\,\mathbb E\,h(X)$ for all such $\lambda$.

Let $\mathcal M$ be the set of Borel probability measures on $[0,1]$ with mean $x_0$, and for $\mu\in\mathcal M$ put
$$\Phi(\mu) = \int h(x_1\cdots x_k)\,d\mu^{\otimes k}, \qquad \Psi(\mu) = \int h\,d\mu, \qquad F = \Phi - \lambda\Psi .$$

*Step 1 (a minimiser exists).* The probability measures on $[0,1]$ form a compact set in the weak topology, and
$\mathcal M$ is closed in it because $x \mapsto x$ is continuous and bounded. If $\mu_n \to \mu$ weakly then
$\mu_n^{\otimes k} \to \mu^{\otimes k}$ weakly on $[0,1]^k$; since the integrands are continuous on compact
cubes, $\Phi$ and $\Psi$ are continuous. Hence $F$ attains its minimum on $\mathcal M$ at some $\mu^*$. It suffices
to prove $F(\mu^*) \ge 0$.

*Step 2 (first variation).* Let $Y = X_2 \cdots X_k$, where $X_2,\dots,X_k$ are independent with law $\mu^*$, and
$$f(x) = k\,\mathbb E\,h(xY) - \lambda h(x), \qquad x \in [0,1].$$
By bounded convergence $f$ is continuous on $[0,1]$. For $\nu \in \mathcal M$ and $\varepsilon\in[0,1]$ the measure
$\mu_\varepsilon = (1-\varepsilon)\mu^* + \varepsilon\nu$ lies in $\mathcal M$. Since $\Phi$ is the restriction to
the diagonal of a symmetric $k$-linear form and $\Psi$ is linear, $\varepsilon \mapsto F(\mu_\varepsilon)$ is a
polynomial whose derivative at $\varepsilon = 0$ equals $\int f\,d(\nu - \mu^*)$. Minimality of $\mu^*$ forces
this derivative to be $\ge 0$, so
$$\int f\,d\nu \;\ge\; \int f\,d\mu^* \qquad \text{for all } \nu \in \mathcal M. \tag{3}$$

*Step 3 (the support of $\mu^*$ lies in a contact set).* For $t \in [0,1]$ let
$V(t) = \inf\{\int f\,d\nu : \nu \text{ a probability measure on } [0,1] \text{ with mean } t\}$. Mixing measures
shows that $V$ is convex, and $V$ is finite because $f$ is bounded. Since $x_0$ is an interior point of $[0,1]$,
$V$ has a supporting line at $x_0$: there is an affine function $\ell$ with $\ell \le V$ on $[0,1]$ and
$\ell(x_0) = V(x_0)$. Using $\nu = \delta_x$ we get $V(x) \le f(x)$, hence $\ell \le f$ on $[0,1]$. By (3),
$V(x_0) = \int f\,d\mu^*$. Since $\ell$ is affine and $\mu^*$ has mean $x_0$,
$\int \ell\,d\mu^* = \ell(x_0) = V(x_0) = \int f\,d\mu^*$. Thus $g := f - \ell$ is continuous, $g \ge 0$, and
$\int g\,d\mu^* = 0$, so the support of $\mu^*$ is contained in $C := \{x \in [0,1] : g(x) = 0\}$.

*Step 4 (shape of $f$).* If $\mu^*$ is concentrated on $\{0,1\}$, then all products $x_1\cdots x_k$ lie in
$\{0,1\}$ under $\mu^{*\otimes k}$, so $\Phi(\mu^*) = \Psi(\mu^*) = 0$ and $F(\mu^*) = 0$. Assume from now on that
$\mu^*((0,1)) > 0$; then $\Pr(Y \in (0,1)) \ge \mu^*((0,1))^{k-1} > 0$.

For $x \in (0,1)$ and $y \in [0,1]$ one has $\frac{\partial^2}{\partial x^2} h(xy) = y^2 h''(xy) = -\frac{y}{x(1-xy)}$
(also correct for $y=0$). On $[\delta, 1-\delta]$ the first and second $x$-derivatives of $h(xy)$ are bounded
uniformly in $y \in [0,1]$ (by $1/e + 2\log(1/\delta)$ and $\delta^{-2}$ respectively), so we may differentiate
under the expectation. Hence $f$ is $C^2$ on $(0,1)$ and
$$\varphi(x) := x(1-x) f''(x) = \lambda - k\,\mathbb E\Big[\frac{Y(1-x)}{1 - xY}\Big].$$
Since $\frac{d}{dx}\frac{y(1-x)}{1-xy} = -\frac{y(1-y)}{(1-xy)^2}$, differentiating once more under the
expectation gives
$$\varphi'(x) = k\,\mathbb E\Big[\frac{Y(1-Y)}{(1-xY)^2}\Big] > 0,$$
strictly, because $\Pr(Y\in(0,1)) > 0$. So $\varphi$ is strictly increasing on $(0,1)$. Let
$c = \sup\big(\{0\} \cup \{x \in (0,1) : \varphi(x) < 0\}\big)$. Then $f'' < 0$ on $(0,c)$ and $f'' > 0$ on
$(c,1)$; as $f$ is continuous on $[0,1]$, $f$ is strictly concave on $[0,c]$ and strictly convex on $[c,1]$.
The same holds for $g = f - \ell$.

*Step 5 (the contact set has at most two points, one of which is $0$).* On $[0,c]$ the function $g$ is strictly
concave and nonnegative; a zero $x_1 \in (0,c)$ would give
$0 = g(x_1) > (1-\theta)g(0) + \theta g(c) \ge 0$ for the appropriate $\theta\in(0,1)$, which is absurd. So the
zeros of $g$ in $[0,c]$ lie in $\{0, c\}$. On $[c,1]$ the function $g$ is strictly convex and nonnegative, so it
has at most one zero there (two zeros would force $g < 0$ between them). Consequently $C \subseteq \{0, b\}$ for
a single point $b \in (0,1]$. Since $\mu^*$ has mean $x_0 > 0$, either $\mu^* = \delta_{x_0}$, or
$\mu^* = (1-w)\delta_0 + w\delta_b$ with $b \in (x_0, 1]$ and $w = x_0/b$.

*Step 6 (evaluation).* Both cases are of the form $\mu_b := (1-w)\delta_0 + w\delta_b$ with $b \in [x_0,1]$ and
$w = x_0/b$ (the case $b = x_0$ being $\delta_{x_0}$). If $b = 1$ then $\mu^*$ is concentrated on $\{0,1\}$ and
$F(\mu^*)=0$. If $b \in [x_0,1)$, then $X_1\cdots X_k$ equals $b^k$ with probability $w^k$ and $0$ otherwise,
while $X$ equals $b$ with probability $w$ and $0$ otherwise. Using $w^{k-1} = x_0^{k-1}/b^{k-1}$ and
$h(b^k) = b^{k-1}h(b)\psi_k(b)$,
$$F(\mu_b) = w^k h(b^k) - \lambda\, w\, h(b) = w\,h(b)\,\big(x_0^{k-1}\psi_k(b) - \lambda\big) \;\ge\; 0$$
by (2). Hence $F(\mu^*) \ge 0$, which proves (1) for every $\lambda$ satisfying (2), in particular for
$\lambda = c_k(x_0)$.

*Sharpness.* The computation of Step 6 is valid for every $b\in[x_0,1)$ and every $\lambda$. With
$\lambda = c_k(x_0)$ it gives $F(\mu_b) = 0$ for $b = \max\{x_0, x^*_k\}$, i.e. for $\delta_{x_0}$ when
$x_0 \ge x^*_k$ and for $(1-w)\delta_0 + w\delta_{x^*_k}$, $w = x_0/x^*_k$, when $x_0 < x^*_k$. In both cases
$\mathbb E\,h(X) = w\,h(b) > 0$, so no constant larger than $c_k(x_0)$ is possible.

*Larger means.* If $\int x\,d\mu = x_0' \ge x_0$: when $x_0' = 1$ we have $X = 1$ almost surely and both sides of
(1) vanish; otherwise (1) with $x_0'$ and Lemma 3 give
$\mathbb E\,h(X_1\cdots X_k) \ge c_k(x_0')\,\mathbb E\,h(X) \ge c_k(x_0)\,\mathbb E\,h(X)$. ∎

**Remark 1.** For $x_0 \le x^*_k$ the constant $c_k(x_0) = x_0^{k-1}/\alpha_k$ is exactly what one obtains by
taking expectations in the pointwise multivariate form of Lemma 2; Theorem 1 shows that this is optimal in that
range. For $x_0 > x^*_k$ the optimal constant $h(x_0^k)/h(x_0)$ is strictly larger, and the extremal law is the
point mass. For $k = 2$ Theorem 1 is precisely Sawin's Lemma 3 in [S] (with $p = 1 - X$, $u = 1 - x_0$), whose
two cases correspond to $u \le (3-\sqrt5)/2$ and $u \ge (3-\sqrt5)/2$.

## Section 4. The set form

**Theorem 2.** Let $k\ge2$ and $0 < u < 1$. Let $A$ be a random subset of a finite set $V$ with
$\Pr(i \in A) \le u$ for every $i \in V$, and let $A_1, \dots, A_k$ be independent copies of $A$. Then
$$H(A_1 \cup \cdots \cup A_k) \;\ge\; c_k(1-u)\, H(A).$$
In particular, if $(1-u)^k \ge u$ then $H(A_1\cup\cdots\cup A_k) \ge \dfrac{h((1-u)^k)}{h(u)}\,H(A)$.
The constant $c_k(1-u)$ is best possible for every $u \in (0,1)$.

*Proof.* Write $V = \{1,\dots,n\}$, $W_{<i} = W \cap \{1,\dots,i-1\}$ for a set $W$, and $W_i = \mathbf 1[i\in W]$.
Let $p_i = \Pr(i\in A)$ and let $X^{(i)} = \Pr(i \notin A \mid A_{<i})$, a $[0,1]$-valued function of $A_{<i}$
with mean $1 - p_i \ge 1 - u$. By the chain rule,
$$H(A) = \sum_{i=1}^n H(A_i \mid A_{<i}) = \sum_{i=1}^n \mathbb E\,h\big(X^{(i)}\big).$$
Let $B = A_1 \cup \cdots \cup A_k$. Since $B_{<i}$ is a function of $(A_{1,<i},\dots,A_{k,<i})$ and conditioning
does not increase entropy,
$$H(B) = \sum_{i=1}^n H(B_i \mid B_{<i}) \ge \sum_{i=1}^n H\big(B_i \mid A_{1,<i}, \dots, A_{k,<i}\big).$$
Because $A_1,\dots,A_k$ are independent, conditionally on $(A_{1,<i},\dots,A_{k,<i})$ the events $i\in A_j$ are
independent and $\Pr(i\notin A_j \mid A_{1,<i},\dots,A_{k,<i}) = X^{(i)}_j$, where $X^{(i)}_j$ is the copy of
$X^{(i)}$ computed from $A_{j,<i}$. Thus $\Pr(i \notin B \mid \cdot) = X^{(i)}_1\cdots X^{(i)}_k$ and
$$H\big(B_i \mid A_{1,<i},\dots,A_{k,<i}\big) = \mathbb E\, h\big(X^{(i)}_1 \cdots X^{(i)}_k\big),$$
where $X^{(i)}_1,\dots,X^{(i)}_k$ are independent copies of $X^{(i)}$. By Theorem 1 (with mean at least $1-u$)
each such term is at least $c_k(1-u)\,\mathbb E\,h(X^{(i)})$. Summing over $i$ proves the inequality.

*Sharpness when $(1-u)^k \ge u$, i.e. $1-u \ge x^*_k$.* Let $A$ contain each element of $V$ independently with
probability $u$. Then $H(A) = n\,h(u)$, and $B$ contains each element independently with probability
$1 - (1-u)^k$, so $H(B) = n\,h((1-u)^k)$ and $H(B)/H(A) = h((1-u)^k)/h(1-u) = c_k(1-u)$.

*Sharpness when $(1-u)^k < u$, i.e. $1-u < x^*_k$.* Write $x^* = x^*_k$ and $w = (1-u)/x^* \in (0,1)$. Let $M$ be
a Bernoulli$(w)$ variable. If $M = 1$, let $A$ contain each element of $V$ independently with probability
$1-x^*$; if $M = 0$, let $A = V$. Then $\Pr(i\in A) = w(1-x^*) + 1 - w = 1 - wx^* = u$. Since
$H(A\mid M) \le H(A) \le H(A \mid M) + H(M)$, we get $w\,n\,h(x^*) \le H(A) \le w\,n\,h(x^*) + \log 2$. For
$B$, let $M'$ indicate that all $k$ samples have $M = 1$; $\Pr(M'=1) = w^k$. Given $M' = 1$, $B$ contains each
element independently with probability $1 - (x^*)^k = x^*$; given $M' = 0$, $B = V$. Hence
$w^k n\,h(x^*) \le H(B) \le w^k n\,h(x^*) + \log 2$, and $H(B)/H(A) \to w^{k-1} = c_k(1-u)$ as $n \to \infty$. ∎

**Remark 2.** For $k=2$, Theorem 2 is Sawin's Theorem 2 in [S], and the two sharpness examples are his
Examples 4 and 5. Theorem 2 needs no union-closure; it applies to every random set.

## References

[B] R. B. Boppana, *A useful inequality for the binary entropy function*, arXiv:2301.09664 (2023).

[H] B. S. Ho, *A generalization of Boppana's entropy inequality*, arXiv:2601.19327 (2026).

[S] W. Sawin, *An improved lower bound for the union-closed sets conjecture*, arXiv:2211.11504 (v3, 2023),
Theorem 2, Lemma 3, Examples 4 and 5.
