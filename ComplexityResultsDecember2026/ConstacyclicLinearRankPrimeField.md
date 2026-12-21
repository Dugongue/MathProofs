# Exact restricted constacyclic convolution rank over prime fields

**Status:** Informal self-contained proof, for review; no novelty claim. This subsumes the cyclic case. Both inputs are not unrestricted: the first factor is linear.

Fix a prime $p$, an integer $n\ge1$, and $\gamma\in\mathbb F_p^\times$. Let $T_{p,n,\gamma}$ multiply $(a+bx)$ by an arbitrary polynomial $c(x)$ of degree $<n$ modulo $x^n-\gamma$. Put $d=\gcd(n,p-1)$, and define
\[
z=\begin{cases}d,&\gamma^{(p-1)/d}=1,\\0,&\gamma^{(p-1)/d}\ne1.\end{cases}
\]
The cyclic group $\mathbb F_p^\times$ has exactly $z$ solutions of $\alpha^n=\gamma$.

**Theorem.** The tensor rank is
\[
\operatorname{rank}_{\mathbb F_p}(T_{p,n,\gamma})
=n+\left\lceil\frac{n-z}{p}\right\rceil.
\]
Its numerical value is deterministically computable in time polynomial in $n$ and $\log p$. An optimal bilinear decomposition is constructible in Las Vegas randomized polynomial time using finite-field root splitting when necessary. For $\gamma=1$, $z=\gcd(n,p-1)$. In particular over $\mathbb F_2$, the rank is $n+\lfloor n/2\rfloor$ for every $n$.

**Lower bound.** Let $A=\mathbb F_p[x]/(x^n-\gamma)$ and $M_x$ be multiplication by $x$. The $n$-dimensional output flattening slice space is $H=\{(\lambda,\lambda\circ M_x):\lambda\in A^*\}\subset\mathbb F_p^2\otimes A^*$. For projective row direction $(1,\alpha)$, $H$ meets its rank-one subspace in a line exactly when $\alpha^n=\gamma$; the infinity direction has zero intersection. Indeed $\lambda\circ M_x=\alpha\lambda$ forces $\lambda(x^j)=\alpha^j\lambda(1)$ and consistency with $x^n=\gamma$. If $S\supseteq H$ is spanned by $r$ rank-one matrices, $h=\dim S\le r$, then $S$ is the sum of its intersections with the $p+1$ row-direction spaces. Each intersection has dimension at most $h-n+\dim(H\cap P_\ell)$. Hence $h\le(p+1)(h-n)+z$, giving $r\ge n+\lceil(n-z)/p\rceil$.

**Upper bound.** Before reduction modulo $x^n-\gamma$, the full product $(a+bx)c$ can be computed with $n+\lceil n/p\rceil$ products: partition $c$ into $p$-coefficient blocks, interpolate each degree-$p$ block product from all $p+1$ projective evaluations, and handle the final shorter block with $t+1$ evaluations. The polynomial reduction is linear postprocessing. If $p\mid n$, then $n/p$ is integral and $0\le z\le p-1$, so $\lceil(n-z)/p\rceil=n/p$; this upper bound is optimal.

If $p\nmid n$, the derivative $nx^{n-1}$ is coprime to $x^n-\gamma$, so all rational roots are simple. Write $x^n-\gamma=g h$ with $g$ the product of its $z$ distinct rational linear factors and $h$ root-free. Chinese remaindering gives $A\cong\mathbb F_p^z\times\mathbb F_p[x]/(h)$. The scalar factors cost $z$ products. For $m=\deg h=n-z>0$, the same lower bound with zero rational roots and the full-product interpolation upper bound match at $m+\lceil m/p\rceil$. Thus the CRT construction costs $z+m+\lceil m/p\rceil=n+\lceil(n-z)/p\rceil$. For $m=0$, it costs $n$. This proves the formula.

The factor $g=\gcd(x^n-\gamma,x^p-x)$ is computable deterministically by modular exponentiation and Euclid, without expanding $x^p$. Listing its roots for the CRT construction uses Las Vegas randomized polynomial-time factoring. See Cantor and Zassenhaus, [*A new algorithm for factoring polynomials over finite fields*](https://doi.org/10.1090/S0025-5718-1981-0606517-5), Mathematics of Computation 36 (1981), 587–592. Large-field matrix-pencil rank context appears in Bürgisser, Clausen, and Shokrollahi, *Algebraic Complexity Theory*, §19.5, as cited by Christandl, Jensen, and Zuiddam, [Remark 29](https://ir.cwi.nl/pub/27285/1-s2.0-S0024379517306900-main.pdf#page=13).
