# Universal quotients for a fixed logarithmic connection with Adams operators

We consider the elementary power-map model with coordinate $q$, commuting semilinear operators for $q\mapsto q^m$ and a logarithmic derivative satisfying the Cartier scaling identity. The motivating rank-two relation is the one discussed in [Adams fixed points, §5](../AdamsFixedPointsForceLegs/Proof.md). Here we specify and prove a result for this algebraic model alone. No definition of absolute shtukas over number fields or comparison with their arithmetic realizations is assumed. For actual equal-characteristic shtukas see [the companion theorem](Shtuka.md).

**Theorem.** There is a fixed finite free integral module on the formal $q$-disc, with a logarithmic connection of square-zero residue and integral power-map operators invertible after inverting their indices. In its $n$-fold sum consider graded flat quotients of the type below with a single open framing condition. For every finitely presented affine scheme $S$ over $\mathbb Z$, there is an $n$ for which the entire quotient scheme is
$$
 \operatorname{PGL}_n\times S .
$$
The change of multiplicity basis acts by translation on the first factor. The quotient type depends linearly on $n$. Both the integral model and the rule giving this type are fixed. The identification includes all infinitesimal lifts. In particular deciding existence of an integral quotient of these types from binary $n$ is computably enumerable complete.

We first turn a general matrix pencil into an action of commuting nilpotents. The use of two source generators avoids a condition involving products in the reverse order.

## 1. A fixed module of length three

Use the integral pencil $M=\sum_{i=0}^r M_i\otimes X_i$ of [Integral](Integral.md), with $X_0=I_n$, coefficient size $s$, threshold $cn+1$. Let $A$ be the commutative polynomial ring over $\mathbb Z$ on $2s$ letters $x_1,\ldots,x_s,y_1,\ldots,y_s$ modulo all monomials of degree three. Write $z$ for a generic letter. Make a finite free graded $\mathbb Z$-module $E=E_0\oplus E_1\oplus E_2$ with $A$-action as follows.

* Degree zero has basis $a,b$. Degree one has as basis all $za,zb$.
* Degree two has basis $e_0,\ldots,e_r$, killed by all letters. The only possibly nonzero degree-two products on the generators, up to commutation, are
$$
 x_j y_k a=\sum_{i=0}^r (M_i)_{jk}e_i,\qquad
 y_j y_k b=\delta_{jk}e_0 .
$$

Let $V=R^n$ over a commutative ring $R$. For a quotient of $E\otimes V$ by a graded $A$-submodule require locally free quotient pieces of ranks
$$
 (2n,\ (s+c)n+1,\ n), \tag{1}
$$
with the image map on $e_0\otimes V$ an isomorphism in degree two. Hence the degree-zero kernel is zero. The top quotient has a canonical identification with $V$, and the remaining $e_i$ act as arbitrary maps $X_i$ from $V$ to that quotient.

The kernel in degree one must lie in the kernel of the stacked maps to the top quotient given by all letters. With row groups $x,y$ and column groups $xa,ya,xb,yb$ this matrix is
$$
 \begin{pmatrix}
 0&M(X)&0&0\\
 M^{\rm op}(X)&0&0&I_{sn}
 \end{pmatrix},\qquad
 M^{\rm op}(X)=\sum_i M_i^{\mathsf T}\otimes X_i .
$$
The last identity eliminates the entire opposite block. The remaining rank is at least $cn+1$ in every fibre. The stacked map factors through the middle quotient of rank $(s+c)n+1$, so its minors one size larger vanish as polynomials on the quotient functor. Conversely on that minor scheme the stack has exactly this rank locally, since some maximal allowed minor is a unit locally at every point and the larger ones vanish. Elimination against this pivot identifies its kernel as a direct summand. The middle kernel is necessarily that summand, since any factorization through a locally free module of the same rank has injective second map locally by the pivot. Taking the full kernel works and commutes with base change. Thus this chart of quotients is isomorphic to the rank scheme, over arbitrary rings.

## 2. An integral family of power maps

Assign distinct primes $\ell_z>3$ to the letters. On $E$ put
$$
 T_m=\prod_z(1+z)^{v_{\ell_z}(m)} .
$$
These are commuting integral automorphisms, with $T_m T_k=T_{mk}$ and $T_2=T_3=1$. The symbols $z$ in this product denote the nilpotent actions above. They raise degree, so we use the grading to specify allowed kernels and do not require individual $T_m$ to preserve each degree.

Use two copies of $E[[q]]$, of weights zero and one, respectively. For $m\ge1$ and coefficientwise base change to $R$, define
$$
 \sigma_m f(q)=f(q^m),\qquad
 \Phi_m=\begin{pmatrix}T_m&0\\0&mT_m\end{pmatrix}\sigma_m,\qquad
 \nabla_\theta=\theta+
 \begin{pmatrix}0&I\\0&0\end{pmatrix},\quad
 \theta=q\frac{d}{dq}.
$$
The logarithmic connection is relative to the coefficient ring. Multiplication gives
$$
 \Phi_m\Phi_k=\Phi_{mk},\qquad
 \nabla_\theta\Phi_m=m\Phi_m\nabla_\theta .
$$
The linearized map from the $\sigma_m$ pullback is an isomorphism off the primes dividing $m$, and over $\mathbb Z[[q]]$ its cokernel is a copy of $E[[q]]/mE[[q]]$. The power maps need only fix the coefficients. There is no assertion that $\sigma_p$ acts by Frobenius on a general coefficient ring.

In the $n$-fold sum take quotients by locally split subbundles $K$ preserved by the connection and all the $\Phi_m$. At $q=0$ require the kernel to split by internal degrees, and in each of the two weights require (1) and the same top isomorphism. Quotients are identified by their kernels, with no basis chosen on the target. The weight splitting at zero is automatic because $\Phi_2$ there is diagonal with eigenvalues one and two differing by a unit.

## 3. Rigidity along the whole disc

Locally on the coefficient base choose $p=2$ or $3$ invertible. These opens cover the base. The linearization of $\Phi_p$ maps the pulled-back subbundle into $K$ and is an isomorphism on the ambient space. A contained direct summand of the same fibre rank equals $K$, so
$$
 K(q)=\operatorname{diag}(I,pI)K(q^p).
$$
Iterate modulo each power $q^a$. Once $p^j\ge a$ the pullback is the constant $K(0)$ there. The weight splitting makes the diagonal factor preserve this subspace bijectively. Thus $K$ is constant to all orders and is the extension of $K(0)$ by completeness. Equivalently work modulo each $q^a$ over the indicated opens and descend the equality before taking the inverse limit. In particular no choice of a global prime unit is needed.

Write $K(0)=K_0\oplus K_1$ by weights. The residue of the connection gives $K_1\subseteq K_0$. The equal ranks and direct summands force equality. This is where the connection identifies the two potential choices. In weight zero stability under $\Phi_{\ell_z}$ now says $(1+z)K_0\subseteq K_0$, exactly stability under $z$. Thus the single common kernel gives a quotient of §1. Conversely extending any such kernel constantly and using it in both weights meets every condition including the connection. These inverse constructions are natural in the base, proving the assertion by [Integral, §2](Integral.md).

For the integral decision claim the constant description reduces existence to finite equations and direct-summand conditions on integer matrices, which are enumerable by giving splitting witnesses. The lower reduction is the same as in [Polar, §4](Polar.md). For the encoded sizes, arbitrary base change, the Hessian minor ideal there and the quotients here recover precisely the same parameters and frame wherever the indicated smooth cubic is defined. This comparison concerns the specified framed chart. It imposes no requirement on unmarked quotients outside it.
