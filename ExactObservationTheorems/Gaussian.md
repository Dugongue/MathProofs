# Sharp simultaneous fifth-moment recovery for Gaussian mixtures

Fix $n\ge 8$, $k\ge n+2$ and put $m=k-n-1$, $d=\binom m2$. Work in any of the ranges of [Full fourth-moment fibres, Sections 1–2](../FibreTheorems/Gaussian.md), with the same dependencies on the finite rank tests or the cited block computation in the respective ranges. Use complex Gaussian moment parameters, arbitrary symmetric covariances and nonzero weights summing to one. Here a general fourth datum means a general point of the image of moments through order four, with the component count fixed. All fibres are considered up to relabeling.

**Theorem.** On a general fourth fibre, the sharp number of *generic* pure directional fifth moments for simultaneous recovery of every point is

$$
2d+1=(k-n-1)(k-n-2)+1.
$$

More precisely, for $N$ generic directions the minimum Hamming distance between the measurement vectors of distinct points is $\max(0,N-2d)$. Hence for $N>2d$ the exact region for unique correction of up to $b$ arbitrary errors and $e$ known erasures is $2b+e<N-2d$. These are information-theoretic claims. They hold also for a generic fixed list of directions and then general fourth data. No bound on $N$ by the dimension of the quadrics is required.

The upper bound is stable on the entire fixed fibre. For any $2d+1$ of the directions, Euclidean distance between the readings bounds from below a positive constant times Euclidean distance between the matched covariance lists. The constant can depend on the fourth datum and the directions. For $N\le 2d$ failures of simultaneous recovery occur even on a nonempty real open set of positive definite examples and directions, with positive weights.

The distinction from [generic single-point recovery](../FibreTheorems/Gaussian.md) is the order of quantifiers. Here a competing pair can depend on the chosen measurements. The earlier [orbit bound](../ThresholdResults/Tensors.md) uses independent evaluations of quadrics.

## 1. Linear decoding on a fixed fibre

By the cited fourth-fibre theorem, the distinct means and the weights are intrinsic to the general datum $f$, and after matching means the fibre is a free orbit of $O_m(\mathbb C)$. In detail, let $a_i(x)=\mu_i^t x$, $S_i(x)=x^t\Sigma_i x+a_i(x)^2$. The group preserves the weighted pairing with diagonal weights $w_i$, fixes the span of the all-ones vector and the columns of means pointwise, and acts on its orthogonal complement by an arbitrary $U\in O_m$. The transformed $S$ determines the covariances by subtracting the fixed $a_i^2$. The map from $U$ to the covariance list is affine with injective linear part, since the constant, linear and $S$ columns together span the component space. Write $F(U)$ for the homogeneous directional fifth moment polynomial.

The means are locally differentiable functions of $f$ after choosing labels. Indeed the intrinsic tensor and reduced square lines in Section 2 of the cited proof give local branches on the smooth general locus. Normalize an exponential tilt in direction $v$ by its total mass. At time zero the velocity of a moment of $P$ is
$$
\mathbb E[(v^tX)P]-\mathbb E[v^tX]\,\mathbb E[P].
$$
This is a formal identity also over the complex numbers. Completing the square in the generating series shows that each mean has velocity $\Sigma_i v$. Subtracting the data velocities from two lifts of $f$ cancels all contributions except the fourth-order slots, where the difference is the contraction of the difference of fifth tensors against $v$. Applying the differential of the matched means and taking $v$ successively in a basis therefore recovers the covariance differences linearly. Each lift stays in the required open data locus locally because its starting datum is general. Polarization and a left inverse for the covariance parametrization now give a fixed linear map $T_f$ with
$$
T_f(F(U)-F(V))=U-V. \tag{1}
$$
In particular the full fifth moments separate all pairs, including exceptional points of this fibre.

## 2. Uniform upper bound

Let $Y$ be the projective closure of all differences $[F(U)-F(V)]$ for $U\ne V$. Its dimension is at most $2d$. Each point is a nonzero quintic, so requiring its evaluation to vanish at each of $2d+1$ independently chosen directions cuts the direction space by $2d+1$ dimensions. The corresponding closed incidence projects to a proper closed subset by projectivity. Outside it, the evaluation map has no projective kernel point on $Y$. Compactness of the unit representatives of $Y$ bounds the norm of the readings from below by a positive constant times the norm of the full difference. Section 1 gives the stated stability. Intersect the finitely many open sets for all subsets of this size.

## 3. A projective differential of full rank

Choose a real orthogonal $D$ of simple complex spectrum containing $-1$. Take one minus sign, also one plus sign if $m$ is even, and distinct planar rotations with angles in $(0,\pi)$ on the remaining space. The projective map
$$
(U,V)\longmapsto [U-V]
$$
has injective differential at $(I,D)$. Indeed a kernel vector gives
$$
A-DB=\lambda(I-D)
$$
with $A,B$ skew. Pair both sides against a unit $-1$ eigenvector on the left and right to get $\lambda=0$. Then $B=D^{-1}A$ skew implies $AD=D^{-1}A$. Equivalently $D^t A=AD$. Thus the alternating form with matrix $A$ pairs distinct eigenspaces to zero and vanishes on each one-dimensional eigenspace. Hence $A=B=0$. By (1) the projective quintic difference map also has injective differential here.

## 4. A real witness for evaluation at zeros

We need the evaluations at smooth real zeros of $p=F(I)-F(D)$ to span the annihilator of $p$ among quintic functionals. We first arrange this at a specialization where we need no fibre theorem.

Use equal weights, with first three means $0,e_1,2e_1$, include $e_2,\ldots,e_n$, and fill any remaining positions arbitrarily. The vector $u=(1,-2,1,0,\ldots,0)$ is orthogonal to the fixed space. Use its line for the minus sign of $D$. Write $c_i$ for the first coordinate of $\mu_i$ and take
$$
S_i=H+c_i R+u_i Q,
$$
where $H$ is a sufficiently large multiple of $\sum x_j^2$ and $Q,R$ are real quadrics. Since $c$ is fixed, the action changes just the sign of $u_iQ$. The fifth formula is $\sum_i w_i(15a_i S_i^2-20a_i^3 S_i+6a_i^5)$. Using $\sum u_i a_i=0$, $\sum u_i c_i a_i=2x_1$ and $\sum u_i a_i^3=6x_1^3$ gives
$$
p=(120/k)Q x_1(R-2x_1^2).
$$
Choose $Q$ and $R-2x_1^2$ nonproportional nonsingular indefinite quadrics. Both covariance lists are positive definite by the choice of $H$.

On each of these three distinct irreducible factors the smooth real points away from the other two factors are Zariski dense, by local real parametrization at a smooth real point. Thus a quintic vanishing at all smooth real zeros is divisible by all three factors and is a multiple of $p$. A finite list of such evaluations has rank one less than the quintic dimension. Its zeros continue under small real perturbations by the implicit function theorem and its rank persists. Transport $D$ using a smoothly varying weighted orthonormal frame of the complement, obtained by projecting and orthonormalizing a local basis. We can therefore perturb to a general real mixture satisfying all open conditions of Section 1, retaining positive definiteness for the two lifts and the spanning property.

## 5. Sharpness

For $d>0$ use the perturbed pair. Section 3 makes the $2d$ derivatives of the quintic difference independent modulo $p$. By Section 4 select $2d$ real zero directions whose evaluations on those derivatives form an invertible matrix. The implicit function theorem applied to the $2d$ equality equations, with the pair as the $2d$ unknowns, gives a distinct colliding pair for every nearby direction list and nearby underlying real mixture. Positivity persists. The fourth moment map has maximal rank at our general mixture, so its real image here contains a relative open set of fourth data.

Over the complex numbers the existence of a distinct colliding pair is a constructible condition on the data and directions, by projecting the polynomial moment equations and excluding the finitely many relabelings. The real open family just constructed is Zariski dense in the product of the fourth image closure and direction space, since the real parameter tuples range over an open set and the moment parametrization is dominant onto that closure. The constructible condition consequently holds on a dense Zariski open set. Passing to shorter lists preserves generic collision by projection. For $d=0$ the two points already collide on the empty list and Section 2 separates them with one generic reading.

For $N>2d$ apply sharpness to the first $2d$ directions and Section 2 to every subset of size $2d+1$. This proves the distance formula. For correction, two possible transmitted lists can give the same received list exactly when their differing slots can be covered by the erasures and two error supports of size at most $b$. This gives the stated threshold.
