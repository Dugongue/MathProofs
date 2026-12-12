# Exact algebraic dimension of entropy values and all their derivatives

On the [rank-two pure-state curve](../TensorMethodsR13/Entropy.md), select any finite set $I$ of distinct pairs $(D,\alpha)$ of unordered cuts and finite positive real Rényi orders, including order one if desired. Set

$$
r_D=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}
\big(\{1\}\cup\{\alpha:(D,\alpha)\in I\}\big)-1,
\quad r=\sum_D r_D,\quad h=\#\{D:(D,1)\in I\}.
$$

The following are transcendence degrees of fields of functions over $\mathbb C(t)$.

| Functions adjoined for all selected coordinates | Transcendence degree |
|---|---:|
| Values only | $|I|$ |
| First derivatives only | $r+h$ |
| All positive derivatives | $r+h$ |
| Values and first derivatives | $|I|+r+1_{h>0}$ |
| Values and every derivative | $|I|+r+1_{h>0}$ |

For example, taking orders $1,2,\sqrt2,2\sqrt2$ on each of $s$ cuts gives $4s$ independent values as functions. Their derivatives add exactly $s+1$ algebraically independent functions. The rank counts are assertions about analytic germs, independently of any conjecture about single numerical evaluations.

## First derivatives recover two kinds of coordinates

Use $u=t/(1+2ct+t^2)$ as in the cited construction. Changing from $t$ to $u$ preserves all ranks in the table by triangular chain rules and algebraic base extension. Work over an algebraic extension containing the required eigenvalues and rational powers. Put

$$
\delta_D=\sqrt{1-4Du^2},\quad
L_D=\log\frac{1-\delta_D}{2\sqrt D\,u},\quad
Z_{D,\alpha}=\exp(2\alpha L_D).
$$

The positive eigenvalues are $\sqrt D\,u\,e^{\mp L_D}$ and $L'_D=1/(u\delta_D)$. Differentiation gives

$$
H_{D,1}=-\log(\sqrt D\,u)+\delta_D L_D,\qquad
H'_{D,1}=\delta'_D L_D,
$$

$$
H'_{D,\alpha}=\frac{\alpha}{1-\alpha}
\left(\frac1u+L'_D\,\frac{Z_{D,\alpha}-1}{Z_{D,\alpha}+1}\right)
\quad(\alpha\ne1).
$$

Thus over the algebraic base the derivative coordinates recover $L_D$ for the $h$ indicated cuts and the corresponding $Z_{D,\alpha}$ for nonunit orders. This field is closed under differentiation since $Z'_{D,\alpha}=2\alpha L'_D Z_{D,\alpha}$. For each cut choose a basis of the selected orders modulo $\mathbb Q$ from among those orders. All other $Z$ at that cut are algebraic over the chosen ones by clearing rational exponents and using that $e^{L_D}$ is algebraic.

## Why no further dependencies occur

The [rational-order proof](../TensorMethodsR13/Entropy.md) gives joint algebraic independence of $\log u$, all $L_D$, and the rational-order entropies with $\alpha\ne1$. Indeed its independent coordinates include $\log u$ and $\log y_D=L_D/M$, and each such entropy adds a separate logarithm of an algebraic function.

The $r$ chosen exponentials $Z$ remain algebraically independent over this logarithmic field and the algebraic base. To see this, take a finite polynomial relation, collect its different $Z$-monomials, and clear coefficient denominators. Use the [independent translation circuits](../TensorMethodsR14/Entropy.md) sending $L_D$ to $L_D+4\pi i$ separately. Take a common positive power of these circuits so that all finitely many algebraic branches in the relation return unchanged. Every logarithm of an algebraic function involved then gains an additive constant.

Distinct $Z$-monomials have different multiplicative characters on this translation lattice. In a cut where their exponent vectors differ, the weighted difference of the chosen orders is irrational by the basis choice modulo $\mathbb Q$. For the finitely many pairs choose an integer combination of circuits separating all characters at once. Explicitly, for a given pair the set of integer combinations making the multipliers equal lies in a proper rational hyperplane: project the sum of the weighted differences to $\mathbb R/\mathbb Q$ and take a nonzero rational coordinate on their finite-dimensional span. Finitely many proper hyperplanes cannot cover the integer lattice.

Repeating that combination $j$ times produces a relation $\sum_i P_i(j)\rho_i^j=0$ as germs, with polynomial $P_i$ and distinct nonzero complex multipliers $\rho_i$. Such sequences are independent over polynomial coefficients: for a chosen term apply the forward shift minus each other multiplier, each repeated more than the corresponding polynomial degree. This kills the other terms and preserves a nonzero leading coefficient of the chosen polynomial if it was nonzero. Thus every original coefficient vanishes.

Finally the [nonrational-order theorem](../TensorMethodsR14/Entropy.md) gives independence of all remaining entropy values over a field already containing the logarithms and exponentials just considered. This proves the derivative-only count. When the values are also included, the $h$ order-one values together with the corresponding $L_D$ recover just one additional coordinate $\log u$ if $h>0$. The formulas now give the remaining counts.

**Context.** The question is motivated by [functional transcendence and differential fields](https://personalpages.manchester.ac.uk/staff/Marcus.Tressl/papers/ModelTheoryOfDifferentialFields.pdf#page=19). Here explicit continuation and elementary difference operators suffice. The result does not classify rank for every possible selection of isolated higher derivatives. Priority is unverified.
