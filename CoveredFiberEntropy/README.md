# Sharp union entropy with different fractional covers for different fiber gains

Consider a union-closed family $\mathcal S$ whose rows project onto every tuple in a product of families $\mathcal B_i$ on disjoint input blocks. Each $\mathcal B_i$ contains the empty set, has size $2^{b_i}$ with real $b_i\ge1$, and satisfies the sharp entropy law. This means every distribution with all element frequencies at most $p\le1/2$ has entropy at most $b_i h(p)$, using binary entropy and Shannon entropy in nats. Single marker bits suffice as inputs.

Write $I$ for the set of nonempty inputs. Suppose the number of rows over an input tuple depends only on $I$, and is $r(I)$ with
$$
 \ln r(I)=\sum_j w_j\mathbf1_{G_j}(I),\qquad w_j>0,
$$
for finitely many nonempty increasing events on the indicator cube. For each event separately suppose there are nonnegative weights on the ground elements of total mass at most two, giving every row triggering that event mass at least one. The weights may use any elements of the row. No common set of weights or common alphabet of possible completions is required.

**Theorem.** The full sharp entropy law holds for $\mathcal S$. Thus some point belongs to at least half of its rows. If the list of events is nonempty the entropy bound is strict at every $0<p<1/2$.

For example, any trigger which requires at least one of two specified marker bits qualifies. Another example is a threshold requiring at least half of a designated set of markers. The sets may overlap arbitrarily.

## Two structural consequences

* For single-bit inputs suppose $r(\varnothing)=1$ and $\ln r$ has a nonnegative population-monotonic allocation. Then the theorem applies. Each allocation is an increasing function of $I$ after setting it zero when its marker is absent. Its positive upper level sets require that marker. Decomposing into levels gives the events above. This covers increasing supermodular log counts by taking successive marginal contributions along a fixed ordering, as well as the [positive-characteristic projection cone](../DiscrepancyGameCone/README.md). Here it is the logarithm of each exact fiber size that is tested, whereas the [restricted-count criterion](../DiscrepancyUnionEntropy/README.md) tests sums of fiber sizes.

* On any fixed indicator cube one can use an increasing hierarchy of fiber sizes $1=r_0<r_1<\cdots<r_l$. It suffices that every superlevel event $r(I)\ge r_j$ for $j>0$ has its own fractional cover as above. Indeed use weights $\ln(r_j/r_{j-1})$. One can establish the fiber sizes by separate lower and upper bounds. For example, an injection of a fiber into a zero-error code using $d$ copies of a graph of Shannon capacity $\Theta$ bounds its size by $\lfloor\Theta^d\rfloor$ by the definition of capacity. A matching number of realized rows fixes its size. The argument uses only cardinalities, so codes for different tuples need no compatibility. An upper bound alone cannot substitute for the count in the proof.

## Proof and a quantitative estimate

Use $L=\ln2$, $b=\sum_i b_i$, $m=|\mathcal S|$. At cap $1/4\le p<1/2$ put
$$
 \alpha=h(p)/L,\qquad \kappa=\ln(1/p)/L,\qquad
 \phi_p(s)=\frac{\kappa s}{1+(\kappa-1)s}.
$$
Write $P$ for the actual law of the indicator set, and $\mu_p$ for independent indicators of biases $1-(1-p)^{b_i}$. Let $s_j=P(G_j)$. By the expected covering mass, $s_j\le 2p$.

We use the simultaneous transport inequality of [Variable conditional alphabets, Section 2](../UnionStability/Transport.md) for these $\mu_p$, arbitrary $P$ and increasing events. It gives
$$
 \sum_j w_j\phi_p(s_j)-D(P\Vert\mu_p)
 \le \ln\mathbb E_{\mu_{1/2}}r(I)=\ln m-bL ,
$$
where $D$ denotes relative entropy. The equality follows by counting fibers over independent uniform inputs.

For $0<s\le2p$, one has $\alpha\phi_p(s)>s$. Indeed $\alpha>4p(1-p)$ by the entropy power series at $1/2$ (the sum of the even coefficients of $L-h((1-z)/2)$ is $L$ and all are positive). Also $2p\kappa\ge1$ by concavity in $p$ and equality at both endpoints of $[1/4,1/2]$. Hence
$$
 4p(1-p)\kappa-1-2p(\kappa-1)=(1-2p)(2p\kappa-1)\ge0.
$$

Let $U$ denote the input tuple. We give the input entropy estimate explicitly. Put $\lambda=\ln((1-p)/p)$. For any law on $\mathcal B_i$ with maximum marginal $v$, its entropy is at most $b_i[\ln(1+e^{-\lambda})+\lambda v]$ by tangency at $p$ and the cardinality bound for $v>1/2$. Mix a law $R$ supported on nonempty letters, of maximum marginal $v_R$, with the empty letter using arbitrary nonempty probability $w$. Maximizing $h(w)+w(H(R)-b_i\lambda v_R)$ gives
$$
 H(R)\le \ln((1+e^{-\lambda})^{b_i}-1)+b_i\lambda v_R .
$$
For the actual input conditional on being nonempty, $P(i\in I)v_R\le p$. Use the chain rule, discard extra conditioning on the other indicators and sum to get
$$
 H(U)\le H(P)+\sum_i P(i\in I)\ln((1+e^{-\lambda})^{b_i}-1)+b\lambda p
 = b h(p)-D(P\Vert\mu_p).
$$
Zero-probability conditional terms are omitted.

Let $E$ be the mean divergence of the conditional row distribution given $U$ from the uniform law on its fiber. Then $H(X\mid U)=\sum_j w_j s_j-E$. Combining gives
$$
 \alpha\ln m-H(X)
 \ge (1-\alpha)D(P\Vert\mu_p)+E+\sum_j w_j(\alpha\phi_p(s_j)-s_j).
$$
All terms are nonnegative. If $P=\mu_p$, every nonempty event has positive probability, proving strictness when there is any event.

At smaller positive caps, let $X'$ be independent with the same law. The [independent-copy scalar comparison](../UniformUnionEntropy/README.md) in Section 1 before taking asymptotics gives for two copies
$$
 H(X\cup X')\ge\frac{h(2p-p^2)}{h(p)}H(X).
$$
Indeed put $a=1-p>3/4$. For each conditional absence probability $V$ with mean $x\ge a$ and positive expected entropy, the two-point replacement there bounds the coordinate contribution below by $\mathbb E h(V)\,x\psi(b')$, where $b'\ge x$ and $\psi(s)=h(s^2)/(s h(s))$. The derivative formula there gives monotonicity on $[a,1)$ since $1-s<s^2<s$. Thus the ratio is at least $a\psi(a)$, and the chain rule gives the inequality. Zero conditional entropy requires only nonnegativity. This is the small-cap case of [Sawin's inequality](https://arxiv.org/abs/2211.11504).

The new law is supported on the same family by union closure and has cap $2p-p^2$. Iterating until the cap first reaches $[1/4,7/16]$ proves the law with the asserted strictness. The endpoint cases follow directly by determinism and the cardinality bound. Applying the result to the uniform law proves the frequent-element conclusion. $\square$
