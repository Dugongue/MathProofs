# Exact uniformity on the original support

Let a finite group $G$ act on a nonempty set of $n$ points. Let $P_g$ denote the permutation matrix of $g$, and $U$ the uniform law on $G$. Call a law exact if its mean permutation matrix is the same as under $U$. This allows intransitive actions. Write $p_{ij}(g)=(P_g)_{ij}$.

**Theorem.** Suppose a probability law $\mu$ satisfies

$$
 |(\mathbb E_\mu-\mathbb E_U)p_{ij}p_{kl}|\le\varepsilon
 \quad\text{for all indices},\qquad 2n^3\varepsilon<1 .
$$

Repeated entries are included. There is an exact law $\nu$ with **the same support** satisfying

$$
 \sum_g |\nu(g)-\mu(g)|\le
 \frac{n^{3/2}\varepsilon}{\sqrt{1-n^3\varepsilon}},
 \qquad
 \left|\frac{\nu(g)}{\mu(g)}-1\right|\le
 \frac{n^{5/2}\varepsilon}{1-n^3\varepsilon}
 \quad (\mu(g)>0).
$$

Here the absolute error is per pair event. A relative-error version below gives a useful statement for ordered tuples.

## 1. Coefficients of the action

Give functions the real $L^2(U)$ inner product. Let $V$ be the span of all $p_{ij}$. It contains the constant one by row sums. Every $f\in V$ admits a representation

$$
 f(g)=\langle C,P_g\rangle_F,\qquad
 \|C\|_F\le\sqrt n\,\|f\|_2
$$

where the subscript $F$ denotes the Frobenius inner product or norm. In particular $\|f\|_\infty\le n\|f\|_2$.

To prove this take $C$ in the real matrix span $B$ of the $P_g$, projecting onto it if necessary. This space contains the identity and is closed under multiplication and transpose. On $B$ the operator

$$
 T(C)=\mathbb E_U\langle C,P_g\rangle_F P_g
$$

is self-adjoint and positive definite since the matrices span $B$. It commutes with left and right multiplication by each $P_h$ and with transpose. Indeed these orthogonal maps permute the indexed family in the average.

Fix an eigenvalue $\lambda$ with eigenspace dimension $d$ and orthogonal spectral projection $\Pi$. The projection commutes with the same maps, hence with multiplication on either side by any element of $B$. Put $E=\Pi(I)$. Then $\Pi(C)=CE=EC$, and $E$ is symmetric and idempotent by transpose compatibility and $\Pi^2=\Pi$. Write $r$ for its positive rank. Matrices of the form $CE$ lie in a space of dimension at most $nr$. On the other hand taking the operator trace gives

$$
 \lambda d=\operatorname{tr}(\Pi T)
 =\mathbb E_U\|\Pi(P_g)\|_F^2
 =\mathbb E_U\|P_g E\|_F^2=r .
$$

Thus $\lambda\ge 1/n$. Since $\|f\|_2^2=\langle C,T(C)\rangle_F$, this proves the coefficient estimate.

## 2. Correcting the measure

On $V$ define $A$ by $\langle Af,h\rangle=\mathbb E_\mu fh$. Suppose

$$
 \|A-I\|\le a<1,\qquad \|(A-I)1\|_2\le b,\qquad nb<1-a .
$$

The operator norm here uses $L^2(U)$. Set $w=A^{-1}1$. Then

$$
 \|w-1\|_\infty\le n\|w-1\|_2\le \frac{nb}{1-a}<1 .
$$

So $\nu(g)=w(g)\mu(g)$ preserves the support exactly. For every $f\in V$ we have $\mathbb E_\nu f=\langle Aw,f\rangle=\mathbb E_U f$. This includes normalization. With $u=(I-A)1$, Cauchy–Schwarz gives

$$
 \|\nu-\mu\|_1^2\le\mathbb E_\mu(w-1)^2
 =\langle u,A^{-1}u\rangle\le \frac{b^2}{1-a}.
$$

In fact the weights are the unique minimizer on the support of the mean squared change from one among all exact reweightings. Any other feasible weights differ from $w$ by a function orthogonal to $V$ in $L^2(\mu)$, while $w-1\in V$. Apply Pythagoras.

For a unit vector $f\in V$, Section 1 gives $\sum_{ij}|C_{ij}|\le n\|C\|_F\le n^{3/2}$. Expanding $f^2$ gives $|\langle (A-I)f,f\rangle|\le n^3\varepsilon$. Self-adjointness yields $a=n^3\varepsilon$. Since $p_{ij}^2=p_{ij}$, expanding $f$ itself gives $b=n^{3/2}\varepsilon$. These satisfy the strict condition and prove the theorem.

## 3. Relative errors and permutations

For a transitive action assume instead that every pair event has error at most $\delta$ times its probability under $U$. For unit $f$ put $H(g)=\sum_{ij}|C_{ij}|p_{ij}(g)$. Since there are $n$ ones and $\mathbb E_U p_{ij}=1/n$,

$$
 \mathbb E_U H^2\le n\,\mathbb E_U\sum_{ij}C_{ij}^2 p_{ij}
 =\|C\|_F^2\le n.
$$

Expanding as before bounds the quadratic error by $\delta\mathbb E_U H^2$ and the linear error by $\delta\mathbb E_U H$. Thus one may take $a=n\delta$, $b=\sqrt n\,\delta$. For $\delta<1/(n+n^{3/2})$ the same support is possible with distance at most $\sqrt n\,\delta/\sqrt{1-n\delta}$.

Take $S_m$ acting on ordered injective $k$-tuples, $m\ge 2k$, $k\ge 1$. Write $(m)_j=m(m-1)\cdots(m-j+1)$ and $n=(m)_k$. Suppose every prescribed image of an injective $2k$-tuple has additive error at most $\eta$. Then take $\delta=(m)_{2k}\eta$. Indeed a compatible pair of $k$-tuple events specifies an image on at most $2k$ distinct inputs. Complete the inputs to $2k$ distinct positions and sum over all compatible completions of the outputs. These disjoint events inherit the relative bound upon summation. Incompatible events are empty. The conclusion is an exactly $k$-wise uniform law on the same permutations whenever $\delta$ meets the displayed threshold.

For two isomorphic graphs with a fixed isomorphism $\phi$, all isomorphisms are $\phi g$ with $g$ an automorphism of the source graph. Pull a law back through this bijection, apply the first theorem to the vertex action or any induced tuple action and transport it forward. Pair errors are unchanged by relabeling the outputs. This gives exact uniform-law marginals within the original support. The argument presupposes a nonempty isomorphism set and supplies no decision procedure for graph isomorphism.

## Provenance

See [Alon and Lovett, Section 6](https://theoryofcomputing.org/articles/v009a015/v009a015.pdf#page=16) and [Kolin Huang's joint proximity and containment argument](https://github.com/kolinhuang0427/open-math-results/blob/9e38b0df294ff9d76b13035a53a43b37ca5b7f79/targets/alon-lovett-toc2013.v009a015-x-uniform-joint/PROOF.md). Huang states a threshold $1/(2n^4)$ and distance bound $4\varepsilon n^4$. The coefficient estimate and inversion above yield a strictly positive correction under the larger threshold. For related positive least-squares cubature see [Glaubitz](https://arxiv.org/abs/2108.02848). This is an informal proof with no claim of priority.
