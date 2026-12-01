# The two unrestricted deletion-channel entropy conjectures

Let \(\mathcal A\) be a finite alphabet of size \(q\ge2\). Write \(X\) for a uniformly random word of length \(N\). Independently choose an increasing \(m\)-subset \(S\) of the coordinates, uniformly, and report \(Y=X|_S\). This is the fixed-count deletion channel, also the independent deletion channel conditioned on received length. Denote the posterior distribution of \(X\) given \(Y=y\) by \(P_{N,y}\).

**Theorem 1.** For every \(N>m\ge1\), the constant received words are exactly the minimizers of Shannon posterior entropy. Their posterior probability vectors majorize those of every other received word. The same equality classification holds for every Rényi order \(0<\alpha\le\infty\). The Shannon conclusion holds for every finite alphabet and every deletion count \(N-m>0\).

**Theorem 2.** The unrestricted conjecture that the two alternating binary words maximize Shannon posterior entropy is false. At the fixed received length \(m=348\), the word \(y=(011001)^{58}\) has strictly higher entropy than either alternating word for every sufficiently large transmitted length \(N\). This gives arbitrarily large deletion counts. The separate questions about three deletions or three insertions remain open here.

Atashpendar, Roscoe and Ryan proposed both extrema in 2015. The finite minimization had been established for one and two deletions, and the asymptotic minimization for each fixed received length as \(N\) grows. The argument for Theorem 2 uses a separately reported, previously certified autocorrelation witness, with a finite-transmission entropy bridge proved below. [Original paper](https://orbilu.uni.lu/handle/10993/21251) · [One and two deletions](https://arxiv.org/abs/1802.00703) · [Asymptotic minimization and Conjecture IV.4](https://arxiv.org/html/1807.11609) · [Autocorrelation witness](https://www.trureturing.org/research/atashpendar-mestel-roscoe-ryan-2018-kappa-alternating-minimizer/) · [Three-error conjectures](https://arxiv.org/html/2611.01064v1#S6.SS2)

## Coordinate compression of weighted matching constraints

The probabilistic statement underlying Theorem 1 works for an arbitrary finite family of coordinate subsets with nonnegative weights. For each subset \(S\), specify a letter \(\ell_{S,i}\in\mathcal A\) for each \(i\in S\), and put
\[
Z(x)=\sum_S w_S\,\mathbf 1\{x_i=\ell_{S,i}\text{ for all }i\in S\}.
\]
Repeated subsets are allowed. For any fixed letter \(a_*\), let \(Z_*(x)\) be the same weighted sum with every required letter replaced by \(a_*\).

**Compression lemma.** On the uniform cube, \(Z_*\) dominates \(Z\) in convex order. For any strictly convex function the expectation increases strictly precisely when two positive-weight constraints demand different letters at a shared coordinate.

Fix a coordinate \(i\) and all the other input letters. Constraints omitting \(i\) contribute a fixed amount \(c\ge0\). For each letter \(a\), let \(u_a\ge0\) be the sum of weights of constraints requiring \(a\) at \(i\) whose other requirements are met. The \(q\) values on this fiber are \(c+u_a\). Aligning all \(i\)-requirements to \(a_*\) replaces them by \(c+U\) and \(q-1\) copies of \(c\), where \(U=\sum_a u_a\). When \(U>0\), \(c+u_a\) is a convex combination of \(c\) and \(c+U\) with coefficient \(u_a/U\) on the latter. Summing the convexity inequalities proves
\[
\sum_{a\in\mathcal A}f(c+u_a)\le f(c+U)+(q-1)f(c).
\]
For \(U=0\) both sides agree. Strict convexity makes the inequality strict if two distinct letters have positive total weights on the fiber. Average over the other coordinates and compress one coordinate after another.

If two constraints conflict at \(i\), compress \(i\) last. On the fiber with all other letters \(a_*\), both constraints then contribute positive weights in different letter classes, so the total expectation increases strictly. If there are no such conflicts, a coordinatewise permutation of the alphabet already takes every positive requirement to \(a_*\), preserving the uniform measure and the whole distribution. This proves the equality classification.

## Posterior majorization and sharp extrema

For uniform masks, the likelihood numerator is the embedding count
\[
Z_y(x)=\#\{S: |S|=m,\ x|_S=y\}.
\]
Its sum over \(x\) is \(M=\binom{N}{m}q^{N-m}\) because each mask hits \(y\) on exactly \(q^{N-m}\) words. Thus the posterior vector has entries \(Z_y(x)/M\). The compression lemma proves the convex-sum inequalities for these equal-sum vectors. They imply majorization, since applying \(f(s)=(s-t)_+\) and minimizing \(kt+\sum_x (Z_y(x)/M-t)_+\) over \(t\) gives the sum of the \(k\) largest entries for each \(k\).

For a nonconstant word choose \(1\le j<m\) with \(y_j\ne y_{j+1}\). Compare the mask \((1,2,\ldots,m)\) with the mask \((1,2,\ldots,j-1,j+1,j+2,\ldots,m+1)\). At input position \(j+1\) these masks require \(y_{j+1}\) and \(y_j\), respectively. Compression is therefore strict for \(f(s)=s\log s\) and every strictly convex function. For Rényi entropy, use \(s^\alpha\) at \(\alpha>1\) and \(-s^\alpha\) at \(0<\alpha<1\), together with the sign of \(1/(1-\alpha)\). At \(\alpha=\infty\), the maximum possible numerator \(\binom Nm\) is realized for a constant received word. The conflicting masks prevent any input from realizing that numerator for a nonconstant received word. This proves Theorem 1.

The minimum at Shannon order has the explicit value
\[
\log M-\frac{1}{M}
  \sum_{r=m}^{N}\binom Nr(q-1)^{N-r}\binom rm\log\binom rm .
\]
Indeed the numerator for \(y=a_*^m\) is \(\binom rm\) when the input contains \(r\) copies of \(a_*\). For \(m=N\) the posterior is a point mass for every \(y\), and for \(m=0\) it is uniform. At Rényi order zero every length-\(m\) received word has the same support size. A left-to-right greedy scan counts independent matching successes of probability \(1/q\) up to the \(m\)-th success. After that success one can continue the scan with any fixed target letter, maintaining the same Bernoulli law. The event of at least \(m\) successes is exactly compatibility with \(y\).

The proof extends to arbitrary mask weights independent of the input, including fixed-count position-dependent deletions. A single positive normalization works for all \(y\), since each mask has size \(m\). The exact equality criterion is that all positive-weight masks assign consistent letters to each shared input coordinate.

## From autocorrelation to the entropy comparison

Use natural logarithms in this section. For binary words let \(U_y=2^m Z_y(X)/\binom Nm\). It has mean one, and the posterior is \(2^{-N}U_y(x)\). Hence
\[
H(P_{N,y})=N\log 2-\mathbb E[U_y\log U_y].
\]
For fixed \(m\), changing one bit of \(X\) changes \(U_y\) by at most \(L/N\) with \(L=2^m m\), because only the \(\binom{N-1}{m-1}\) masks containing that coordinate matter. The bounded-differences inequality gives \(\Pr(|U_y-1|\ge t)\le 2e^{-2Nt^2/L^2}\). Integrating \(3t^2\) against this tail gives \(\mathbb E|U_y-1|^3\le 2L^3 N^{-3/2}\). On \(u\ge1/2\), the third derivative of \(u\log u\) has magnitude at most four along the segment to one. On \(0\le u<1/2\), the absolute difference between \(u\log u\) and its second Taylor polynomial at one is at most one, while \(|u-1|^3\ge1/8\). Consequently
\[
\bigl|\mathbb E[U_y\log U_y]-\tfrac12\operatorname{Var}(U_y)\bigr|
\le 16 L^3 N^{-3/2}.
\]
[Bounded differences](https://www.cambridge.org/core/books/abs/surveys-in-combinatorics-1989/on-the-method-of-bounded-differences/AABA597B562BDA7D89C6077E302694FB)

For the leading variance difference, expand \(U_y\) as the average over masks \(S\) of \(2^m \mathbf 1\{X|_S=y\}\). If two masks \(S,T\) are disjoint, the covariance is zero. If their intersection is a single position having ranks \(r,s\) in the two masks, the covariance is \(2\mathbf 1\{y_r=y_s\}-1\). For each pair of ranks the number of ordered masks with this type is
\[
\binom{N}{2m-1}\binom{r+s-2}{r-1}\binom{2m-r-s}{m-r}.
\]
Choose the union, then interleave the two masks below and above the shared position. For an intersection of size \(j\ge2\), the covariance is \(2^j\) times the indicator of agreement on the intersection, minus one. The absolute difference between its values for two words is at most \(2^m\). For two independent uniform masks the probability of intersection size at least two is at most \(\binom m2^2/\binom N2\), by the expected number of shared pairs. Writing \(\kappa^2(y)\) for equation (11) of Atashpendar et al., we obtain
\[
H(P_{N,y})-H(P_{N,a})
=\frac{\binom{N}{2m-1}}{\binom Nm^2}\left(\kappa^2(a)-\kappa^2(y)\right)+O_m(N^{-3/2}).
\]
The centered covariance term \(-1\) for single overlaps cancels in the comparison because it is independent of the pattern.

For the length \(m=348\) witness from the cited autocorrelation refutation, the exact integer \(\Delta=\kappa^2(A_m)-\kappa^2((011001)^{58})\) is positive. The companion checker independently evaluates this double sum. The leading binomial ratio is \(\Theta_m(1/N)\), so the entropy difference is strictly positive eventually. Complementing all input and output bits preserves the posterior entropy, proving the comparison with both alternating words.

An explicit sufficient transmitted length follows from the same bounds. Put \(c_m=(m!)^2/(2^{2m-1}(2m-1)!)\) and \(C_m=32L^3+2^{m+1}\binom m2^2\). For \(N\ge4m\) the binomial ratio is at least \(c_m/N\), since all \(2m-1\) factors in its upper numerator are at least \(N/2\). The higher-intersection contribution to half the variance difference has absolute value at most \(2^{m+1}\binom m2^2/N^2\). Thus \(N\ge4m\) and \(N>(C_m/(c_m\Delta))^2\) suffice. The companion checker verifies both inequalities at \(N=2^{3554}\) by exact rational arithmetic.
