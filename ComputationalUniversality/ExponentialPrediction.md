# A counterexample to the exponential prediction for non-superreflexive quotients

In [*Multi-dimensional volumes, super-reflexivity and normal structure in Banach spaces*, p. 507](https://math.nist.gov/~JBernal/mltdim.pdf#page=7), Illinois Journal of Mathematics 27 (1983), Javier Bernal and Francis Sullivan discuss evidence for the following implication, which we call the exponential prediction. It is stronger than their proved volume assertion.

> If $R^{k-1}X$ is not superreflexive, then $\ell_1^{2^k}$ is finitely representable in $X$.

Here $R X=X^{**}/J_X X$ and the spaces are real.

**Theorem.** The exponential prediction is false for every $k\ge5$, even with $X$ separable and $R^{k-1}X$ nonreflexive. It holds for $1\le k\le3$. The largest universally forced dimension under its hypothesis equals
$$
 k\big(\log_2 k+\log_2\log_2 k+o(1)\big).
$$
These conclusions leave the case $k=4$ undecided.

**Proof of the counterexamples.** Apply [the sign-count construction, Theorem 2](BidualDimension.md) $k$ times with $N=2^k$, beginning with the scalars. The resulting separable space has $R^kX\ne0$ and
$$
 M_{2^k}(X)\le 2(2^k)^k=2^{1+k^2}<2^{2^k}
$$
since $1+k^2<2^k$ for $k\ge5$. This excludes finite representability of $\ell_1^{2^k}$. Already for $k=5$ one can take $N=25$ since $2\cdot25^5<2^{25}$. Thus even $\ell_1^{25}$ can fail where the prediction would give $\ell_1^{32}$.

## Transfer of the positive bounds

Recall that a space has local $k$-structure if for every $m$ there are vectors $x_i$ and functionals $f_j$ indexed by $i,j\in[m]^k$, bounded in norm independently of $m$, with
$$
 f_j(x_i)=\mathbf1_{\{i_1\ge j_1,\ldots,i_k\ge j_k\}}.
$$
We record explicitly the transfer between this condition and quotient hypotheses. These are the methods of [Davis, Johnson and Lindenstrauss](https://doi.org/10.4064/sm-55-2-123-140), also summarized by Bernal and Sullivan on pp. 506–508. In particular the threshold signs underlying the [permutation criterion](BidualPrefixes.md) already occur in the Davis–Lindenstrauss result reproduced as Theorem 4 there.

The following three classes have identical universally forced finite-dimensional spaces, with forcing understood as finite representability.

1. Spaces with $R^k X\ne0$.
2. Spaces with $R^{k-1} X$ not superreflexive.
3. Spaces with local $k$-structure.

The first class lies in the second, and the second lies in the third by James's criterion and the theorem of Davis, Johnson and Lindenstrauss that local $j$-structure of $R X$ gives local $(j+1)$-structure of $X$ [Bernal and Sullivan, Theorem 3](https://math.nist.gov/~JBernal/mltdim.pdf#page=7).

For the reverse transfer, here is a direct construction. From local arrays in $X$ take a subsequence on which the norms of every finite rational linear combination of fixed vector indices converge, by diagonal selection. These limiting norms specify an infinite array $(x_i)_{i\in\mathbb N^k}$ in a separable space $Y$ by completion. Indeed the limiting seminorm is a norm, since the displayed orthant evaluations remain bounded and their finite differences separate all coefficients. The space $Y$ is finitely representable in $X$. For a finite set of indices, convergence of norms extends uniformly on bounded coefficient sets by the common norm bound and finite nets. Approximate any finite basis in the completion by vectors of finite support. Both steps permit arbitrarily small distortion.

Suppose more generally a space $Y$ is the closed span of such an infinite bounded array, with the indicated bounded functionals, and $k>1$. For each $i\in\mathbb N^{k-1}$ let $z_i$ be the weak-star limit of $J_Y x_{(i,n)}$ along a fixed free ultrafilter in $n$. For $j\in\mathbb N^{k-1}$ the formula
$$
 h_j(z+J_Y Y)=\lim_{m\to\mathcal U} z(f_{(j,m)})
$$
defines a bounded functional on $R Y$, since the $f_{(j,m)}$ vanish eventually on every fixed finite linear combination and are uniformly bounded. The vectors $z_i+J_Y Y$ and functionals $h_j$ give precisely the infinite array in one fewer dimension. For $k=1$ the same construction gives one vector and one functional with pairing one. Passing to the closed span at each step is harmless because $R$ preserves isomorphic embeddings, as proved in the sign-count construction. Induction gives $R^kY\ne0$. Finite representability is transitive, proving the reverse transfer.

It follows that the sharp asymptotic dimension for the three classes is the one in [the dimension theorem](BidualDimension.md). For $k=1$ one permutation suffices for two coordinates modulo a common sign. For $k=2$ two permutations suffice for four, as in the permutation criterion. For $k=3$ use [the three orders on the binary cube](ThirdQuotient.md). This proves all the positive assertions.

## Why the volume condition survives

For each $k\ge5$ the same counterexample still has, for $n=2^k$, systems of $n$ unit vectors $x_i$ with $\|\sum_i x_i\|$ arbitrarily close to $n$ and functionals $f_j$ of norm one with
$$
 \big|\det(f_j(x_i))_{i,j=1}^n\big|
$$
arbitrarily close to $n^{n/2}$. This is [Bernal and Sullivan, Lemma 5](https://math.nist.gov/~JBernal/mltdim.pdf#page=8). Indeed their Theorem 4 with two positions per axis gives simultaneous near-maximal sums for the $n$ rows of a Walsh matrix, including the constant row. Norming the rows makes the evaluation matrix approach that matrix entrywise. Its rows are orthogonal and have length $\sqrt n$. The determinant tests only these rows. Finite representability of $\ell_1^n$ would require all sign choices on the same tuple.
