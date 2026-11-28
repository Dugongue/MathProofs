# Maximal diagonal plethysm multiplicities at fixed and unrestricted length

Put \(a_\lambda(n[n])=[s_\lambda]h_n[h_n]\) and \(N=n^2\). Panova's Open Problem 6.11 asks about the maximum over partitions \(\lambda\vdash n^2\) of a prescribed fixed length, and gives a displayed logarithmic lower bound. The growth is faster than polynomial at every fixed length at least two. For Open Problem 6.6 we also obtain the exact unrestricted exponential rate. [Panova, Open Problems 6.6 and 6.11](https://arxiv.org/html/2305.02553#S6).

**Theorem 1.** For fixed \(k\ge2\), let \(M_k(n)=\max_{\lambda\vdash n^2,\ \ell(\lambda)=k}a_\lambda(n[n])\). Then
\[
\log M_k(n)
=\log\binom{\binom{n+k-1}{k-1}+n-1}{n}+O_k(\log n).
\]
In particular \(\log M_2(n)=2n\log 2+O(\log n)\). For \(k\ge3\),
\[
\log M_k(n)=(k-2)n\log n+
  \bigl(1-\log((k-1)!)\bigr)n+O_k(\log n).
\]
At length one the maximum is one.

**Theorem 2.** Without a length restriction,
\[
\max_{\lambda\vdash n^2}a_\lambda(n[n])=2^{n^2+O(n\log n)}.
\]
The leading constant in the log is thus \(\log 2\) on the \(n^2\) scale.

## Fixed length

The representation \(\operatorname{Sym}^n(\operatorname{Sym}^n\mathbb C^k)\) has dimension
\[
D_k(n)=\binom{\binom{n+k-1}{k-1}+n-1}{n}.
\]
Its decomposition is the sum of \(S_\lambda\mathbb C^k\) with multiplicities \(a_\lambda(n[n])\) over \(\ell(\lambda)\le k\). For such partitions Weyl's dimension formula gives
\[
\dim S_\lambda\mathbb C^k
 =\prod_{1\le i<j\le k}\frac{\lambda_i-\lambda_j+j-i}{j-i}
 \le(n^2+k)^{\binom k2}.
\]
There are at most \((n^2+1)^k\) possible labels. All multiplicities for \(\ell(\lambda)<k\) are individually bounded by \(D_{k-1}(n)\), since their representations survive the Schur-function specialization to \(k-1\) variables. Their collective dimension inside the \(k\)-variable representation is therefore at most
\[
(n^2+1)^k(n^2+k)^{\binom k2}D_{k-1}(n)=o(D_k(n)).
\]
For the last equality, \(D_1=1\), \(D_2=\binom{2n}{n}\), and for \(k\ge3\) the ratio to \(D_{k-1}\) grows faster than every polynomial, by the following Stirling estimate. Thus, for large \(n\), the labels of length exactly \(k\) account for at least \(D_k(n)/2\) dimensions. The same polynomial bound on the number and dimensions of those labels gives
\[
\frac{D_k(n)}{2(n^2+1)^k(n^2+k)^{\binom k2}}
\le M_k(n)\le D_k(n).
\]
For \(k\ge3\), write \(Q=\binom{n+k-1}{k-1}=n^{k-1}(1+O_k(1/n))/(k-1)!\). Then \(\log D_k=n\log Q-\log(n!)+O(n^2/Q)\), by expanding \(\log(1+j/Q)\) in the factors of the binomial coefficient. Stirling's formula gives the asserted terms. The central binomial estimate gives the case \(k=2\). At \(k=1\) the symmetric power is one-dimensional and only the one-row label survives. This proves Theorem 1.

## Unrestricted length via two block partitions

Let \(H=S_n\wr S_n\) be the stabilizer of a partition of \([N]\) into \(n\) unordered blocks of size \(n\). The Frobenius characteristic of the permutation representation \(\operatorname{Ind}_H^{S_N}1\) is \(h_n[h_n]\): the action on the blocks gives the outer complete symmetric function, while permuting the \(n\) points in each block gives the inner one. Hence its endomorphism algebra has dimension
\[
\sum_{\lambda\vdash N} a_\lambda(n[n])^2=|H\backslash S_N/H|.
\tag{1}
\]
For the last equality one can either use the double-coset basis of the endomorphism algebra or count invariant entries of an operator on ordered pairs of points of the permutation representation.

Given two block partitions, temporarily order their respective blocks. Their intersection sizes form an \(n\times n\) nonnegative integer array whose row and column sums all equal \(n\). Every such array occurs by taking disjoint labelled cells of the stipulated sizes. Two ordered pairs have the same intersection matrix exactly when a permutation maps their cells bijectively. Forgetting the orders allows independent row and column permutations. Consequently if \(C_n\) counts these labelled arrays, then
\[
\frac{C_n}{(n!)^2}\le |H\backslash S_N/H|\le C_n.
\tag{2}
\]

To estimate \(C_n\), first impose only the row sums. The number of arrays is \(T_n=\binom{2n-1}{n-1}^n\). For fixed row sums, the count is largest at the balanced column sums \((n,\ldots,n)\). To see this, select two columns with totals \(a,b\) and \(a>b+1\). Fix the other columns. In each row the remaining two entries have a prescribed sum \(m_i\ge0\), so the number of fillings with first-column total \(a\) is the coefficient of \(z^a\) in
\[
\prod_{i=1}^n (1+z+\cdots+z^{m_i}).
\]
Its coefficient sequence is symmetric and unimodal. This follows because each symmetric unimodal nonnegative finite sequence is a nonnegative sum of interval indicators with the same center. Convolution of two such interval indicators is symmetric unimodal, and the centers add. Therefore moving \((a,b)\) to \((a-1,b+1)\) weakly increases the count for each fixed choice of the other columns. Summing and repeating the balancing steps proves the claim.

There are \(\binom{n^2+n-1}{n-1}\) nonnegative column-sum vectors of total \(n^2\). By the maximality just proved,
\[
\frac{T_n}{\binom{n^2+n-1}{n-1}}\le C_n\le T_n.
\]
The central binomial estimate gives \(\log T_n=n^2\log4+O(n\log n)\); the logarithm of the denominator is \(O(n\log n)\). The same leading rate holds for the double cosets by (2).

Finally there are at most \(e^{O(n)}\) irreducible labels \(\lambda\vdash n^2\). One elementary estimate bounds the number of partitions of \(N\) by \(e^{\sqrt N}\prod_{j\ge1}(1-e^{-j/\sqrt N})^{-1}\), whose logarithm is \(O(\sqrt N)\) by the geometric-series expansion. The square root of (1) thus differs from the largest multiplicity by at most a factor \(e^{O(n)}\). Taking logarithms proves Theorem 2.

## What the answers cover

Theorem 1 proves the displayed lower-bound goal of Open Problem 6.11 for all nontrivial lengths, with an explicit logarithmic asymptotic. It also refutes polynomial growth if the prose is read as asserting a polynomial upper bound. At length one the multiplicity is exactly one. The \(k=2\) exponential rate is implicit in the classical rectangle formulas, also used in our previous study of Panova's central two-row problem. The fixed-length dimension argument gives the result at every length without a central-shape hypothesis. Theorem 2 determines the exponential rate in Open Problem 6.6. A relative asymptotic equivalent for the maximum and identification of maximizing shapes remain open in this argument. The Frobenius characteristic, Weyl dimension formula, and the permutation representation interpretation are standard. Priority for these estimates remains provisional.
