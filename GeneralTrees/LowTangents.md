# Low tangent rank on a smooth cubic

Let $V$ have dimension $n\ge4$ over an algebraically closed field of characteristic zero and let $Y=V(f)\subset\mathbf P(V)$ be smooth of degree three. Write $T$ for the polarization of $f$. For $[p]\in Y$ let $r(p)$ denote the rank of the induced quadratic $T(p,-,-)$ on $\ker df_p/kp$.

**Theorem.** The locus $r\le1$ contains no rational curves. Its curves with normalization of genus one are exactly the smooth plane cubics obtained by splitting off a direct summand of dimension three. More precisely there is a decomposition $V=U\oplus K$ with $\dim U=3$ and
$$
 f(u+k)=f_1(u)+f_2(k)
$$
such that the curve is $V(f_1)$ in $\mathbf P(U)$. This occurs even for the Fermat cubic.

In particular any nonconstant degree-$e$ map from a projective line into $Y$ has at most $4e$ distinct points of tangent rank at most one. Multiple covers are allowed.

## The kernel bundle

The full symmetric matrix $T(p,-,-)$ has rank $r(p)+2$, since $p$ is isotropic and pairs nontrivially with some vector by smoothness. The projective gradient is finite by base-point-freeness and ampleness of the pulled-back hyperplane class. Its restriction to $Y$ is the Gauss map with differential of rank $r(p)$. The zero-rank locus is finite, and the rank-at-most-one locus has dimension at most one. Indeed on any irreducible reduced subvariety the restricted Gauss map is finite onto its image, so by separability has generic differential rank equal to the dimension.

Let $C\to Y$ be a nonconstant morphism from a smooth projective connected curve of genus $g$, with image in the rank-at-most-one locus. Let $L$ be the pullback of $\mathcal O(1)$, of degree $e$. Write $p$ for a local lift from the tautological line $L^{-1}$ in the trivial $V$-bundle. The full matrix has generic rank three. Its kernel sheaf $\mathcal K$ is a subbundle of rank $n-3$ since the quotient embeds in $V^*\otimes L$ and hence is torsion free. Its fibre even at a rank drop is a subspace of the actual kernel.

Let $\mathcal B$ be the saturated subbundle of rank two spanned generically by $p$ and its derivative $p'$ in a local parameter. Separability gives a nonzero morphism
$$
 L^{-1}\otimes T_C\longrightarrow\mathcal B/L^{-1},
$$
so $\deg\mathcal B\ge -2e+2-2g$. The gradient of $p$ annihilates $\mathcal B$ by Euler's identity and differentiation of the cubic equation. Thus
$$
 \mathcal M=\mathcal B^\perp/L^{-2}
 \quad\text{has rank }n-3,\qquad
 \deg\mathcal M=\deg\mathcal B+2e\ge2-2g ,
$$
where the gradient embeds $L^{-2}$ in the annihilator inside the trivial dual bundle.

## A relative quadratic map

For a local section $v$ of $\mathcal K$, the covector $T(v,v,-)$ annihilates $\mathcal B$. It vanishes on $p$ by the kernel property. Differentiating $T(p,v,v)=0$ gives $T(p',v,v)=0$ since the terms involving $v'$ vanish. These identities extend over rank drops. Project the covector to $\mathcal M$. This quadratic system has no nonzero fibrewise zero. Otherwise there is a nonzero kernel vector $v$ with gradient proportional to that of $p$. They are independent since $p$ is not in the full kernel. Throughout their projective line the gradient would be proportional to the gradient of $p$ because $T(p,v,-)=0$, contradicting finiteness.

With the convention of projective bundles of lines, this gives a finite morphism
$$
 \Phi: \mathbf P(\mathcal K)\longrightarrow\mathbf P(\mathcal M),
 \qquad \Phi^*\mathcal O(1)=\mathcal O(2).
$$
Each fibre map is finite and surjective by ampleness and equal dimensions. For $s=n-3$ its degree is $2^{s-1}$. Integrating the $s$-th powers of the hyperplane classes on these bundles over a curve gives
$$
 2^s(-\deg\mathcal K)=2^{s-1}(-\deg\mathcal M).
$$
Thus $2\deg\mathcal K=\deg\mathcal M\ge2-2g$, while $\mathcal K$ is a subbundle of a trivial bundle and has nonpositive degree. This excludes genus zero.

When $g=1$ the bundle $\mathcal K$ has degree zero, so its classifying map to the Grassmannian is constant by the Plücker polarization. Let $K$ denote its constant fibre and $U$ the vector span of the image curve. Then $T(U,K,V)=0$ by linearity. Consequently $U\cap K=0$, since a nonzero vector of that intersection would have zero gradient. Hence $\dim U\le3$. The curve cannot be a projective line by the genus-zero result, so $\dim U=3$ and $V=U\oplus K$. This gives the displayed splitting. The restriction to $U$ defines a smooth plane cubic since any nonzero singular vector there would be singular for the original cubic. The image curve equals this cubic. Conversely the full Hessian along any such plane cubic has rank at most three by the splitting.

Finally on a rational curve some four-rowed minor of the full Hessian is nonzero. This minor is a section of $\mathcal O(4e)$, and all points of tangent rank at most one are among its zeros. This proves the last assertion.
