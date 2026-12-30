# A quotient of low-support character spaces

Use the [trial bijections](Restriction.md) for the characteristic under consideration and work over a field extension containing a primitive $q$th root $\zeta$. The characters $E_a(t)=\zeta^{a\cdot t}$ for $a\in\mathbb F_q^s$ form a basis since $q$ is invertible. The weight of a function is the largest number of nonzero coordinates of an index in its character support, with weight zero for the zero function. Products have weight at most the sum of the weights.

## Local identifications

Put $D=\lfloor R/4\rfloor$. For indices of weight at most $D$ identify $a,a'$ when

$$
a-a'=M^\top w,\qquad |\operatorname{supp}w|\le R.
$$

Such a $w$ has weight at most $2D/3$ by expansion. Differences of two witnesses or sums in a two-step composition have weight at most $4D/3\le R$. Expansion thus gives uniqueness, and addition gives transitivity. Form the vector-space quotient by

$$
E_a=\zeta^{w\cdot b}E_{a'}.
$$

Within each class these scalars compose consistently by uniqueness. Each class gives one surviving dimension. In particular $1=E_0$ survives.

A function of weight at most $d\le D$ vanishing in this quotient is a sum of identifying binomials between indices of weight at most $d$. To see this choose one index in its support per class and collect the terms there. Consequently multiplying by a function of weight at most $D-d$ preserves vanishing. Each multiplying character shifts both ends with the same witness. This is a bounded multiplication property of a vector-space quotient. We do not require a quotient algebra.

The indicator of the satisfied equation at row $i$ is

$$
I_i=q^{-1}\sum_{\lambda\in\mathbb F_q}\zeta^{-\lambda b_i} E_{\lambda M_i},
$$

where $M_i$ is the row viewed as an index. It equals one in the quotient by witnesses supported on row $i$. Every restricted edge discrepancy $D_e(P_t)$ is identically zero or has weight at most seven and equals its product with $1-I_i$. Thus it vanishes in the quotient for sufficiently large $s$, when $14\le D$.

## Identities and inference

Suppose all ranks being charged are at most $L\ge1$, and put $d=\max(7,\lceil6\log_2 L\rceil)$. All charged functions after restriction have weight at most $d$. If $2d\le D$, every term $H_eD_e$ vanishes in the quotient, while one survives. This proves the first [lower bound](README.md).

For a derivation interpret a line $H=0$ by its left side and require the equation to hold on every bijection satisfying the premises of the rule. Linear combinations preserve vanishing. Multiplication of a vanishing line by a charged multiplier preserves it if $2d\le D$. After each inference use the actual weight of the resulting line, which is again at most $d$.

For a semantic step with premises $F_i=0$ for $1\le i\le a$ let $S_i$ be the set of nonzero values of $F_i$, of size at most $b_0$. Write $Z_i(z)=\prod_{c\in S_i}(1-z/c)$. Pointwise soundness of the consequence $H=0$ gives the identity

$$
H=H\left(1-\prod_{i=1}^a Z_i(F_i)\right)
$$

on all bijections, including those failing a premise. Every term on the expanded right contains a premise and at most $1+ab_0$ line factors. Start with a vanishing premise and multiply the other factors one at a time. If $(1+ab_0)d\le D$, all terms vanish. Hence no such derivation can end at one when $\max(2,1+ab_0)d\le D$. For fixed bounds on the rule, $D=\Omega(m)$ gives the stated exponential rank requirement.

## Real squares

For real functions use complex characters. On the quotient let $\Lambda$ extract the coefficient of $E_0$ in the class of zero, using $E_0$ as its representative and giving zero on the other classes. Thus $\Lambda(1)=1$. When $2d\le D$, the matrix on indices of weight at most $d$ with entries $\Lambda(\overline{E_a}E_{a'})$ is positive semidefinite.

Indeed its entry is zero between different classes and $\zeta^{w\cdot b}$ for $a'-a=M^\top w$ within a class. Relative to a fixed representative of weight at most $d$, the witnesses subtract by uniqueness. Each class therefore contributes a rank-one Hermitian Gram block. Thus $\Lambda(U^2)\ge0$ for real $U$ of weight at most $d$. In the identity with squares, applying $\Lambda$ gives a left side at least one and a right side zero. This proves the remaining claim.

The field is fixed throughout a single proof. The theorem does not bound a method that selects different characteristics on different branches or uses operations outside these rules.
