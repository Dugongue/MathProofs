# Every time as a generator

One horizontal family of Navier–Stokes initial data gives a free group of scalar observation germs indexed by **all** nonzero inputs of finite support and **all** positive times. The germs are obtained by centering the time trace and replacing its linear term by the identity. Every nonidentity reduced word, together with every other one, is differentially algebraically independent. No Cantor selection of the times is needed.

The same traces, restricted to bounded time intervals including the initial instant, generate a polynomially bounded o-minimal expansion of the real field. Their initial Taylor series can all have radius zero. The proofs use a common transcendence bound up to a bounded loss, including at the initial endpoint.

## 1. Statements

Use the families in [Remote pressure at every order](Pressure.md), abbreviated P. Write $f_x(t)=V_L(x,t)$, the vertical velocity at the origin. Let $X$ consist of all nonzero real vectors of finite support in the parameter unit ball. No arithmetic restriction is placed on the entries. Fix any countable subfield $K$ of $\mathbb C$.

**Theorem 1.** There is a dense countable intersection of open sets of families for which the following holds. For any finite list of distinct pairs $(x_i,t_i)\in X\times[0,\infty)$, $1\le i\le l$, there is a constant $C$ independent of $m$ such that

$$
\operatorname{trdeg}_K K\big(f_{x_i}^{(j)}(t_i):1\le i\le l,\ 0\le j\le m\big)
\ge l(m+1)-C.
\tag{1}
$$

At zero take right derivatives. If the inputs use only the first $b$ coordinates and all times are positive we can take $C=l(b+1)$. For any prescribed countable list of allowed inputs we may use $C=l$ at positive times.

For $t>0$ define an invertible analytic germ

$$
G_{x,t}(z)=z+f_x(t+z)-f_x(t)-z f_x'(t).
$$

Use the same definition formally at $t=0$.

**Theorem 2.** These germs for all $(x,t)\in X\times[0,\infty)$ freely generate under formal composition. All distinct nonempty reduced words are jointly differentially algebraically independent over $\mathbb C(z)$, even over the field of Laurent series whose coefficients through order $N$ have transcendence degree $o(N)$ over $K$. For positive centers alone the conclusion holds for analytic germs.

**Theorem 3.** The ordered real field expanded by **all** $f_x|_{[0,T]}$ for $x\in X$, $0<T<\infty$, extended by zero outside their indicated intervals, is o-minimal and polynomially bounded. One can simultaneously impose that at zero each $f_x$ has exact Gevrey order two in the derivative-growth sense of [Clock speeds, §1](../Clockless/Speed.md). In particular the Taylor series there diverges at every nonzero argument.

The last assertion follows by intersection with the generic set in that reference using $\epsilon_j\ge 1/\log(j+2)$, applied to point masses and unit speed. Equal radial spectra and compatible prescribed low frequencies are allowed. In Theorem 3 each named function has a fixed input. We do not assert definability of evaluation with the input or the length of the interval as an additional free variable.

## 2. Strong variation at the initial endpoint

For positive-time derivative samples at distinct pairs, any nontrivial scalar combination is a visible test of P. Indeed separate the finitely many states by continuous functions vanishing at zero and prescribe the finite jets at different times by local polynomials. Thus the proof of P, Theorem 1 gives more than noncoincidence. In a finite-dimensional perturbation box the vector of readings has **onto derivative in the perturbation variables** outside an exceptional set of box parameters of measure zero, simultaneously over each compact parameter patch. This is the critical-point argument in P, §6 before imposing the final equations.

We need the same property in the presence of initial-time samples. For each fixed list size $l$ we claim it holds when at zero only orders $j\ge J(l)$ are used. Positive-time orders remain unrestricted. Here and below use finite lists of derivatives with no repetition at a given pair.

First, the remote limits P, (3)–(4) hold through any fixed number of derivatives at time zero on truncated backgrounds. Here are details since the holomorphic sector argument alone does not imply this fact. All spatial derivatives of the variation coefficients have the same real-time weighted bounds on a short closed interval starting at zero. Differentiate the mild equations in space, moving derivatives onto the products, and induct on variation order and spatial order. The terms of highest unknown order use the same linear Volterra estimate. The background derivatives are uniformly bounded there by smooth-data existence. The same reasoning keeps the extra factor $R^{-4}$ in mixed terms from separated centers in P, (4).

For time derivatives use the differential equation. The time-zero projected derivative operator maps smooth tensors with all spatial derivatives bounded by constants times $W_R$ into that same class, with bounds uniform in $R$. Indeed the local first derivative is immediate. For the third derivatives of the Newton potential split the potential with a smooth cutoff supported in the ball of radius two and equal to one on the unit ball. In the compact part put all three derivatives on the tensor under convolution with a locally integrable kernel. The remaining differentiated kernel is bounded by $C(1+|y|)^{-4}$ and uses the two-tail convolution bound of [Unlabelled sampling, §3](../UnlabelledSampling/Blind.md). This also works for sums of weights. Differentiating the equation inductively now gives the same bounds for all fixed space-time derivatives, preserving the extra mixed factor. Thus at the sensor the scaled real-time derivatives of every fixed order are equibounded and equicontinuous up to zero, using one further derivative. Compactness and the already proved limits at positive times give convergence including zero.

Suppose a row combination includes a positive-time term. The detection proof P, §4 still works. In (5) there, use the additional endpoint terms as well. The large Taylor powers still force annihilation of functions supported away from zero, on which all added terms vanish. Taking the positive test interval to start strictly before the first positive sample, the same Volterra inversion contradicts visibility of the positive part.

It remains to treat combinations supported at zero. Write $j$ for the largest active order and $c_i$ for its coefficients at the distinct initial states. For some $n\in\{2,\ldots,l+1\}$ and some $h$,

$$
\sum_i c_i\langle h,x_i\rangle^n\ne0.
$$

Choose distinct nonzero projections, then use the Vandermonde matrix starting with squares. For each such $n$ take the fixed exponential polynomial $A$ from P, Lemma 2. Choose $J(l)\ge2$ so that for all these choices $A^{(j-1)}(0)\ne0$ whenever $j\ge J(l)$, possible by P, §4. Apply the scalar combination to the limiting expression P, (5) with $A(\lambda^2 s)$. It is a polynomial in $\lambda^2$ with leading coefficient at power $j-1$ equal to the last displayed nonzero sum times $A^{(j-1)}(0)$. The correction involving the background has one extra integration and cannot contribute there. Hence some dilation detects the combination in the limit, and the same polarization and translation argument as in P gives the asserted derivative property.

All parameters in this use of P are compact patches of finite-dimensional input coordinates and positive times, with the zero times fixed. Separate distinct pairs by a positive margin on each patch. Initial jets are continuous polynomials in the data in sufficiently high Sobolev norms by the equation, so all regularity requirements hold. The angular completion step of P preserves convergence also for these jets, by the bounded Fourier kernel approximation in [the stationary sensor proof, §2](../UnlabelledSampling/Sensor.md).

## 3. Counting algebraic relations

On a compact patch of dimension at most $a$, let $Y$ be the vector of the $r$ retained readings, omitting the low orders at zero as above. Then generically

$$
\operatorname{trdeg}_K K(Y)\ge r-a
$$

everywhere on this patch. If the inequality fails, choose a maximal algebraically independent sublist of the values. Each other coordinate satisfies a polynomial over this sublist and $K$ with nonzero derivative in that coordinate, by separability and clearing denominators. At least $a+1$ of these equations have independent gradients in the reading variables. Use real or imaginary parts as necessary to preserve the nonzero individual derivatives.

There are countably many such systems. For each, require avoidance of its zero set where a specified gradient minor has magnitude at least $1/h$, $h$ a positive integer. This is open by compactness. For density use §2. Wherever the reading differential in the perturbation box is onto, the equations eliminate $a+1$ box coordinates, so the projection of the zeros to that box is null, exactly as in P, §6. The exceptional parameters for surjectivity project to a null set as well. Completion of the radial spectrum preserves avoidance of the closed bad set. Intersect the resulting open dense sets over all choices, all derivative cutoffs and compact patches.

We can take $a=l(b+1)$ for inputs in the first $b$ coordinates. With fixed inputs only time parameters are needed. The omitted orders cost at most $lJ(l)$ further units, independently of $m$. This proves (1).

## 4. Differential transcendence at all centers

We extend the argument of [A differential dimension bound for composition, §§1–4](../FluidObservations/Composition.md) to allow a bounded loss in coefficient transcendence degree. The argument here is unconditional and uses no arithmetic independence conjecture.

Let $E=\mathbb C((z))$ and let $B_0$ be the field in Theorem 2. It is a differential field since finite sums, products, inversion and differentiation require only a bounded shift of coefficient cutoffs for any fixed operands. We record a slightly stronger result. Let $F_\alpha$ be any family of formal power series whose coefficients at each finite list of distinct labels through order $N$ have transcendence degree at least their number minus $o(N)$ over $K$. For any $s$ distinct pairs $(\alpha_i,u_i)$ with $0\ne u_i\in z\mathbb C[[z]]$, put $v_i=F_{\alpha_i}(u_i)$. Then

$$
\operatorname{dtrdeg}_{B_0}
B_0\langle u_1,v_1,\ldots,u_s,v_s\rangle\ge s .
\tag{2}
$$

Here angle brackets denote differential field generation. The inputs may themselves depend on the outputs. In particular this applies to the time traces at arbitrary distinct centers by (1), also after changing any fixed finite number of coefficients per label.

Write $D=d/dz$ and let $\partial$ act coefficientwise by the universal derivation of $\mathbb C$ over $K$, with values in the Kähler differentials $\Omega_{\mathbb C/K}$. It commutes with $D$. The span of the differentials of a finite list has dimension equal to the transcendence degree, by extension of a transcendence basis and separability. In $\Omega_{\mathbb C/K}((z))$ quotient by the subspace of series whose coefficients through order $N$ have span of dimension $o(N)$. This is an $E$-linear subspace stable under $D$ by bounded shifts. Every $\partial b$ with $b\in B_0$ vanishes in the quotient.

Writing $F_\alpha=\sum_{k\ge0}c_{\alpha k}z^k$, set

$$
H_i=\partial v_i-F'_{\alpha_i}(u_i)\partial u_i
=\sum_{k\ge0} u_i^k\partial c_{\alpha_i k}.
$$

All $D^j H_i$ are independent over $E$ in the quotient. Indeed in any nonzero formal combination of these vectors choose an active label $\alpha$. The columns multiplying $\partial c_{\alpha k}$ for that label are

$$
A_k=\sum_{i\,\colon\,\alpha_i=\alpha}p_i(k)u_i^k
$$

with polynomials over $E$, dropping inactive indices. For highest derivative order $j$ at an active index, the leading coefficient is the corresponding nonzero multiplier times $(Du_i/u_i)^j$, by the product rule.

Put $e=\min\operatorname{ord}u_i>0$ among these terms and $h=\sum_i(1+\deg p_i)$. We have $\operatorname{ord} A_k\ge ek-O(1)$. Among each $h$ consecutive columns starting at $k$, some order is at most $ek+O(1)$. Indeed the columns determine the coefficients of $u_i^k p_i(k+X)$ by the invertible matrix with columns $(j^a u_i^j)_{0\le j<h}$ for $0\le a\le\deg p_i$. A left null vector would give a polynomial of degree below $h$ with roots $u_i$ of total multiplicity $h$, by the Euler derivative test. The inverse matrix is fixed, and one leading coefficient has order $ek+O(1)$. Taking sufficiently spaced blocks thus gives a positive multiple of $N$ columns of distinct leading orders at most $N$. Their truncated coefficient matrix has rank at least that large.

When passing from the columns to actual coefficient differentials, **all labels together** through order $N+O(1)$ lose only $o(N)$ in rank by hypothesis. No larger index contributes since all inputs have positive order. Thus the resulting coefficient span still has dimension bounded below by a positive multiple of $N$, proving independence in the quotient.

Choose a maximal differentially independent sublist of the inputs and outputs of size $r$. For each remaining entry choose a differential equation over the generated field of least order and then least degree in the highest derivative. Its separant is nonzero at the tuple by minimality in characteristic zero. Applying $\partial$ and solving for that highest differential, then successively differentiating by $D$, bounds the span of all input and output differentials through derivative order $m$ by $r(m+1)+O(1)$ over $E$ in the quotient. Indeed each dependent entry needs just the fixed lower derivatives of its differential, and the independent entries through $m$ plus a fixed offset. But the $s(m+1)$ independent derivatives of the $H_i$ lie there. This proves (2).

To finish Theorem 2 use the finite reduced-word tree of any list of words, including all prefixes in order of application. Put $z$ at the root. Orient each edge so the forward generator acts along it. All nonroot values have positive order and are nonzero by invertibility. Add one vertex at a time. Assuming the old values are distinct, the new edge supplies a fresh label-source pair. For a forward step use uniqueness of the outgoing edge of that label at the old vertex. For a backward step duplication of the pair would duplicate its target, an old value, violating uniqueness of the incoming edge at the old vertex. With $s$ edges, (2) gives differential transcendence degree at least $s$ among the $s$ nonroot values since $z\in B_0$. Hence they are differentially independent, in particular distinct from one another and from the root. This proves the induction.

## 5. A polynomially bounded structure through time zero

We use Olivier Le Gal, [*A generic condition implying o-minimality for restricted smooth functions*, definition (1.1) and Theorem 1.2](https://www.numdam.org/item/10.5802/afst.1252.pdf). A smooth function on an open interval is strongly transcendental if for every finite list of distinct points the transcendence degree over $\mathbb Q$ of the points and their derivative lists through order $m$, including values, is at least the number of entries minus a constant independent of $m$. The theorem gives o-minimality and polynomial boundedness for the real field expanded by the zero extension of its restriction to $[0,1]$. We must check extension **across zero** and simultaneous use of different traces.

Fix finitely many distinct inputs, retaining just the longest required restriction per input. Put copies of their intervals disjointly inside $(0,1)$ using positive rational rescalings and rational translations. On the union $A$ of the resulting closed intervals the prescribed jets satisfy the required bound by (1), since rational rescaling does not change transcendence degree and including the point coordinates can only improve the lower bound. We prove that they can be completed to a strongly transcendental smooth function on $U=(-1,2)$.

The affine space of smooth functions on $U$ with these restrictions is closed in the smooth compact-open topology and nonempty. For example at each free side of an endpoint extend its Taylor coefficients $a_j$ by summing $a_j h^j\chi(h/\delta_j)$ in distance coordinates with signs adjusted for the side. Use a smooth cutoff equal to one near zero and supported in $(-1,1)$, with positive radii small enough to make each term of index $j>0$ have norms through order $j-1$ at most $2^{-j}$. The resulting smooth extensions match the prescribed derivatives and can be supported inside disjoint short collars.

Choose a generic extension in this affine space. For a list of $l$ distinct points, group the points in $A$ and those outside. For each fixed cutoff $m$ the free jets at the outside points have transcendence degree over the field generated by all point coordinates and the prescribed jets of at least the number of free entries minus $l$. Indeed a larger loss gives $l+1$ polynomial equations with linearly independent partial derivatives in the free entries, as in §3. Clear denominators, treating point coordinates and prescribed jets as additional arguments of the rational-coefficient equations. Exhaust the configurations by countably many compact patches specifying the groups, positive point separation and positive distance of the outside points to $A$ and to the ends of $U$. On each patch use finitely many smooth perturbations supported off $A$ giving surjective evaluation on the free jets everywhere. These are obtained locally by cutoff monomials about the distinct outside points and then by a finite cover. The equations with nonvanishing minor now eliminate $l+1$ parameters against only $l$ point coordinates. The same Lipschitz graph and closed-minor exhaustion argument gives open dense avoidance. Intersecting over all the choices and all $m$ proves the bound.

Adding the contribution from the fixed points of $A$ proves strong transcendence with a loss bounded independently of $m$. Le Gal's theorem now applies. All the finitely many required restrictions are definable in the resulting expansion with real parameters. Its reduct to them is therefore o-minimal and polynomially bounded. Every formula uses only finitely many named functions, proving Theorem 3 for the full collection.

## 6. Uniform finite sampling down to zero

In [Removing every timestamp, §4](../Clockless/Arcs.md), the compact observation window was bounded away from time zero to allow restricted analytic functions. For any **fixed finite alphabet** in $X$ and stationary sensor at the origin, this lower cutoff disappears. Fix $T,A>0$, an atom bound $s$ and a degree bound $D$. Allow arbitrary probabilities on at most $s$ pairs of input and speed $0<a\le A$, and add an arbitrary polynomial of degree at most $D$ to the signal. Some finite number $M$ of simultaneous value and derivative pairs at **any** distinct unknown times in $(0,T]$ identifies the entire joint law and polynomial. Even speeds need no positive lower cutoff across the model.

Indeed each individual pair of candidates uses only finitely many speeds, so [the contact theorem](../Clockless/Arcs.md) applies after imposing the same generic growth property as in Theorem 3. For distinct explanations there are only finitely many times on the first curve whose value and derivative occur somewhere on the second in this window. This uses also finiteness of the visits to a single value, proved there including at zero. But these sets of matched times form a definable family in the structure of Theorem 3 using the named traces through $AT$ and their definable derivatives. Cell decomposition with parameters first gives a uniform bound on the number of connected components of the fibers. Take $M$ one above that bound. The conclusion is existential and uses exact measurements.
