# Approximation rank under a native causal mask

Sui, Zhang and Tang ask for a theorem for full row-dependent causal masks. A causal mask changes the support in every row, even when every allowed logit is zero. In the same unrestricted maximum-row-\(\ell_1\) approximation-rank metric, this changes the asymptotics from one to a precise logarithmic law. The law below resolves the constant-logit case, and the logarithmic order extends to bounded inverse temperature for all fixed dimensions. [Sui, Zhang and Tang, version 2, Appendix M, question 5](https://arxiv.org/html/2608.28150v2)

Let \(0<\varepsilon<1\), and let the causal attention matrix with arbitrary queries and keys of Euclidean norm at most one be

\[
A_{ij}=\begin{cases}
\displaystyle\frac{e^{\beta\langle q_i,k_j\rangle}}{\sum_{h\le i}e^{\beta\langle q_i,k_h\rangle}},&j\le i,\\[4pt]
0,&j>i.
\end{cases}
\]

For a real matrix \(M\), write \(\|M\|_{\mathrm{row},1}=\max_i\sum_j|M_{ij}|\), and let \(r_\varepsilon(A)\) be the least rank of a real matrix within \(\varepsilon\) in this norm. In this definition the approximant is unrestricted, as in the source question. Write \(\mathfrak R^{\mathrm{causal}}_\varepsilon(n,d,\beta)\) for the worst case over queries and keys in \(B_2^d\), or for the corresponding worst case over tied queries and keys when specified.

**Theorem.** If all logits on each permitted row are equal, then \(A=P_n\), where \((P_n)_{ij}=1/i\) for \(j\le i\) and zero otherwise. Its exact leading constant is

\[
r_\varepsilon(P_n)=\frac{\log n}{\log\big((1+\varepsilon)/(1-\varepsilon)\big)}+O_\varepsilon(1).
\tag{1}
\]

For \(n\ge2\), its rank-one threshold and its first rank-drop threshold are, respectively,

\[
r_\varepsilon(P_n)=1\quad\Longleftrightarrow\quad \varepsilon\ge\frac{n-1}{n+1},\qquad
r_\varepsilon(P_n)<n\quad\Longleftrightarrow\quad \varepsilon\ge\frac1{2n-1}.
\tag{2}
\]

For fixed \(d\ge1\) and \(\beta_0<\infty\), uniformly over \(0\le\beta\le\beta_0\),

\[
\mathfrak R^{\mathrm{causal}}_\varepsilon(n,d,\beta)=\Theta_{d,\beta_0,\varepsilon}(1+\log n).
\tag{3}
\]

The order holds for tied or independent query and key lists. The upper construction for (3) can itself be causal and row-stochastic.

## 1. Sharp prefix-mask asymptotics

Set \(K=(1+\varepsilon)/(1-\varepsilon)>1\). For the lower bound, select prefixes of sizes \(1\le a_1<\dots<a_m\le n\) with \(a_i/a_{i-1}>K\) for \(i\ge2\). Set \(a_0=0\) and group columns into the blocks \((a_{j-1},a_j]\), ignoring columns beyond \(a_m\). Selecting rows at the prefix endpoints and summing columns in each group sends \(P_n\) to the square matrix

\[
D_{ij}=\begin{cases}(a_j-a_{j-1})/a_i,&j\le i,\\0,&j>i.\end{cases}
\]

For \(v=D u\), inversion gives \(u_i=(a_i v_i-a_{i-1}v_{i-1})/(a_i-a_{i-1})\), using the zero contribution when \(i=1\). Thus the inverse norm is

\[
\|D^{-1}\|_{\infty\to\infty}=\max_i\frac{a_i+a_{i-1}}{a_i-a_{i-1}}<\frac1\varepsilon.
\]

Row selection and column aggregation contract the error norm. Every approximation therefore gives an invertible decoded matrix, by the Neumann series for a perturbation of \(D\). Its rank is at least \(m\). Starting at \(a_1=1\) and taking \(a_{i+1}=\lfloor Ka_i\rfloor+1\) yields \(m\ge \log n/\log K-O_\varepsilon(1)\). In fact, \(a_i+1/(K-1)\le K^{i-1}(1+1/(K-1))\).

For the upper bound, partition the columns into consecutive blocks with endpoints \(0=b_0<b_1=1<\dots<b_s=n\), each either a singleton or having endpoint ratio \(b_j/b_{j-1}\le K\). Approximate every row by a vector constant on each block. On blocks wholly included in its prefix use the exact constant \(1/i\), and on blocks wholly beyond the prefix use zero. If the row index \(i\) lies strictly inside a block \((a,b]\), use either zero or \(1/i\) throughout that block, whichever gives smaller error. The resulting error for the row is

\[
\min\left\{\frac{i-a}{i},\frac{b-i}{i}\right\}
\le \frac{b-a}{b+a}\le\varepsilon.
\]

The first inequality follows by splitting at the real midpoint \((a+b)/2\). Every row belongs to the span of the \(s\) block indicators. Take endpoints recursively with \(b_{j+1}=\min\{n,\max\{b_j+1,\lfloor Kb_j\rfloor\}\}\). After a bounded number of steps \(b_j>1/(K-1)\), and the quantity \(b_j-1/(K-1)\) grows by a factor at least \(K\) per step up to the last truncation. Thus \(s\le\log n/\log K+O_\varepsilon(1)\), proving (1).

The proof applies the same witness-preserving reduction as the scalar self-attention result. Endpoint selection and aggregation recover a finite operator with an explicit inverse. Here the inverse norm gives the precise common scale for the lower and upper constructions.

## 2. Exact finite thresholds

Apply the decoded inverse bound to \(a_1=1\), \(a_2=n\). It forces rank at least two whenever \(\varepsilon<(n-1)/(n+1)\). At equality, put \(w=(1,1/(n+1),\ldots,1/(n+1))\). The rank-one matrix with row \(w/i\) at index \(i\) has error

\[
\frac{(i-1)n+(n-i)}{i(n+1)}=\frac{n-1}{n+1}
\]

in every row. Rank zero has error one because the target rows sum to one. This proves the first threshold in (2).

For the other threshold, the same inverse with \(a_i=i\) gives \(\|P_n^{-1}\|_{\infty\to\infty}=2n-1\). Hence no smaller perturbation can lower the rank. To attain the threshold, let \(u=(0,\ldots,0,-1,1)^{\mathsf T}\), set \(v=P_n^{-1}u/(2n-1)\), and let \(e_n\) be the last unit vector. Then \(v_n=1\) and the matrix \(P_n-(P_n v)e_n^{\mathsf T}\) kills \(v\). This rank-one update of an invertible matrix has rank \(n-1\), with error \(1/(2n-1)\).

For example, at sizes \(16,64,256,1024\) the exact rank-one thresholds are \(15/17,63/65,255/257,1023/1025\). The exact first rank-drop thresholds are \(1/31,1/127,1/511,1/2047\). Both sets of values are consequences of (2).

## 3. Bounded inverse temperature

The lower bound in (3) follows by taking all queries and keys equal to zero. For an upper bound at any \(\beta\ge0\), put \(\alpha=\varepsilon e^{-2\beta}/4\). Partition prefix positions into intervals starting at \(a=1\), ending at \(\lfloor(1+\alpha)a\rfloor\) or \(n\), and then starting again at the next position. There are at most \(1+\log n/\log(1+\alpha)\) intervals. For a row indexed by \(i\) in an interval starting at \(a\), truncate its key list to the first \(a\) positions and renormalize. Every removed logit weight is at most \(e^\beta\) and the total weight before truncation is at least \(i e^{-\beta}\), so the removed probability is at most \(e^{2\beta}(i-a)/i\le\varepsilon/4\). Renormalizing changes the row in \(\ell_1\) by twice the removed mass, at most \(\varepsilon/2\).

On the fixed prefix, cover the query unit ball by a Euclidean net of radius \(\varepsilon/(4\beta)\) if \(\beta>0\). The usual volume bound gives at most \((1+8\beta/\varepsilon)^d\) net points. Along a segment of query inputs with displacement \(u\), the Gibbs probabilities have derivative \(p_j\beta\langle u,k_j-\sum_h p_hk_h\rangle\), of \(\ell_1\) norm at most \(2\beta\|u\|_2\). Replacing the truncated row by its net representative therefore adds at most \(\varepsilon/2\). At \(\beta=0\) one net row suffices. The approximating rows use only their interval's first prefix positions, so they remain causal and row-stochastic. The number of representative rows bounds their rank. For fixed \(d,\beta_0,\varepsilon\) the rank bound is \(O_{d,\beta_0,\varepsilon}(1+\log n)\), proving (3). The common-support weighted Gibbs cover can also be applied on each fixed prefix to replace the net-size term by \(C_d(1+4\beta/\varepsilon^2)^{d/2}\). [Sui, Zhang and Tang, version 2, Appendix B, Corollary 5](https://arxiv.org/html/2608.28150v2)

## 4. Bounds at variable inverse temperature

Quantizing the keys gives a polynomial-temperature bound with causal row-stochastic approximants. Set \(M=\min\{n,(1+8\beta/\varepsilon)^d\}\). Round keys to a Euclidean net of radius \(\varepsilon/(4\beta)\), using just one type if \(\beta=0\). As in the query-net derivative bound, changing each key by at most the net radius changes the row probabilities by at most \(\varepsilon/2\). This follows by interpolating all keys simultaneously, since each logit derivative is at most \(\varepsilon/4\) in magnitude. The rounded keys have at most \(M\) occupied types. In each type independently, use the prefix count cutoffs of the previous argument with \(\alpha=\varepsilon/4\), now applied to the subsequence of that type. For a given row, keep the largest cutoff prefix within its observed keys of each type. Since the unnormalized weight is constant inside a type, the total removed probability is at most \(\varepsilon/4\). Renormalization therefore introduces a further error of at most \(\varepsilon/2\).

If the type counts are \(n_1,\ldots,n_h\), each row of the approximant is a linear combination of the cutoff-prefix indicators from these types. The total number of indicators is at most \(O_\varepsilon(\sum_{j=1}^h(1+\log n_j))\). Concavity bounds this by \(O_\varepsilon(h(1+\log(n/h)))\), which is increasing in \(h\le n\). In particular,

\[
\mathfrak R^{\mathrm{causal}}_\varepsilon(n,d,\beta)\le O_\varepsilon\!\left(M\left(1+\log\frac nM\right)\right).
\]

For comparison, exact saturation occurs at high inverse temperature already in one dimension with tied queries and keys. Put \(q_i=k_i=1/2+(i-1)/(2(n-1))\) for \(n\ge2\). At row \(i\), the ratio of the weight at \(j<i\) to the weight at \(i\) is at most \(e^{-\beta(i-j)/(4(n-1))}\). The off-diagonal probability is at most \(e^{-\beta/(4(n-1))}\), by summing and normalizing the geometric bound. Hence

\[
\beta>4(n-1)\log\frac{2}{1-\varepsilon}
\quad\Longrightarrow\quad
\|A-I_n\|_{\mathrm{row},1}<1-\varepsilon
\quad\Longrightarrow\quad r_\varepsilon(A)=n.
\]

The same points at \(m\) sites, with balanced integer multiplicities, give a lower bound of order \(\min\{n,1+\beta\}\) for fixed \(\varepsilon\). Use contiguous site groups and select the last query in each group, so the row sees the entire own group. The ratio between the multiplicities of any two sites is at most two. The off-target to own-group mass ratio is therefore at most \(2/(e^{\beta/(4(m-1))}-1)\). Choosing \(m\) of order \(\min\{n,1+\beta\}\) makes this smaller than \((1-\varepsilon)/2\), with rank one covering bounded small \(\beta\). Decoding site groups gives a square matrix within \(1-\varepsilon\) of the identity in maximum row \(\ell_1\), proving the bound.

## Relation to prior work and verification

The constant-logit and fixed bounded-temperature results address concrete regimes of the full causal-mask question. Native causal masks and common-support prefixes can have different approximation ranks even at interaction dimension zero. The closest earlier masked-attention mechanisms use low-rank kernel approximants with prefix or masked multiplication, and recent causal spectral results use stable rank. The metric here is the ordinary rank of an approximation to the complete normalized causal operator under maximum row \(\ell_1\) error. [Sui, Zhang and Tang, Appendix M](https://arxiv.org/html/2608.28150v2) · [Choromanski et al., *Towards a General Theory for Scalable Masked Transformers*](https://proceedings.mlr.press/v162/choromanski22a.html) · [*Spectral Degeneration of Self-Attention under Isotropic Score Geometry*](https://arxiv.org/abs/2611.02778)

This is a written proof. The checker tests exact rational inverse and block-error certificates and both threshold constructions. [Exact certificate checker](verify_causal_rank.py)
