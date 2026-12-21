# Four moments determine a Gaussian mixture on a simplex

**Theorem.** Let $X=M+Z$ in $\mathbb R^d$, where $M$ takes $k$ affinely independent values with positive probabilities and $Z$ is an independent centered Gaussian with unknown, possibly singular covariance. Among all finite Gaussian mixtures with a common covariance within each mixture and the same moments through degree four, the minimum number of components is $k$. The representation of that length is unique up to permutation. Neither $k$ nor the affine span needs to be supplied.

A competitor may choose a different common covariance. The theorem does not cover competitors with component-dependent covariances.

## Recovering the dimension

Center the signal as $Y=M-\mathbb E M$ and write $Q$ for its covariance, regarded as a form on linear functionals. Let $T,K$ be the observed third and fourth cumulants. They are also the cumulants of $Y$, since independence adds log moment generating functions and the Gaussian contribution is quadratic. Thus $T$ is the centered third moment and $K$ is the centered fourth moment minus the three paired covariance products.

Consider the observable set

$$
N=\{u:T(u,u,\cdot)=0,\quad K(u,u,u,u)=0\}.
$$

We claim $N=\ker Q$. Zero variance implies membership for every discrete signal. Conversely, centered linear forms on the $k$ atoms span all mean-zero functions there by affine independence. For $u\in N$, the function $u(Y)^2-Q(u,u)$ is centered and orthogonal to every such linear form by the condition on $T$. It therefore vanishes. This gives $K(u,u,u,u)=-2Q(u,u)^2$, proving the claim.

In particular $k=1+\operatorname{codim}N$. A competing signal with $l$ atoms and covariance $Q'$ has $\ker Q'\subseteq N$, so

$$
l-1\ge \operatorname{rank}Q'\ge k-1.
$$

Equality of lengths forces affine independence and the same kernel. Work on the quotient of linear forms by this kernel. Both covariance forms are positive definite there. In dimension zero the observed mean and covariance already finish the proof.

## A sign argument for the hidden covariance

In any coordinates on the quotient, the centered products $Y_iY_j-Q_{ij}$ are linear functions of $Y$. Their inner products with $Y_a$ are $T_{ija}$. Taking inner products of two centered products gives

$$
K_{ijkl}=\sum_{a,b}T_{ija}(Q^{-1})_{ab}T_{bkl}
-Q_{ik}Q_{jl}-Q_{il}Q_{jk}.
$$

Choose common coordinates with $Q=I$ and $Q'=\operatorname{diag}(\lambda_a)$. Subtract the identities to obtain

$$
\sum_a(\lambda_a^{-1}-1)T_{ija}T_{kla}
=(\lambda_i\lambda_j-1)(\delta_{ik}\delta_{jl}+\delta_{il}\delta_{jk}).
$$

Index both sides by unordered pairs, including repetitions. The right side is diagonal. Let $p,m$ count eigenvalues above and below one. Pairs drawn from the first group supply at least $p(p+1)/2$ positive diagonal entries. The left side has positive index at most $m$, since projection onto the $m$ positive coordinates must be injective on any positive subspace of its defining form. Reversing signs gives $m(m+1)/2\le p$. Adding these bounds leaves only $p=m=0$ or $p=m=1$.

In the second case let $\lambda_i>1>\lambda_j$. Keep only columns $i,j$ of the rows $(T_{kla})_a$. In the resulting nondegenerate plane the rows $ii,jj$ are orthogonal with strictly opposite squared signs, so they span. Row $ij$ is orthogonal to both and hence zero. Symmetry gives $T_{iij}=T_{iji}=0$. Row $ii$ now has no positive coordinate, contradicting its strictly positive square. Thus $Q'=Q$.

## Recovering the atoms

The constant function and the quotient linear forms give the whole algebra of functions on the atoms. The unit and the rule

$$
u v=Q(u,v)1+Q^{-1}T(u,v,\cdot)
$$

determine multiplication, by the same centered-product calculation. The real unital algebra homomorphisms to $\mathbb R$ are exactly evaluations at the atoms. Indeed the point indicators are orthogonal idempotents summing to one, so exactly one maps to one. Restricting the homomorphisms to linear forms recovers the centered support, and the unique barycentric coordinates of zero give its probabilities. Add back the observed mean and subtract $Q$ from the observed covariance to recover the original parameters.

**Sharpness.** In one dimension take equal weights at $\pm a$ and common noise variance $1-a^2$ for $0<a<1$. The first three moments stay fixed, while the fourth cumulant is $-2a^4$.
