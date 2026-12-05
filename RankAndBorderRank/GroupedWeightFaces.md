# Weight-face reduction on separate support groups

Let $P_n^{\otimes k}$ have all $nk$ row slots separate, and put $D=k(n-1)$. Let $Z$ be an arbitrary finite apolar scheme of length $r$ over an algebraically closed field. Choose in each row a chart covector $\alpha_{bi}$ of value one on $e_1$, nonzero at every support point, and use $e_j^*$ as non-anchor covectors for $j\ge2$. Normalize the row coordinates by the anchor. Let $A$ be the resulting finite algebra and $\phi:A\to K$ an evaluating functional.

Partition the support points into any finite set of nonempty groups. Write $A=\prod_a A_a$ and $r_a=\dim_K A_a$, where $A_a$ is the product of the local algebras in group $a$. Write $\phi_a$ for the restriction via its idempotent. Let $R$ be the polynomial ring in the normalized non-anchor variables, with degree-one generators of weights $e_{bj}$. Take the functional $\Lambda_a$ on $R_D$ given by evaluating on $A_a$ and applying $\phi_a$. Put $w_0=\mathbf 1_D$.

**Theorem.** Discard groups with zero $w_0$ component. For each remaining group, let $F_a$ be the smallest face containing $w_0$ in the weight polytope of $\Lambda_a$, and let $s_a=\dim F_a$. Then there is a full diagonal-torus-invariant apolar replacement of length at most
$$
(D+1)\sum_a r_a\binom{D+s_a}{s_a}.
$$
The sum can instead use the exact number of supported weights on $F_a$. In particular $\max_a s_a=o(k)$ suffices for subexponential overhead at fixed $n$, regardless of how high-dimensional the global weight face is. A weighted-average bound on those binomial factors also suffices.

**Proof.** For each homogeneous degree-$D$ functional $\Theta$, extend it by zero to other degrees, and set
$$
I_\Theta=\{f: \Theta(fg)=0\text{ for every }g\in R\}.
$$
The quotient has length equal to the sum for $d=0,\ldots,D$ of the ranks of the degree-$(d,D-d)$ pairings $(f,g)\mapsto\Theta(fg)$. For $\Theta=\Lambda_a$, each pairing factors through the evaluations in $A_a$, so this sum is at most $(D+1)r_a$.

Choose a cocharacter exposing $F_a$ and take the limit of the scaled $\Lambda_a$ along that cocharacter, normalized to keep weight $w_0$. This keeps precisely the coefficients on $F_a$ and does not increase any of the pairing ranks. If $M_a$ distinct weights occur there, there is another integral cocharacter with distinct integer values on them: avoid the finite collection of linear hyperplanes where two values coincide. Over the algebraically closed field choose a nonzero scalar whose integer powers at these distinct values are all different. The translates at successive powers of that scalar give a Vandermonde system. Its inverse extracts the $w_0$ component as a sum of at most $M_a$ scalar multiples of translates. Pairing rank is subadditive, so the extracted functional has inverse-system length at most $M_a(D+1)r_a$. Also $M_a\le\binom{D+s_a}{s_a}$, since projection onto a suitable subset of $s_a$ coordinates is injective on the affine span of $F_a$, and all projected weights have nonnegative integral coordinates of total at most $D$.

Sum these functionals over the groups. Subadditivity of each pairing rank gives the stated length bound on the inverse-system quotient of the sum, which is torus-invariant because that sum has only weight $w_0$.

It remains to check the tensor coefficients. In the primal chart frame $e_1,e_j-\alpha_{bi}(e_j)e_1$, the original tensor has no contribution above degree $D$ in the non-anchor variables, and its part of weight $w_0$ is the permanent tensor in that frame. Indeed every original permutation uses $e_1$ once per copy, and attaining weight $w_0$ requires retaining each remaining label in its non-anchor direction. The original evaluating functional is the sum of the local contributions, so projecting those contributions to $w_0$ and summing gives exactly those permanent coefficients. Returning the chart frames to the standard row bases gives the claimed invariant scheme. $\square$

The proof uses only the length and the face of each group contribution. It does not require the individual group contributions to evaluate the target. Singleton reduced support points can have large local faces, whereas grouping several points can allow cancellations before the weight projection.

## A limitation on splitting functionals inside the same algebra

The same argument can start with a sum of functionals rather than a product decomposition of the supplied algebra. This observation does not help for the forced-face examples where the hidden monomials and a visible permutation product all evaluate to one common socle element $y$. In any decomposition of an evaluating functional on that algebra, the values of the pieces on $y$ sum to one. At least one piece is nonzero on $y$, and that piece already has all the forced hidden weights. The obstruction therefore applies even to such schemes after splitting their evaluators within the same algebra.
