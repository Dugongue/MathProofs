# Translation invariants under specialization

A surjection of coefficient rings can turn a degree-$p$ generating set into one that misses invariants of arbitrarily high degree. We compute the entire defect and the sharp worst-case generating degree for independent translations. All degrees below are total polynomial degrees in the moving variables. Coefficients have degree zero.

## The fixed ring

Let $R$ be a nonzero commutative algebra over $\mathbb F_p$, where $p$ is prime. On $R[X_1,\ldots,X_n]$ let the $i$th generator of $G=(\mathbb Z/p)^n$ translate $X_i$ by $a_i\in R$ and fix the other variables. Put

$$
Z_i=X_i^p-a_i^{p-1}X_i,\qquad B=R[Z_1,\ldots,Z_n],\qquad
I_S=\bigcap_{i\in S}\operatorname{Ann}_R(a_i),\qquad I_\varnothing=R.
$$

**Theorem 1.** The $Z_i$ are algebraically independent. As a $B$-module the invariant ring is

$$
R[X]^G=\bigoplus_{0\le e_i<p} I_{\operatorname{supp}(e)} B X^e.
$$

In particular, setting $n=1$, $a_1=1$, $p=3$ recovers $R[X^3-X]$, even over a nonreduced base.

**Proof.** The binomial identity in characteristic $p$ fixes each $Z_i$ under every generator. The products $Z^m X^e$ for $m_i\ge 0$ and $0\le e_i<p$ have distinct top monomials $X^{pm+e}$ with coefficient one, covering all monomials. Induction on total degree gives an $R$-basis and shows that expansion in this basis preserves the degree filtration.

Fix $i$ and write a polynomial as $\sum_{j=0}^{p-1} C_j X_i^j$ with $C_j$ in the ring generated over $R$ by $Z_i$ and the other $X_k$. If it is invariant and $j>0$ is the largest index present, the coefficient of $X_i^{j-1}$ in its translated difference is $j a_i C_j$. Thus $a_i C_j=0$ since $j$ is a unit. The entire term $C_j X_i^j$ is then fixed, so descending induction applies. Expanding each $C_j$ in the remaining basis variables gives the asserted annihilator condition coefficient by coefficient. Conversely these conditions kill every term of the translated differences. $\square$

## Exact obstruction to lifting

For a quotient $R\to R/J$, write bars for reduction, and put $A_S=(a_i\mid i\in S)$. The additive cokernel of the restriction on fixed rings is the following $\overline B$-module, with a polynomial module denoted by adjoining brackets.

$$
\operatorname{coker}\big(R[X]^G\to (R/J)[X]^G\big)
\cong
\bigoplus_{0\le e_i<p}
\left(\frac{(J:A_S)}{J+I_S}\right)[\overline Z_1,\ldots,\overline Z_n]\,\overline X^e,
\qquad S=\operatorname{supp}(e).
$$

Indeed the new coefficient ideal is $(J:A_S)/J$ since $rA_S\subseteq J$ is precisely the new annihilation condition. The old coefficients map onto $(J+I_S)/J$. Theorem 1 identifies the two bases under reduction. Every subset occurs as a support, so surjectivity is equivalent to $(J:A_S)=J+I_S$ for every $S$.

Whenever this restriction is surjective, the images of any algebra generators generate the new fixed ring. Indeed every invariant lifts, and reducing a polynomial expression for its lift gives the required expression downstairs.

## Sharp degree jump

**Theorem 2.** For $n\ge1$ the least uniform degree bound for algebra generators over $R$ is

$$
D(n,p)=\max\{p,n(p-1)\}.
$$

The bound holds for arbitrary $R$ with generating sets allowed to be infinite. A single family of finite coefficient rings attains it.

**Proof.** Theorem 1 gives generators $Z_i$ and $c X^e$ for $c\in I_{\operatorname{supp}(e)}$, proving the upper bound.

Start with $R=\mathbb F_p[t]$ and $a_i=t$ for every $i$. Before specialization the invariant ring is $B$. Now reduce modulo $t^2$ and write $u$ for the image of $t$. Every nonempty support has annihilator $(u)$, so every invariant has a unique expression

$$
F(Z)+u\sum_{e\ne0,\ 0\le e_i<p} F_e(Z) X^e
$$

where $F$ has coefficients in $\mathbb F_p[u]/(u^2)$ and the $F_e$ have coefficients in $\mathbb F_p$. Here $Z_i$ denotes the reduced polynomial. The second summands form a square-zero ideal. Reduction modulo $u$ maps onto $\mathbb F_p[X_1^p,\ldots,X_n^p]$, forcing degree at least $p$.

Let $b=(p-1,\ldots,p-1)$. By the degree filtration in Theorem 1, every invariant of degree below $n(p-1)$ has $F_b=0$. This vanishing persists under sums and products because multiplying two second summands gives zero and multiplication by $F(Z)$ preserves each exponent block. Hence such invariants cannot generate $u X^b$. This proves sharpness. $\square$

In fact the specialized ring requires exactly $p^n-1$ additional algebra generators over the image of the original fixed ring. The square-zero ideal is free of rank $p^n-1$ over $\mathbb F_p[Z]$. Its module generators suffice, and any algebra generators over the image must project to module generators by square-zero multiplication. Setting all $Z_i=0$ in this module gives the matching vector-space lower bound.
