# A larger exact interval for the qubit depolarizing channel

**Partial result for Atlas 193.** Write $D_p(\rho)=(1-p)\rho+pI/2$. In this convention the total probability of a nonidentity Pauli error is $q=3p/4$. Set

$$
 x=\frac{1364538}{10^7},\qquad N=1+3x^2,\qquad
 p_0=\frac{4x^2}{N}=\frac{1861963953444}{26396472965083}.
$$

For $0\le p\le p_0=0.07053836154\ldots$ the unassisted quantum capacity in qubits per use is

$$
 Q(D_p)=1-h_2(q)-q\log_2 3.
$$

Here $h_2$ is binary entropy. The maximally mixed input is the unique optimizer of coherent information at every block length, including at $p_0$. We also obtain a criterion for heterogeneous products of biased Pauli channels below.

The test transfer argument and the form of the certificate are due to [Hongyu Mao and Kun Fang, *The quantum capacity of depolarizing channels: an exact solution in the low-noise regime*, v1, 13 December 2026](https://arxiv.org/abs/2612.20522v1). They use $x=136453/10^6$. We supply a different rational witness for their comparison. The increase in the total Pauli error endpoint is small, from $55858263627/1055858263627$ to $1396472965083/26396472965083$, about $5.8751\cdot10^{-7}$. The proof does not determine the maximal interval of hashing optimality or the capacity throughout the intermediate noise regime.

## Rational witness

We detail the changes needed to apply [Mao and Fang, Section 3.3](https://arxiv.org/pdf/2612.20522v1#page=8). Use their equations (36)–(44) with the new $x$ and

$$
 r=-52870456/10^9,\qquad s=89521737/10^9,\qquad
 c(y)=10^{-14}(1+\lfloor10^{14}\sqrt y\rfloor).
$$

The only requirements on the rounding in that argument are positivity and $c(y)^2\ge y$. In particular $w$ is still a Hermitian contraction with eigenvalues $1,r,s,s$ fixing $v=(1,x,x,x)^T$. The change of $x$ preserves all the Pauli identities. To specify precisely what is checked, let $u=(-3x,1,1,1)^T$, $J$ be the orthogonal projection onto $\{v,u\}^\perp$ and $w=(vv^T+ruu^T/3)/N+sJ$. Use columns

$$
 \ell_0=v,\quad \ell_j=ru/3+s c(N)J e_j\ (1\le j\le3),\qquad
 \ell_{4k+j}=c(N v_{j\oplus k}/v_j)w e_j\ (1\le k\le3,\ 0\le j\le3).
$$

Here $\oplus$ is bitwise exclusive or. For $k_i=\lfloor i/4\rfloor$ write $D_k$ for the diagonal matrix of commutation signs of Pauli $k$ with $I,X,Y,Z$, and $\chi_{kl}=(D_k)_{ll}$. Form $b$ by stacking $D_{k_i}\ell_i$. For a matrix in four-by-four blocks define

$$
 G(M)_{ij}=\chi_{k_i k_j} D_{k_i}D_{k_j}M_{ji}D_{k_i}D_{k_j}.
$$

The accompanying [Python verifier](Checks.md) contains 736 integers in units of $10^{-9}$. They specify the upper triangles of $h,S,R$ in the orbit order just before equation (46) of Mao and Fang. The three lists have lengths 17, 364 and 355. Apply all simultaneous permutations of the nonzero base-four digits and transposition, using the least index pair in each orbit. Fill $h$ with diagonal $N$ and zero off-diagonal entries within each group $k_i$. Across groups use the supplied entries except that $h_{i0}=h_{0i}=Nv^T\ell_i/(1-x^2)$ for $i\ge4$. Fill $S,R$ outside row and column zero using the supplied entries. The exceptions $R[4i,j]$ and their transposes for $i>0$, $1\le j\le3$ are fixed by component $j$ of

$$
 (D_{k_i}v)^T R_{i0}=(h_{i0}D_{k_i}v-N\ell_i)^T.
$$

Here brackets indicate scalar indices and $R_{i0}$ denotes a block. Complete row and column zero of both matrices to kill $t=e_0\otimes v$, taking the diagonal last.

Set $A=h\otimes I_4$, $Y=bb^T+S$, $Z=Y+G(R)$. The following table gives the full number of certified positive pivots.

| Matrix | Removed index | Positive pivots |
|---|---|---:|
| $h$ | none | 16 |
| $G(Z+Y)$ | none | 64 |
| $A+Z$ | none | 64 |
| $S$ | 0 | 63 |
| $R$ | 0 | 63 |
| $A-Z$ | 0 | 63 |

Run `python -B qubit3verify.py` with the Python standard library. The verifier checks symmetry and verifies exact annihilation of $t$ for the last three matrices. Any vector can be reduced to one with first component zero by subtracting a multiple of $t$. Thus each reduced test suffices. For each Schur update $m_{ij}-m_{ki}m_{kj}/m_{kk}$ the program encloses entries in intervals with denominator $2^{256}$. The four endpoint products bound the numerator. The divisor is positive by the preceding pivot check, so each quotient extremum uses one of its two endpoints according to sign. Integer floor and ceiling round outward. Induction proves that every exact pivot is positive. The conic search used to find the integers is unnecessary for verification.

As an independent indexing check, the Universal Engine minimized the six-digit pair value over three distinct images of digits $1,2,3$, using both orders of each pair. Across 8,142 finite minimizations the least representatives and their multiplicities agreed with the explicit orbits. This check concerns indexing alone.

## From the witness to capacity

Write $B$ for the receiver channel, $E$ for its complement, $\pi=I/2$, and $D_B,D_E$ for the output relative entropies of an arbitrary joint input against the corresponding outputs of $\pi^{\otimes n}$. All entropies use bits. The pivot tests give precisely equation (45) since $G$ is involutive. By Mao and Fang's Lemma 3.3 and equations (38)–(42), the five positive semidefinite differences imply the operator domination and trace estimate of their equation (9) at every tensor power. The contraction and projection identities there follow from $w v=v$ and $\|w\|=1$. Their Lemma 2.2 therefore gives $D_E\le D_B$ for $B=D_{p_0}$, with no restriction on the joint input.

In fact this comparison holds at some $p_1>p_0$. Keep all 736 free entries and $r,s$ fixed while varying $x$ continuously near its specified value. For each occurrence of $c(y)$ use $\sqrt y$ plus its strictly positive rounding surplus at the original value, using the same surplus for every occurrence of $c(N)$. All matrices now depend continuously on $x$. The identities $St=Rt=(A-Z)t=0$ persist algebraically by the completion above and equation (46). In particular the missing component zero of (46) follows by multiplying by $v$ and using $v^T D_{k_i} v=1-x^2$ for $k_i\ne0$, and $v^T\ell_i=0$ for $1\le i\le3$. Every tested principal matrix is positive definite, an open condition. The same proof thus works for slightly larger $x$, and $4x^2/N$ is strictly increasing.

More generally take any finite list of Pauli channels $B_j$ with error distributions $a_j$ on $I,X,Y,Z$. Suppose each can be followed by a channel $F_j$ with $F_j B_j=D_{p_0}$. Then

$$
 Q\left(\bigotimes_j B_j\right)=\sum_j(1-H(a_j)).
$$

Indeed, for any number of copies of this product let $B$ denote the whole receiver and $E$ its complement. Subsequent processing by the $F_j$ and then independent replacements of probability $\delta=(p_1-p_0)/(1-p_0)>0$ produces a product of $D_{p_1}$ channels. The enlarged environment contains the original environment by discarding the new dilation registers. Relative entropy is invariant under changes of complementary dilation and decreases under discarding. At the receiver, the replacement step contracts relative entropy against the product of maximally mixed states by at most a factor $1-\delta$ by Mao and Fang's equation (8). Applying the comparison at $p_1$ between these steps yields $D_E\le(1-\delta)D_B$.

Every receiver reference is maximally mixed. In the usual Pauli dilation the environment reference is diagonal with probabilities $a_j$, and its joint diagonal is the product of these probabilities for every input since every error string is unitary. Hence the coherent information minus its maximally mixed value equals $D_E-D_B\le-\delta D_B$. Zero probabilities can be dropped. Equality forces the receiver output to be maximally mixed and therefore forces the same input, since each $B_j$ has invertible composition $D_{p_0}$ with $F_j$. Maximizing at every block length and applying the quantum coding theorem in its regularized coherent information form gives the product formula. For $B_j=D_p$ with $p\le p_0$, take $F_j=D_{(p_0-p)/(1-p)}$ to obtain the asserted interval.

For a concrete biased case let $\lambda_i=1-2\sum_{j\ne0,i}a_j$ be the three positive Pauli eigenvalues of one channel and $\eta=1-p_0$. It suffices that $1+\eta/\lambda_i\ge\eta/\lambda_j+\eta/\lambda_k$ for all distinct $i,j,k$. These are exactly the nonidentity probability conditions for a Pauli postprocessing with eigenvalues $\eta/\lambda_i$, and its identity probability is positive. In particular every error distribution of total nonidentity mass $e\le(1-\eta)/(2(1+\eta))$ qualifies, since $1-2e\le\lambda_i\le1$ implies $2\eta/(1-2e)\le1+\eta$.
