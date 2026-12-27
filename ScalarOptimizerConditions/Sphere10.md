# A two-dimensional obstruction at every scale of an optimal Hermite multiplier

Let $K$ be the real Grothendieck constant and $I=1/K$. On Gaussian space with independent standard inputs of positive integer grades, write $\Pi_j$ for the projection onto Hermite products of total weighted degree $j$. Reversal negates exactly the odd-grade inputs. A minimizing profile has $q_1=1$, $|q_j|\le1$ on the odd indices and
$$
 Q=\sum_{j\ {\rm odd}}q_j\Pi_j,\qquad \sup_{f,g}\langle f,Qg\rangle=I,
$$
where $f,g$ are odd signs and arbitrarily many graded inputs are allowed. We use [Heilman, Jones and Malavolta, Theorem 2.2 and Lemmas 3.3–3.5](https://arxiv.org/pdf/2610.10477), in particular the existence of an exact mixture $\mu$ of odd sign pairs on countably many such inputs with
$$
 \mathbb E_\mu\langle f,T_tg\rangle=It,\qquad T_t=\sum_{j\ge0}t^j\Pi_j,\quad -1\le t\le1.
$$
Set $e_j=\mathbb E_\mu(\|\Pi_j f\|_2^2+\|\Pi_j g\|_2^2)$, so that $\sum e_j=2$.

**Theorem.** For every minimizing profile, every such mixture, every real $\lambda\ne0$ and every integer $L\ge1$,
$$
 \sum_{j\ {\rm odd}}\min(j,4^L)|q_j-\lambda|^2 e_j
 \ \ge\ c_\lambda L,\qquad c_\lambda>0. \tag{1}
$$
In particular **no minimizing multiplier has**
$$
 q_j=\lambda+O\left(\sqrt{\log(2+j)/j}\right),\qquad \lambda\ne0. \tag{2}
$$
Indeed under (2) the left side divided by $L$ tends to zero by dominated convergence against $e_j$. The individual factors after division are uniformly bounded, by considering $j\le4^L$ and $j>4^L$ separately. The same argument excludes a convex combination of minimizing profiles satisfying (2), since such a combination is minimizing. This leaves open limits of zero, slower convergence and oscillatory profiles.

The proof uses a random sphere for which the exact correlation determines the cost of changing a sign over short arcs. A coincidence of two cap averages forces this cost to be large somewhere unless the residual responses oscillate at the scale of the cap.

## 1. Random spheres and the cost of a sign change

By coefficient comparison almost every pair achieves $I$ against $Q$. Thus almost surely $fQg=|Qg|$ and $gQf=|Qf|$, by replacing each sign in turn by a best response.

For $x\in S^2$ put $X_a(x)=\langle G_a,x^{\otimes r_a}\rangle$, with $r_a$ the input grade and $G_a$ independent standard Gaussian tensors on the full tensor powers of $\mathbb R^3$. Each marginal is standard Gaussian and the coordinate correlations between $x,y$ are $(x\cdot y)^{r_a}$. Evaluate the signs and fields on this sphere, using upper case $F,G$ for the signs. By symmetry in the sign of $Q$ in the argument below, put $\sigma=\operatorname{sign}\lambda$, $b=|\lambda|$ and use the oriented pair $f,\sigma g$ and oriented operator $\sigma Q$. Thus $G$ denotes the oriented second sign, and define
$$
 A=(\sigma Q)(\sigma g)=Qg,\qquad B=(\sigma Q)f,\qquad
 U=A-bG,\qquad W=B-bF
$$
on the sphere, with evaluation at $X(x)$ understood. The sign inequalities are $FA=|A|$, $GB=|B|$. All four fields are odd almost everywhere. We use uniform probability on $S^2$, and expectations over the mixture and the tensors. Measurable versions suffice by Fubini.

For fixed $x,y$ at distance $s$ in radians, the coefficient identity gives
$$
 \mathbb E[(|A(x)|+|A(y)|)\mathbf1_{\{F(x)\ne F(y)\}}]
 = I(1-\cos s). \tag{3}
$$
Indeed the contribution at $x$ is half the expectation of $(F(x)-F(y))A(x)$, and the cross term averages to $I\cos s$ since only degree one remains and $q_1=1$.

## 2. A compulsory oscillation on some cap

Let $D_r(Z)$ be the supremum over caps of geodesic radius $r$ of the root mean square deviation of $Z$ from its cap mean. For $0<r\le1/2$ we claim
$$
 \mathbb E[D_r(U)^2+D_r(W)^2]\ge c_b>0. \tag{4}
$$
These suprema are measurable by continuity of the integrals in the cap center. For each realization, the two cap means of $F$ and $U-W$ form an odd continuous map from $S^2$ to $\mathbb R^2$. By Borsuk–Ulam they vanish together on some cap $C$. This special case also follows by normalizing a putative nonvanishing map to the circle. Its restriction to the equator would have odd winding by antipodality and zero winding by extension to the hemisphere.

Fix a positive integer $m$ to be chosen depending only on $b$. Call a point in $C$ good if both residuals differ from their respective cap means by less than $b/4$. If $D_r(U)^2+D_r(W)^2\le\eta b^2/16$, the bad fraction is at most $\eta$. At a good point $F=G$ almost everywhere. In fact $F=-G$ would force $F U\ge b$ and $G W\ge b$, hence $|U-W|\ge2b$. Two good points $x',y'$ with opposite $F$ therefore satisfy
$$
 |A(x')|+|A(y')|\ge |A(x')-A(y')|\ge 3b/2 .
$$

Take two independent uniform points $x,y$ of $C$ and divide their shorter great circle arc into $m$ equal pieces with vertices $z_i$. All vertices lie in the cap by geodesic convexity. At any fixed fraction $s$ of the arc the resulting point has density at most four relative to uniform cap probability. For $s\ge1/2$ fix $x$ and map the other point radially toward $x$ by factor $s$. Its area Jacobian at distance $t$ is $s\sin(st)/\sin t\ge s^2$. For $s<1/2$ exchange the endpoints. Since $F$ is balanced on $C$, the endpoints have opposite signs with probability $1/2$. Taking $\eta=1/(16(m+1))$ ensures probability at least $1/4$ that they are opposite and all vertices are good. Thus the expected sum along the arc of the nonnegative cost on the left of (3), before averaging over fields, is at least $3b/8$.

To handle the dependence of $C$ on the fields, instead sample $x$ uniformly on the sphere and $y$ uniformly in the cap of radius $2r$ around $x$. Write $a_r=(1-\cos r)/2$ for the cap probability. The joint law dominates the independent uniform law on $C\times C$ times $a_r^2/a_{2r}\ge r^2/32$. The inequality uses $a_{2r}\le4a_r$ and $a_r\ge r^2/8$. This comparison is pointwise for each realization and requires no measurable choice of a center. Averaging the resulting lower bound over fields, and using (3) on the other hand, gives
$$
 \frac{3br^2}{256}\,
 \mathbb P\{D_r(U)^2+D_r(W)^2\le\eta b^2/16\}
 \le m I(2r/m)^2/2 .
$$
Choose $m>1024/b$ using $I\le1$. The probability is less than $1/2$, proving (4).

## 3. Paying for oscillations at different scales

For any $Z\in L^2(S^2)$ with spherical harmonic components $Z_\ell$,
$$
 \sum_{k=1}^L D_{2^{-k}}(Z)^2
 \le C\sum_{\ell\ge1}\min(\ell(\ell+1),4^L)\|Z_\ell\|_2^2. \tag{5}
$$
To see this group the degrees $2^n\le\ell<2^{n+1}$ into bands $Y_n$, $n\ge0$. The constant component has no effect. We have
$$
 \|\nabla Y_n\|_\infty\le C 2^{2n}\|Y_n\|_2 .
$$
Indeed the sum of squared gradients of an orthonormal basis of the band is constant by rotation invariance. Integrating gives the sum of $\ell(\ell+1)(2\ell+1)$ by the spherical Laplacian eigenvalues and multiplicities. Apply Cauchy–Schwarz. For $n\le L$, bounding the oscillation by the diameter times this gradient or by the global norm divided by the square root of cap area gives
$$
 D_{2^{-k}}(Y_n)\le C\,2^{-|k-n|}2^n\|Y_n\|_2 .
$$
Sum by the triangle inequality and use Cauchy–Schwarz with the summable weights $2^{-|k-n|}$ before summing squares over $k$. For the entire remainder above band $L$, just use $C2^k$ times its global norm and sum the geometric series. This proves (5).

Finally a grade-$j$ field $h_j(X(x))$ has covariance $\|h_j\|_2^2(x\cdot y)^j$ and distinct grades have zero cross covariance. Its expected sphere norm squared is $\|h_j\|_2^2$, and its expected squared spherical gradient integrated over the sphere is $2j\|h_j\|_2^2$. For the latter, differentiate the covariance once at each end along the same great circle, giving $j$ in each of two orthonormal tangent directions. For finite Hermite sums this is ordinary differentiation of polynomials. The identities pass to all of the grade by approximation in mean square of fields and gradients.

The expected weighted sum on the right of (5) for a single grade is therefore bounded, apart from the absolute constant, by $\min(2j,4^L)\|h_j\|_2^2$. Different grades add by zero cross covariance, first in finite sums and then by the bounded cutoff in (5). For $U$ and $W$ the combined expected grade energies are precisely $|q_j-\lambda|^2e_j$. Applying (5) to both, taking expectations and summing (4) proves (1).

## 4. Consequences

For example, a game with a nonzero identity term plus finitely many Hermite projections cannot minimize. Nor can it minimize if the finite correction is replaced by an exponentially decaying sequence. More generally the theorem rules out $q_j=\lambda+\int_{[0,1)}t^j\,d\nu(t)$ for finite signed measures with $|\nu|([1-s,1))\le C\sqrt s$ for $0<s\le1$ and $\lambda\ne0$. Indeed writing $t^j=\int_0^t ju^{j-1}du$ gives a bound by $Cj\int_0^1u^{j-1}\sqrt{1-u}\,du=O(j^{-1/2})$, also by Jensen's inequality.

If a given exact linear mixture satisfies $\sum_{j\ge N}e_j=O(N^{-1/2})$, the same obstruction rules out $q_j=\lambda+o(j^{-1/4})$ with $\lambda\ne0$. On each dyadic block $J\le j<2J$ up to $4^L$ the contribution to (1) is $o(1)$ as $J$ grows, and above $4^L$ the entire contribution is $o(1)$. This contradicts (1). One sufficient condition for this extra tail estimate is proved in [Noise sensitivity and shifted multipliers](Dual10.md).

The nonzero identity term is essential to this argument. When $b=0$ the separation of sign states on the selected cap fails. No exact value of $K$ follows from the exclusion.

## 5. A restriction on periodic minimizers

Suppose a minimizing profile has even period $h$ on the odd indices and nonzero mean
$$
 \lambda=\frac{2}{h}\sum_{j=1,3,\ldots,h-1}q_j.
$$
Then **no exact linear mixture can give positive probability to pairs in which both signs depend on finitely many ordinary grade-one inputs**. This also allows arbitrary orthogonal changes of the grade-one coordinates separately for each pair.

In fact the proof of (4) shows that with probability one the two residual fields cannot both have continuous representatives. For fixed $m$ the probability of the small-oscillation event there is at most $512/(3bm)$. If both fields have continuous representatives, this event holds eventually as $r$ decreases to zero through dyadic radii, by uniform continuity. Fatou's lemma followed by $m\to\infty$ proves the assertion, using the measurable event that both oscillations tend to zero.

On odd functions in a finite ordinary Gaussian space the residual $Q-\lambda\,\mathrm{Id}$ is a finite linear combination of complex noise operators $T_z$ with $|z|=1$, $z\ne\pm1$. This follows by finite Fourier expansion of the sequence $q_{1+2k}-\lambda$ of zero mean, choosing square roots of the nontrivial characters evaluated at one. For bounded inputs each such operator has a continuous representative. Indeed for $0<s<1$ use the Mehler kernel with parameter $w=sz$, integrating against Lebesgue measure in dimension $n$ with density
$$
 (2\pi(1-w^2))^{-n/2}
 \exp\left(-\frac{(y-wx)\cdot(y-wx)}{2(1-w^2)}\right).
$$
The dot product here is bilinear and the power is continued from zero. The kernel formula follows by analytic continuation from the real interval, first testing against compactly supported functions of $x$. On compact sets of $x$ there is integrable Gaussian domination as $s\uparrow1$, since $\operatorname{Re}(1/(1-z^2))=1/2$. The limit is continuous and represents $T_z$ by $L^2$ convergence of the Hermite expansion. On the random sphere a finite list of grade-one inputs has continuous linear realizations, also after a change of orthonormal coordinates. This would give continuous residuals, proving the assertion.

The conclusion allows countably many inputs or nonordinary grades. It also allows approximation with increasing numbers of ordinary inputs.
