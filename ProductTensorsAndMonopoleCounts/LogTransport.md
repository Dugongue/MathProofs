# Computing an entropic coupling from rational log weights

Let \(a\in\mathbb Q_{>0}^m\) and \(b\in\mathbb Q_{>0}^n\) each sum to one. Let \(\ell_{ij}\) be finite rational numbers at every entry. Denote by \(P^*\) the minimizer, over couplings of \(a,b\), of
\[
 \sum_{ij} P_{ij}(\log P_{ij}-\ell_{ij}),\qquad 0\log0=0.
\]
**Theorem.** Given the binary rational data and \(k\ge0\), a deterministic algorithm returns a rational coupling with exactly the prescribed marginals and entrywise \(\ell^1\) distance at most \(2^{-k}\) from \(P^*\). Its bit complexity is polynomial in the binary input length and \(k\), using the nonexpansive cube solver in OpenAI’s linear-programming manuscript. In particular for \(\ell=-\beta C\) with rational cost and positive rational inverse temperature the bit length of \(\beta\) suffices. The statement concerns absolute error on the coupling. It permits arbitrarily small positive entries and supplies no relative-error guarantee on them. [OpenAI, “Approximation in max norm” in the contractions section](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Strongly-polynomial-linear-programming-November-24-2026/build/contractions.tex)

## A bounded log update without a prescribed normalization

Given column potentials \(v\), set
\[
 u_i(v)=\log a_i-\log\sum_j\exp(\ell_{ij}+v_j),\quad
 P_{ij}(v)=\exp(\ell_{ij}+u_i(v)+v_j),\quad
 F_j(v)=\log b_j-\log\sum_i\exp(\ell_{ij}+u_i(v)).
\]
Then \(P(v)\) has rows \(a\), total mass one and column sums \(s_j=b_j\exp(v_j-F_j(v))\). Both log updates reverse order and are 1-Lipschitz in sup norm by the elementary log-sum-exp inequality. Hence their composition \(F\) is nonexpansive. It commutes with adding a common constant to every coordinate. The minimizer exists by compactness, is unique by strict convexity, and is positive: mixing a putative minimizer with \(ab^\mathsf{T}\) has derivative \(-\infty\) at zero if any entry vanishes. First-order optimality on the space of zero row and column sums gives \(\log P^*_{ij}-\ell_{ij}\) as a sum of row and column potentials. Thus \(P^*=P(v^*)\) and \(F(v^*)=v^*\).

For every \(v\) the range of the coordinates of \(F(v)\) is at most
\[
 R=\log(\max b/\min b)+\max_i(\max_j\ell_{ij}-\min_j\ell_{ij}).
\]
Indeed two column sums of the exponentials in \(F\) differ by a ratio bounded by the largest of their termwise ratios. Choose a computable power of two \(B\ge\max(1,R)\); the bit length of the marginals bounds the logarithmic term from above, so rounding an exact logarithm is unnecessary. Translate \(v^*\) by a constant so \(\|v^*\|_\infty\le B\). Apply the source solver on the unit cube to
\[
 x\longmapsto B^{-1}\operatorname{clip}_{[-B,B]}F(Bx),
\]
where clipping is coordinatewise. For dyadic \(\varepsilon>0\), a residual of \(\varepsilon/B\) gives \(v=Bx\) within \(\varepsilon\) of the clipped update.

## Why clipping certifies the original coupling

The oscillation bound prevents an upper-face overflow and a lower-face overflow at different coordinates. If \(F_j\ge-B\) everywhere, the clipped values are at most the raw values. Hence \(s_j\le e^\varepsilon b_j\) for every column. Otherwise \(F_j\le B\) everywhere, the clipped values are at least the raw values, and \(b_j\le e^\varepsilon s_j\) for all \(j\). In either case the two mass vectors both sum to one. Twice the positive excess on the dominated side bounds the full discrepancy and gives
\[
 \delta=\|s-b\|_1\le 2(e^\varepsilon-1).
\]
This implication, including both faces, has a Lean proof. [Formal statement and proof](ClippedMarginals.lean)

For strictly positive probability arrays use natural logarithms in relative entropy. Cancelling the row contributions yields the exact identity
\[
 D(P(v)\Vert P^*)+D(P^*\Vert P(v))=(s-b)\cdot(v-v^*).
\]
Since both potentials are in the box and Pinsker's inequality applies in each direction,
\(\|P(v)-P^*\|_1^2\le2B\delta\).
For \(\eta=2^{-k}\) choose \(\varepsilon=\eta^2/(32B)\). Then \(\delta\le4\varepsilon\le\eta/8\) and \(\|P(v)-P^*\|_1\le\eta/2\).

## Precision and exact rational marginals

The requested number of residual bits in the unit cube is \(O(k+\log B+1)\). At a dyadic query, compute each log-sum-exp by subtracting its largest argument. To obtain precision \(t\), terms smaller than \(-O(t+\log(m+n)+1)\) after this shift can be dropped with absolute error less than \(2^{-t}\) in the sum; at least one term is one. The remaining exponentials have polynomial-size arguments and logarithms are evaluated on sums bounded below by one. Input perturbations propagate nonexpansively in sup norm, so a constant number of guard bits at each log update, plus the bits for the number of terms in the sums, suffices. Standard dyadic algorithms for exp and log on these ranges have polynomial bit cost. The integer parts of all intermediate log coordinates have polynomial bit length even when their magnitudes are exponential. Clip and round oracle replies in the normalized cube to the solver's stated tolerance. This realizes its oracle in polynomial bit time without constructing a binary expansion of \(\exp(\ell_{ij})\).

For the output, compute certified nonnegative rational lower approximations to the conditional probabilities in each row of \(P(v)\), within \(\eta/(32n)\) of each true probability, using shifted row exponentials. Put the unassigned row probability into one specified entry, then multiply by \(a_i\). The resulting rational \(P_0\) has the exact rows and differs from \(P(v)\) by at most \(\eta/16\) in total. Using upward absolute-error bounds and truncation at zero gives such lower approximations even for exponentially small entries. In any excess column move mass within rows from positive entries to deficient columns, taking each transfer to be the smallest of the entry, the excess and the deficit. This takes polynomially many rational operations: original excess-column entries are only depleted, and each transfer empties an entry, finishes an excess, or fills a deficit. The \(\ell^1\) change equals the original column discrepancy of \(P_0\), at most \(\delta+\eta/16\). The common denominator formed from all input and approximant denominators has polynomial bit length and suffices for these transfers. The triangle inequality gives error at most \(\eta/2+\eta/16+\delta+\eta/16\le\eta\). This proves the theorem.

## An iteration with a small spectral gap

For \(a=b=(1/2,1/2)\) and log weights \(0\) on the diagonal and \(-\beta\) off the diagonal, the derivative of one full log scaling sweep at the symmetric fixed point has eigenvalue
\[
 \left(\frac{1-e^{-\beta}}{1+e^{-\beta}}\right)^2
\]
on the antisymmetric direction. Each half sweep differentiates to the negative of the row-normalized symmetric \(2\times2\) kernel, so the formula follows by squaring. The linearized gap is asymptotic to \(4e^{-\beta}\), although the bit length of integral \(\beta\) grows only logarithmically. The complexity result bounds construction of an accurate coupling using the cube solver. It gives no corresponding convergence rate for ordinary Sinkhorn sweeps.

Earlier scaling algorithms also give polylogarithmic dependence on inverse error, and truncation in log coordinates is established numerical practice. The argument above connects the cube solver to an exactly feasible coupling for binary log inputs through the one-sided clipping and symmetrized-entropy estimates. [Allen-Zhu, Li, Oliveira and Wigderson](https://www.math.ias.edu/~avi/PUBLICATIONS/Allen-ZhuLiOlWi_2017FOCS.pdf) · [Altschuler, §3.10](https://jasonaltschuler.github.io/altschuler_PhD_thesis.pdf)