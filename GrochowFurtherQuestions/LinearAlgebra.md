# A denominator-free design proof of Strassen’s identity

Grochow and Moore asked for an arbitrary-ring proof with the transparency of their triangle-design argument. A one-sided identity resolution supplies precisely the cancellation that their proof needs. It gives their full simplex bound over arbitrary rings, without orthonormal coordinates, averaging denominators, or adjoining a square root. [Grochow and Moore, Theorem 2.1 and Question 4.2](https://arxiv.org/html/1708.09398#S4)

Let $V=\mathbb Z^n$, with basis $e_1,\ldots,e_n$ and coordinate covectors $e_1^*,\ldots,e_n^*$. Set $u_i=e_i$ and $\lambda_i=e_i^*$ for $1\le i\le n$, and add $u_0=-\sum_{i=1}^n e_i$, $\lambda_0=0$. Write $u\lambda$ for the rank-one endomorphism with action $v\mapsto u\lambda(v)$. Then
$$
\sum_{i=0}^n u_i=0,\qquad \sum_{i=0}^n u_i\lambda_i=I .
$$
For every $\ell\ge2$ let $\mathcal T_\ell$ be the $\ell$-cycle trace tensor, with the matrix-unit convention
$$
\mathcal T_\ell=\sum_{i_1,\ldots,i_\ell=1}^n
 E_{i_1i_2}\otimes E_{i_2i_3}\otimes\cdots\otimes E_{i_\ell i_1}.
$$
Then, writing $i_{\ell+1}=i_1$,
$$
\mathcal T_\ell=
-(-1)^\ell I^{\otimes\ell}+
\sum_{i_1,\ldots,i_\ell=0}^n
  \bigotimes_{h=1}^{\ell}
      u_{i_h}\bigl(\lambda_{i_{h+1}}-\lambda_{i_h}\bigr).
$$

To prove the formula, expand by which of the two covectors is taken at each slot. The all-successor choice is $\mathcal T_\ell$ from the identity resolution. The all-self choice is $(-1)^\ell I^{\otimes\ell}$. In any mixed choice there is a slot taking its successor followed cyclically, at some point, by a transition to the other choice, and also a transition in the reverse direction. Choose the slot at which the previous choice is self and the current choice is successor. Its covector index appears in neither slot and nowhere else in the cyclic product. It appears only in its own vector $u_{i_h}$. Summing this term over that index gives zero. This is a termwise integral argument. In particular it uses no condition on $\sum_i\lambda_i$.

If neighboring indices coincide then the corresponding difference is zero. Thus only proper colorings of the cycle by $n+1$ labels can contribute. For the three-cycle this is $(n+1)n(n-1)$ terms. Together with $I^{\otimes 3}$, this gives at most $n^3-n+1$ rank-one terms for matrix multiplication. At $n=2$ the six distinct triples and the identity term give seven products. Pair the first two slots entrywise with the first and second matrices, respectively, and transpose the output slot. In the displayed matrix-unit convention this gives the ordered product: the coefficient on $E_{i_1i_3}$ is the sum of $a_{i_1i_2}b_{i_2i_3}$. Every term uses only one linear form on the first input multiplied on the left of one linear form on the second input, with central integer coefficients. The identity therefore holds over any associative ring, including noncommutative rings.

The known result is the seven-product bound itself. Ikenmeyer and Lysikov give a different conceptual multiplication-table derivation over fields. The present argument extends the vectors-and-differences cancellation of Grochow and Moore directly over the integers and applies in all dimensions and to longer cycles. [Ikenmeyer and Lysikov](https://arxiv.org/abs/1708.08083)
