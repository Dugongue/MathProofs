# Three intermediate bias scales for the Fourier entropy–influence constant

**Theorem.** With entropy in bits, the optimal Fourier entropy–influence constant, even for monotone Boolean functions, is strictly greater than

$$
 C=6.5218511676824 .
$$

This is a proposed lower bound. It leaves finiteness of the constant open. The construction uses the nine-bit geometry of [Jagrit Vats](https://doi.org/10.5281/zenodo.24602034) following [Numaro's 18-bit example](https://numaro.tech/research/fourier-entropy-influence-2026/). We build on Alex Gu, *Conditionally shared inputs and a lower bound for the Fourier Entropy–Influence constant of monotone Boolean functions*, December 14, 2026, entry Gu2026 in Optimization Problems table 71a. Gu used a positive bias and a second scale in the marked chain. [Reid Ryo Kawane](https://doi.org/10.5281/zenodo.25248544) reports a lower bound of $6.521851167681$.

Here each of three successive layers in the chain receives its own supply of gates. Three preliminary passes produce these supplies, using different intermediate states of each pass. A switch between two choices in the final supply controls both drift and contraction. We give a finite arithmetic certificate for the improvement. All gates described below use separate copies at every occurrence except for the explicit identification of markers.

## Bias calculus

For independent signs of means $x_i$ in $(-1,1)$ take the Fourier basis of products of $(X_i-x_i)/\sqrt{v_i}$ with $v_i=1-x_i^2$. Write $h(y)=-y^2\log_2 y^2$ with $h(0)=0$. For a Boolean function with mean $z$ put
$$
 H=\sum_S h(\widehat f(S)),\qquad I=\sum_S |S|\widehat f(S)^2,\qquad
 \Psi=H-h(z)-h(\sqrt{1-z^2})-C(I-1+z^2).
$$

For monotone $f$ the pivotal probability $P_i$ is the derivative of its mean in $x_i$ and the mass of frequencies containing $i$ is $v_i P_i$, by Parseval on the zero-one half-difference. Under substitution of independent gates $G_i$ of means $x_i$, the new $\Psi$ is
$$
 \Psi_x(f)+\sum_i P_i\Psi(G_i). \tag{1}
$$
Indeed the outer frequency is determined by the blocks meeting the new frequency. Within each selected block the conditional distribution is its squared nonconstant spectrum divided by $v_i$. Entropy adds by the chain rule, and influence adds the conditional mean sizes. This gives (1).

For a balanced gate with $\Psi>0$, $I>1$ since equality forces all its spectrum onto singletons and the identity $f^2=1$ then forces a signed dictator. Iterating the gate on independent uniform blocks to depth $k$ gives entropy $H(1+I+\cdots+I^{k-1})$ and influence $I^k$ by the same calculation. Their ratio tends to $H/(I-1)>C$, the [O'Donnell–Tan amplification](https://arxiv.org/pdf/1304.1347#page=9).

## The marked operation

Use the nine cells $3r+c$ of the affine plane of order three. Let $L$ equal $+1$ if some row or column is entirely positive, $-1$ if a line of slope $1$ or $-1$ is entirely negative, and zero otherwise. The two conditions are incompatible. As the program checks, its zeros are nine disjoint edges, with no adjacency between edges. Edge $i$ leaves $X_i$ free, fixing each other sign $X_j$ at $\sigma_{ij}$, negative in the row or column of $i$ and positive elsewhere. Write $E_i$ for its indicator. The operation
$$
 N(B_i)=L+\sum_i E_i B_i
$$
identifies the designated marker of each monotone gate $B_i$ with $X_i$. Its other inputs are private. The result is monotone by the geometry just described. When all gates have the same form write $N(B)$. Unless otherwise specified the new marker is bit 0.

We record Gu's entropy computation to specify exactly what the certificate evaluates. Write $\mathbb E(B_i\mid X_i)=t_i+a_i X_i$ and form the conditional mean
$$
 K=L+\sum_i E_i(t_i+a_i X_i).
$$
For its uniform coefficients $k_T$ put
$$
 f_S=\sum_{T\supseteq S}k_T\prod_{j\in T\setminus S}x_j,
 \qquad w_S=\prod_{j\in S}v_j .
$$
The biased coefficient is $\sqrt{w_S} f_S$ by expansion. Hence $z=f_\varnothing$ and $P_i=f_{\{i\}}$. Define
$$
 Q_i=2^{-8}\prod_{j\ne i}(1+\sigma_{ij}x_j),\qquad
 e_i=-\log_2 Q_i+\sum_{j\ne i} H_2((1+x_j)/2)
$$
where $H_2$ is binary entropy. With $g_i=1-(t_i+a_i x_i)^2$, the value of $\Psi$ for $N$ before substituting any gates at the core bits is
$$
\begin{aligned}
 &\sum_{S\ne\varnothing} w_S(h(f_S)-f_S^2\log_2 w_S)
 +(1-z^2)(C+\log_2(1-z^2))-C\sum_i v_iP_i+\sum_iQ_i D_i,\\
 D_i={}&\Psi(B_i)-g_i\log_2 g_i-v_i(h(a_i)-a_i^2\log_2 v_i)
 -C(g_i-v_i a_i)+(g_i-v_i a_i^2)e_i . \tag{2}
\end{aligned}
$$

Indeed $E_i$ has spectral mass $Q_i$ and normalized spectrum a product with absence probability $(1+\sigma_{ij}x_j)/2$ on each fixed bit. Its entropy before normalization is $Q_i e_i$. Every frequency meeting a private block uses exactly one such block, with coefficients from $E_i$ times those of $B_i$ other than its empty and marker-only terms. The latter remaining spectrum has mass $g_i-v_i a_i^2$. The influence on private bits is $Q_i(I(B_i)-v_i a_i)$. These facts give (2) by $h(rs)=r^2 h(s)+s^2 h(r)$.

## Standard subgates

A chain feeds the preceding gate into the next gate's marker and keeps the original marker. Start with $R_0(y,t)=t$ of marker $y$. Use $W_j=N(R_j)$ and take $R_{j+1}$ to be four copies of $W_j$ in a chain. These gates are balanced. They change sign upon flipping all inputs and permuting positions by a permutation fixing the marker. Indeed $(r,c)\mapsto(r+c,r-c)$ interchanges the two classes of directions and fixes the origin. Extend this permutation by the corresponding permutations in the private gates and induct over chains.

Put $q=1/256$. For uniform inputs let $m_j,p_j$ be the pivotal probabilities of the respective markers of $R_j,W_j$. Starting with $m_0=\Psi(R_0)=0$ the recursion is
$$
\begin{aligned}
 p_j&=q(57+m_j),\qquad m_{j+1}=p_j^4,\\
 \Psi(W_j)&=H\left(L+m_j\sum_i X_i E_i\right)+144q-266q C\\
 &\qquad +9q\left(\Psi(R_j)-h(m_j)-16m_j^2\right),\\
 \Psi(R_{j+1})&=(1+p_j+p_j^2+p_j^3)\Psi(W_j).
\end{aligned}
$$
The first equality uses the singleton coefficients $57q$ of $L$, directly checked by summation. The others follow from (1) and (2), with $H$ of the real function denoting its sum of $h$ over coefficients.

For $j=12,13$ the checker gives $0.0024<m_j<0.0025$. For a standard edge gate $R_j$ with uniform private bits and marker mean $x$ of absolute value at most $0.001$, use $a_i=m=m_j$, $t_i=0$ and Gu's lower estimate
$$
 D_i\ge \Psi_0(R_j)-C(1-m)-h(m)-x^2/30+(1-m^2)e_i. \tag{3}
$$
To verify it write the gate as $A+Y D$ with marker $Y$ and pivotal indicator $D$. Its private influence is affine in $x$ and even by the sign symmetry, hence constant. For private frequencies $T\ne\varnothing$ the entropy is the sum of $h(A_T+xD_T)+h(\sqrt{1-x^2}D_T)$ in uniform private Fourier notation. This sum is even. For $D_T\ne0$ put $r=A_T/D_T$. Beyond constant and linear terms the summand changes by
$$
 D_T^2\left[h(r+x)-h(r)-x h'(r)+h(\sqrt{1-x^2})\right].
$$
Use $h''(u)/2=-2\log_2|u|-3/\ln 2$, integrable across zero. The loss after linear terms cancel is at most
$$
 x^2\sum D_T^2(3/\ln 2+2\log_2(|r|+0.001)).
$$
Here the sum is over nonempty private frequencies with $D_T\ne0$. Their weights sum to $m-m^2$, and $\sum A_T^2\le1-m$, so the weighted mean of $|r|$ is at most $1/\sqrt m$. Jensen bounds the displayed loss by $0.0025 x^2(3/\ln 2+2\log_2 21)<x^2/30$. The private spectral mass stays $1-m^2$. This proves (3).

## The four passes

Use a signal of mean $b\in[434,452]10^{-6}$, taking a separate sign for each occurrence. Unless specified, inputs are uniform signs. Put $U=\{1,2,3,6\}$ and $V=\{4,5,7,8\}$. The following instructions specify one round.

* Make $B$ from the four layers of $R_{13}$ by replacing only the four $U$ inputs of the outermost $W_{12}$ by signals.
* Start a new chain with $W_{13}$. Give it signals at $U$. On its four edges at $V$ use $B$ in place of $R_{13}$, retaining the edge markers. Call this first layer $D$.
* Given three supplies $Y_1,Y_2,Y_3$, follow $D$ by three layers of ordinary $W_{13}$, each taking the previous layer at bit zero. At the $i$th of these layers give the four $U$ positions copies of $Y_i$. Denote this chain by $A$.
* For a gate $X$ let $J(X)$ be $N(A)$ with each core input replaced by a copy of $X$. The marker of the corresponding $A$ uses that very same output of $X$.

A pass starts at a uniform bit $X_0$ and forms $X_j=J(X_{j-1})$. For the first pass all three supplies are uniform. Subsequent supplies come from the indicated **indices of the immediately preceding pass**.

| Pass | Supplies | Steps |
| --- | --- | --- |
| 1 | Uniform | 8 |
| 2 | $(8,6,3)$ | 7 |
| 3 | $(7,5,3)$ | 7 |
| 4 | $(7,4,4)$ if $b\le444\cdot10^{-6}$, otherwise $(7,6,2)$ | 7 |

Finish by three successive applications of $W_{12}$ to nine copies of the last output. The choice of branch depends only on the exact gate mean, never the realized inputs.

For clarity, (2) on an altered edge requires the marked gate's mean $z_i$, its marker pivot $a_i$, and its $\Psi$ under the given input bias. Take $t_i=z_i-a_ix_i$. For $B$ the pivot is the outer pivot times $p_{12}^3$, and (1) adds the outer pivot times $(1+p_{12}+p_{12}^2)\Psi(W_{12})$ to the outer value. For the chain $A$ multiply the four bit-zero pivots. At each of its last three levels add the bit-zero pivot times the preceding value and the sum of $U$ pivots times the supply value. At $J$ add the sum of core pivots times the value for $X$. These prescriptions count each replacement once.

## Drift and closure

For a fixed branch write $M=M(b)$ for the mean after the round. Let $\psi$ be the lower bound on its $\Psi$ using (3) at every standard edge. The accompanying arithmetic certificate proves on each branch
$$
434\cdot10^{-6}\le M\le452\cdot10^{-6},\qquad
-10^{-8}<bM'-M<0,\quad M'>0,\qquad
\psi+3.87M(M-b)>5\cdot10^{-10}. \tag{4}
$$

Start with a uniform sign OR the event that a uniform 16-bit integer is at least $65536-29$, taking positive signs as true. This is monotone with mean $29/65536$ in the prescribed range. At each step substitute copies of the current gate $G$ of mean $b$ for all signals, obtaining $G'$. The sum of the corresponding pivotal probabilities equals $M'$ since all signal means vary together. Thus $\Psi(G')\ge\psi+M'\Psi(G)$. Set
$$
 \rho(G)=\Psi(G)/b+3.87b-0.002,\qquad \lambda=bM'/M .
$$
By (4),
$$
 \rho(G')\ge\lambda\rho(G)
 +\frac{\psi+3.87M(M-b)}{M}
 +(1-\lambda)(3.87b-0.002).
$$
While $\rho\le0$, its increase exceeds $10^{-6}$, since $0<\lambda<1$ and $(5\cdot10^{-10}-0.002\cdot10^{-8})/(452\cdot10^{-6})>10^{-6}$. The seed has finite $\rho$, so a finite stage has $\rho>0$, hence $\Psi>0$.

Finally feed a $W_{12}$ with a uniform marker, copies of that stage on $U$ and copies of its dual $-G(-x)$ on $V$. The sign-changing permutation above exchanges $U,V$, giving a balanced output. The certificate gives the outer $\Psi$ above $4\cdot10^{-7}$ throughout the interval. The dual has the same $\Psi$, so (1) gives a balanced monotone function with $\Psi>0$. Amplification proves the stated bound.

## Checking (4)

The program uses intervals of integers in units of $10^{-32}$. Arithmetic rounds outwards. Logarithms use Python Decimal at precision 80 with correctly rounded natural logarithms. For arguments between $10^{-32}$ and $10^8$ the absolute error of each natural logarithm is below $10^{-77}$, so even after division by $\ln 2$ and rescaling by $10^{32}$ the error is below one unit. Two units on either side of the truncated integer suffice. The same applies to $1/\ln 2$.

Each function carries intervals for its value and derivative at $443\cdot10^{-6}$ and for half its second derivative on the whole bias interval. Products use the second derivative product rule. The functions $h$ and $\log_2$ use the chain rule. Taylor's theorem bounds values and first derivatives throughout. The program skips identically zero terms, and only for the final balanced closure discards negligible nonnegative core entropy terms of coefficient magnitude below $10^{-10}$ before weighting. All other uses of $h$ on varying arguments check separation from zero.

To bound $bM'-M$ use its midpoint value and derivative $bM''$. The mean is increasing. The last expression in (4) is concave by its certified second derivative. Hence both endpoint tests on each branch suffice. The following bounds round the endpoint results outwards.

| Branch | Range of $10^6 M$ | Lower bound on $10^{10}(\psi+3.87M(M-b))$ |
| --- | --- | --- |
| $(7,4,4)$ | $[439.71,449.86]$ | $6.94$ |
| $(7,6,2)$ | $[434.97,442.82]$ | $5.96$ |

The program verifies this particular finite construction and uses the proved drift inequality to avoid expanding its iterates. It gives no general upper bound.

[Back to overview](README.md)
