# All iterated degree-zero Bass Nil groups of the integral multiple zeta algebra

Let $A$ be the integral span of convergent multiple zeta values including $1$. As in the [integral presentation](../IntegralMultipleZetaAlgebra/), assume the [numerical Hoffman basis across weights](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) in the December 12 release and [Hirose's confluence reduction](https://arxiv.org/pdf/2610.23719#page=2).

For $m\ge1$ put $P=A[Y_1,\ldots,Y_m]$ and let $N^mK_0(A)$ be the intersection in $K_0(P)$ of the kernels of setting any single $Y_i$ equal to zero. These are the iterates of the usual Bass functor $N$.

**Conditional written theorem.** There are abstract group isomorphisms
$$
N^mK_0(A)\simeq\widetilde K_0(P)\simeq\operatorname{Pic}(P)
\simeq\bigoplus_{p\ {\rm prime}}\bigoplus_{r\ge1}
(\mathbb Z/p^r\mathbb Z)^{(\mathbb N)} .
$$
The rank ideal remains square-zero. In particular each new variable introduces infinitely many independent obstructions to stable extension from the previous ring, even among line bundles trivial on every coordinate hyperplane.

## Localizing along a whole special fibre

Write $X=(t,z_1,z_2,\ldots)$ for the variables of the [Picard calculation](../MultipleZetaPicardGroup/), so $P_{\mathbb Q}=\mathbb Q[X,Y]$. Over a rational prime $p$ the reduced special fibre of $P$ is the affine $Y$-space. Localize $P$ at the multiplicative set of elements whose image in $\mathbb F_p[Y]$ is a nonzero constant. Write $R$ for this localization. Then
$$
R/p^jR=P/p^jP,\qquad pR\subseteq\operatorname{Jac}(R).
$$
Indeed the kernel of reduction from $P/p^jP$ to $\mathbb F_p[Y]$ consists of nilpotent elements because each coefficient is nilpotent modulo $p$. Also $1+pr$ is a unit in $R$ for every $r$ by the definition of its denominators.

Every finite projective over $R$ is free. It is free over $\mathbb F_p[Y]$ by Quillen–Suslin, and the reduction kernel is in the Jacobson radical. Lifting a basis and applying Nakayama to the cokernel, then to the kernel of the split surjection, gives the claim. The same reasoning works over $P/p^jP$.

Use the notation $d_p(\beta),\lambda_p(\beta)$ of the Picard calculation for monomials $X^\beta$. Give all $Y$ variables weight zero. The coefficient allowance at $X^\beta Y^\gamma$ in $P\otimes\mathbb Z_{(p)}$ is still valuation at least $-d_p(\beta)$. On inverting $p$ in $R$ we obtain the rational polynomial ring localized at all normalized polynomials $1+w$ with zero constant term in $w$ and
$$
v_p(c)+\lambda_p(\beta)>0
$$
for every term $cX^\beta Y^\gamma$ in $w$. Indeed for pure $Y$ terms this means positive valuation, exactly what reduction to a constant requires. For positive $X$ degree use the strict gap $\lambda_p-d_p$. Conversely the strict margins imply $w^j\in P\otimes\mathbb Z_{(p)}$ for every sufficiently large $j$, since the gap grows at most logarithmically on fixed variables. The pure $Y$ part of such a power reduces to zero. A finite geometric sum proves invertibility in $R[1/p]$.

## Stable projectives

The proof of [determinant classification](../StableProjectivesOverIntegralMultipleZetaValues/) applies with the following changes. In the two-extension argument scale the $X$ variables as there and leave the $Y$ variables unchanged. Strict margin for finitely many denominators persists when the positive weights are rounded down to nearby fractions of denominator $e$ and weight zero is kept exactly. In the auxiliary ring over the ramified discrete valuation ring use both sets of variables. Its reduction is still a polynomial ring. The norm of each normalized inverted polynomial still has strict margins, including positive valuations on every pure $Y$ term. Thus the same localization and restriction of scalars proof gives $SK_1(R[1/p])=0$.

The simultaneous approximation argument uses $P/p^jP=R/p^jR$ and freeness over $R$. An approximation to an oriented local basis modulo $pR$ is a basis by the Jacobson radical assertion. Since every prime over $p$ survives this localization, the resulting global frame covers the whole fibre. This proves stable freeness with trivial determinant. The square-zero argument also persists because projectives are free modulo each nonzero integer by the prime-power case and CRT, and rationally free by Quillen–Suslin. Explicitly, an injection from a free module of the same rank into a projective with integer-torsion cokernel is obtained by clearing a rational basis. Tensor with another projective and compare with the appropriate number of copies of the original presentation by Schanuel's lemma. The product of the two reduced classes vanishes. Thus determinant identifies the reduced group with $\operatorname{Pic}(P)$.

## An upper bound on the abelian group

A line bundle trivialized over $\mathbb Q[X,Y]$ gives at each $p$ a fractional generator over $R$. Use elements of the global module and its dual that generate after localization, by clearing local denominators. Their product is a unit over $R$. After normalizing constant terms to one, the generators are polynomials with strict margins as above. Indeed the product before normalization lies in $P$ and reduces to a nonzero constant in $\mathbb F_p[Y]$. The minimum weighted valuations of the normalized factors add, and their initial forms multiply to one after scaling the $X$ variables in a ramified extension. Therefore each initial form is constant. This repeats the Picard argument with weight zero allowed.

Record the formal logarithm of the normalized generator at every nonconstant monomial, reducing its coefficient modulo $p^{-d_p(\beta)}\mathbb Z_{(p)}$. Normalized units of $R$ have expansions with constant one and remaining terms in the degreewise completion of the ideal
$$
I=(A_+,pY_1,\ldots,pY_m)\subset P\otimes\mathbb Z_{(p)},
$$
where $A_+$ denotes the positive-weight part. To see this, expand numerator and denominator separately, normalizing constant terms and using geometric inversion. This ideal is closed under positive divided powers. For $A_+$ use shuffle, for $pY_i$ use $v_p(j!)<j$, and extend to sums by the multinomial formula. Thus logarithm has coefficients in the same ideal and exponential is its inverse on the completion. Conversely vanishing of the reduced logarithm coordinates implies membership of the logarithm in the completed positive part with the stated coefficient allowances. Its pure $Y$ coefficients are automatically multiples of $p$, by applying logarithm after setting $X=0$. Hence the normalized polynomial lies in $1+\widehat I$ and is a unit in $R$.

The coordinates therefore give an injection on the Picard group. Only finitely many primes contribute because a rational trivialization spreads after inverting one integer. If all coordinates vanish then the fractional lattices over $R$ differ from $R$ only by scalar powers of $p$. Correcting by one rational scalar makes the module trivial on all fibres and on the rational locus, hence globally.

At fixed $p$ only finitely many coordinates contribute for any given generator. The margin of $w^j/j$ grows at least as $j/(p-1)^2-v_p(j)$, whereas the factorial gap grows only logarithmically. The same estimate bounds each individual reduced coordinate in a fixed finite cyclic $p$-group, independent of the chosen generator. Hence the Picard group embeds in a countable direct sum of finite cyclic groups. Each primary part, and likewise every subgroup of it, is a countable abelian $p$-group without nonzero elements of infinite height. By the Prüfer–Baer theorem it is a direct sum of finite cyclic groups.

## Realizing every multiplicity inside the iterated kernel

Use the weight grading, sending a homogeneous element $a$ of weight $d$ to
$$
a(Y_1\cdots Y_m)^d .
$$
This ring map splits by evaluation at all ones. Setting even one variable to zero makes the map factor through $\mathbb Z$. On reduced $K_0$ its image therefore lies in $N^mK_0(A)$ and is a direct summand there and in $\widetilde K_0(P)$. By the [Picard calculation](../MultipleZetaPicardGroup/) this summand already contains countably infinitely many cyclic summands of every prime-power order. The upper bound just proved gives exactly the displayed isomorphisms.
