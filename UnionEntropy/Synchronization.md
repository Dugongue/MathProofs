# Sharp entropy bounds under synchronized nonempty choices

All logarithms are natural except $\log_2$. Write $h(p)=-p\ln p-(1-p)\ln(1-p)$ with the continuous endpoint convention. For a law $P$ on a finite family of sets let $p(P)$ denote the largest element frequency. Say that a family $S$ satisfies the **sharp entropy bound** if every law $P$ on $S$ with $p(P)\le 1/2$ satisfies
$$
H(P)\le (\log_2 |S|) h(p(P)).
$$
Zero-probability sets still count in $|S|$.

## Theorem

Let $S_1,\ldots,S_k$ be union-closed families on disjoint finite ground sets, $k\ge 2$, each containing the empty set and at least one nonempty set. Suppose each satisfies the sharp entropy bound. Then so does
$$
S=\{\varnothing\}\cup
\left\{\bigcup_{i=1}^k A_i: A_i\in S_i\setminus\{\varnothing\}\text{ for every }i\right\}.
$$
If $|S|>2$, the bound on $S$ is strict whenever $0<p(P)<1/2$. No independence is assumed between the choices of the nonempty sets.

In particular the conclusion applies to arbitrary iterations of this construction and ordinary Cartesian products starting from two-set families containing the empty set. Every family obtained this way satisfies the frequent-element conclusion of Frankl's conjecture.

**Example.** On blocks of sizes $n_1,\ldots,n_k\ge 1$, allow the empty set and all sets meeting every block. The sharp coefficient is valid with $\log_2 |S|=\log_2(1+\prod_i(2^{n_i}-1))$. Taking products and synchronizing again also permits nested constraints.

## Conditional entropy on the nonempty rows

For $a\ge1$ and $0\le u\le1$, define
$$
L_a=\ln(2^a-1),\qquad F_a(u)=\inf_{t\ge0}
\left[\ln\big((1+e^{-t})^a-1\big)+t\,a\,u\right].
$$
For a family $T$ containing the empty set with $a=\log_2|T|\ge1$, its sharp entropy bound is equivalent to
$$
H(Q)\le F_a(p(Q))\qquad\text{for every law }Q\text{ on }T\setminus\{\varnothing\}.
\tag{1}
$$

Indeed, on the full family the sharp bound is equivalent to the simultaneous inequalities
$$
H(P)\le a\ln(1+e^{-t})+ta\,p(P)\quad(t\ge0).
\tag{2}
$$
Minimizing the right side gives $a h(p(P))$ below half and $a\ln2$ at or above half. Put $P=(1-r)\delta_{\varnothing}+rQ$. Its entropy equals $h(r)+rH(Q)$ and its maximum frequency equals $r p(Q)$. Thus for any fixed $Q,t$, (2) holding for every $r$ means exactly that
$$
\ln(1+\exp(H(Q)-ta\,p(Q)))\le a\ln(1+e^{-t}),
$$
by maximizing $h(r)+r(H(Q)-ta\,p(Q))$. This gives (1) and its converse.

## Monotonicity lemma

Fix $u\in(0,1]$. For $a>1$ with $au\ge1$, the function $F_a(u)/L_a$ is nondecreasing in $a$, strictly increasing until it reaches $1$. For $au<1$, $F_a(u)=-\infty$ by letting $t\to\infty$.

**Proof.** Put $v=(1+e^t)^{-1}$ and $x=(1-v)^a$. The derivative in $t$ of the expression defining $F_a(u)$ is
$$
a\left(u-\frac{v}{1-x}\right).
$$
As $v$ increases from zero to $1/2$, the ratio $v/(1-(1-v)^a)$ increases strictly from the limiting value $1/a$ to $U_a=1/(2(1-2^{-a}))$. This follows from strict concavity of the denominator as a function of $v$ vanishing at zero. Thus $F_a(u)=L_a$ for $u\ge U_a$, and this saturation persists as $a$ increases. At $u=1/a$ the limiting minimum is $\ln a$ by $(1+z)^a-1\sim az$ at zero.

For $1/a<u<U_a$, the minimizing $v$ is unique and satisfies $u=v/(1-x)$. Substitution and differentiation with $u$ fixed give
$$
F_a(u)=\frac{a h(v)-h(x)}{1-x},\qquad
\partial_a F_a(u)=\frac{h(v)}{1-x}.
$$
For the second formula the minimizing $t$ contributes no derivative term by stationarity. The expression for $F_a$ extends continuously to both boundaries. At $v\downarrow0$, use $1-x=av+O(v^2)$ and $h(y)=y\ln(1/y)+y+O(y^2)$.

Since $2^{-a}\le x\le 1-v$, one has
$$
\frac{h(x)}{h(v)}\ge\frac{h(2^{-a})}{\ln2}.
$$
Indeed if $x\le1/2$ use $h(x)\ge h(2^{-a})$ and $h(v)\le\ln2$. Otherwise $h(x)\ge h(1-v)=h(v)$. The inequality is strict at an interior minimizer. Consequently
$$
\frac{F_a(u)}{\partial_a F_a(u)}
=a-\frac{h(x)}{h(v)}
< a-\frac{h(2^{-a})}{\ln2}
=\frac{L_a}{\partial_a L_a}.
$$
Both derivatives are positive, proving the assertion. $\square$

## Proof of the theorem

The construction is union-closed. Write $a_i=\log_2|S_i|$ and $d=\log_2|S|$. Disjointness identifies nonempty rows with tuples of nonempty rows, so $L_d=\sum_i L_{a_i}$ and $d\ge a_i$ for each $i$.

For a law $Q$ on the nonempty rows let $Q_i$ denote the law in block $i$ and set $u=p(Q)=\max_i p(Q_i)$. If any $a_i=1$, its nonempty choice is deterministic and $u=1$, so $H(Q)\le L_d=F_d(1)$. Otherwise (1) implies $a_i u\ge1$ for each $i$, since $F_{a_i}$ is nondecreasing in $u$. By entropy subadditivity, (1), and the lemma,
$$
H(Q)\le\sum_i H(Q_i)\le\sum_i F_{a_i}(u)
\le\sum_i\frac{L_{a_i}}{L_d}F_d(u)=F_d(u).
$$
This proves the bound by (1).

For strictness suppose $d>1$ and equality holds at $p\in(0,1/2)$. Put $t=\ln((1-p)/p)>0$. Let $r$ be the nonempty probability and $Q$ the conditional law. Equality in (2) requires equality both in (1) and in
$$
h(r)+r\ln\big((1+e^{-t})^d-1\big)\le d\ln(1+e^{-t}).
$$
The unique maximizing $r$ equals $1-(1-p)^d$, hence $u=p/r<U_d$ by the strict increase used in the lemma. This excludes $a_i=1$, since that would force $u=1$. With all $a_i>1$ and $k\ge2$ we have $a_i<d$ for each $i$. The lemma now makes the last inequality in the entropy sum strict, a contradiction.

Ordinary Cartesian products preserve the bound by subadditivity, monotonicity of $h$ on $[0,1/2]$, and additivity of log cardinalities. Two-set families containing the empty set satisfy the bound directly. Finally a uniform law has entropy $\ln|S|$, which excludes $p(P)<1/2$. $\square$

## Deleting the empty set

If $T$ satisfies the sharp entropy bound and contains the empty set, so does $T\setminus\{\varnothing\}$ provided $|T|\ge2$. In fact for $|T|>2$ and any law $Q$ on the nonempty rows with $u=p(Q)<1/2$,
$$
H(Q)<\log_2(|T|-1)\,h(u).
$$

**Proof.** The two-set case is immediate. Otherwise write $a=\log_2 |T|>1$. We have $u>0$ since every row is nonempty. By (1), $H(Q)\le F_a(u)$, so $au\ge1$. The lemma implies that for any $b>a$ the ratio $F_b(u)/L_b$ strictly exceeds $F_a(u)/L_a$, since $u<1/2<U_b$. Testing $t=\ln((1-u)/u)$ gives $F_b(u)\le b h(u)$. As $L_b/b\to\ln 2$, the strictly increasing ratios have limit at most $h(u)/\ln2$. Hence $H(Q)<L_a h(u)/\ln2$ as claimed. At $u=1/2$ the cardinality bound suffices. $\square$
