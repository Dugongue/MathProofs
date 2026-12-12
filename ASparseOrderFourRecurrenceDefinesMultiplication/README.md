# One sparse order-four recurrence defines multiplication by positive existential formulas

**Unconditional written theorem.** For every integer $q\ge5$, set
$$
f(n)=n^2+q^n,\qquad S=\{f(n)\mid n\ge0\}.
$$
In $(\mathbb Z,+,0,1,S)$ the nonnegative integers and their multiplication graph are positive existentially definable. Indeed conjunctions of additive equations and positive membership tests suffice, with auxiliary variables. The positive existential theory is computably enumerable complete, even for a fixed formula with one integer input. The unary predicate is the range of a linear recurrence of order four with characteristic polynomial $(X-1)^3(X-q)$ and has only $O(\log N)$ members up to $N$.

The [linear drift construction](../OneOrderFourRecurrenceMakesAdditionUndecidable/) interprets two power predicates. Here two overlapping equations recover a square graph. No bound for a general recurrence zero problem or a unit equation is needed.

## Recognizing consecutive terms without order

For five elements $x_0,\ldots,x_4$ of $S$ impose, for $j=0,1$,
$$
x_{j+3}-(q+2)x_{j+2}+(2q+1)x_{j+1}-qx_j=2(1-q). \tag{1}
$$
Consecutive terms satisfy this by applying $(X-1)^2(X-q)$ to the sequence, where $X$ shifts the index. We prove the converse.

First consider nonnegative numbers $y_i$, each zero or a power of $q$ with nonnegative integer exponent, satisfying the homogeneous equations. In each window write its entries as $a,b,c,d$. Equality of the two sums of four powers implies equality of multisets
$$
\{d,qb,qb,b\}=\{qc,c,c,qa\}.
$$
Indeed there are no carries since $q\ge5$, and zero entries are recovered from the common list length. If $qb\ne c$, both copies of $qb$ must match $qc,qa$, giving $a=b=c$ and then $d=c$. If $qb=c$, cancellation gives $\{d,b\}=\{qc,qa\}$. This is a geometric window or else $b=qc$, forcing $b=c=0$ and $d=qa$.

A nonzero exceptional window $(a,0,0,qa)$ cannot be continued or preceded by a compatible window of any of the three types. Constant and geometric windows can overlap on three entries only when both are zero if their types differ. Thus every nonzero homogeneous five-tuple is constant or geometric with ratio $q$, and has no zero entries.

Now put $x_i=f(n_i)$ and $M=\max n_i$. Suppose $M\ge15$. Order the five indices decreasingly and keep the initial cluster up to the first gap of at least three, keeping everything if there is no such gap. The least retained index $m$ satisfies $m\ge M-8$. Put $y_i=q^{n_i}$ at the retained positions and zero elsewhere. Each homogeneous left side on $y$ is an integer multiple of $q^m$. By (1) its absolute value is at most
$$
(4q+4)q^{m-3}+(4q+4)M^2+2(q-1)<q^m.
$$
For the strict inequality divide by $q^m$ and bound the two contributions by $(4q+4)/q^3$ and $((4q+4)M^2+2q)/q^{M-8}$. Both are largest at $q=5,M=15$ on the stated range, and their sum there is below one. Thus both left sides vanish. By the classification nothing was discarded. A constant tuple cannot satisfy (1), so the indices are consecutive in the displayed order.

## Finite verification uniform in the base

When $M\le14$, moving everything in either equation to the left gives an integer polynomial in $q$ with every coefficient of absolute value below 1296. Indeed the square terms in either coefficient contribute at most $4\cdot14^2$, the right side contributes at most two and the exponential terms at most eight. If $q>1296$ is a root, reduction modulo $q$ and repeated division show that every coefficient is zero. Such a solution also works at 1296.

Here is the complete finite check. The strictly increasing sequence allows the last two indices to be looked up.

~~~python
from itertools import product
for q in range(5, 1297):
    f = [n*n + q**n for n in range(15)]
    idx = {x: i for i, x in enumerate(f)}
    for a, b, c in product(range(15), repeat=3):
        d = idx.get((q+2)*f[c] - (2*q+1)*f[b] + q*f[a] + 2*(1-q))
        if d is None:
            continue
        e = idx.get((q+2)*f[d] - (2*q+1)*f[c] + q*f[b] + 2*(1-q))
        if e is not None:
            assert (b,c,d,e) == (a+1,a+2,a+3,a+4)
~~~

## Recovering arithmetic

With (1) and the five membership tests impose
$$
x_2-(q+1)x_1+qx_0=2(1-q)n+3-q,\qquad
x_1-qx_0=(1-q)z+2n+1.
$$
By substitution these hold exactly for $n$ the initial index and $z=n^2$. The nonzero fixed coefficients give uniqueness in the additive integers. All negative terms can be moved across the equality. This defines the square graph, including zero, and projection defines the nonnegative cone. Use squares of $a,b,a+b$ and the identity $(a+b)^2=a^2+b^2+2ab$ to define multiplication for nonnegative arguments. Constrain the inputs to the cone by the same square tests.

Now use [MRDP](https://www.logicmatters.net/resources/pdfs/MRDP.pdf) for a fixed complete computably enumerable set. The matching upper bound is witness enumeration since membership in $S$ is decidable by strict growth. This establishes the stated fixed-formula result.
