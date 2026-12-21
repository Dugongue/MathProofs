# A power-class sufficient case of the odd-extension conjecture

[Kaygorodov, Martín González and Viruel's Conjecture 1](https://arxiv.org/html/2610.22248v1#S2.SS3) asks whether every field with a nontrivial finite separable odd-degree extension admits a perfect evolution algebra without a nonzero idempotent. The following condition gives both the extension and the algebra explicitly; it is a sufficient case, not a resolution of the universal conjecture.

Let $F$ be a field, let $n\ge2$, put $N=2^n-1$, and assume that the characteristic of $F$ does not divide $N$. If $a\in F^\times$ is not an $N$th power, then:

1. $F$ has a finite separable extension of odd degree greater than one.
2. The weighted-cycle evolution algebra $C_n(a)$, with $e_i^2=e_{i+1}$ for $i<n-1$ and $e_{n-1}^2=a e_0$, is perfect and has no nonzero idempotent.

**Proof.** The polynomial $X^N-a$ has odd degree and no linear factor. In any irreducible factorization of it, the sum of the factor degrees is odd, so at least one factor has odd degree. Since there is no linear factor, that degree is at least $3$. The derivative is $NX^{N-1}\ne0$ and is coprime to $X^N-a$ because $a\ne0$, so the factor is separable and adjoining one of its roots gives the required extension.

The squares of the natural basis of $C_n(a)$ are nonzero scalar multiples of that basis, so $C_n(a)^2=C_n(a)$. An idempotent $x=\sum_i x_i e_i$ satisfies $x_{i+1}=x_i^2$ for $i<n-1$ and $x_0=a x_{n-1}^2$. If $x_0=0$, all coordinates vanish. Otherwise $x_i=x_0^{2^i}$ and $x_0^N=a^{-1}$, making $a=(x_0^{-1})^N$, contrary to the assumption. Thus zero is its only idempotent. $\square$

This establishes the conjecture's conclusion for every field with a nontrivial $N$th-power class under the stated characteristic condition. In a hypothetical negative world, any counterexample field must have every such power map surjective; this observation does not decide whether such a field can also have an odd-degree separable extension.
