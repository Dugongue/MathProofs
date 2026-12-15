# Irrational corners in mixed graph powers

An irrational corner in the growth rate of mixed powers would produce ordinary finite graphs of transcendental Shannon capacity. This implication uses the six exponentials theorem. With real Schanuel as an additional hypothesis it gives infinitely many algebraically independent capacities. The argument does not establish the existence of an irrational corner.

## 1. A concave function attached to any list of graphs

Let $G_0,\ldots,G_k$ be nonempty finite simple graphs. Write products and powers for strong products and powers, and $mG$ for the disjoint union of $m$ copies. Let $\alpha$ denote the independence number. The Shannon capacity $\Theta(G)$ is the limit of $\alpha(G^n)^{1/n}$, by supermultiplicativity. All logarithms are natural.

We give the multivariate version of the disjoint union formula in the [two-graph analysis](Balance.md). For $p=(p_0,\ldots,p_k)$ in the probability simplex define

$$
h(p)=\lim_{n\to\infty}\frac1n
\log\alpha\left(\prod_{i=0}^k G_i^{\lfloor np_i\rfloor}\right).
$$

This limit exists and gives a concave Lipschitz function. Indeed, put $D=\max_i\log|V(G_i)|$. Varying one exponent by one changes the log independence number by at most $D$, by fixing the letter in that position and partitioning any code according to it. At rational $p$ the subsequence clearing the denominators has a limit by supermultiplicativity. Changing $n$ to the nearest multiple of a fixed common denominator has bounded cost in the numerator. The normalized functions at $p,q$ differ by at most $D(\|p-q\|_1+(k+1)/n)$. Approximation on a finite rational net now gives uniform convergence and the Lipschitz bound. Concavity follows by concatenating optimal words for two rational proportions in rational length ratios, then using continuity.

For positive rational $x_1,\ldots,x_k$ choose positive integers $m_0,\ldots,m_k$ with $x_i=m_i/m_0$. Then

$$
F(x)=\frac{\Theta(\bigsqcup_{i=0}^k m_i G_i)}{m_0}
=\exp\max_p\left\{h(p)+H(p)+\sum_{i=1}^k p_i\log x_i\right\},
\qquad H(p)=-\sum_{i=0}^k p_i\log p_i .
$$

Use $0\log0=0$. At length $n$, distinct strings of component choices give disjoint blocks. Summing the independent-set sizes over these blocks gives

$$
\sum_{\sum a_i=n}
\binom{n}{a_0,\ldots,a_k}\left(\prod_i m_i^{a_i}\right)
\alpha\left(\prod_i G_i^{a_i}\right).
$$

There are at most $(n+1)^{k+1}$ summands. Stirling's formula gives the normalized log multinomial coefficient as $H(a/n)+O_k(\log(n+1)/n)$ uniformly. The maximum summand thus gives the claimed limit using uniform convergence and density of the grids. In particular $F$ is independent of the representation. The formula on the right defines its continuous extension to positive real arguments.

## 2. One irrational kink suffices

Take $k=1$ and write $p$ for the proportion of $G_1$. Suppose $0<p<1$ is irrational and

$$
h'_-(p)>h'_+(p).
$$

**Theorem 1.** On some open interval of positive ratios $x$, all but $O((1+\log B)^2)$ of the reduced fractions $x=m_1/m_0$ of height $\max(m_0,m_1)\le B$ in that interval give graphs $m_0G_0\sqcup m_1G_1$ with transcendental capacity. If $p$ is algebraic irrational there is at most one exceptional ratio in the whole interval.

**Proof.** Put $\psi=h+H$. For

$$
-\psi'_-(p)<\log x<-\psi'_+(p)
$$

the unique maximizing proportion is $p$, by strict concavity. The interval is nonempty since $H$ is differentiable at $p$. Thus $F(x)=C x^p$ with $C=\exp(\psi(p))$. No arithmetic property of $C$ is assumed.

If any exceptional ratio exists, fix one $x_0$. For every other exceptional ratio $x$, both $x/x_0$ and $(x/x_0)^p$ are algebraic. Three multiplicatively independent such ratios would contradict the six exponentials theorem of Siegel, Schneider, Lang and Ramachandra. In the form used here, for two lists of real numbers of lengths two and three, each linearly independent over $\mathbb Q$, at least one exponential of a pairwise product is transcendental. Take $1,p$ and the three logarithms.

Consequently the prime valuation vectors of all $x/x_0$ span a rational space of dimension at most two. Projection to at most two prime coordinates is injective on this space, by a full-rank minor. Each such coordinate takes $O(1+\log B)$ possible integer values for the ratios considered. This gives the bound. If $p$ is algebraic irrational, Gelfond–Schneider already forbids a second exception. $\square$

For a finite test choose any rational $x_0$ in the interval and three multiplicatively independent positive rational numbers $\rho_i$ sufficiently close to one. At least one of the four ratios $x_0,x_0\rho_1,x_0\rho_2,x_0\rho_3$ gives transcendental capacity. Arbitrarily long independent lists are available by taking $(q_i+1)/q_i$ for primes $q_i$ successively larger than every preceding numerator and denominator. Inspect the largest prime in any proposed finite relation.

## 3. Algebraic independence under real Schanuel

For this and the next section assume the real instance of the assertion in OpenAI, *Schanuel's conjecture*, 11 December 2026 edition. For $\mathbb Q$-linearly independent reals $u_1,\ldots,u_n$, the field generated over $\mathbb Q$ by them and their exponentials has transcendence degree at least $n$.

**Theorem 2.** In Theorem 1 the number of exceptional fractions of height at most $B$ is then $O(1+\log B)$. For any infinite sequence of independent rational perturbations $\rho_i$ as above, one can remove at most two members from the sequence of graph capacities at $x_0\rho_i$ and obtain an algebraically independent family.

**Proof.** Fix $r$ perturbations and put $L_i=\log\rho_i$. Schanuel gives algebraic independence of $L_1,\ldots,L_r$, since their exponentials are rational. The $2r$ real numbers $L_i,pL_i$ have rational linear rank at least $2r-1$. Indeed a nonzero relation has the form

$$
A(L)+p B(L)=0
$$

for rational linear forms $A,B$, both nonzero and nonproportional since $p$ is irrational. Any second relation gives the polynomial identity $AB'=A'B$ by algebraic independence. Coprimality implies proportionality of the two relations.

Apply Schanuel to a basis chosen from these numbers. The field of all the numbers and exponentials therefore has transcendence degree at least their linear rank. In the full-rank case $p,L_1,\ldots,L_r$ account for at most $r+1$ degrees. In the other case $p=-A(L)/B(L)$, so they account for only $r$. In both cases

$$
\operatorname{trdeg}_{\mathbb Q}\mathbb Q(\rho_1^p,\ldots,\rho_r^p)\ge r-1 .
$$

Two independent ratios relative to an exceptional ratio therefore cannot both give algebraic answers. The preceding valuation argument with one coordinate proves the count.

Since $F(x_0\rho_i)=F(x_0)\rho_i^p$, the $r$ perturbed values alone have transcendence degree at least $r-2$. Multiplying by the individual denominators to obtain actual graph capacities preserves this bound. Keep successive capacities unless algebraic over those already retained. Three omissions would contradict the bound at the third omission, proving the theorem. $\square$

## 4. Several simultaneous directions

Use $p_1,\ldots,p_k$ as coordinates, with $p_0=1-\sum_{i=1}^k p_i$. Suppose an interior $p$ has an open set of supporting slopes for $h$. This means that the vectors $v\in\mathbb R^k$ satisfying

$$
h(q)\le h(p)+\sum_{i=1}^k v_i(q_i-p_i)
\quad\text{for every }q
$$

contain an open ball. On an open box of positive $x$ the function $F$ is then $C\prod_i x_i^{p_i}$. Indeed, choose the vector with coordinates $-\log x_i-\partial_i H(p)$ inside that ball and use strict concavity of entropy. If any coordinate is irrational, varying just that coordinate gives the unconditional conclusion of Theorem 1 with all other ratios fixed rationally.

Under the same real Schanuel hypothesis, put

$$
d=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(1,p_1,\ldots,p_k)-1 .
$$

Choose $d$ coordinates independent together with one, relabeled $p_1,\ldots,p_d$. Starting from one rational point in the box, perturb each of those coordinates individually by the same $r$ multiplicatively independent rational factors sufficiently close to one. The $1+dr$ graph capacities at these points have transcendence degree at least $dr-d(d+1)$.

Indeed the ratios, up to rational factors, supply every $\rho_i^{p_j}$. The $r$ logarithms $L_i$ are algebraically independent over $\mathbb Q$. A sublist of length $s\ge r-d$ can be chosen algebraically independent over $K=\mathbb Q(p_1,\ldots,p_d)$ by the tower law. For this sublist the $(d+1)s$ numbers $L_i,p_1L_i,\ldots,p_dL_i$ are rationally linearly independent, by collecting coefficients of each $L_i$ over $K$. Applying Schanuel and subtracting at most $s+d$ degrees for the numbers themselves gives $ds-d\ge dr-d(d+1)$ as claimed.

The missing step in this approach is entirely about finite graphs. It is to produce a mixed growth function with the indicated corner at an irrational proportion. A rational corner cannot give the same argument. For rational $p$ the value $\exp(h(p))$ is a root of the capacity of a single finite strong product by the common-denominator construction in Section 1.
