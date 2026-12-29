# Finite dependence, amenability and binary Gaussian thresholds

For a countable group $G$ use the left shift on a finite-alphabet full shift. A law is finitely dependent if there is a finite symmetric neighborhood $D$ of the identity such that coordinates on $A$ and $B$ are independent whenever $AD\cap B=\varnothing$. All laws and joinings below are invariant. A finite-window factor of independent identically distributed labels uses the same rule at each $g$ on labels in $gF$ for some finite $F$. Such laws are finitely dependent.

**Density theorem.** On a full shift with at least two symbols, finitely dependent laws are weakly dense in all invariant laws exactly when $G$ is amenable. For a nonamenable group every weak limit of finitely dependent laws is strongly ergodic. Thus on any subshift supporting two different invariant laws, density fails.

This answers the free-group follow-up to [Chandgotia and Thorat, Question 9.3](https://arxiv.org/pdf/2605.02226#page=63) negatively for nonabelian free groups. The amenable subshift question there remains separate. Below we give a classification for Gaussian thresholds in two topologies, and mixing counterexamples with full support. For related spectral results on factors of independent labels see [Backhausz and Virág](https://arxiv.org/abs/1505.07412).

## 1. A uniform spectral constraint

Write $\lambda$ for the left regular representation on $\ell^2(G)$ and $U$ for the shift representation on observables, with $U_g X_e=X_g$. For any weak limit as above, any centered square-integrable observable $f$ and any finitely supported complex coefficients $a$,

$$
\left\|\sum_g a_g U_g f\right\|_2\le
\|\lambda(a)\|\,\|f\|_2,\qquad \lambda(a)=\sum_g a_g\lambda_g. \tag{1}
$$

Indeed for a finitely dependent law and centered local $f$, the positive definite coefficient $c_f(g)=\langle f,U_g f\rangle$ has finite support. The matrix $C_{x,y}=c_f(x^{-1}y)$ defines a bounded positive operator commuting with left translations. The vector $C^{1/2}\delta_e$ has coefficient $c_f$. Thus the cyclic span of $f$ embeds isometrically and equivariantly into the regular representation by matching translates. This proves (1), which passes to weak limits for local observables by subtracting their respective means. Density gives the general case.

For a nonamenable group there is a finite symmetric probability average $a$ with $\|\lambda(a)\|<1$ by Kesten's criterion applied to a finitely generated nonamenable subgroup. Such a subgroup exists by the Følner criterion. The regular representation restricts to copies of its regular representation. By (1) the centered space has a spectral gap. Applied to centered indicators of asymptotically invariant sets, this forces their variances to tend to zero, proving strong ergodicity. A nontrivial convex combination of distinct invariant laws is nonergodic, which proves failure of density.

For an amenable group take a left Følner sequence of finite sets $F$. Independently at each $t$ sample a continuous uniform priority and a whole configuration $Y_t$ with the target law, independently of that priority. At $g$ choose the least-priority index $t$ in $gF$ and output $Y_t(t^{-1}g)$. This is a finite-window factor. For any fixed finite nonempty window $W$ the probability that all its sites use the same sample is

$$
\frac{|\bigcap_{g\in W}gF|}{|\bigcup_{g\in W}gF|}\longrightarrow1.
$$

Conditional on the common index, invariance gives the desired marginal on $W$. This proves density on the full shift.

## 2. Two precise criteria

Let $Z$ be a centered invariant real Gaussian field with variance one and covariance $c(g)=\mathbb E Z_e Z_g$. For any real $t$ put $Y_g=\mathbf1_{\{Z_g>t\}}$ and let $\mathcal H$ be the closed linear span of the $Z_g$ in $L^2$. Write $\bar d$ for the infimum, over invariant joinings of two binary fields, of their one-site disagreement probability.

**Weak criterion.** The following are equivalent.

1. The law of $Y$ is a weak limit of finitely dependent laws.
2. $c$ defines a state on the reduced group $C^*$-algebra, equivalently $|\sum a_g c(g)|\le\|\lambda(a)\|$ for all finitely supported $a$.
3. The law of $Y$ is a weak limit of finite-window factors of independent labels.

**Joining criterion.** The following are equivalent.

1. The law of $Y$ is a $\bar d$ limit of finitely dependent laws.
2. $\mathcal H$ embeds equivariantly and isometrically in a countable sum of regular representations.
3. The law of $Y$ is a $\bar d$ limit of finite-window factors of independent labels.
4. $Y$ in law is a measurable factor of independent identically distributed labels.

In particular neither criterion depends on the threshold.

For the first implication in the weak criterion, orthogonal projection of $Y_g-\mathbb E Y_g$ onto $\mathcal H$ is $\phi(t)Z_g$, where $\phi$ is the standard normal density. This follows by Gaussian regression against each $Z_h$ and integration of the normal density. Apply (1) and project to get

$$
\phi(t)\left\|\sum a_g Z_g\right\|_2\le\sqrt{\operatorname{Var}(Y_e)}\,\|\lambda(a)\|.
$$

Pairing with $Z_e$ gives continuity of the covariance functional. Its extension to the operator norm closure is positive by approximation of squares, and equals one on the identity, hence has norm one.

Conversely on every finite set the state can be approximated by convex combinations of coefficients of real finitely supported unit vectors in $\ell^2(G)$. Otherwise finite-dimensional separation gives a real linear test strictly exceeding its supremum on those vectors. Since the target and test coefficients of the vectors are symmetric under inversion, symmetrize the test. Its supremum is the top of the spectrum of a real self-adjoint operator by the Rayleigh principle and density. No state exceeds this. For vectors $v_j$ with weights $w_j$ the desired covariance is realized by

$$
Z'_g=\sum_j\sqrt{w_j}\sum_h v_j(h)\xi_{j,gh}
$$

with independent standard normals $\xi$. Covariance convergence gives finite-dimensional convergence, and threshold boundaries have zero probability. The remaining implication is immediate.

For the joining criterion take joinings of $Y$ with finitely dependent $Y^{(n)}$ having disagreement tending to zero. Extend each joining to $Z$ by its conditional law given $Y$. These joinings are invariant by uniqueness of conditional laws. Project the closed cyclic span of the centered $Y^{(n)}_e$ orthogonally onto $\mathcal H$ in each joining, identifying the Gaussian space across joinings. These contractions $T_n$ intertwine shifts. Their values on the centered coordinates converge to $\phi(t)Z_e$ because centering and projection are contractions. Each domain embeds in the regular representation by Section 1. The bounded operator on their direct sum given by

$$
(v_n)\longmapsto\sum_n 2^{-n}T_n v_n
$$

has dense range by cyclicity of $Z_e$. The polar decomposition of its adjoint therefore embeds $\mathcal H$ into that sum. This works over real Hilbert spaces.

Conversely use the image of $Z_e$ as the array of square-summable coefficients in the Gaussian moving average above, absorbing weights into coefficients. This realizes the full field by equality of Gaussian covariances. Truncation gives convergence in mean square at the identity, hence disagreement after thresholding tends to zero in the common invariant coupling. The full moving average is itself a measurable factor. Finally any binary measurable factor can be approximated in the same coupling by finite-window rules by approximation of an event by cylinder events. This closes all implications.

## 3. Two mixing examples on the free group

Take the free group of rank $s\ge2$, put $q=2s-1$, and use standard word length. For $-1<\theta<1$ the covariance $c(g)=\theta^{|g|}$ is realized by starting with a standard normal at the root of the Cayley tree and taking each child to be $\theta$ times its parent plus independent normal noise of variance $1-\theta^2$. The covariance determines invariance. All finite marginals are nonsingular by the independent innovations on a finite spanning subtree, and covariance decay gives mixing by Gaussian convergence on finite windows. Thus the binary thresholds are mixing with full support.

They are weakly approximable exactly when $|\theta|\le q^{-1/2}$. Below that absolute value the covariance lies in $\ell^2$ and defines a continuous functional by $\|a\|_2\le\|\lambda(a)\|$. Equality follows by limits. Above it the sphere $S_n$ gives a contradiction to the weak criterion since Haagerup's inequality gives

$$
|S_n|\,|\theta|^n\le\|\lambda(\mathbf1_{S_n})\|\le(n+1)\sqrt{|S_n|},\qquad |S_n|=(q+1)q^{n-1}.
$$

For a different example put $P$ equal to the average of the $q+1$ generators and their inverses counted once per neighbor, and $\rho=2\sqrt q/(q+1)$. Normalize the vectors $q^{-|g|/2}\mathbf1_{\{|g|\le n\}}$ to unit length. They are approximate eigenvectors for $\lambda(P)$ at $\rho$ by the tree recursion. Before normalization the squared errors at the root and the two boundary layers total $O(1)$ while the squared norms grow linearly. Take a pointwise subsequential limit of their coefficients. This gives a real radial covariance satisfying the weak criterion. Its Gaussian space has $U(P)Z_e=\rho Z_e$ by passing the squared errors to the limit. The radial recursion gives $c(g)=(1+(q-1)|g|/(q+1))q^{-|g|/2}$, so the field is mixing.

There is no eigenvector in the regular representation at $\rho$. Orient edges toward a fixed end so each parent has $q$ children. Bound twice the absolute product on each edge by $q^{-1/2}$ times the squared parent value plus $q^{1/2}$ times the squared child value. Equality at the spectral bound forces each child magnitude to equal the parent magnitude divided by $\sqrt q$, incompatible with square summability for any nonzero parent. Hence any intertwiner from the Gaussian space to the regular representation kills $Z_e$ and is zero by cyclicity.

At threshold zero this last field therefore has a weakly approximable binary law separated from every finitely dependent law in $\bar d$. In fact for any joining with such a law $Y'$ the projection argument gives $\mathbb E Z_e Y'_e=0$, since the adjoint intertwiner must vanish. With $D$ the disagreement event,

$$
\mathbb E |Z_e|\mathbf1_D=\mathbb E Z_e(Y_e-Y'_e)=\phi(0).
$$

Among events of fixed probability the upper tail of $|Z_e|$ maximizes this integral by exchanging values below and above the cutoff. Its integral above $r$ is $2\phi(r)$. Hence disagreement is at least $2\Phi(-\sqrt{2\log 2})$, where $\Phi$ is the standard normal distribution function.
