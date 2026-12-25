# The union-closed entropy curve via a sharp k-fold union entropy inequality

Status: written proof, audited once; not peer-reviewed.

## Summary

Take a union-closed family $S$ of sets and a probability law on $S$ under which every element of the underlying set lies in the
random set with probability at most $u$. The residual entropy curve $E(u)$ is the largest possible ratio of the
entropy of such a law to $\log|S|$. A single biased bit shows $E(u) \ge h(u)/\log 2$, where $h$ is the binary
entropy. The preprint *The residual entropy curve of union-closed families* (Hexagon 2612.07043) asks whether
this one-bit value is the truth, and for the constant $\lim_{u\to0}E(u)/(u\log(1/u))$, which it places between
$1/\log 2$ and $e$.

We prove a sharp inequality for the entropy of the union of $k$ independent samples of a random set, for every
$k \ge 2$ and every frequency cap, extending Sawin's two-sample inequality. As consequences:
$E(u) = h(u)/\log 2$ exactly at every point $u_k = 1 - 2^{-1/k}$, $k \ge 1$; the one-bit bound is exact up to a
factor $1 + O(u^2)$ as $u \to 0$; and the limit constant equals $1/\log 2$.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Lemma 2 (known) | $\psi_k(x) = h(x^k)/(x^{k-1}h(x))$ decreases on $(0,x^*_k]$ and increases on $[x^*_k,1)$, where $(x^*_k)^k + x^*_k = 1$ | [Sharp k-fold union inequality](SharpKFoldUnionInequality.md), Section 2 |
| Theorem 1 (new for $k\ge3$) | For i.i.d. $X_j\in[0,1]$ with mean $x_0$: $\mathbb E\,h(X_1\cdots X_k) \ge c_k(x_0)\,\mathbb E\,h(X)$, with the optimal constant $c_k(x_0) = x_0^{k-1}\psi_k(\max\{x_0,x^*_k\})$, attained | [Sharp k-fold union inequality](SharpKFoldUnionInequality.md), Section 3 |
| Theorem 2 (new for $k\ge3$) | For a random set with all frequencies $\le u$ and $k$ independent copies: $H(A_1\cup\cdots\cup A_k) \ge c_k(1-u)H(A)$, sharp for every $u$ | [Sharp k-fold union inequality](SharpKFoldUnionInequality.md), Section 4 |
| Theorem 3 (new) | $E(u) \le 1/c_k(1-u)$ for all $k\ge2$; equals $h(u)/h((1-u)^k)$ when $(1-u)^k\ge u$ | [Entropy curve](EntropyCurveOfUnionClosedFamilies.md), Section 2 |
| Corollary 4 (new) | $E(1-2^{-1/k}) = h(1-2^{-1/k})/\log 2$ for every $k\ge1$ | [Entropy curve](EntropyCurveOfUnionClosedFamilies.md), Section 3 |
| Corollary 5 (new) | $h(u)/\log2 \le E(u) \le h(u)/\big(\log 2 - u^2/(2(1-2u))\big)$ for $0<u\le 1-2^{-1/2}$ (trivially true up to $1/2$) | [Entropy curve](EntropyCurveOfUnionClosedFamilies.md), Section 4 |
| Corollary 6 (new) | $\lim_{u\to0}E(u)/(u\log(1/u)) = 1/\log 2$, with $E(u) = (h(u)/\log2)(1+O(u^2))$ | [Entropy curve](EntropyCurveOfUnionClosedFamilies.md), Section 4 |
| Corollary 7 (the first inequality is elementary; the explicit bounds are new) | In a union-closed family of size $m$, the entropy left after revealing all coordinates of frequency $\le u$ is at least $(1-E(u))\log m$ | [Entropy curve](EntropyCurveOfUnionClosedFamilies.md), Section 5 |

## What is new and what is known

* For $k = 2$, Theorems 1 and 2 are Lemma 3 and Theorem 2 of W. Sawin [S], including both regimes of the
  constant and the sharpness examples (his Examples 4 and 5). The proof of Theorem 1 for general $k$ follows his
  calculus-of-variations argument: a minimising law is supported on at most two points, one of them $0$, because
  the first variation is concave and then convex.
* Lemma 2 is Boppana's inequality [B] for $k=2$ and Ho's theorem [H] in general; we include a short proof.
* For $x_0 \le x^*_k$ the constant of Theorem 1 is the one obtained by averaging Lemma 2, so Theorem 1 shows that
  the averaged pointwise bound is optimal in that range, and gives the optimal larger constant
  $h(x_0^k)/h(x_0)$ for $x_0 > x^*_k$.
* We did not find Theorems 1 and 2 for $k \ge 3$, nor the consequences for $E(u)$, in the literature we checked
  (Sawin [S], Yuster [Y], Wakhare [W], Ho [H], and the Hexagon preprint). Yuster and Wakhare study pointwise
  inequalities of the type of Lemma 2, not mean-constrained ones. The value $E(u_2) = h(u_2)/\log 2$ follows at
  once from Sawin's Theorem 2.
* The Hexagon preprint proves $h(u)/\log 2 \le E(u) \le \min\{1,\alpha_k(1-u)^{1-k}\}$. Theorem 3 coincides with
  this bound when $(1-u)^k \le u$ and is strictly smaller when $(1-u)^k > u$.

## Open questions

* Is $E(u) = h(u)/\log 2$ for all $u$ strictly between consecutive points $u_{k+1} < u < u_k$? Equality on all of
  $(0,1/2)$ would imply Frankl's union-closed sets conjecture. Equality on $(0,(3-\sqrt5)/2]$ alone would not.
* By the sharpness in Theorem 2, the bound $\min_k 1/c_k(1-u)$ is the best that independent unions of a fixed
  number of samples can give. Closing the gap between the points $u_k$ needs another idea, for example
  correlated samples.
* For $u$ between $(3-\sqrt5)/2$ and $1/2$ the method gives no bound below $1$.

## References

[B] R. B. Boppana, *A useful inequality for the binary entropy function*, arXiv:2301.09664 (2023).

[H] B. S. Ho, *A generalization of Boppana's entropy inequality*, arXiv:2601.19327 (2026).

[S] W. Sawin, *An improved lower bound for the union-closed sets conjecture*, arXiv:2211.11504 (v3, 2023).

[W] T. Wakhare, *Iterated entropy derivatives and binary entropy inequalities*, arXiv:2312.14743 (2023).

[Y] R. Yuster, *Almost k-union closed set systems*, arXiv:2302.12276 (2023).

*The residual entropy curve of union-closed families* (Hexagon 2612.07043).

Further context for the entropy method for the union-closed sets conjecture: J. Gilmer, *A constant lower
bound for the union-closed sets conjecture*, arXiv:2211.09055; R. Alweiss, B. Huang, M. Sellke, *Improved lower
bound for Frankl's union-closed sets conjecture*, arXiv:2211.11731; Z. Chase, S. Lovett, *Approximate union closed
conjecture*, arXiv:2211.11689.
