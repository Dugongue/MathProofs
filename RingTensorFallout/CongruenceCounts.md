# Counting all moduli of integral tensor equivalence

Fix two same-format integral three-tensors. Write $b(N)=1$ if their reductions are isomorphic over $\mathbb Z/N$ and $b(N)=0$ otherwise, with $b(1)=1$. If they are geometrically isomorphic in characteristic zero, let $\delta$ be the proportion of elements in the finite Galois image on the geometric components of the transporter fixing a component. Then $\delta>0$ and
$$
\sum_{N\le x}b(N)\sim C x(\log x)^{\delta-1},
\qquad
C=\frac1{\Gamma(\delta)}\lim_{s\downarrow1}(s-1)^\delta
        \prod_p\sum_{0\le j\le a_p}p^{-js}>0.
$$
If the tensors are geometrically inequivalent in characteristic zero, only finitely many $N$ have $b(N)=1$.

The Chinese remainder theorem gives multiplicativity. The sequence $b(p^j)$ for $j\ge1$ is an initial segment of ones of length $a_p\in\mathbb Z_{\ge0}\cup\{\infty\}$. Compactness of $\mathrm{GL}(\mathbb Z_p)^3$ makes $a_p=\infty$ equivalent to integral $p$-adic isomorphism, by the nested nonempty closed congruence solution sets. At any given prime, use decidability of $\mathbb Q_p$ to test existence of an isomorphism with each change-of-basis matrix and its inverse integral. Integrality is definable by requiring $1+px^2$ a square at odd $p$ and $1+8x^2$ at $p=2$, by Hensel lifting and the valuation tests. If there is no integral solution, finite enumeration finds the first failing level by compactness. [Macintyre, On definable subsets of p-adic fields](https://doi.org/10.2307/2272038)

The characteristic-zero transporter when nonempty is a torsor under a smooth stabilizer. After omitting finitely many primes, spread the transporter and stabilizer out smoothly along with the finite étale schemes of their components, whose component fibres are geometrically connected. Over such a prime a point gives a fixed component. Conversely a fixed component is a torsor under the connected identity component of the stabilizer, so Lang gives a point and smoothness lifts it to $\mathbb Z_p$. Thus at the good primes $a_p$ is zero or infinity according to the Frobenius fixed-component condition. In the empty case a nonzero integer lies in the ideal of the defining equations with inverse determinant variables adjoined. Every modulus admitting a solution divides this integer. [Lang, Algebraic groups over finite fields](https://doi.org/10.2307/2372673)

Apply the Frobenian mean-value theorem for multiplicative functions to $b$. It is nonnegative and bounded by one. Its prime mean is $\delta$, which is positive because identity fixes every component. Its positive Euler product constant is the one displayed above. The finitely many exceptional primes modify that constant through their own positive local factors. If $\delta=1$ the formula gives positive ordinary density, determined by those finitely many local factors. [Loughran and Matthiesen, Frobenian multiplicative functions and rational points in fibrations](https://doi.org/10.4171/JEMS/1374)
