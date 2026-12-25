# Reading a family through a zero-error channel

We give a sufficient condition for the sharp entropy law in terms of distinguishing rows with the same visible coordinates. Its constant can be a nonintegral Shannon capacity. The graph calculation below uses the Petersen graph together with its complement. All needed bounds are proved here.

Let $S$ be a finite family of $m\ge2$ distinct sets. Choose $k$ distinct ground elements as markers. For $I\subseteq[k]$, write $S_I$ for the rows with precisely those markers. Suppose rows in $S_I$ are assigned words on the positions $i\in I$, using alphabet $V(G_i)$ on position $i$. Any two distinct rows in this fiber must have some position with distinct nonadjacent letters. The assignment may depend on the entire row and on $I$. In particular the empty pattern has at most one row.

Assume the largest such code for each pattern $I$ has at most $\prod_{i\in I}t_i$ words, with real $t_i\ge1$. No rounding up is required. For one common graph one can always take all $t_i=\Theta(G)$ by the definition of multiplicative Shannon capacity as the supremum of the $n$th roots of the largest length-$n$ code sizes.

**Theorem.** If
$$
m\ge 2^k\prod_{i=1}^k\sqrt{t_i},
$$
every law on $S$ with maximum element frequency at most $p\le1/2$ satisfies $H(X)\le h(p)\log_2 m$. Thus the frequent-element conclusion holds for a union-closed family meeting this test. The entropy proof itself needs no closure assumption.

**Proof.** Put $L=\ln2$, let $P$ be the distribution of the marker pattern and write $p_i$ for the marker frequencies. The exact loss from the upper bound $kh(p)+p\sum_i\ln t_i$ is, for $0<p\le1/2$,

$$
\begin{aligned}
&D(P\|\operatorname{Ber}(p)^{\otimes k})
+\sum_i(p-p_i)\left(\ln((1-p)/p)+\ln t_i\right)\\
&\qquad+\mathbb E_{I\sim P}\left[
\ln\frac{\prod_{i\in I}t_i}{|S_I|}
+D(\mathcal L(X\mid I)\|\operatorname{Unif}(S_I))\right].
\end{aligned}
$$

Expand the two relative entropies and use the entropy chain rule. Every term is nonnegative. Since $p\le h(p)/(2L)$ by concavity, the size assumption gives the result. At zero the law is deterministic. If the entropy deficit from $h(p)\log_2 m$ is $\Delta$, the two divergence terms also show by the chain rule and Pinsker that the actual row can be coupled with the following decoder with disagreement probability at most $\sqrt{\Delta/2}$. Draw independent marker bits of bias $p$, then draw uniformly in the indicated fiber, returning a failure symbol for an empty fiber. Here disagreement includes failure.

### A joint version with overlapping increasing activation rules

The same reasoning combines with the transport inequality (2) of [the conditional alphabet proof](Transport.md). Let all choices from disjoint input families satisfying the sharp law and containing the empty row be available. Let $I$ denote the nonempty indicators as in that proof and $b$ the sum of the input log sizes in bits. A row reveals its inputs. For each fixed input tuple require the remaining choices to be distinguishable by a code using the positions enabled by increasing events $G_j(I)$, with code size bounded by the product of $t_j$ over enabled positions. Suppose each position actually used by a row requires a designated marker on that row, and within each input fiber the **pattern of used positions is fixed**. Assume that pattern is exactly the enabled set. If the row family is union-closed and
$$
\ln m\ge bL+\ln\mathbb E_{\mu_{1/2}}\exp\left(\sum_j \ln t_j\,\mathbf1_{G_j}\right),
$$
where $\mu_{1/2}$ is the indicator law under uniform independent inputs, then the sharp law follows. In fact counting fibers gives the reverse size inequality, so this version requires saturation. There is a more flexible sufficient test. Suppose every $G_j$ has probability at most $p$ under the law in question, as follows from the marker requirement. For $1/4\le p<1/2$ set
$$
\alpha=h(p)/L,\quad \kappa=\ln(1/p)/L,\quad
\lambda(p)=\frac{1+(\kappa-1)p}{\alpha\kappa}.
$$
Then it suffices that the same size inequality hold with each $\ln t_j$ replaced by $\lambda(p)\ln t_j$. Indeed $s\le\alpha\lambda(p)\phi_p(s)$ for $0\le s\le p$. Apply the input entropy bound in Section 4 of [Transport](Transport.md) and its inequality (2) with these reduced prices. This gives $H(X)\le\alpha\ln m$. The reduced test at a specified cap only implies the conclusion there. At $p=1/2$ the trivial cardinality estimate suffices.

## An exact rational price

Let $P_5$ be the Petersen graph on the ten pairs from a five-element set, adjacent when disjoint. Put $G=P_5\sqcup\overline{P_5}$ with no edges between components. We prove $\Theta(G)=13/2$.

In an orthogonal representation, unit vectors for distinguishable letters are orthogonal. A common unit vector having squared inner product at least $1/t$ with every letter gives the upper bound $t$ by Bessel's inequality. Tensor products multiply these bounds, since distinguishable words have at least one orthogonal factor. This is the [orthogonal representation method of Lovász](https://doi.org/10.1109/TIT.1979.1055985).

For $P_5$ let $A$ be its adjacency matrix. It has row sum three and $A^2=2I-A+J$, where $J$ is all ones, by counting common neighbors. Hence on the orthogonal complement of the constants the eigenvalues are among $1,-2$. The positive semidefinite matrix $I+A/2$ is a Gram matrix of unit vectors as required. Its row sum $5/2$ gives squared overlap $1/4$ with their normalized sum. For the complement use $(e_i+e_j)/\sqrt2$ for pair $ij$ and the normalized all-ones vector, giving squared overlap $2/5$. Place the representations in orthogonal summands and combine their common vectors with squared coefficients $4/(13/2)$ and $(5/2)/(13/2)$. This proves the upper bound.

For the lower bound, fix a length $n$ and a component pattern with $j\le n/2$ complement positions. Pair each such position with a different Petersen position. A pair of positions has a size-ten code by using the same letter in both, since distinct letters are nonadjacent in one of the two graphs. Each leftover Petersen position has four distinguishable letters from a star. This gives $10^j4^{n-2j}$ words per pattern. Distinct patterns always distinguish. Summing yields at least

$$
(13/2)^n\Pr\{\operatorname{Bin}(n,5/13)\le n/2\}
$$

words, and the probability tends to one. Taking roots proves the equality. Thus a uniform price below $13/2$ cannot work for all fiber lengths, although any particular finite length has integer code size.

## A union-closed example with a genuinely joint code

Use two special marker points. Allow the empty row, each of the two singleton markers, and ten nested rows starting with the pair and then adjoining nine fresh points one at a time. These thirteen choices are union-closed. The double-marker fiber uses the ten-letter diagonal code above. It cannot be distinguished in one position of $G$ alone, since the one-position bound is $13/2$.

Take a product with three further disjoint blocks. In each allow the empty set or one of six nested nonempty sets with the first point as marker. Code the six choices by a Petersen star and two disjoint pairs in the complement. All six are mutually distinguishable. Every marker pattern occurs, and $13\cdot7^3>26^{5/2}$, so the rational-price criterion applies. Code-size optimality above is over arbitrary codes, without a claim of optimality for union-closed families.
