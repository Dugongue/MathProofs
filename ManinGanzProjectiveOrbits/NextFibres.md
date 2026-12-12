# Approaching a fibre by rational points

*Research draft. We use the [Burungale–Bhargava theorem](https://arxiv.org/abs/2612.08971) that the integers are Diophantine in the rationals. The final consequence about weak specialness also uses an announced Bombieri–Lang statement.*

## 1. A single family with everywhere locally soluble fibres

There exist a smooth projective geometrically integral variety $X/\mathbb Q$ with Zariski dense rational points, a morphism $h:X\to\mathbb P^1$ and a computable sequence of distinct rational numbers $t_e$ tending to zero with the following properties. Put $F_e=h^{-1}(t_e)$.

* Every $F_e$ is smooth, projective and geometrically integral. Every $F_e$ has points over $\mathbb R$ and every $\mathbb Q_p$. **None has a rational point.**
* For every $e$ there is a sequence of rational points of $X$ whose images tend to $t_e$ in every $\mathbb Q_p$ simultaneously.
* The set of $e$ for which $F_e(\mathbb R)$ meets the closure of $X(\mathbb Q)$ in $X(\mathbb R)$ is $\Pi^0_2$-complete. The same set is obtained by requiring simultaneous approximation at **all** places, including the real one.
* The closure of $h(X(\mathbb Q))$ in the real projective line is countable.

We test accumulation by rational points of the total space. No fibrewise approximation by rational points is possible. The positive instances give a point of $\prod_v F_e(\mathbb Q_v)$ in the closure of the diagonal $X(\mathbb Q)$ inside $\prod_v X(\mathbb Q_v)$. Indeed projectivity gives compactness and the countable product is metrizable, so one may take a convergent subsequence. The same observation applies if the real place is omitted.

This refines the obstruction to [Mazur's finiteness question about connected components](https://math.mit.edu/~poonen/papers/mazur.pdf) supplied by Diophantine definability. Here every connected subset of the real closure maps to a single point, and deciding which members of a particular sequence of smooth fibres the closure reaches has the complexity of infinitude of a computably enumerable set.

## 2. A countable set with separated scales

Let $A_e$ be the set of inputs accepted by program $e$, for $e\ge1$. Infinitude of $A_e$ is $\Pi^0_2$-complete. It says that for every bound some finite run accepts a larger input. Conversely, for any decidable predicate $R$, a program can accept $n$ upon finding witnesses to $\exists t\,R(i,j,t)$ for all $j\le n$. Infinitely many acceptances are equivalent to the universal assertion over $j$.

We construct positive rational numbers
$$
 a_e,\quad c_e,\quad b_{e,n},\quad d_{e,n}\qquad(e,n\ge1).
$$
List these symbols effectively in order of weight $e$ for the first two and $e+n$ for the others, with fixed tie breaking. Write $r_i$ for the rational assigned to symbol number $i$ starting at one, and $D_i$ for the least common multiple of the first $i$ denominators, with $D_0=1$. Choose successively
$$
 0<r_i<2^{-i^2}/D_{i-1}.
$$
Require in addition for each prime $p\le n$
$$
 b_{e,n}\in p^n\mathbb Z_p,\qquad
 c_e+d_{e,n}\in p^n\mathbb Z_p .
$$
The second condition is imposed when choosing $d_{e,n}$, after $c_e$ is known. These choices are effective by weak approximation in $\mathbb Q$, or by enumerating rationals in the indicated real interval satisfying the finitely many valuation tests.

**Separation.** Given any fixed constant $B$, if a finite sum $\sum_i m_i r_i$ vanishes, with integer coefficients $|m_i|\le B(i+1)$, then all coefficients beyond an index depending only on $B$ vanish. Indeed, for every sufficiently large cut $l$, the tail has absolute value at most
$$
 D_l^{-1}\sum_{i>l}B(i+1)2^{-i^2}<D_l^{-1}.
$$
The partial sum is an integral multiple of $1/D_l$, so both sums vanish. Subtract the conclusions for consecutive cuts.

Define a computably enumerable set $S\subset\mathbb Q$ by the two rows below, for each $e,n\ge1$ and $1\le j\le e$.

| Value included | Condition |
| --- | --- |
| $j(a_e+b_{e,n})$ | At least $n$ distinct inputs accepted by program $e$ |
| $j(a_e+c_e+d_{e,n})$ | Always |

Its real closure is compact and countable. The only additional possible points are $0$, the values $j(a_e+c_e)$, and $ja_e$ for those $e$ with $A_e$ infinite. Indeed unbounded $e$ gives a subsequence tending to zero, and at fixed $e,j$ one only needs to take $n$ to infinity in one of the two rows. The second row gives approximation to $ja_e$ at all finite places for every $e$. Its extra real term $jc_e$ keeps this row from producing the same real limit.

## 3. A smooth integral total space

We use the dense pieces argument of [the companion paper, §2](NextArithmetic.md). It applies verbatim to a computably enumerable set of rationals by representing the output as a numerator and nonzero denominator and recording their ratio. In detail, use Davis–Putnam–Robinson–Matiyasevich and Burungale–Bhargava on those integer pairs, impose the denominator inverse, compactify the graph and apply [Poonen, Theorem 1.3](https://ems.press/content/serial-article-files/31670#page=2) to retain precisely the rational values of the open graph. Resolve components of the Zariski closure of the rational points and repeat on the discarded lower-dimensional strata. This gives finitely many smooth projective geometrically integral $Y_i$ with dense rational points and nonconstant morphisms $f_i:Y_i\to\mathbb P^1$ whose rational images lie in $S$ and together miss only finitely many values of $S$.

Let $k\ge1$ be the number of pieces and $L$ the least common multiple of $1,\ldots,k$. On the product of $2L$ copies of each $Y_i$ take
$$
 h=\sum_{i=1}^k\sum_{l=1}^L \big(f_i(x_{il})-f_i(y_{il})\big).
$$
Resolve the graph to get $X$ and a morphism $h$, unchanged on the smooth open where all arguments have finite image. This open contains every rational point of the product. Every rational point upstairs maps back to it. The rational image is therefore exactly the displayed set of sums, and rational points on $X$ are dense. The real closure of this image lies in a finite sum of copies of the compact countable set $\overline S$ and its negative, hence is countable.

**Why the general fibre is geometrically integral.** Work over an algebraic closure. In the [Stein factorization](https://stacks.math.columbia.edu/tag/03GX) write $h$ as a morphism with connected fibres followed by a finite map $\lambda:C\to\mathbb P^1$ of a smooth connected projective curve. Vary a single positive coordinate while fixing the others at finite values. On this slice the map $f_i+c$ factors rationally through $\lambda$. The constant $c$ can vary through a dense open of the affine line because an independent negative coordinate varies.

To see that $\lambda$ has no finite branch value, restrict the varying coordinate to a fixed smooth projective curve on which $f_i$ is nonconstant, obtained by general ample sections or using $Y_i$ itself in dimension one. The lift to $C$ exists on the finite-value open by the graph construction and extends over the curve by properness. It is surjective. Thus any finite branch value of $\lambda$ would be a branch value of every translate of this fixed curve map for the indicated $c$, which is impossible. By Riemann–Hurwitz a connected cover in characteristic zero branched at most at infinity has degree one. Generic smoothness and connectedness now give smooth geometrically integral fibres away from finitely many parameters.

## 4. Which fibres are approached?

Set $t_e=L a_e$. We work with all sufficiently large $e$, then discard a fixed initial segment and renumber. This preserves completeness since finitely many answers can be included as constants and the tail has both positive and negative instances. All geometric choices, $k,L$ and the initial cutoff are fixed. We assert existence of a computable sequence on one model, with no uniform algorithm to extract rationally dense components. The $a_e$ are strictly decreasing to zero by construction.

Every row value at a sufficiently large $e$ is represented on at least one piece. Indeed they are positive and tend to zero uniformly in $j,n$ as $e$ increases, whereas the finite omitted set is bounded away from zero. For any such row, write $w$ for the expression multiplied by $j$. Among $w,2w,\ldots,(k+1)w$ two are represented on the same piece since $e\ge k+1$. The difference is $qw$ with $1\le q\le k$. Using $L/q$ independent copies of that difference and equal terms elsewhere gives $Lw\in h(X(\mathbb Q))$.

For the second row let $n$ tend to infinity. We obtain convergence to $t_e$ at every finite place by the imposed congruences. For the first row, if $A_e$ is infinite, we obtain convergence at every place **including** the real one. All $F_e$ for sufficiently large $e$ have real points independently of these limits. Choose on the first piece a rational point with finite value and nonzero differential of $f_1$, possible by density and characteristic zero. A difference of two copies near this point realizes a real neighborhood of zero by the submersion theorem, with all other differences zero. The geometric assertion of §3 applies after omitting finitely many more $e$.

It remains to exclude false limits. Any real limit of images is a signed sum of $2kL$ elements of $\overline S$, by compactness. Write this sum equal to $L a_e$ and expand using §2. Each coefficient at symbol $r_i$ is bounded by $B(i+1)$ for a constant $B$ independent of $e$, since the multiplier $j$ in a row of index $e'$ is at most $e'$ and the list includes all earlier weights. The separation argument forces exact coefficient equality at $a_e,c_e$ and **all** $b_{e,n},d_{e,n}$ for large $e$.

The net contribution of second-row terms of index $e$, including their fixed-index limits, to the $a_e$ coefficient equals their contribution to $c_e$, hence is zero. For each finite $n$, the net contribution of first-row terms of index $(e,n)$ to $a_e$ equals their contribution to $b_{e,n}$, also zero. Thus the required coefficient $L$ can only come from first-row limit values $ja_e$. These require $A_e$ infinite. In a sum of actual rational images there are no such limit terms, so even when $A_e$ is infinite the value $t_e$ is never attained. This proves all assertions of §1.

## 5. Keeping only the real connected component

In fact the approximation at the finite places can always be combined with a real point of $F_e$ **in the same real connected component as the limiting real point of the sequence**. To see this, take $L+1$ copies of each difference instead of $L$ in §3, leaving the factor $L$ in the targets unchanged. All arguments work with the larger fixed bound on the number of terms. Keep one spare pair on the first piece at the regular rational point used above.

For the second-row sequence, pass to a convergent subsequence in the product of all local spaces. The real image at the limit is $L(a_e+c_e)$, so moving one spare variable along a short real path corrects the image by $-Lc_e$ for large $e$. To justify this even if other coordinates reach the boundary of the graph, first resolve the sum on the non-spare factors, then add the spare terms and resolve again. At the limit the first resolved sum is finite and both spare terms are finite. The last resolution is an isomorphism on this open, so the stated path exists there. The allowable size of the correction is uniform because the spare pair and its real neighborhood are fixed. The geometric integrality proof still applies by varying the spare coordinate.

Thus for this choice of model every selected fibre meets the closure of the rational points of the total space after replacing $X(\mathbb R)$ by its set of connected components. Restoring the actual real coordinate gives the complete infinitude test. This concerns the ambient closure, and asserts nothing about the intrinsic Brauer group of $F_e$.

Finally, taking part (a) of the announced Alpöge and collaborator Bombieri–Lang statement as true, the dense rational points imply that $X$ is geometrically weakly special by [the argument in §5 of the companion paper](NextArithmetic.md). This further conclusion is conditional on the announcement. It plays no role in the construction or the complexity assertions.
