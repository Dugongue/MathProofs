# Prime-power constacyclic rank chart for a linear first factor

**Status:** Informal proof, for review. No novelty claim. This is a restricted $2\times n\times n$ convolution tensor; it is distinct from full $n\times n\times n$ convolution.

Let $q=p^a$ be a prime power, let $n\ge1$, and let $\gamma\in\mathbb F_q^\times$. Let $T_{q,n,\gamma}$ multiply an arbitrary linear polynomial $a+bx$ by an arbitrary $n$-coefficient polynomial $c(x)$ modulo $x^n-\gamma$. Put $d=\gcd(n,q-1)$ and $z=d$ if $\gamma^{(q-1)/d}=1$, otherwise $z=0$. Cyclicity of $\mathbb F_q^\times$ shows that $z$ is the number of distinct rational roots of $x^n-\gamma$.

## Theorem: exact tractable regions and a one-product boundary

For all inputs,
\[
n+\left\lceil\frac{n-z}{q}\right\rceil
\le\operatorname{rank}_{\mathbb F_q}(T_{q,n,\gamma})
\le n+\left\lceil\frac n q\right\rceil.
\]
The interval has length at most one. It collapses to the following exact formulas:

1. If $p\nmid n$, then $\operatorname{rank}=n+\lceil(n-z)/q\rceil$.
2. If $q\mid n$, then $\operatorname{rank}=n+n/q$.
3. If $z=0$, then $\operatorname{rank}=n+\lceil n/q\rceil$.
4. If $n$ is a power of $p$, then $\operatorname{rank}=n+\lceil(n-1)/q\rceil$.
5. In any further case where $\lceil(n-z)/q\rceil=\lceil n/q\rceil$, that common bound is exact.

These conditions and rank values are decidable deterministically in time polynomial in $n$ and $\log q$, assuming a supplied finite-field representation. A matching decomposition for cases 2, 3, 4, and 5 follows deterministically from block interpolation or a Frobenius shift. Case 1 with rational roots uses Las Vegas randomized polynomial-time root splitting for the CRT construction; the rank value itself remains deterministic.

## Proof of the universal bounds

Set $A=\mathbb F_q[x]/(x^n-\gamma)$ and let $M_x$ be multiplication by $x$. The $n$-dimensional output slice space is $H=\{(\lambda,\lambda\circ M_x):\lambda\in A^*\}\subset\mathbb F_q^2\otimes A^*$. It intersects the rank-one row-direction space for $(1,\alpha)$ in a line exactly when $\alpha^n=\gamma$, since a nonzero eigenfunctional is uniquely determined by $\lambda(x^j)=\alpha^j\lambda(1)$. The infinity direction contributes zero. If $S\supset H$ is spanned by $r$ rank-one matrices and $h=\dim S\le r$, then $S$ is the sum of its intersections with the $q+1$ row-direction spaces. Each intersection has dimension at most $h-n+\dim(H\cap P_\ell)$. Summing yields $h\le(q+1)(h-n)+z$, hence the lower bound.

For the upper bound, split $c(x)$ into blocks of at most $q$ coefficients. A full block product with $a+bx$ has degree at most $q$ and is recovered from $q+1$ projective evaluations; a final block of $t\le q$ coefficients needs $t+1$ evaluations. The total is $n+\lceil n/q\rceil$ scalar products. Quotient reduction is linear postprocessing. The projective evaluations determine a degree-$q$ binary form because a nonzero such form cannot vanish at all $q+1$ rational projective points.

## Why each region is exact

If $p\nmid n$, the derivative $nx^{n-1}$ is coprime to $x^n-\gamma$ ($\gamma\ne0$), so every rational root is simple. Split the polynomial as $g h$ where $g$ is the product of the $z$ rational linear factors and $h$ has no rational root. The Chinese remainder isomorphism gives $A\cong\mathbb F_q^z\times\mathbb F_q[x]/(h)$. The scalar factors cost $z$ products, and the root-free factor of degree $m=n-z$ has exact rank $m+\lceil m/q\rceil$ by the universal bounds with $z=0$. Their sum meets the lower bound. When $m=0$, the scalar factors alone cost $n$.

If $q\mid n$, then $n/q$ is integral and $0\le z\le q-1$, so $\lceil(n-z)/q\rceil=n/q=\lceil n/q\rceil$. If $z=0$, the universal bounds agree directly. Statement 5 is the same ceiling comparison.

If $n=p^e$, the finite-field Frobenius automorphism gives a unique $\alpha\in\mathbb F_q$ with $\alpha^{p^e}=\gamma$. Thus $x^n-\gamma=(x-\alpha)^n$. The invertible change of variables $y=x-\alpha$ and the first-factor change $(a,b)\mapsto(a+\alpha b,b)$ identify $T_{q,n,\gamma}$ with truncated linear multiplication $(A+By)c(y)\bmod y^n$. Its output slice space has exactly one rational rank-one direction, giving lower bound $n+\lceil(n-1)/q\rceil$. A matching algorithm partitions $c(y)$ into $q$-coefficient blocks, uses $q+1$ projective evaluations per full block, and when the final block has one coefficient computes only $A c_{n-1}$ because the $B c_{n-1}y^n$ term vanishes. This proves statement 4.

## Remaining exact gap

The unresolved region under this proof has $p\mid n$, $q\nmid n$, $z>0$, $n$ not a power of $p$, and $\lceil(n-z)/q\rceil=\lceil n/q\rceil-1$. Its exact rank is one of two consecutive integers. The present machine has neither a general saving-one-product decomposition for repeated rational roots across several local factors nor a stronger lower bound proving that such a saving is impossible. This chart makes no claim that the remaining region is intrinsically undecidable or hard.

For root splitting in case 1, see Cantor and Zassenhaus, [*A new algorithm for factoring polynomials over finite fields*](https://doi.org/10.1090/S0025-5718-1981-0606517-5), Mathematics of Computation 36 (1981), 587–592. Classical finite-field matrix-pencil rank context is cited by Christandl, Jensen, and Zuiddam, [Remark 29](https://ir.cwi.nl/pub/27285/1-s2.0-S0024379517306900-main.pdf#page=13).
