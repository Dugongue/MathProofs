# One mark can converge everywhere while its mean absolute value diverges

Let $G=\operatorname{Gal}(K^{\rm ab}/K)$ with Haar probability $\mu$. For a real embedding of $K$ use $X_m(g)=g(\alpha_m)$, the original identity mark of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1), with all real signs and **no rescaling**. Write $c$ for complex conjugation. A target is compatible if $f(cg)=\overline{f(g)}$. For a nonreal embedding use the three-mark expression of [Uniform approximation](Pencil.md) and impose no symmetry. In that case $m$ denotes the top level and the other two levels are part of the choice.

## Theorem 1. Moving exceptional sets

There are pairwise disjoint clopen sets $E_j\subset G$ of measure $2/3^{j+1}$, $j\ge1$, independent of the targets, with the following property. For **any** sequence of compatible continuous functions $f_j$ and positive tolerances $\epsilon_j$, there is a cofinal chain of normal generators as above with

$$
\sup_{g\notin E_j}|X_{m_j}(g)-f_j(g)|<\epsilon_j .
$$

Thus every point satisfies the estimate at every stage with at most one exception. The powers and dual conditions on fixed lower fields in §3 below may be imposed simultaneously.

## 1. Two exceptional cylinders

There is a continuous surjection $\pi:G\to\mathbf Z_3$. Indeed the intersection of $K$ with the cyclotomic $\mathbf Z_3$-extension of $\mathbf Q$ is finite over $\mathbf Q$, so the compositum gives an open subgroup of $\mathbf Z_3$ isomorphic to $\mathbf Z_3$. Put

$$
 E_j=\pi^{-1}\big(\{3^j,1+3^j\}\bmod 3^{j+1}\big).
$$

These sets are disjoint, by comparing residues modulo three and then valuations. They are invariant under $c$ when applicable, since $\pi(c)=0$. At stage $j$ choose a finite ray quotient $H$ through which this congruence factors, above every currently required level, and on which the target is uniformly approximated by a compatible finite function $f$. This last condition follows by averaging over the kernel and using uniform continuity. Denote the image of $E_j$ by $S$. It is the union of two cosets of a subgroup $J$ of odd index, whose representatives differ by a generator of $H/J$.

In the nonreal case alter $f$ on $S$ to give it mean one, then apply [Uniform approximation](Pencil.md). In the real case we must preserve the restrictions on single-mark multipliers. Use a level where $c$ acts nontrivially.

## 2. A supported perturbation for a real embedding

Write $C_\chi$ for the coefficients of the initial mark on $H$. The compatible vectors $v$ are precisely those whose Fourier coefficients satisfy $\widehat v(\chi^{-1})=\chi(c)\overline{\widehat v(\chi)}$. The coefficients $C_\chi$ satisfy the same symmetry.

We claim that there is a compatible vector $v$ supported on $S$, of mean zero, with nonzero Fourier coefficients at every nontrivial character, and with $\widehat v(\chi)/C_\chi>0$ at every nontrivial quadratic character.

First, either coset maps onto $H/H^2$ since the index of $J$ is odd. Hence arbitrary Fourier coordinates at all self-inverse characters can be prescribed on a vector supported on $S$, by assigning arbitrary sums on the fibres over $H/H^2$ and using Fourier inversion there. Prescribe zero at the trivial character and $C_\chi$ at each other self-inverse character. Symmetrizing by $v(g)\mapsto (v(g)+\overline{v(cg)})/2$ preserves those coordinates. Positivity thus specifies a nonempty relatively open subset of the real space of compatible supported vectors of mean zero.

No nontrivial character is constant on $S$. Constancy would make it trivial on $J$ and on the difference of the two cosets. Its Fourier functional therefore does not vanish identically on complex mean-zero vectors supported there, by taking a difference of point masses. These vectors are the complex span of the compatible ones, by splitting under the antilinear involution $v(g)\mapsto\overline{v(cg)}$. Avoiding finitely many proper real subspaces in the open set proves the claim.

Adjust $f$ on $S$ by a real constant to give it mean $b_1$, which is real. Now use $f+Mv$ with $M$ large positive. Its Fourier ratios to the initial mark at nontrivial characters equal $M$ times an array approaching the nonzero ratios $\widehat v(\chi)/C_\chi$, with conjugate symmetry and strict positivity at quadratic characters. Logarithms can be taken with bounded remainders after subtracting $\log M$ by using local branches and conjugate choices. The Fourier inversion argument in [Deformation](Deformation.md), Lemma 2, gives strictly positive parameters for sufficiently large $M$. Its first lemma gives actual unscaled marks arbitrarily close to this vector uniformly. Off $S$ it is still the original finite target. This proves the estimate, with room to spare by splitting the error tolerance.

## 3. Conditions on all fixed lower fields

The argument here treats any finite list of exponents directly. [Simultaneous attainment](Simultaneous.md) removes the cutoff on exponents by a separate local argument.

At step $j$ we may require the following for any finite list of finite abelian fields $E/K$ inside the starting field and any finite list of nonzero integer exponents $a$. Let $z$ be the ordinary trace of the chosen generator to $E$. For each $w=z,z^\vee$ require that $w^a$ and $(w^a)^\vee$ be completely normal over $K$. Here the dual is defined by $\operatorname{Tr}_{E/K}(g(z)z^\vee)=\mathbf 1_{g=1}$ and complete normality means normality over every intermediate field. The condition includes normality of $z$ itself. One may exhaust all fields and all exponents by finite lists, obtaining each fixed requirement eventually.

To prove this we use embedding coordinates indexed by $\operatorname{Gal}(E/K)$. Normality over a subgroup's fixed field is nonvanishing of the determinant of the subgroup matrix with entries $X_{gh^{-1}}$. All these tests hold at the identity delta vector. Duality is a rational involution on the normal locus, since in unnormalized Fourier coordinates it replaces each entry by the reciprocal of the opposite entry, by the trace pairing. Power maps for nonzero integer exponents are dominant rational maps, being surjective on the complex torus. Each condition is thus a nonempty Zariski open condition on the vector space, and finitely many intersect by irreducibility. They are unchanged by nonzero scalar multiplication. As normality forces nonzero mean, the open set meets every nonzero mean hyperplane in a dense open subset. Averaging to a lower field is surjective between the corresponding hyperplanes by repetition on cosets. Thus all conditions hold on a dense open subset upstairs, and checking normalized traces suffices by scaling.

For a real embedding the compatible vectors of fixed real mean form a real form of the complex affine hyperplane, since they are fixed by an antilinear involution. Every nonempty relatively open subset of this real form is Zariski dense, by polynomial uniqueness on a real box. At the end of §2 we had strictly positive parameters and strict error inequalities. The corresponding finite vectors fill a relatively open neighborhood in this real form, by the Fourier isomorphism and local invertibility of the exponential. We can therefore perturb inside it to satisfy all the conditions. For a nonreal embedding [Uniform approximation](Pencil.md) permits any sufficiently small complex perturbation of fixed mean. In both cases, when a finite vector is uniformly approximated upstairs, its coset averages are approximated to the same accuracy. All the conditions are open, so the actual traces have the desired properties for sufficiently close approximation.

Requiring a multiple of the preceding level and $(j!)$ at every step completes Theorem 1. $\square$

## 4. A single chain for every possible pointwise limit

**Theorem 2.** There is one cofinal chain on which the subsequential limits for convergence at **every** point of $G$ are exactly the compatible complex-valued functions of Baire class one. The same chain realizes every compatible measurable function finite almost everywhere as an almost-everywhere subsequential limit, where symmetry in this assertion is understood almost everywhere. It satisfies the eventual trace assertions of §3.

**Proof.** The compatible continuous functions have a countable dense set for the uniform norm, by metrizability and the finite ray quotients. Use a sequence repeating every member infinitely often in Theorem 1 with errors tending to zero. A pointwise limit of continuous functions has Baire class one by definition. Conversely any compatible Baire-one function is a pointwise limit of a compatible continuous sequence, by symmetrization when necessary. Select successively later stages approximating its successive terms uniformly to within $1/n$ before discarding $E_j$. Each point lies in at most one discarded set, proving convergence everywhere. For a measurable target, approximate in measure by continuous functions using regularity and pass to an almost-everywhere convergent subsequence, symmetrizing when needed. The same selection proves the last claim. $\square$

For a real embedding this gives, for instance, a sequence of **unmodified** normal generators whose conjugate functions tend to zero at every point. Yet along every cofinal chain $\int_G|F_m|\,d\mu$ tends to infinity. To see this fix any nontrivial character and a ray class on which its value is not one. In the Fourier formula of [Deformation](Deformation.md) every multiplier has modulus at least one. At the primes of the specified class the logarithm of the modulus is $(1-\operatorname{Re}\chi(\mathfrak p))/N\mathfrak p+O((N\mathfrak p)^{-2})$. Its sum diverges by Chebotarev. Cofinality eventually includes every finite subproduct. Thus the modulus of this one Fourier coefficient tends to infinity, and it is bounded above by the stated integral.
