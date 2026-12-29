# One additional closed point prescribes the integral Chabauty–Kim loci on any curve

## 1. Statement

Fix a finite set $S$ of finite primes, possibly empty, and write $R=\mathbf Z[1/S]$. Let $\mathcal C$ be a projective flat regular model over $R$ of a smooth projective geometrically connected curve $C/\mathbf Q$ of **any genus**. Let $\mathcal D_0$ be a reduced horizontal divisor, possibly empty. Choose any nonempty finite subset
$$
 \Sigma\subset (\mathcal C\setminus\mathcal D_0)(R)
$$
and a base point $b\in\Sigma$. Identify these sections with their rational points. Fix any finite set $T$ of odd primes outside $S$ where the proper model is smooth with geometrically connected fibre and $\mathcal D_0$ is étale.

**Theorem.** There exist closed points $P$ of $C$ of arbitrarily large degree, disjoint from the original punctures, with the following properties. Put
$$
 \mathcal X=\mathcal C\setminus(\mathcal D_0\cup\overline{\{P\}}),
 \qquad X=\mathcal X_{\mathbf Q}.
$$
The new horizontal boundary avoids every section in $\Sigma$ and is étale and disjoint from $\mathcal D_0$ at all primes of $T$. At **every odd good prime** $p\notin S$ and every positive depth $n$,
$$
 \mathcal X(R)=L_{n,p,S}(\mathcal X)=\Sigma.
 \tag{1}
$$
Two depth-one logarithmic tests suffice uniformly. At each retained point the first of them has a simple zero over a finite extension of $\mathbf Q_p$.

In particular, enlarging the boundary by just one Galois orbit suffices even with a fixed high-rank Jacobian. If the original set of integral sections is finite and nonempty, taking that whole set for $\Sigma$ preserves it. In the proper case of genus at least two with a rational point one can keep all rational points. The conclusion concerns the new **affine** curve. It does not assert equality on the original curve or transfer arbitrary global Selmer classes through the open immersion.

Use the integral Selmer convention of [Balakrishnan, Dan-Cohen, Kim and Wewers, §§2–3 and 8](https://arxiv.org/pdf/1209.0640v4), with $S$ inverted. Thus $L_{n,p,S}$ consists of points of $\mathcal X(\mathbf Z_p)$ whose local path class in the $n$-th lower central quotient of the geometric $\mathbf Q_p$-unipotent group comes from a global class, crystalline at $p$ and satisfying the integral local image conditions away from $p$ and $S$. Cohomology is taken with ramification allowed at a sufficiently large finite set. Good reduction means smooth proper reduction with étale marked boundary. Only the usual inclusions of integral points, nesting, and the abelian path test are used. Even dropping the local conditions at all places of $S$ gives the same result. The linear upper bounds persist for refined conditions using Zariski closures of integral local images as in [Betts, Kumpitsch and Lüdtke, Definition 2.16](https://arxiv.org/pdf/2305.09462v2), since vanishing of each projected valuation is a linear equation.

For comparison, [Leonhardt and Lüdtke, *Affine Chabauty I*, Theorem A](https://arxiv.org/pdf/2511.15949) give a rank criterion producing logarithmic differentials for fixed affine curves. Here we vary one closed point and force the exact common zero set. The point is chosen by combining a finite torsion bound on a curve in a two-dimensional torus, a simultaneous finite-field sieve, and Hilbert irreducibility. We first explain the abelian constraint independently of that construction.

## 2. Two anti-invariant functions despite the inverted primes

Choose a biquadratic field
$$
 E=\mathbf Q(\sqrt a,\sqrt{-h}),\qquad a,h\in\mathbf Z_{>0},
 \quad a\text{ nonsquare}.
$$
Make it split completely at every prime of $T$, while at each prime of $S$ the first radical splits locally and the second generates a quadratic field. For example impose $a\equiv1$ at every indicated odd prime, let $-h$ be $1$ modulo primes in $T$ and a nonzero nonsquare modulo odd primes in $S$. At $2$ if necessary impose $a\equiv1$ and $-h\equiv3\bmod 8$. The Chinese remainder theorem permits positive choices including a nonsquare $a$. Thus the four basis elements
$$
 1,\quad \sqrt a,\quad \sqrt{-h},\quad \sqrt a\sqrt{-h}
 \tag{2}
$$
are integral and their conjugate-value matrix is invertible modulo each prime in $T$ after choosing a splitting. Complex conjugation $c$ is central, and it fixes each place of $E$ above $S$ because it lies in the local decomposition group.

Suppose $u$ is an invertible function on $\mathcal X_{\mathcal O_E[1/S]}$, equal to $1$ at $b$, with $c(u)=u^{-1}$. Then
$$
 x\in L_{1,p,S}(\mathcal X)\quad\Longrightarrow\quad u(x)\text{ is a root of unity}
 \tag{3}
$$
in a chosen completion over $p$.

Indeed restrict a global witness to $E$ and apply the abelianized homomorphism induced by $u$. By the Kummer covers $w^{p^j}=u$ this gives a class in cohomology with coefficients $\mathbf Q_p(1)$ whose geometric localizations are the Kummer classes of the corresponding function values. The Kummer sequence for the ring of integers after inverting the finite ramification set and primes above $p$, and finiteness of its class group, identify these global classes with rationalized units of that ring. Every inverted valuation outside $S$ vanishes by the integral local witnesses, at all primes above $p$ using $x$ itself. Thus the class belongs to $\mathcal O_E[1/S]^\times\otimes_{\mathbf Z}\mathbf Q_p$.

On that space $c$ acts trivially. For every $S$-unit $e$, the quotient $c(e)/e$ has zero valuation even at the inverted places since they are fixed. Its complex conjugates all have modulus one by centrality. Its powers are algebraic integers of bounded degree with bounded conjugates, so have only finitely many possible minimal polynomials. Hence the quotient is torsion. Yet $c$ negates the projected global class, by descent of the witness from $\mathbf Q$ and $c(u)=1/u$. The class is therefore zero. The kernel of the local rationalized Kummer map on actual units is the torsion subgroup by the logarithm on a finite-index subgroup. This proves (3).

The fixed-place requirement matters. Anti-invariance on ordinary units alone would leave an uncontrolled space of valuations at split inverted primes.

## 3. Geometric constraints on four sections

Let $\mathcal L$ be a very ample line bundle on $\mathcal C$. We will use large powers. For this section write $L$ for the restriction of such a power to $C$, of degree $N$. At each point of $\Sigma$ prescribe the same nonzero value for four sections $s_1,s_2,s_3,s_4$ of $L$, with the value allowed to depend on the point. We first treat the four as independent geometric variables.

For all sufficiently large $N$, the following hold on a nonempty Zariski open in the product of these affine spaces of sections:

1. Each zero divisor is reduced and they are pairwise disjoint, avoiding $\mathcal D_{0,\mathbf Q}$. At every $z\in\Sigma$, $s_1/s_2-1$ has a simple zero.
2. Writing $u=s_1/s_2$, $v=s_3/s_4$, for every pair of roots of unity $\zeta,\eta$ of degrees over $\mathbf Q$ at most $88N^2$, no point outside $\Sigma$ satisfies $u=\zeta$ and $v=\eta$.

Here and in these geometric assertions points may be taken over an algebraically closed extension. For the verification use Riemann–Roch: the subspace of sections vanishing on $\Sigma$ realizes arbitrary additional jets of total length at most two off $\Sigma$, and arbitrary first derivative at one prescribed point of $\Sigma$. Indeed after imposing all conditions the degree is still greater than $2g-2$, with $g$ the genus. A double zero or simultaneous zero at an unspecified point off $\Sigma$ imposes two independent conditions, and varying the point costs one parameter. The other assertions in item 1 exclude finitely many proper linear conditions.

For item 2 the list is finite: roots of unity of bounded degree have bounded integral minimal polynomials by the absolute values of the conjugates. For each fixed pair the equations
$$
 s_1(x)-\zeta s_2(x)=s_3(x)-\eta s_4(x)=0
$$
again cost two conditions at each point outside $\Sigma$. In all dimension counts the closure of the bad incidence image remains proper. The product of the four affine spaces is irreducible, so the open requirements hold simultaneously.

**Why bounded degree suffices.** Suppose henceforth that the four sections are defined over $E$. The projective image $Y$ of $(u,v)$ in $\mathbf P^1\times\mathbf P^1$ is a geometrically integral curve defined over $E$, of bidegrees at most $N$ since $u,v$ are of degree $N$. Its equation in the torus can therefore be taken with Newton polygon in $[0,N]^2$. There is no nontrivial monomial relation $u^a v^b=\text{constant}$, by the disjoint zero and pole divisors of positive degree. Thus its irreducible torus equation cannot be a binomial defining a torsion coset.

By [Beukers and Smyth, *Cyclotomic points on curves*, main theorem](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf), $Y$ has at most $22N^2$ points with both coordinates roots of unity. Each such point has at most that many conjugates over $E$, hence both coordinates have degree at most $88N^2$ over $\mathbf Q$. This is the bound used in item 2. The use of a theorem for general coefficients is important here. Once $s_2=c(s_1)$ and $s_4=c(s_3)$, conjugation itself acts as coordinatewise inversion on the image equation, so it would not furnish an independent intersection test.

Consequently the two simultaneous torsion conditions on the domain where both ratios are defined and nonzero have precisely the geometric solutions $\Sigma$. This also holds over any algebraically closed field containing $E$: roots of unity are algebraic, and the excluded incidences have empty geometric fibres.

## 4. Simultaneous reduction over a finite field

We record a finite-field choice used to retain good reduction. Let $C_0$ be a smooth projective geometrically connected curve of genus $g$ over $\mathbf F_q$. Let $Z$ be a fixed nonempty finite subscheme of length $r$, and $L_0$ a line bundle of sufficiently large degree $N$. Prescribe on $Z$ an invertible section for each of four sections of $L_0$, meaning a generator of the restriction there. Then the sections can be chosen over $\mathbf F_q$ with reduced, pairwise disjoint zero divisors. They can also be required to avoid a further fixed finite set of closed points, by enlarging $Z$ away from its support and prescribing unit values.

Here is a closed-point sieve, in the spirit of [Poonen, *Bertini theorems over finite fields*](https://arxiv.org/abs/math/0204002). Choose the four sections independently and uniformly in the affine spaces of lifts. At a closed point $w$ outside $Z$ of degree $e$, failure means a double zero in one of the four sections or vanishing of two sections. For any fixed finite collection of points the first jets are independently uniform once $N$ is large, by Riemann–Roch applied after subtracting $Z$ and all doubled points. Thus the local bad probability is at most $10q^{-2e}$, and the good probability is positive even for small $e$ since all four values may be nonzero.

For a uniform tail estimate a nonzero section cannot vanish to order $j$ at $w$ if $je>N$. For $j=1,2$ and $je\le N$ the number of lifts vanishing to that order is at most $q^{N-je+1}$ by the elementary upper bound for sections of a line bundle of nonnegative degree. The number of all lifts per section is $q^{N-r+1-g}$ for $N$ large. Independence of the four choices therefore bounds failure at $w$ by $10q^{2(r+g)}q^{-2e}$ for all $e$. There are $O(q^e)$ closed points of degree $e$, for example by mapping the curve finitely to the projective line and counting over $\mathbf F_{q^e}$. The tail beyond degree $B$ tends to zero uniformly in $N$. The finite sieve probabilities converge to a positive product as $B$ increases. Combining the two estimates proves the claim for all sufficiently large $N$.

## 5. Integral linear systems and vertical components

Let $\mathcal Z$ be the reduced union of the sections in $\Sigma$. It is finite flat over $R$. Indeed it is proper with finite fibres, and its coordinate ring embeds in $R^{|\Sigma|}$ with finite-index image by the generic fibre, so it is torsion-free. The restriction of some positive power of $\mathcal L$ to $\mathcal Z$ is trivial. To verify this, write the coordinate ring as $A\subset B=R^{|\Sigma|}$ and choose $0\ne m_0\in R$ with $m_0 B\subset A$. A line bundle on $\operatorname{Spec} A$ is trivial over $B$ since $R$ is a principal ideal domain and over $A/m_0B$ since the latter is Artinian. The two trivializations disagree over $B/m_0 B$ by an element of a finite unit group. Raising to its order gives compatible generators, hence a generator over $A$ by tensoring
$$
 0\longrightarrow A\longrightarrow B\oplus A/m_0B
   \longrightarrow B/m_0B\longrightarrow 0
$$
with the invertible module. Generation can be checked on the two pieces since their spectra cover $\operatorname{Spec} A$ on points.

Use a sufficiently large power $\mathcal M$ of $\mathcal L$ divisible by that exponent. Fix a generator $e$ of $\mathcal M$ on $\mathcal Z$. Seek sections $B_0,\ldots,B_3$ of $\mathcal M$ over $R$ restricting there to $(e,0,0,0)$. Form
$$
 s_1=B_0+\sqrt a\,B_1+\sqrt{-h}\,B_2+\sqrt a\sqrt{-h}\,B_3,
 \qquad s_2=c(s_1),\qquad s_3=\tau(s_1),\qquad s_4=c(s_3),
 \tag{4}
$$
where $\tau$ changes the sign of $\sqrt a$ alone. Write $s=s_1s_2s_3s_4$, a section of $\mathcal M^4$ over $R$ by expansion. It has no zeros on $\mathcal Z$.

At the finitely many primes outside $S$ where the proper special fibre is not smooth and geometrically connected, choose a closed point away from $\mathcal Z$ on each irreducible component. Prescribe $(B_0,B_1,B_2,B_3)$ there as a generator and three zeros. Thus $s$ will be nonzero on each component. At all remaining primes the fibre is integral and $s$ already avoids the nonempty $\mathcal Z$. This excludes every vertical component from the divisor of $s$.

At each $p\in T$ the four conjugate sections in (4) can be chosen independently over the special fibre by the invertible matrix from (2). Apply Section 4 with $Z=\mathcal Z_{\mathbf F_p}$, prescribing the common restriction $e$ and also avoiding the old boundary. This gives the desired four sections on that fibre, hence compatible restrictions for the $B_i$. All the requirements on $\mathcal Z$, the auxiliary closed points, and these finitely many fibres glue on their scheme-theoretic union: the auxiliary points are disjoint from the other pieces and the prescriptions agree on each intersection with $\mathcal Z$. For two closed subschemes this gluing is the exact sequence for their union and intersection, and the fibres are mutually disjoint.

By [Serre vanishing](https://stacks.math.columbia.edu/tag/01XO) applied to the ideal of that fixed union, all these prescriptions lift to global sections for sufficiently high powers. The variations by sections vanishing on the union span over $\mathbf Q$ the full space of variations vanishing at $\Sigma$ on the generic curve, since localization to $\mathbf Q$ commutes with global sections. Choose an $R$-basis of this finite free variation module and vary its coefficients independently through ordinary integers for each $B_i$. The resulting affine parameter space over $\mathbf Q$ becomes precisely the product from Section 3 over $E$, by invertibility of (4). Its integer lattice retains all integral prescriptions.

## 6. One orbit and conclusion

Over the generic curve consider the incidence of $s=0$ in the product with the parameter space. Over an algebraic closure the four incidences $s_i=0$ are geometrically irreducible. Indeed each projects onto $C\setminus\Sigma$ as an affine hyperplane bundle by the surjectivity of evaluation there. They are distinct and permuted transitively over $\mathbf Q$ by (4). Each dominates parameter space since a section of positive degree has a zero. The generic zero scheme over the parameter field is therefore irreducible of degree $4N$ and reduced by Section 3.

Apply integral Hilbert irreducibility to this finite separable extension of the parameter field, retaining the open conditions of Section 3 and avoiding any denominators. For the integral parameter version see [Landesman, Lemke Oliver and Thorne, Appendix A, Theorem A.2](https://arxiv.org/pdf/1910.09960#page=12). Explicitly one may choose a primitive element and shrink the parameter open so the incidence is finite étale there and its coordinate algebra is given by the minimal polynomial. Specializations preserving its transitive Galois action give one closed point of degree $4N$. The excluded proper geometric closed sets can be enlarged by their finitely many Galois conjugates, and proper closed sets have density zero on the integral lattice. Thus all choices hold simultaneously.

For such a choice the divisor $s=0$ on the model is exactly the reduced horizontal closure of that point $P$. There are no vertical components, and an effective Cartier divisor on a regular scheme has no embedded components and is reduced if generically reduced. This divisor is finite flat over $R$ by properness, finite fibres and absence of vertical components. Section 4 gives its étaleness and disjointness from the old boundary at the prescribed primes.

On the resulting open model all four factors of $s$ are nowhere vanishing after base change to $\mathcal O_E[1/S]$. Thus both ratios from Section 3 are integral units with value one at $b$, and conjugation inverts them. By (3) and Section 3 the first locus is contained in $\Sigma$. At each retained point the logarithm of $u$ has nonzero differential by the simple-zero condition and $u=1$ there. Every section in $\Sigma$ remains integral by construction, so nesting gives (1) for all positive depths. The arbitrarily large powers used above give unbounded degrees as asserted.