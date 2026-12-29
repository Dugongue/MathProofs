# Cancellation with an arbitrary third-order tensor

All factors are labelled finite-dimensional complex Hilbert spaces. The product $X\boxtimes C$ groups corresponding factors. Write $\sim_u$ for local unitary equivalence and $\leadsto$ for specialization under the product of general linear groups, using orbit closure in a common format. Euclidean and Zariski orbit closures agree by constructibility. A unit tensor is balanced if each one-party density is scalar.

**Theorem.**

1. For positive semidefinite bipartite matrices $R,S$ of the same format and any nonzero positive semidefinite bipartite matrix $D$,
   $R\boxtimes D\sim_u S\boxtimes D$ implies $R\sim_u S$. Here the action is local unitary conjugation.
2. For complex three-tensors $A,B$ of the same format and any nonzero three-tensor $C$,
   $A\boxtimes C\sim_u B\boxtimes C$ implies $A\sim_u B$.
3. For balanced unit three-tensors $A,B$ and **any nonzero** three-tensor $C$, even $A\boxtimes C\leadsto B\boxtimes C$ implies $A\sim_u B$. The auxiliary tensor need not be concise or semistable.

The converses are immediate. Part 3 covers projective limits of filters, since invertibles are dense and a scalar can be placed on one leg. There is no claim of a distance bound uniform in the size of the auxiliary tensor.

## 1. Permutation tests

On a bipartite matrix write
$$
 f_{\sigma,\tau}(R)=\operatorname{Tr}[(P_\sigma\otimes P_\tau)R^{\otimes s}],\qquad \sigma,\tau\in S_s ,
$$
with factors regrouped and $P$ permuting copies. These tests multiply on grouped products. Over all $s$, they separate local unitary classes of Hermitian matrices. Indeed real polynomial invariants separate compact orbits by polynomial approximation on their union and Haar averaging. Conjugates can be replaced by transposed entries on Hermitian matrices. Polarizing each homogeneous invariant and complexifying, the representing operator under the trace pairing commutes with both tensor powers of the unitary groups. Schur–Weyl duality gives the stated span.

Use the Choi convention $R=\sum_{ij}E_{ij}\otimes\Phi_R(E_{ij})$. For $R\ge0$ this map is completely positive (CP). With Hilbert–Schmidt adjoint, define $R[t]$ for integers $t\ge0$ by the map
$$
 \Phi_R(\Phi_R^*\Phi_R)^t.
$$
This construction commutes with grouped products. It respects local unitary conjugation since conjugating by $U\otimes V$ changes the map to $\operatorname{Ad}_V\Phi_R\operatorname{Ad}_{U^\top}$, and both outer maps are Hilbert–Schmidt unitary.

Each $f_{\sigma,\tau}(R[t])$ is a finite linear combination of $\lambda^t$ for positive real $\lambda$. Diagonalize $\Phi_R^*\Phi_R$ and drop its kernel, already killed by $\Phi_R$ at $t=0$. Then expand the polynomial. Vanishing on a tail implies vanishing at zero, by Vandermonde inversion.

## 2. The top singular space

For nonzero CP $\Phi$ normalize its Hilbert–Schmidt operator norm to one by positive scaling. Put
$$
 P=\lim_t(\Phi^*\Phi)^t,\quad Q=\lim_t(\Phi\Phi^*)^t,\quad W=\Phi P .
$$
Both orthogonal projections are CP since adjoints, compositions and limits preserve complete positivity. Also $W^*W=P$ and $WW^*=Q$.

**Projection lemma.** Up to unitary change of basis and omission of a zero block, the image of a Hilbert–Schmidt orthogonal CP projection has the form
$$
 \bigoplus_\alpha M_{r_\alpha}\otimes h_\alpha,\qquad h_\alpha>0,\quad
 \operatorname{Tr}(h_\alpha^2)=1.
$$
Put $H=P(I)$. Order bounds by multiples of the identity show every output is supported on $\operatorname{supp} H$. Self-adjointness shows $P$ ignores the complementary input blocks. Compress to this support, where $H$ is invertible. Then
$$
 E(X)=H^{-1/2}P(H^{1/2}XH^{1/2})H^{-1/2}
$$
is unital, CP and idempotent. It preserves $X\mapsto\operatorname{Tr}(H^2 X)$ because $P(H)=H$ and $P=P^*$. For fixed $X$ the positive Schwarz defect $E(X^*X)-X^*X$ has zero faithful functional, so vanishes, and likewise for $XX^*$. Polarizing Schwarz at $X+zY$ gives $E(XY)=XE(Y)$ and $E(YX)=E(Y)X$. Thus the fixed space is a unital star algebra and $E$ is bimodular over it.

In unitary coordinates that algebra is $\bigoplus_\alpha M_{r_\alpha}\otimes I_{m_\alpha}$. Bimodularity kills off-diagonal blocks and forces $E(X\otimes Y)=X\otimes I\,\operatorname{Tr}(s_\alpha Y)$ within a block for a density matrix $s_\alpha$, since $E(I\otimes Y)$ is central there. Invariance of the faithful functional, tested on off-diagonal matrices and elementary tensors, gives
$$
 H^2=\bigoplus_\alpha d_\alpha\otimes s_\alpha,\qquad d_\alpha>0,\quad s_\alpha>0.
$$
Undoing the conjugation gives the asserted image with $h_\alpha=s_\alpha^{1/2}$.

Apply the lemma to $P,Q$. The block embeddings $J_P,J_Q$ are CP Hilbert–Schmidt isometries with CP adjoints. Thus $F=J_Q^* W J_P$ is a surjective Hilbert–Schmidt isometry between direct sums of full matrix spaces with both $F$ and its inverse CP. Rank-one projections are precisely the positive extreme ray generators of norm one. Therefore $F$ carries a complete orthogonal family of rank-one projections onto such a family. An additional orthogonal projection would pull back to one in the source. Hence $F$ is unital. The two Schwarz inequalities for $F$ and its inverse imply equality and thus multiplicativity. After matching blocks and choosing bases, $F$ acts as the identity on each matched matrix factor.

Consequently $W=J_Q F J_P^*$ has, after local changes of basis, entrywise nonnegative Choi matrix. Diagonalize the two positive multiplicity matrices on each matched block. The map sends $X\otimes Y$ to $X\otimes h'_\alpha\operatorname{Tr}(h_\alpha Y)$ and kills the other blocks. Its Choi block is the unnormalized maximally entangled projector on the matched matrix factors times $h_\alpha^\top\otimes h'_\alpha$, reordered. It has a positive diagonal entry. For every pair of permutations the contraction is strictly positive, since the constant assignment to that diagonal entry is a positive term and all other terms are nonnegative.

## 3. Cancellation and roots

Apply this limit to $\Phi_D$. For each fixed test its value on $D[t]$ is nonzero for every sufficiently large $t$, also before positive normalization. By covariance and multiplicativity
$$
 (f_{\sigma,\tau}(R[t])-f_{\sigma,\tau}(S[t])) f_{\sigma,\tau}(D[t])=0.
$$
Cancel on a tail and extrapolate to zero. Separation proves part 1. For part 2 trace out the third factor. This gives grouped products of the reduced matrices. Their equivalence up to two local unitaries implies equivalence of the purifications by one further unitary on the third space by singular value decomposition and extension on unused directions.

Positive integral powers have unique roots up to this equivalence. If $A^{\boxtimes r}\sim_u B^{\boxtimes r}$, take the auxiliary direct sum of $A^{\boxtimes j}\boxtimes B^{\boxtimes(r-1-j)}$ for $0\le j<r$, with the scalar tensor for a zeroth power. Multiplication by $A$ or $B$ gives matching summands up to the two equivalent endpoints and local reorderings. Apply part 2, handling zero separately.

## 4. Extracting a common graded auxiliary tensor

We give details because taking a limit of the auxiliary tensor on both sides of an orbit inclusion is generally unjustified. The argument in this section works for any number of parties.

Let $a_i$ be the local dimensions of the balanced tensors. Give diagonal weights $u$ on the factors of $C$ the norm
$$
 \|u\|_a^2=\sum_i a_i\operatorname{Tr}(u_i^2).
$$
In any product basis of $C$, each nonzero coordinate has weight functional $p$ selecting the sum of the corresponding entries of $u$. Identify these functionals with vectors for this inner product. Take the point closest to zero in their convex hull, and maximize its norm over all product bases. There are finitely many possible supports. Fix a maximizing basis and call the closest point $w$, with $b=\|w\|_a^2>0$. Positivity follows by testing a scalar direction. All entries of $w$ are rational, by orthogonal projection onto the rational affine span of the minimal face containing it.

Every supported coordinate has $p(w)\ge b$, and the weight-$b$ component $C_0$ is nonzero. For any basis and any weight $u$, the minimum support weight is at most $\sqrt b\|u\|_a$, by pairing with the closest point for that basis. Regard the chosen basis as orthonormal after applying an invertible local transformation to $C$. Such a replacement leaves the original orbit comparison unchanged.

Let $L$ consist of the block invertibles preserving the eigenspaces of each $w_i$. In **every** block basis the convex hull of the support weights of $C_0$ contains $w$. Otherwise strict separation gives a direction $v$ with each of these weights satisfying
$p(v)>\langle w,v\rangle_a$.
In this basis the terms of larger $w$-weight remain above the minimum for a small perturbation. Using $w+\epsilon v$ then violates the upper bound, since
$\sqrt b\|w+\epsilon v\|_a=b+\epsilon\langle w,v\rangle_a+O(\epsilon^2)$.

Take the connected kernel $K$ of the determinant character on $L$ whose differential is a positive integer multiple of $v\mapsto\langle w,v\rangle_a$. Here and below we mean the identity component of the kernel. The closure of $KC_0$ avoids zero. Indeed write any sequence of block matrices in $K$ by singular value decomposition within blocks. The logarithms $v$ of the singular values satisfy $\langle w,v\rangle_a=0$. Along a subsequence the input unitaries converge. The nonzero coordinates of the limiting rotated $C_0$ stay bounded away from zero and, by the convex hull assertion, at least one of them has $p(v)\ge0$ at each step. Thus the norms cannot tend to zero.

Choose a minimum-norm vector in this closure and normalize it to a unit vector $D$. Its one-party densities are
$$
 \rho_i(D)=a_i w_i.
$$
Indeed they are block diagonal since $D$ has total weight $b$ and different weights on one leg cannot share the same complementary indices. Differentiating the squared norm along all Hermitian block directions orthogonal to $w$ gives proportionality to $(a_i w_i)_i$. Pairing with $w$ gives the constant one.

On the grouped spaces put $z_i=I_{a_i}\otimes w_i$ with the ordinary trace inner product. Then $\|z\|^2=b$. For either $T=A$ or $T=B$, the tensor $T\boxtimes D$ has densities $z_i$, and its line belongs to the projective block-orbit closure of $T\boxtimes C_0$ under the larger block group $L_z$. In fact the original unnormalized minimum vector is reached using the lifted kernel $K_z$, defined as above with $z$ and the ordinary trace. This follows from the determinant multiplicities $a_i$.

In any $z$-block basis, the convex hull of the supported weights of $T\boxtimes C_0$ contains $z$. To see this, the unnormalized limit just described is critical for $K_z$, by its densities. The affine Kempf–Ness theorem gives a nonzero closed orbit in the closure under $K_z$. Thus zero is excluded by uniqueness of the closed orbit in a reductive affine orbit closure. If the asserted hull condition failed, separate strictly and subtract the component of the separating direction along $z$. All supported weights evaluate to $b$ on $z$, so we obtain a block direction orthogonal to $z$ with all supported evaluations strictly positive. Its negative exponential drives the tensor to zero, a contradiction. Arbitrary changes of block basis are allowed because $K_z$ is normal in $L_z$.

A weighted flag consists of the descending subspaces of weights at least each level on each leg. Minimum support weight is intrinsic to these flags by the induced tensor filtration. The $z$-flags are the **unique** weighted flags of norm $\sqrt b$ giving minimum weight at least $b$ on $T\boxtimes C$. Indeed choose a simultaneous splitting basis for them and any competing flags $u$ on each leg. Such a basis is obtained by successively choosing complements in intersections of two flags. In this basis the weight-$b$ part for $z$ changes only by block base changes on the associated graded spaces. Its support has $z$ in its convex hull by the preceding paragraph. Thus $b\le\langle z,u\rangle\le b$. Equality forces the same weights on the common basis, hence identical flags.

Suppose now that $g_j(A\boxtimes C)\to B\boxtimes C$. Pass to convergent transported flags using compactness. The limit flags still give minimum weight at least $b$, since this is a closed incidence condition (use local continuous adapted bases). By uniqueness they are the original $z$-flags. Local unitaries tending to the identity can take the transported flags back to the originals, using orthonormal frames on successive orthogonal differences. Correct $g_j$ by these unitaries. The corrected maps preserve the flags. Taking the component of weight $b$ now yields
$$
 B\boxtimes C_0\in\overline{L_z(A\boxtimes C_0)}.
$$

For clarity, each block map acts as a scalar times a $K_z$ action, since the determinant differential is nonzero on the scalar direction and the connected block group is generated by that central torus and $K_z$. Write the convergent graded sequence as $\lambda_j k_j(A\boxtimes C_0)$. The scalars are bounded since the source kernel orbit stays away from zero. They cannot tend to zero along a subsequence, since a homogeneous positive-degree $K_z$ invariant nonzero at the target exists by affine reductive invariant theory and would then vanish. Pass to a nonzero limit $\lambda$.

The target kernel orbit closure is contained in the kernel orbit closure of $\lambda(A\boxtimes C_0)$. Both contain critical representatives proportional respectively to $B\boxtimes D$ and $A\boxtimes D$. By uniqueness of the closed orbit and Kempf–Ness uniqueness of its minimum vectors up to compact action, the unit representatives agree up to block unitaries and phase. This proves
$$
 A\boxtimes D\sim_u B\boxtimes D.
$$
For three parties part 2 cancels $D$, proving part 3. In particular the same conclusion applies to any matched positive power of the two balanced tensors, by the root argument.

## Scope and antecedents

The permutation description is classical. See [Vrana on pure and mixed local unitary invariants](https://arxiv.org/abs/1101.2514). The closed-orbit arguments use Kempf and Ness, *The length of vectors in representation spaces*, Lecture Notes in Mathematics 732 (1979), and the affine quotient theorem for complex reductive groups. The optimal flag argument is related to Kempf, *Instability in invariant theory*, Annals of Mathematics 108 (1978). The distinction between cancellation of numerical invariants and cancellation of actual catalysts is important in light of [Diao's stabilizer examples](https://hexagonmath.org/2612.01744) and [filtering bounds](https://hexagonmath.org/2612.10865). The CP argument here uses exactly two remaining parties after purification. No extension of that step to arbitrary order is implicit.
