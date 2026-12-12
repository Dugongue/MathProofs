# At width two, inverting one prime can force doubly exponential bit length

**Theorem.** Over $\mathbb Z[1/2]$ and over $\mathbb Z[(1+\sqrt5)/2]$ there are feasible binary partial matrices with a prescribed two-rowed identity block, $O(n)$ rows, columns and prescribed entries, for which every rank-two completion has an entry requiring at least

$$2^{2^n}$$

bits in ordinary expanded coordinates. Use a reduced numerator and denominator in the first ring and the integral basis in the second. The same lower bound applies to a coordinate of every anchor-normalized factorization.

This contrasts with polynomial bit witnesses over [the integers](../TensorMethodsR11/Branches.md) and [imaginary quadratic orders](../TensorMethodsR14/Branches.md). The mechanism gives a polynomial-time reduction of systems over $\mathbb Z$ with addition, constants and divisibility to width-two feasibility. No order predicate is assumed. Large explicit witnesses alone give no lower bound on the complexity of deciding feasibility.

## Reading arithmetic on units

Normalize the prescribed identity block as in the [unit construction](../TensorMethodsR14/Fields.md). Every row or column coordinate then appears as an actual matrix entry. The argument uses just the unit gadgets, so it does not require a field. Register a unit $x$ by a row $(x,1)$ and column $(x^{-1},0)^\top$ with prescribed product one. Using $(1,-1)^\top$ forced by the fixed row $(1,1)$ and first coordinate one, form $(x,x)$ and then $(0,x^{-1})^\top$. The two inverse columns allow assembling any row from registered units. For $xy=z$ force a column $(1,-y^{-1})^\top$ by pairing it to zero with $(1,y)$, then pair to zero with $(x,z)$. For $x+y=z$ when all three are units, pair $(x,y)$ to one with $(z^{-1},z^{-1})^\top$, constructed using $(z,0),(0,z)$. Use fresh copies to avoid prescription conflicts.

Here is an additional operation. For units $u,v$ assemble rows $(u/v,1)$ and $(1,v)$ and require a common column $(a,b)^\top$ pairing to one with both. These equations reduce to

$$(u-1)a=v-1,\qquad b=1-(u/v)a.$$

Thus they impose exactly $(u-1)\mid(v-1)$ in the ring, including the case $u=1$. The new column may have nonunit entries.

## Exponent divisibility

In the dyadic ring set $E=4$, using two additions of units starting with one. In the golden-ratio ring choose a unit $g$ satisfying $g^2=g+1$, and set $E=g^2$. Either choice of root works. In both cases the squares of units are exactly $\{E^x:x\in\mathbb Z\}$. For the first ring this follows from unique factorization in $\mathbb Z$. For the second use the [fundamental unit of $\mathbb Q(\sqrt5)$](https://www.dpmms.cam.ac.uk/~ajs1005/nf2d/number_fields_notes.pdf#page=24). The other root is the negative inverse.

For all integers $x,y$,

$$(E^x-1)\mid(E^y-1)\quad\Longleftrightarrow\quad x\mid y.$$

Negative indices change these elements only by units, and zero is immediate. For positive $x$ reduce $y$ modulo $x$. If the remainder is $0<r<x$, divisibility would require $E^x-1$ to divide $E^r-1$. In the dyadic ring both are odd integers, so this is impossible. In the quadratic ring the absolute norms are $E^j+E^{-j}-2$, strictly increasing with the positive index $j$, also impossible. The forward construction for multiples is the geometric sum.

Encode each integer $x$ as a registered square $E^x$. Exponent addition is unit multiplication, and divisibility now has the two-row test. Constants use repeated doubling and negation, the latter by taking the inverse. This realizes simultaneous equalities and divisibilities of integer linear expressions, with binary constants. The divisibility operation here is on **exponents**. It differs from an [addition and divisibility language on the whole ring](https://arxiv.org/abs/2611.05687).

## Forcing growth without inequalities

Require $x_0=7$ and impose

$$x_i=7+16t_i\quad(0\le i\le n),\qquad
x_i\mid x_{i+1},\quad x_i+2\mid x_{i+1}\quad(0\le i<n).$$

All $x_i$ are odd and have absolute value at least seven. The two divisors are coprime, so

$$|x_{i+1}|\ge |x_i||x_i+2|\ge |x_i|^2/2.$$

A next term always exists because the product of the divisors is invertible modulo 16. Therefore $|x_n|\ge2(7/2)^{2^n}$. There is no need to compute these large numbers to write the instance.

The registered $E^{x_n}$ occurs next to an anchor. In the first case its numerator or denominator has $2|x_n|+1$ bits. In the quadratic case a conjugate has size $\varphi^{2|x_n|}$ with $\varphi=(1+\sqrt5)/2$. For $A+B\varphi$ the larger conjugate modulus is at most $(1+\varphi)\max(|A|,|B|)$. This yields the claimed lower bound in both cases.

The construction is linear in the number of stages under the count of prescribed pairs. It permits compact symbolic expressions, so this is specifically a bound on expanded entries. The decidability of unrestricted width-two feasibility over these rings does not follow from this reduction. Priority is unverified.
