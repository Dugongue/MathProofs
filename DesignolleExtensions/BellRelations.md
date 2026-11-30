# Bell correlations certifying higher-order unbiased measurement relations

## Statement and scope

For every finite-dimensional algebraic $k$-fold unbiased measurement tuple with $n$ outcomes, there is a finite, explicit bipartite correlation with the following property. In every finite-dimensional tensor-product realization of the correlation, Alice's distinguished $k$ measurements obey the algebraic $k$-UM identities on the support of her reduced state. So do Bob's. This certifies the relations for unknown measurements, including when the realizing measurements are initially specified as POVMs.

For an entrywise error $\epsilon$ in the joint probabilities and one-party marginals, any projective realization has algebraic-relation residuals of order $O_{k,n}(\epsilon^{1/4})$ in the vector norm of the shared state. The same statement applies in a common projective dilation of any POVM realization. This certifies operator identities in a state-dependent norm. A local-isometry identification of the entire strategy with one particular ideal tuple is a different statement.

For the four-outcome Hadamard–Clifford triple the exact correlation gives a Schmidt-rank-8 lower bound in pure realizations. This answers the relation-certification question in [Designolle–Farkas, §VI](https://arxiv.org/html/2609.20728v1#S6) in the bipartite correlation model, using auxiliary measurement questions. For comparison with pairwise unbiasedness in Bell tests, see [Tavakoli, Farkas, Rosset, Bancal and Kaniewski](https://pmc.ncbi.nlm.nih.gov/articles/PMC7875535/) and [synchronous correlation self-testing](https://arxiv.org/abs/2301.11291).

## The correlation

Let the honest tuple be $P=(P_{a|i})$ of common outcome rank $r$ on dimension $nr$. For every subset $J$ of $m\geq2$ settings and selected outcome string, write $S_J=\sum_{i\in J}P_{a_i|i}$. Let
$$
 p_m(z)=\sum_{u=0}^m(-1)^u\binom m u(n)_u n^{-u}z^{m-u}.
$$
The honest characteristic polynomial of $S_J$ is $(z^{n-m}p_m(z))^r$, by the algebraic-to-spectral theorem applied to the hereditary algebraic subtuple. Let $\Lambda_m=\{0\}\cup\{\lambda>0:p_m(\lambda)=0\}$. For each $S_J$, add one auxiliary question whose answers are the spectral projections $E_{J,\lambda}$ at $\lambda\in\Lambda_m$, including $E_{J,0}=0$ when there is no kernel.

The ideal state is maximally entangled, Alice measures the base and auxiliary PVMs, and Bob uses their transposes in the Schmidt basis. The probability of any two outputs is the normalized trace of the product of Alice's two corresponding projectors. This specifies the full table by finite matrix operations. One can keep all questions. A smaller version keeps only strings having at most one outcome equal to $n$ for each $J$, as proved below.

## What the probabilities enforce

Use a pure shared state $\psi$, purifying to one side as needed, and first take projective realizations. The observables with superscripts $A,B$ act on the two commuting sides. In an exact realization every corresponding projection $X$ satisfies $X^A\psi=X^B\psi$, from the zero probability of different answers to the same question. In an $\epsilon$-approximate realization,
$$
 \|(X^A-X^B)\psi\|^2
 =\langle X^A\rangle+\langle X^B\rangle-2\langle X^A X^B\rangle
 \leq4\epsilon .
\tag{1}
$$
For each test let $T=\sum_{\lambda\in\Lambda_m}\lambda E_\lambda$ and $R=S_J-T$, on each side of the realization. In the ideal strategy $R=0$. The cross expectation $\langle R^A R^B\rangle$ is a fixed linear combination of observed joint probabilities. It has absolute value $O_{k,n}(\epsilon)$. The vector $ (R^A-R^B)\psi $ is $O_{k,n}(\sqrt\epsilon)$ by (1). The identity
$$
 \|R^A\psi\|^2+\|R^B\psi\|^2
 =2\langle R^A R^B\rangle+\|(R^A-R^B)\psi\|^2
$$
therefore bounds each side by $O_{k,n}(\sqrt\epsilon)$ **in norm**. The marginals also give
$$
 \sum_i\langle P_i\rangle-\langle I-E_0\rangle
 =O_{k,n}(\epsilon)\quad(m\leq n).
\tag{2}
$$
The ideal terms are $m/n$ and $m/n$ respectively. When $m>n$, the polynomial $p_m$ vanishes at zero and this rank-balance test is unnecessary.

Here are two elementary rules for using these bounds without assuming the realizing state is tracial. For a word $W$ of length $s$ in Alice's projectors, apply (1) from the rightmost factor to turn $W^A\psi$ into the reversed Bob word $W_{\rm rev}^B\psi$, at norm cost at most $2s\sqrt\epsilon$. Thus for any bounded Alice operator $L$,
$$
 \|L W^A\psi\|\leq \|L\psi\|+2s\|L\|\sqrt\epsilon .
\tag{3}
$$
Also $\langle X^A L\rangle$ and $\langle L X^A\rangle$, for any tested projection $X$, differ by at most $4\|L\|\sqrt\epsilon$, by moving $X^A$ to Bob on one side of the inner product, commuting, and moving it back. These rules extend by linearity to fixed polynomials. In particular $f(S)-f(T)$ acting on $\psi$ has norm $O_{k,n,f}(\sqrt\epsilon)$ for every fixed polynomial $f$: telescope the powers and use (3) on right factors.

## Recovering the selected Gram polynomial

All quantities in this section are on one realizing side and are tensored with identity on the other. Let $V=(P_1,\ldots,P_m)$, restrict its domain to the direct sum of the ranges of the $P_i$, and put $G=V^*V$, so $S=VV^*$. We realize each block operator as an ambient operator supported on the corresponding left and right projections, so a block $B_{ij}$ can be evaluated as $B_{ij}\psi$. The identity on the restricted direct sum is the block diagonal $\mathbf P=\operatorname{diag}(P_1,\ldots,P_m)$. A polynomial in $G$ is interpreted with this identity.

Choose a real polynomial $g$ interpolating $1/\lambda$ on each positive root of $p_m$, put $h(z)=zg(z)$, and set
$$
 K=\mathbf P-V^*g(S)V,\qquad
 L(z)=\frac{p_m(z)-p_m(0)}z + p_m(0)g(z).
$$
Both the quotient and $L$ are polynomials. The latter vanishes at every tested positive root. The frame identity $G^q=V^*S^{q-1}V$ for $q\geq1$ gives
$$
                 p_m(G)=p_m(0)K+V^*L(S)V.
\tag{4}
$$
When $p_m(0)\ne0$, equation (2) is available. Squaring $K$, taking the expectation of the diagonal blocks, and using the approximate cyclic rule above gives
$$
 \sum_{i,j}\|K_{ij}\psi\|^2
 =\sum_i\langle P_i\rangle
   -2\langle h(S)\rangle+\langle h(S)^2\rangle
   +O_{k,n}(\sqrt\epsilon)
 =O_{k,n}(\sqrt\epsilon).
$$
For the first equality, the two terms from $V^*g(S)V$ have diagonal blocks $P_i g(S)P_i$ and $P_i g(S)Sg(S)P_i$, respectively, then sum $\sum_i P_i=S$. For the second, replace $h(S)$ and $h(S)^2$ by their polynomial evaluations on $T$, and use $h(T)=I-E_0$ and (2). When $p_m(0)=0$ the $K$ term is absent.

For the second term in (4), replace $L(S)$ by $L(T)=L(0)E_0$ at cost $O_{k,n}(\sqrt\epsilon)$ on $P_j\psi$ by (3). Since $T E_0=0$, rules (1)–(3) give
$$
 \sum_j\|P_j E_0\psi\|^2=\langle E_0\psi,S E_0\psi\rangle
 =O_{k,n}(\sqrt\epsilon).
$$
The approximate cyclic rule gives $\|E_0 P_j\psi\|^2=\|P_j E_0\psi\|^2+O_{k,n}(\sqrt\epsilon)$ by cyclically moving the leftmost projection in each of $\langle P_j E_0P_j\rangle,\langle E_0 P_jE_0\rangle$. Thus every block of $p_m(G)$ is $O_{k,n}(\epsilon^{1/4})$ on $\psi$.

## Extracting the anchored relations

Within a selected $J$, write each anchored cycle defect in range-space coordinates as
$$
 D_{U,i}=\sum_{(i_1,\ldots,i_{\ell-1})}
   G_{ii_1}G_{i_1i_2}\cdots G_{i_{\ell-1}i}
     -(\ell-1)!n^{1-\ell}P_i,\qquad |U|=\ell,\ i\in U .
$$
As an ambient polynomial this is $P_i(\sum P_{i_1}\cdots P_{i_{\ell-1}})P_i-(\ell-1)!n^{1-\ell}P_i$. Sum all orderings of $U\setminus\{i\}$.

For clarity, the polynomial identity used to isolate this defect is included here. For a simple path $\gamma:i\to j$ with vertex count $|\gamma|$ let $G_\gamma$ be the ordered product of its off-diagonal overlaps, with singleton path $P_i$ when $i=j$. Form
$$
 B_{ij}(z)=\sum_{\gamma:i\to j}p_{m-|\gamma|}(z)G_\gamma .
$$
Then $E(z)=(z\mathbf P-G)B(z)-p_m(z)\mathbf P$ has entries
$$
 E_{ij}(z)=-\sum_{\substack{\gamma:i\to j\\ U\cap\gamma=\{i\},\ |U|\ge2}}
       p_{m-|\gamma|-|U|+1}(z)D_{U,i}G_\gamma .
\tag{5}
$$
To verify it, split the paths following the first off-diagonal step from $i$ according to whether they avoid $i$ or revisit it. The ones avoiding $i$ prepend $i$ to give simple paths. The others split at their return to $i$ into a simple cycle on $U$ and a simple tail $\gamma$; the coefficient depends only on the lengths and is the one in (5). The scalar cycle contributions cancel the remaining diagonal and simple-path coefficients by the recurrence
$$
 p_s=(z-1)p_{s-1}-\sum_{\ell=2}^s\binom{s-1}{\ell-1}
       (\ell-1)!n^{1-\ell}p_{s-\ell}.
$$
The recurrence follows by differentiating the exponential generating function $e^{zx}(1-x/n)^n$ in $x$, or by expanding the displayed coefficients of $p_s$.

In the formal expansion at infinity of $B=(z\mathbf P-G)^{-1}(p_m\mathbf P+E)$, the coefficient of $z^{-1}$ vanishes on the left. On the right $p_m$ supplies $p_m(G)$. In its $ii$ block the term $U=J$ of $E$ supplies $-D_{J,i}$, and every other term is a fixed linear combination of proper-subset defects multiplied on the left and right by projection words. Induct on $m$, starting with $m=2$ where there are no such proper terms. The block estimate (4) and the propagation rule (3) show $D_{J,i}\psi=O_{k,n}(\epsilon^{1/4})$ for every tested string, with the same conclusion at $\epsilon=0$.

For the reduced question set, once shorter relations are controlled, recover the omitted strings by summing over one non-anchor outcome at a time. For each such coordinate the sum of the defects equals $m-1$ times the corresponding shorter defect. This follows by completeness and insertion of the deleted letter in each of the $m-1$ positions. At $m=2$ the shorter defect is zero. If the anchor has outcome $n$, keep that coordinate fixed and recover the other coordinates from their first $n-1$ values. This is finite repeated subtraction, so it preserves the stated order bound. Thus
$$
 k+\sum_{m=2}^k\binom{k}{m}\big[(n-1)^m+m(n-1)^{m-1}\big]
$$
questions per side suffice, including 102 for a four-outcome triple.

## Exact support and dimension

In an exact projective realization, $X^A\psi=X^B\psi$ implies $X^A\rho_A=\rho_A X^A$ by taking the partial trace and using cyclicity on Bob. Every base measurement therefore preserves the support of $\rho_A$. Since the residual of each desired polynomial annihilates $\psi$, it vanishes on this support. Apply the same argument on Bob. For POVMs, take common local finite Naimark dilations of the finite collections of questions. The shared embeddings preserve the correlation and place the reduced-state support in the embedded spaces. The just-proved invariance then makes the dilated projections restrict on that support to the original effects. The approximate statement for POVMs uses their common local projective dilations and the same input-state norm.

For the four-outcome triple, [Theorem 4 of Designolle–Farkas](https://arxiv.org/html/2609.20728v1#S3.SS2) excludes rank one. The certified projections are all of a common nonzero rank by the pair identities and completeness. Hence a pure realization has Schmidt rank at least $4\cdot2=8$. Their explicit Hadamard–Clifford example gives a realization with equality.

## Verification

Written operator proof. No Lean formalization or external review claimed. The stability estimate concerns relation residuals and its implicit constants depend only on the fixed $k,n$.
