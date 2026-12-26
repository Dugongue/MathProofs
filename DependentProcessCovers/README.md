# Mixed differences for dependent sources with exact overlaps

Fix distinct reals $a_i$, a countable dictionary of affine contractions $x\mapsto rx+c$ with $0<|r|<1$, and $\eta>0$. Let a jointly stationary ergodic process have $d\ge2$ coordinate streams on finite alphabets from the dictionary. Denote their infinite coded limits by $X_j$, obtained by applying the compositions of the first $n$ maps to zero and taking the limit. Write $h_j$ for marginal entropy rates and $h$ for the joint rate in nats. Put
$$
 I=\sum_j h_j-h,\quad s_j=\lim_{n\to\infty} H(G_{j,n})/n,\quad
 s=\min_j s_j,\qquad q=2^d,
$$
where $G_{j,n}$ is the actual affine map given by the prefix on axis $j$. Thus coinciding products are identified.

**Theorem.** One compact $E\subset[0,1]$ of measure greater than $1-\eta$ works for all these laws satisfying $s>(q-2)I$. For arbitrary measurable real functions $g_{i,j}$ omitting stream $j$, take
$$
 Y_i=a_i\prod_j X_j+\sum_j g_{i,j}(\omega_{\widehat j}).
$$
Almost surely the minimum number of translates of $E$ covering the first $N$ values satisfies
$$
 \liminf_N \frac{C_N\log\log\log N}{\log N}
 \ge \frac1{2q}\left(1-\frac{(q-2)I}{s}\right).
$$
The null set may depend on the source and functions. In particular independent sources of positive map entropy recover the constant $2^{-d-1}$ even when their laws are chosen after the compact set. Two dependent sources are allowed when $2I<s$. For example, take independent fair binary digits in time on the first axis and obtain the second by independent bit flips of probability sufficiently close to half. In the standard binary maps the two marginal map rates are $\ln2$ and $I$ tends to zero as the flip probability tends to half.

The result uses the information lemma of [Translate covers at the iterated logarithm scale, Section 3](../TowerTranslateCovers/README.md) and the tests of [Mixed differences](../MixedDifferenceAvoidance/README.md) and [Products of positive-entropy slopes](../ProductProcessSimilarity/README.md). This proof concerns dependence and lower interactions. It does not assert the faster one-stream rate or remove all exceptional slopes.

## A summed frequency estimate

Put $S=\lim H((G_{j,n})_j)/n$. Choose rational $0<s_0<s$, a small $\epsilon>0$, and
$$
 n=\lfloor\log N/(2s_0)\rfloor .
$$
Apply the product dictionary lemma in Section 3 of the first reference to the direct product semigroup. For some fixed block length and rational threshold between $S$ and $S+\epsilon$, we have deterministic lists of joint maps of size at most $\exp((S+\epsilon)n+o(n))$ containing the realized map eventually almost surely. Write $F_n$ for the vectors of constant terms on these lists. Only countably many choices of the lists are used.

For a translate budget $k$ and deletion parameter $p$, use the common arc of radius $\delta$ from Mixed differences, with tent $\psi$ and $e(x)=\exp(2\pi i x)$. Write
$$
 W_\lambda(z)=\sum_{l\ne0}\widehat\psi(l)
 \left|N^{-1}\sum_{i\le N}e(l\lambda a_i z)\right|.
$$
Choose $\lambda>1/p$ so that
$$
 \sum_{t,t'\in F_n: \ \prod_j(t_j-t'_j)\ne0}
 W_\lambda\left(\prod_j(t_j-t'_j)\right)
 \le 2 |F_n|^2 N^{-1/2}.
$$
For each nonzero argument, averaging over $\lambda$ on expanding intervals bounds the limiting upper mean by $N^{-1/2}$ by the mean square calculation of Mixed differences. Summing before choosing a frequency avoids paying for the largest entry of that table. Delete points in $[0,1]$ whose $\lambda$-phase lies in the open circle test, at cost below $2p$.

## Change of law at opposite corners

Condition on the entire joint future after $n$. Retain prefixes whose joint map is listed, whose conditional joint map probability is at most $e^{-(S-\epsilon)n}$ and whose conditional marginal map probabilities are at most $e^{-(s_j-\epsilon)n}$. Also require the conditional joint **word** probability divided by the product of unconditional marginal word probabilities to be at most $e^{(I+\epsilon)n}$. Almost surely all restrictions hold eventually. For the marginal maps use the conditional information lemma on the joint word with product given by its projection to one axis. For the last restriction use the same lemma for words under concatenation, with conditional joint rate $h$ and unconditional marginal rates $h_j$.

Partition these retained words by the vector of affine linear parts. There are polynomially many classes in $n$, since linear parts are products of scalar letters. Work in one class, writing $\mu$ for the product of the unconditional marginal word laws and $L$ for the density of the restricted conditional joint subprobability relative to $\mu$. It is zero outside the retained class and at most $e^{(I+\epsilon)n}$. All conditional statements can be taken outside a null set of futures.

At fixed linear parts and future the coded values have form $X_j=t_j+c_j$ for constant shifts $c_j$ and prefix constant terms $t_j$. All terms other than $\prod t_j$ in the expansion omit a coordinate. The corrections are functions of the other words with the future fixed. For the probability $P_*$ of retention in this class and a cover by $k$ translates, conditional on the future, the weighted box inequality gives
$$
 (\delta P_*)^q
 \le \mathbb E_{\mu\otimes\mu}
 \left[\left(\prod_{\omega\in\{0,1\}^d} L(U^\omega)\right)
 W_\lambda\left(\prod_j(t_j^0-t_j^1)\right)\right].
$$
Here two independent word tuples $U^0,U^1$ under $\mu$ supply all corners by choosing coordinates separately. Indeed insert $L$ into the missed-arc indicator in the tent expansion of Mixed differences. Apply box Cauchy–Schwarz to each frequency and each index separately. The center of the missed arc depends on the tuple but is common across indices, and the lower interactions vanish. Averaging over the index and dropping the doubled indicators and center phases gives the display. Values off the class can be extended using the displayed decomposition, since the density vanishes there.

Bound just $q-2$ densities by their supremum. Leave the two opposite corners $0^d,1^d$ weighted. These give two independent samples from the restricted subprobability. For nonzero arguments each joint constant-term atom has mass at most $e^{-(S-\epsilon)n}$ since the linear parts are fixed. For zero arguments a collision on axis $j$ costs at most $e^{-(s_j-\epsilon)n}$ by the corresponding marginal bound. Thus
$$
 (\delta P_*)^q\le e^{(q-2)(I+\epsilon)n}
 \left(2e^{4\epsilon n+o(n)}N^{-1/2}+d e^{-(s-\epsilon)n}\right).
$$
Sum after taking roots over polynomially many classes and integrate over futures. The resulting bad-and-retained probability is at most
$$
 \delta^{-1} N^{-\frac1{2q}(1-(q-2)I/s_0)+O_d(\epsilon/s_0)+o(1)}.
$$

## All lengths

For any rational $c$ strictly between zero and the claimed constant take $s_0$ close enough to $s$ and errors sufficiently small. As in Mixed differences, use $N_r=\lfloor\exp(R^r)\rfloor$, $p_r=c_0 r^{-1-\epsilon'}$ and $k_r=\lceil c\log N_{r+1}/\log\log\log N_r\rceil$. The common arcs have $\log(1/\delta_r)\le(cR(1+\epsilon')^2+o(1))\log N_r$. Choose $R>1$ close to one and $\epsilon'>0$ small so the bad-and-retained probabilities are summable. Almost sure eventual retention and Borel–Cantelli suffice. Intersect the compact remainders and use monotonicity between successive lengths. Intersect also over all finite alphabets, dictionary choices, rational parameters and dimensions with summable costs. These choices are countable and independent of the laws. This completes the informal proof. $\square$
