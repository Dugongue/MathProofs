# Tensor powers with one returned auxiliary

Use the [sorted product overlap and moment law](InformationMoments.md). For fixed finite probability lists $p,q$ with distinct positive multisets, write $d$ for the first unequal raw information moment and $\Delta$ for its signed difference. Put

$$
 B_{n,N}=\max_{|\operatorname{supp}z|\le N}
 B_z(p^{\otimes n},q^{\otimes n}),\qquad L=\log N .
$$

**Theorem.** For any sequence of positive integers $n=n(N)$, as $N\to\infty$,

$$
 \frac{L^{2d}}{n^2}(1-B_{n,N})
 \longrightarrow\frac{\Delta^2}{8(d!)^2}J_d
$$

provided $n=o(L)$ for $d=1$, or $n=o(L^2)$ for $d\ge2$. Every asymptotically optimal single-pair auxiliary remains asymptotically optimal for the powers throughout this range. The same list works for every number of copies in the indicated asymptotic sense.

For example in the equal-entropy, unequal-variance case the least auxiliary size for loss at most $\epsilon$ obeys

$$
 \log N_{\min}(n,\epsilon)
 \sim \left(\frac{\Delta^2 J_2}{32}\right)^{1/4}\sqrt{n}\,\epsilon^{-1/4}
$$

as $\epsilon\downarrow0$, uniformly over positive integers $n$. Here $J_2$ has a [one-variable integral formula](SecondInformation.md). The result complements the fixed nonzero loss limits in [the staircase theorem](Staircase.md).

## Upper bound by successive substitutions

For two probability lists write $D$ for the Euclidean distance of their decreasingly sorted square roots with zero padding. Its square is twice the loss. It obeys the triangle inequality and cannot increase after tensoring by a common probability list. Indeed keep the same matching in each copy, which preserves squared distance in total, then optimize by sorting. Substituting the $n$ factors one at a time therefore gives

$$
 D(p^{\otimes n}\otimes z,q^{\otimes n}\otimes z)
 \le n D(p\otimes z,q\otimes z).
$$

The single-pair theorem gives the upper bound with the claimed constant.

## Centered tests for the lower bound

Let $X,Y$ be the information variables of $p,q$. Take $h=0$ for $d=1$ and the common mean for $d\ge2$. Then $X-h,Y-h$ agree in all moments below $d$ and have difference $\Delta$ at order $d$. Write $S_{n,k}$ for a sum of $k$ independent copies of $X-h$ and $n-1-k$ independent copies of $Y-h$, all independent of each other. Uniformly for $0\le k<n$,

$$
 \mathbb E |S_{n,k}|/L\longrightarrow 0.
$$

For $d=1$ use bounded summands and for $d\ge2$ use the variance. The same holds with one more summand.

Take arbitrary auxiliary lists and pass to a weak limit $\nu$ of the probability measures assigning mass $z_j$ at $-\log z_j/L$. As before $\nu$ is supported on $[0,1]$. For smooth compactly supported $\phi$ take the function

$$
 g(w)=w\phi((-\log w-nh)/L),\qquad g(0)=0 .
$$

Let $a_i,b_i$ be the two sorted product lists including the auxiliary. If $U$ is an independent variable with the scaled auxiliary log law, telescoping substitutions before sorting give

$$
 \sum_i(g(a_i)-g(b_i))
 =\frac{\Delta}{d!L^d}\sum_{k=0}^{n-1}
   \mathbb E\phi^{(d)}(U+S_{n,k}/L)+O(nL^{-d-1}).
$$

Indeed expand only in the one bounded summand being replaced, conditionally on the others. After division by $n/L^d$ the expression tends to $\Delta\int\phi^{(d)}d\nu/d!$.

The divided-difference argument of the moment law gives

$$
 \left|\sum_i(g(a_i)-g(b_i))\right|^2
 \le 2(1-B_z(p^{\otimes n},q^{\otimes n}))
       \left(4\int\phi^2\,d\nu+o(1)\right).
$$

In detail, divide each difference by $a_i-b_i$, using the derivative at equality and ignoring double zeros. The quotient differs by $O(1/L)$ from $\phi$ at the centered log of the larger entry, since the average log ratio to the larger entry over the intervening interval is at most one. Factor the difference of weights into the sum and difference of square roots and apply Cauchy–Schwarz. Bound the squared sum of roots by $2(a_i+b_i)$. Replacing the larger log argument by each weight's own centered log costs $O(1/L)$ in total by $v\log(w/v)\le w/e$ for $0<v\le w$. The two resulting probability laws both tend to $\nu$ by the centered sum estimate. None of these errors depends on the number of entries.

Use optimal lists on a subsequence attaining the lower limit. The dual characterization of $J_d$ now gives the matching lower bound. It also shows that every weak limit of asymptotically optimal auxiliary log laws minimizes the same energy as for one copy.

Finally, for $d=2$ choose $L$ a fixed factor above or below the asserted equivalent for $\log N_{\min}$, rounding $e^L$ to an integer. In both cases $n/L^2\to0$ along every sequence as $\epsilon\downarrow0$. The theorem places the corresponding losses on opposite sides of $\epsilon$. Monotonicity and letting the factors approach one prove the uniform assertion. $\square$
