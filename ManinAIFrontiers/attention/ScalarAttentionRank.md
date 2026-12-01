# The finite-token approximation rank of scalar self-attention

The finite-token lower and upper bounds of Sui, Zhang and Tang for ordinary dot-product softmax self-attention in the Euclidean ball leave a gap already in one dimension when the inverse temperature exceeds the logarithm of the number of tokens. The following theorem closes that gap for scalar self-attention at every inverse temperature. The same benchmark appears in the first version by Sui and Zhang. [Version 2, Appendix I.2 and equation (68)](https://arxiv.org/html/2608.28150v2) · [Version 1, Theorem E.1 and Corollary E.2](https://arxiv.org/html/2608.28150v1)

Fix \(0<\varepsilon<1\). For \(n\ge2\), \(\beta\ge0\) and a single token list \(x_1,\ldots,x_n\in[-1,1]\), let

\[
A_{ij}=\frac{\exp(\beta x_i x_j)}{\sum_{k=1}^n\exp(\beta x_i x_k)},\qquad
r_\varepsilon(A)=\min\{\operatorname{rank} B\mid\max_i\sum_j|A_{ij}-B_{ij}|\le\varepsilon\}.
\]

The same tokens are used as keys and queries, including duplicates. Write \(\mathfrak R_\varepsilon(n,1,\beta)\) for the worst case over these lists. All logarithms below are natural.

**Theorem.** With constants depending only on \(\varepsilon\), uniformly in \(n\) and \(\beta\),

\[
\mathfrak R_\varepsilon(n,1,\beta)\asymp_\varepsilon
1+\min\left\{\log n, \sqrt{\log n\,\log\left(1+\frac{\beta}{\log n}\right)}\right\}.
\tag{1}
\]

This determines the worst-case order in three regimes, including the transition above logarithmic inverse temperature.

| Inverse temperature | Rank order for fixed \(\varepsilon\) |
| --- | --- |
| \(\beta\lesssim\log n\) | \(1+\sqrt\beta\) |
| \(\beta=(\log n)^a\), fixed \(a>1\) | \(\sqrt{\log n\,\log\log n}\) |
| \(\beta=n^c\), fixed \(c>0\) | \(\log n\) |

In the latter two regimes the prior finite-token lower bound specializes to order \(\sqrt{\log n}\). The general bound of order \(\sqrt\beta\), capped by \(n\), is also replaced by the matching upper bound. The theorem concerns scalar unmasked self-attention and the same maximum-row-\(\ell_1\) error as the cited work.

The transfer from the Manin project is a witness-preserving finite reduction. Here the witnesses are message values. Integer multiplicities implement a prescribed score bias inside a genuinely unweighted attention matrix. Decoding the groups recovers an approximate identity, and the recovered messages certify rank and value-memory lower bounds.

## 1. Upper bound from the entropy budget

For a fixed token list, the rows belong to the path

\[
p_t(j)=\frac{e^{t x_j}}{\sum_k e^{t x_k}},\qquad -\beta\le t\le\beta.
\]

Let \(F(t)=\log(n^{-1}\sum_j e^{t x_j})\), \(L=\log n\), and \(u_n\) be the uniform law. Then \(F'\) is the mean of the key under \(p_t\), \(F''\) its variance, and

\[
I(t)=\operatorname{KL}(p_t\|u_n)=tF'(t)-F(t),\qquad I'(t)=tF''(t),\qquad 0\le I(t)\le L.
\]

The path speed obeys \(\|p_t'\|_1=\sum_jp_t(j)|x_j-F'(t)|\le\sqrt{F''(t)}\). On \([0,T]\), Cauchy–Schwarz and \(F'\in[-1,1]\) bound the length by \(\sqrt{2T}\). When \(\beta>L\), the remaining length on \([L,\beta]\) is at most

\[
\left(\int_L^\beta tF''(t)\,dt\right)^{1/2}
\left(\int_L^\beta\frac{dt}{t}\right)^{1/2}
\le\sqrt{L\log(\beta/L)}.
\]

Hence the positive half has length at most an absolute constant times \(\sqrt{L\log(1+\beta/L)}\). For \(\beta\le L\), use \(\log(1+\beta/L)\ge\beta/(2L)\). For \(\beta>L\), use \(\log(1+\beta/L)\ge\log 2\) and \(\log(1+\beta/L)\ge\log(\beta/L)\).

There is another bound independent of \(\beta\). Order the keys nonincreasingly. For \(t\ge0\), \(p_t(j)\le1/j\). Also \(p_t'(j)=(x_j-F'(t))p_t(j)\), which changes sign at most once from positive to negative because \(F'\) is nondecreasing. The total variation of this coordinate is at most \(2/j\). Summing gives length at most \(2H_n\le2(1+L)\). Apply both arguments to the negative half after negating the keys.

Choose representative rows along the path at intervals of arc length at most \(\varepsilon\), and replace each given row by a representative within \(\varepsilon\) in \(\ell_1\). Representative rows can be taken from the full path. Two halves of length at most \(S\) have a cover of size at most \(2+2S/\varepsilon\). The number of distinct rows bounds the rank, proving the upper inequality in (1).

## 2. A finite channel certificate

Suppose a token list contains \(m\) disjoint key groups \(G_0,\dots,G_{m-1}\) and selected query rows \(q_0,\dots,q_{m-1}\), with row \(q_i\) assigning probability at least \(1-\delta\) to \(G_i\). Let \(S\) select the rows and \(J\) sum the columns in each group, ignoring unused columns. Then

\[
\|SAJ-I_m\|_{\infty\to\infty}\le2\delta.
\tag{2}
\]

Indeed the diagonal deficiency is at most \(\delta\) and the remaining group probability is at most \(\delta\). Both selection and grouping contract the maximum-row-\(\ell_1\) error. If \(\varepsilon+2\delta<1\), every \(\varepsilon\)-approximation \(B\) has \(SBJ\) invertible by the Neumann series and has rank at least \(m\). Throughout the constructions take, for instance, \(\delta=(1-\varepsilon)/4\).

A base list of length \(n_0\le n\) can be padded to exactly \(n\) tokens by taking \(T=\lfloor n/n_0\rfloor\) copies and then at most one additional copy of each base token. The multiplicity of each group after padding lies between \(T\) and \(2T\) times its earlier multiplicity. Using a ceiling on ideal counts of size at least one and then this padding can increase any count ratio by at most four.

## 3. The lower bound through logarithmic inverse temperature

The scalar Gaussian multiplicity construction from the prior work suffices in this range. Here is a direct version that also gives a channel certificate. Assume \(L\ge2\), \(\beta>0\), put \(\gamma=\min\{\beta,L\}\), fix \(s\ge2\), and set \(M=\lfloor\sqrt\gamma/(4s)\rfloor\). At every site \(i\in\{-M,\ldots,M\}\) put tokens of coordinate \(x_i=si/\sqrt\beta\) with ideal count \(w_i=\exp(\gamma/16-s^2i^2/2)\). All \(|x_i|\le1/4\), and \(w_i\ge1\). The base list has at most

\[
2e^{\gamma/16}\sum_{i\in\mathbb Z} e^{-s^2i^2/2}\le4e^{L/16}\le n
\]

tokens after rounding up, so pad as above. Each site is already a query. At query \(x_i\), the ideal unnormalized weight at site \(j\) divided by that at \(i\) is \(e^{-s^2(j-i)^2/2}\). As \(s\) grows, the off-target ratio sum is bounded by \(8\sum_{j\ge1}e^{-s^2j^2/2}\to0\), even after rounding and padding. Choose \(s\) depending only on \(\delta\) to make it at most \(\delta\). The own-group probability is then at least \(1-\delta\). This proves a lower bound of order \(1+\sqrt{\min\{\beta,L\}}\). For \(\beta/L\) bounded by any fixed constant, this has the order in (1). For \(L<2\) or \(\beta=0\), the elementary lower bound of one rank suffices.

## 4. Geometric key spacings above logarithmic inverse temperature

Fix a constant \(D\ge1\). For \(0<b\le1\), introduce \(m\ge1\) groups with key coordinates and ideal counts

\[
k_i=1-\frac{e^{-bi}}4,\qquad w_i=\exp\!\left(\frac{D}{b}(m-1-i)\right),\qquad 0\le i<m.
\]

Use \(\lceil w_i\rceil\) copies of \(k_i\). Add each query coordinate \(q_i=t_i/\beta\) to the **same** token list once, with

\[
t_i=4D b^{-2}e^{bi}.
\]

If \(\beta\ge16D b^{-2}e^{b(m-1)}\), these added coordinates lie in \([0,1/4]\), while every \(k_i\) lies in \([3/4,1)\). Thus there is one valid, unweighted self-attention list. Its base length is at most \(3m\exp(D(m-1)/b)\le3\exp((D+1)m/b)\).

For the row whose query is \(q_i\), the ideal score ratio of the key group \(j=i+h\) to group \(i\) satisfies

\[
\log\frac{w_j e^{t_i k_j}}{w_i e^{t_i k_i}}
=-\frac{D}{b^2}\big(e^{-bh}-1+bh\big).
\]

For \(h\ge1\), convexity of \(g(z)=e^{-z}-1+z\) and \(g(0)=0\) give \(g(bh)\ge h g(b)\), and \(g(b)\ge b^2/3\) on \([0,1]\) by the alternating Taylor bound. For \(h\le-1\), \(g(bh)\ge (bh)^2/2\) by the positive exponential series. Consequently the log ratio is at most \(-D|h|/3\) for every \(h\ne0\). Ceiling counts and padding give total off-target key-group ratio at most \(8/(e^{D/3}-1)\).

The added query tokens also act as keys. Their total ratio to the own-group weight is at most

\[
2m\exp\!\left(-\frac{t_i}{2}-\frac{D}{b}(m-1-i)\right)
\le 2m e^{-D(m+1)}\le2e^{-2D},
\]

since \(k_i-q_j\ge1/2\), \(e^{bi}\ge1+bi\), \(b\le1\), and \(m\le e^{m-1}\). Choose \(D\) depending only on \(\varepsilon\) so that the two off-target ratio bounds sum to at most \(\delta\). Normalization now gives own-group probability at least \((1+\delta)^{-1}\ge1-\delta\).

To choose the parameters for arbitrary \(n,\beta\), put \(t=\beta/L\) and assume \(L\ge2\) and \(t\ge T_D>1\). Set

\[
b^2=\min\{1,\log(t)/L\},\qquad m=\left\lfloor\frac{Lb}{4(D+1)}\right\rfloor.
\]

If \(m=0\), rank one is the required lower order after adjusting the constant. Otherwise the base length is at most \(3e^{L/4}\le n\). For \(c=1/[4(D+1)]\) we have \(e^{b(m-1)}\le t^c\). If \(b<1\) the query constraint follows from \(t^{1-c}\log t\ge16D\). If \(b=1\) it follows from \(t^{1-c}L\ge16D\). Both hold on increasing \(T_D\). Since \(Lb=\min\{L,\sqrt{L\log t}\}\) and \(\log(1+t)\asymp\log t\) for \(t\ge T_D\), (2) now gives exactly the lower order in (1).

## 5. Consequence for fixed-context value memory

Suppose a fixed token list and its attention weights are known to both an encoder and decoder, and the arbitrary scalar values lie in \([-1,1]^n\). Require the decoder to produce every query output to error at most \(\varepsilon\) in maximum absolute value. The expression in (1) also gives the worst-case order of the required number of real coordinates for a continuous encoder and arbitrary decoder. The representative-row upper bound stores just one weighted output per representative row. For the lower bound, take the \(m\)-dimensional cube of values \(Ju\) given by one scalar per key group, and zero on other columns. Equation (2) implies \(\|AJu\|_\infty\ge(1-2\delta)\|u\|_\infty\). On the boundary of this cube an encoder into fewer than \(m\) real coordinates identifies a pair of antipodal inputs by Borsuk–Ulam. Their outputs are opposite and have norm greater than \(\varepsilon\), so a common decoded result cannot meet the error bound. This applies to both lower constructions.

The worst-case order of deterministic bits in this same fixed-context model is also the expression in (1). For the lower bound, the \(2^m\) points with independent signs on the groups have pairwise output distance at least \(2(1-2\delta)>2\varepsilon\). The encoder must distinguish all of them. For the upper bound, make the representative-row error at most \(\varepsilon/2\) and quantize each stored output in \([-1,1]\) to error at most \(\varepsilon/2\), costing \(O(\log(1/\varepsilon))\) bits per representative. The encoder and decoder may precompute the representative table from the fixed list.

## Literature and verification

Sui, Zhang and Tang provide the general-dimensional finite lower theorem and the large-token sharp law. Their proof uses a Gaussian count profile and a decoded identity channel. Their Appendix H.1 separately builds a rectangular raw-rank-one obstruction with repeated keys. The new scalar upper uses the finite-token entropy budget and unimodality of each Gibbs coordinate. The geometric count-and-spacing construction gives the matching intermediate and high inverse-temperature lower bounds in the tied square model. The fixed-context memory result concerns a static context where only the values vary. The scalar rank law addresses Appendix I.2's finite-token bounds. The separate intrinsic profile questions listed in Appendix M have broader scope. [Sui, Zhang and Tang, version 2](https://arxiv.org/html/2608.28150v2) · [Chen et al., §§1–3](https://arxiv.org/abs/2606.07205)

The theorem has a written proof. The accompanying checker certifies the following finite lower bounds at error \(4/5\), without materializing the token lists. For each row, the base list length is \(m+\sum_{j=0}^{m-1}2^{24j}\). The certificate also applies to longer lists obtained by the padding rule, at the same inverse temperature. Its comparisons use integer and rational arithmetic. [Exact certificate checker](verify_scalar_rank.py)

| Certified rank lower bound \(m\) | Inverse temperature \(\beta\) |
| ---: | ---: |
| 2 | 768 |
| 4 | 3,072 |
| 8 | 49,152 |
| 16 | 12,582,912 |
