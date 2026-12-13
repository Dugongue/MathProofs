# Simultaneous local approximation by quadratic realizations

## Statement

Let $X$ be the exact point–line realization space of a **connected** subcubic Levi graph over $\mathbb Q$. Additional open restrictions defined over $\mathbb Q$ are allowed. Fix a $\mathbb Q$-irreducible component $Y$ of the reduction. For finitely many distinct places $v$ of $\mathbb Q$, prescribe a neighbourhood of a smooth $\mathbb Q_v$-point of $Y$ at each place. The neighbourhoods are taken in the usual local topologies. One may also require the global point to lie in any given dense open of $Y$.

**Theorem.** There are a field $E/\mathbb Q$ of degree at most two, embeddings $E\hookrightarrow\mathbb Q_v$ at every prescribed place, and a single realization over $E$ landing in all the neighbourhoods under these embeddings. More precisely one of the following alternatives applies, determined by a generic chart for $Y$.

* Rational witnesses suffice.
* A single fixed quadratic field suffices. On a dense open it is the smallest possible field of definition over $\mathbb Q$.
* Quadratic witness fields can be chosen successively linearly disjoint from the compositum of all earlier ones and any prescribed finite extension.

In particular, real algebraic realizations of degree at most two are dense at every smooth real point of the reduced realization space. This includes simultaneous preservation of strict sign conditions on finitely many determinants in fixed local coordinates. The result gives neither density of rational points in general nor a conclusion at real points isolated from the smooth real branches.

For context, [E. Sink, Line configurations and K3 surfaces](https://arxiv.org/abs/2312.07542) studies rational density for $10_3$ configurations. The version 2 correction withdraws the analytic density claim for $L_X$. The present statement allows quadratic fields, arbitrary connected subcubic graphs and several local topologies at once.

## Reduction to one square root

Use the induced-cycle dominance theorem of *Quadratic witnesses for subcubic point–line configurations*, based on the cycle charts in [B. Roy, §§10–12](https://arxiv.org/abs/2612.08355). A geometric component of $Y$ dominates a rational outside base for some cycle in the finite list, unless the free construction already applies. The projection is defined over $\mathbb Q$, so $Y$ itself dominates the same base. If the return on that base is generically scalar, the entire generic fibre is a nonempty open in a projective line. The unique dominating component is rational. Otherwise the generic fibre is an open in a binary quadratic zero scheme. The reduced generic point of $Y$ therefore gives a field extension of degree one or two of a rational function field over $\mathbb Q$. The noncubic case is rational by the free construction.

In the rational case the assertion follows directly by weak approximation on affine space. In the remaining case a dense open of $Y$ is isomorphic to an open of

$$
z^2=D(t_1,\ldots,t_m), \qquad D\ne0,
$$

where $D$ is a nonzero rational constant times a squarefree integral polynomial. This follows by clearing denominators and discarding square factors in the function field. Shrink the chart to lie in the designated global open.

At every prescribed place one can move the local target slightly into this chart. Indeed a proper closed subset of an irreducible variety has smaller dimension, as it still does after extending scalars to the local field. It cannot contain an open ball of the smooth local manifold, by local étale coordinates and the inverse function theorem. At a local chart point the derivative $2z$ is nonzero. Hence on some local open ball of base parameters a continuous choice of square root gives points in the requested neighbourhood. This also follows from Hensel's lemma at the finite places, including the place over two after taking a sufficiently small ball.

One technical convenience is to ensure both choices of sign avoid all discarded closed sets. On the square-root model with $D$ inverted the projection is finite. The image of the discarded proper closed subset is closed of smaller dimension. Restricting the base to its complement therefore achieves this without affecting the preceding local argument.

If $D$ is constant, it is a nonsquare in $\mathbb Q$. Weak approximation on the base supplies a rational parameter meeting all local conditions. The field $E=\mathbb Q(\sqrt D)$ has the required embeddings by the local root choices. The coordinate $z$ on the chart shows that every field of realization there contains a square root of $D$.

## Forcing a new quadratic field

Now suppose $D$ is nonconstant. Given a finite extension $M/\mathbb Q$, we find a fresh rational prime $p$ outside the prescribed places, unramified in $M$, and a rational base parameter satisfying every local condition and

$$
v_p(D(t))=1.
$$

Choose a variable in which the squarefree polynomial has positive degree. Over the rational function field in the other variables it is separable after ignoring factors constant in the chosen variable. Specialize the other variables to integers avoiding the vanishing of the leading coefficient and discriminant. After clearing a constant denominator we obtain a nonconstant squarefree $h(T)\in\mathbb Z[T]$.

Infinitely many primes divide nonzero values of $h$. Indeed if the primes were confined to a finite set with product $P$, choose $a$ with $c=h(a)\ne0$. The nonconstant integral polynomial $h(a+cPT)/c$ is congruent to $1$ modulo every prime in the set. A value of absolute size greater than one gives a contradiction. Omit the finitely many primes meeting the denominators, leading coefficient, discriminant, ramification in $M$ or prescribed places. For a remaining prime with $p\mid h(b)$ the derivative $h'(b)$ is nonzero modulo $p$. Choosing $b+kp$ with a suitable integer $k$ makes the valuation exactly one. Thus there is a nonempty $p$-adic base open with $v_p(D)=1$.

Apply weak approximation to this new condition and all previously specified local balls, staying in the dense base open. The resulting rational $t$ makes $E=\mathbb Q(\sqrt{D(t)})$ quadratic and ramified at $p$. Consequently $E$ is not a subfield of $M$ and is linearly disjoint from it. Each prescribed local root determines an embedding carrying the global realization into the chosen neighbourhood. Iterating with $M$ enlarged by the previous fields proves the assertion.
