# Unimodality of genus distributions near a high-degree vertex

Count orientable cellular embeddings by rotation systems on a labelled connected graph. [Mohar, Conjecture 10](https://arxiv.org/pdf/2405.10854) asks whether these counts by increasing genus are always unimodal. We prove a sufficient condition. Logarithms are natural.

**Theorem.** Fix $0<\epsilon<2$. Let $v$ have degree $d$ in a connected loopless bridgeless multigraph $G$. Write $r=|E(G-v)|-|V(G-v)|+c(G-v)$, where $c$ counts components. If $d$ is sufficiently large in terms of $\epsilon$ and
$$
r\le(2-\epsilon)\sqrt{\log d},
$$
then the genus sequence is unimodal.

The proof uses local real-rootedness after conditioning on all rotations off $v$. Mixtures of log-concave sequences can have several modes. We control their central second differences relative to their first differences to rule this out.

## The cycle law

Let $\sigma$ be a uniform $m$-cycle, let $\pi$ be any fixed permutation without fixed points on those letters, and let $X$ count cycles of $\sigma\pi$. Uniformly over $\pi$,
$$
\mathbb E X=\log m+O(1),\qquad \operatorname{Var} X=\log m+O(1).
\tag{1}
$$
Moreover $X$ is a constant plus twice a sum of independent Bernoulli variables.

Write $\lambda$ for the cycle lengths of $\pi$. By conjugation one can equivalently fix the long cycle and randomize within the conjugacy class of $\pi$. [Stanley, Theorem 3.1 and Corollary 3.3](https://arxiv.org/pdf/0901.2008) give
$$
\mathbb E z^X=\sum_{i=0}^{m-1}a_i B_i(z),\quad
B_i(z)=\frac1{m!}\prod_{j=0}^{m-1}(z+j-i),\qquad
\sum_i a_i t^i=\frac{\prod_{\ell\in\lambda}(1-t^\ell)}{1-t}
$$
and all zeros are imaginary. Pairing conjugate roots and normalizing at one gives factors $(z^2+b^2)/(1+b^2)$ besides a monomial, proving the Bernoulli assertion.

Here $a_0=1$ and $|a_i|=|a_{m-1-i}|$ by reversal. For $i\le(m-1)/2$, the absolute coefficient is bounded by the number of subsets of cycles with total length at most $i$, hence by
$$
(i+1)\binom{\lfloor m/2\rfloor}{\lfloor i/2\rfloor}
\le (i+1)\sqrt{\binom mi}.
$$
For the last inequality choose $\lfloor i/2\rfloor$ letters in the smaller half and $\lceil i/2\rceil$ in the other. For $1\le i<m$,
$$
|B_i'(1)|=\frac1{i\binom mi},\qquad
|B_i''(1)|\le 4(1+\log m)|B_i'(1)|.
$$
Remove the vanishing factor and sum reciprocals of the remaining factors. The total absolute first derivative contribution from $i>0$ is $O(m^{-1/2})$. Indeed for $j=\min(i,m-1-i)\ge1$ each term is at most $2/\sqrt{\binom mj}$, and for $j\ge4$ use $\binom mj\ge\binom m4$. The endpoint $i=m-1$ contributes $1/(m(m-1))$. The second derivative error is $O(m^{-1/2}\log m)$. Since $B_0$ generates a sum of independent Bernoulli variables with parameters $1/j$ for $1\le j\le m$, the moment formulas give (1).

## A mixture lemma

Let $s\to\infty$ and consider any finite mixture of integer translates of sums of independent Bernoulli variables. Suppose all standard deviations are $(1+o(1))s$ uniformly and the means lie in an interval $[a,b]$ of length at most $(2-\epsilon)s$. Then the mixture is unimodal for sufficiently large $s$.

Write $p_j$ for a component mass at $j$, $\mu$ for its mean, $x=(j-\mu)/s$, and $\phi$ for the standard Gaussian density. Uniformly for $|x|\le 5$,
$$
s p_j=\phi(x)+o(1),\quad
s^2(p_{j+1}-p_j)=-x\phi(x)+o(1),\quad
s^3(p_{j+1}-2p_j+p_{j-1})=(x^2-1)\phi(x)+o(1).
\tag{2}
$$
Indeed the centered characteristic function at $u/s$ tends to $\exp(-u^2/2)$ for bounded $u$. Taylor expansion of the logarithm for each centered Bernoulli of variance $w$ gives $-wu^2/(2s^2)+O(w|u|^3/s^3)$ since its third absolute moment is at most $w$. On $|u|\le\pi s$ the product modulus is at most $\exp(-2\sum w\sin^2(u/(2s)))\le\exp(-c u^2)$ for an absolute $c>0$. Fourier inversion after rescaling proves (2), with multipliers $1$, $s(e^{-iu/s}-1)$ and $2s^2(\cos(u/s)-1)$ bounded by $1,|u|,u^2$ respectively. The phase has modulus one, giving uniform errors.

Write $P_j$ for the mixture masses and $E$ for averaging over components. For $a-2s\le j\le b+2s$, substituting (2) gives
$$
s^4(P_j^2-P_{j-1}P_{j+1})
=(E\phi(x))^2(1-\operatorname{Var}_*(x))+o(1),
$$
where the starred weights are proportional to the mixture weights times $\phi(x)$. Indeed the determinant is the product of the forward and backward first differences minus the mass times the second difference. The variance is at most $(2-\epsilon)^2/4$ by comparison with the interval midpoint, and $E\phi(x)$ is bounded below by a positive constant. Hence the mixture is strictly log-concave in this central range.

Each component is log-concave with interval support by convolution of Bernoulli laws. By (2) each is increasing at $\lfloor a-s\rfloor$ and decreasing at $\lceil b+s\rceil$. Thus they are all nondecreasing to the left and nonincreasing to the right of those respective locations. Averaging these tail inequalities and using central log-concavity proves the lemma.

## Applying the lemma

Choose the rotations independently and uniformly. Condition on all but the rotation $\sigma$ at $v$. Cut off $v$, leaving the incident edges as labelled stubs. Following the boundary from each stub through the rotations until the next stub gives a permutation $\pi$ on the $d$ labels. The face count after reattaching $v$ is
$$
f+\#\mathrm{cycles}(\sigma\pi),
$$
where $f$ counts closed boundary walks missing the stubs. Indeed attaching the vertex joins the end of each traversal to the next stub in cyclic order.

In each component of $G-v$ with cycle rank $r_i$, there are at most $1+r_i$ boundary walks by Euler's formula, counting an isolated vertex as a disk. Stubs mark positions on these walks. Each marked walk contributes one cycle of $\pi$, each unmarked one contributes one to $f$. Each component has at least two stubs by bridgelessness. Consequently $0\le f\le r$, and at most $2r$ labels are fixed by $\pi$. For the latter bound a component with a single marked walk gives no fixed point, and one with multiple marked walks gives at most $1+r_i\le2r_i$.

Delete the fixed labels from both permutations. As long as more than one label remains, removing a fixed label of $\pi$ just shortcuts its position in a cycle of $\sigma\pi$, preserving the count. The restricted long cycle is still uniform. Thus (1) applies with $d-2r\le m\le d$. Euler's formula gives genus
$$
g=(2-|V(G)|+|E(G)|-f-X)/2.
$$
Each conditional law is therefore an integer translate of a Bernoulli sum, by complementing the Bernoulli variables. Its standard deviation is uniformly asymptotic to $s=\sqrt{\log d}/2$. The conditional means vary over an interval of length at most $r/2+O(1)\le(2-\epsilon/2)s$ for large $d$. The mixture lemma proves the theorem.

More generally the same proof only needs $\log m\sim\log d$ uniformly and the range of $f+\log m$ over the outside rotations to be at most $(2-\epsilon)\sqrt{\log d}$. No bound on the absolute value of $f$ is needed in this formulation. The conjecture for arbitrary connected graphs remains unresolved here.
