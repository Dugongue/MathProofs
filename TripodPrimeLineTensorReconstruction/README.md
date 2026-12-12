# Tripod Prime Line Tensor Reconstruction

## Result and status

Let (V\cong(\mathbf Z/2\mathbf Z)^r), with (r\ge 3). A finite (V)-set means a finite set on which (V) acts, with multiplicities allowed. A synchronized prime observation of a (V)-set (R) is the number of the same elements of (R) whose Frobenius labels at a prescribed tuple of good primes satisfy prescribed subgroup tests. The tests are simultaneous: the element is not reselected between primes.

The theorem below has three parts. First, synchronized observations of length at most (k<r) have the sharp blind spot

\[
        N(k)=\prod_{i=0}^{k}(1+2^i).
\]

There are nonisomorphic (V)-sets of cardinality (N(k)) with identical observations of every length at most (k), while observations through length (r) recover the complete (V)-set. Second, every such (V)-set can be realized as a marked family of lines on one smooth hypersurface, so the obstruction is genuinely geometric and not only a relabeling of roots. Under the extended Riemann hypothesis in [OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf), all required Frobenius labels occur among explicitly bounded good primes. Third, when each line carries a compatibly presented period tensor, the synchronized table is a three-leg arithmetic tensor: its period leg cannot in general be replaced by its pairwise projections at the same spectral cost. The lower bound is the tripod value (\frac32\log_2 d), supplied by [OpenAI, *Arithmetic tensor geometry*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), while [OpenAI, *Adelic comparison for tensors and Hodge filtrations*, Theorem A.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf) supplies the global local-measurement consistency condition.

This is a written informal proof, not a Lean-verified proof. The combinatorial and line-realization arguments are unconditional. The stated prime cutoff is conditional on Dedekind ERH. Period conclusions are conditional on the period system being compatibly presented; the transcendence lower bound then uses [OpenAI, *Monodromy and algebraic relations among periods*, Theorem 7.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf). No claim is made about practical running time.

## Synchronized observations

For a subgroup (H\le V), write

\[
        m_R(H)=|R^H|.
\]

If (p) is a good prime and (g_p\in V) is its Frobenius label, a one-prime test is the fixed-point count (m_R(\langle g_p\rangle)). For a tuple (p_1,\ldots,p_s), the joint test is the number of elements fixed by every selected label, or more generally by the selected subgroups. Because the same element of (R) is used in every condition, this is a joint count rather than a product of marginal counts.

The joint count at labels (g_1,\ldots,g_s) is the fixed-point mark of the subgroup

\[
        \langle g_1,\ldots,g_s\rangle.
\]

Thus all observations of length at most (k) give exactly the marks of subgroups of rank at most (k), once a prime realizing each required label is available. Conversely each such mark is one of the joint observations. This is the first point at which synchronization matters: separate one-prime counts only give rank-one marks and do not give the mark of a generated subgroup.

## Sharp blind spot

Assume (k<r). Let (A\le V) be a smallest subspace on which two virtual (V)-sets have a different mark, and let its dimension be (ell>k). Restrict the virtual difference to (A). By minimality its marks vanish on every proper subgroup and equal an integer (m\ne0) at (A). Möbius inversion on the subspace lattice gives, for a subgroup (H\le A) of codimension (j), the orbit coefficient

\[
        \frac{\mu(H,A)m}{2^j},
        \qquad
        \mu(H,A)=(-1)^j2^{j(j-1)/2}.
\]

The formula follows inductively from the Gaussian-binomial identity

\[
 \prod_{i=0}^{\ell-1}(1+2^it)
   =\sum_{j=0}^{\ell}\binom{\ell}{j}_2\,2^{j(j-1)/2}t^j,
\]

with the harmless endpoint convention that the sum runs over (0\le j\le\ell). Evaluating at (t=-1) gives the Möbius relation. The hyperplane coefficients force (m) to be even. The total absolute size of the positive and negative orbit parts is therefore at least

\[
        |m|\prod_{i=0}^{\ell-1}(1+2^i).
\]

Since (ell\ge k+1), the smallest possible combined size is (N(k)=\prod_{i=0}^{k}(1+2^i)). This proves the lower bound.

For equality take (ell=k+1) and (m=2). The coefficients above are integral, so split their positive and negative parts into two honest (A)-sets. Inflate them along a quotient (V\twoheadrightarrow A). Their marks agree on every subgroup of rank at most (k), but differ at (A), and both have cardinality (N(k)). Hence the threshold is attained. At length (r), all subgroup marks are known. Möbius inversion then recovers the number of points with each stabilizer, and therefore recovers the complete finite (V)-set with multiplicity. This proves both sharpness and sufficiency.

## Realization by one family of lines

Every transitive (V)-set is (V/H) for some (H\le V). Choose a primitive algebraic integer in the fixed field (K^H); its conjugates give the geometric roots of a separable polynomial whose (V)-action is (V/H). Repeated orbit copies are made disjoint by replacing a root with sufficiently separated integral translates. Taking the product over all selected orbits gives a monic squarefree (f\in\mathbf Q[t]) with the desired marked root set.

Let (d=\deg f), and put

\[
 X_f\subset\mathbf P^3,\qquad y^d f(x/y)=u^d-v^d.
\]

The surface is smooth: a common zero of the (x,y) derivatives would be a multiple projective root of (f), while the (u,v) derivatives force (u=v=0), which is impossible on the projective surface. Let (P=[0:0:1:1]). Every line through (P) lies in the tangent plane (u=v), and substituting its direction ([x:y]) into the defining equation gives exactly (y^df(x/y)=0). Hence the scheme of lines through (P) is (operatorname{Spec}\mathbf Q[t]/(f)). A root (a) gives

\[
        \ell_a\text{ is given by }x=ay,\quad u=v.
\]

Conversely, for any line over an extension, project its two-dimensional vector space to the (u,v)-plane. If the projection has a kernel, a nonzero kernel vector gives a direction ([x:y]) and hence a root of (f). If the projection is an isomorphism, the line is the graph of a linear map (A), and the identity (f(A(u,v))=u^d-v^d) forces (A(1,1)\ne0); the distinct projective roots on the right then give a root of (f). Thus root extraction and line extraction are inverse on the marked pencil. The synchronized prime blind spot therefore persists for actual lines on a single smooth hypersurface, not merely for abstract labels.

## Prime supply and the period leg

Let (M) be divisible by the discriminant of (K), the discriminants of the chosen polynomials, and the finitely many bad-reduction factors. The Dedekind-ERH prime bound applied to the quadratic subfields of the multiquadratic extension gives, for every (g\in V), a good prime with Frobenius (g) below

\[
        x=\bigl(1024\,2^r(H+4)\bigr)^2,
\]

where (H) is the binary length of (M). To see the dependence on the full group, apply the prime-ideal estimate to every quadratic character of (V). Character orthogonality gives the Frobenius-(g) indicator as (2^{-r}) times the sum of all character indicators. The normalized error is bounded by (80(3+H)/\sqrt{x}+6H/x), which is strictly smaller than (2^{-r}) at the displayed scale. Therefore the weighted count is positive, so a good prime with label (g) exists. This is precisely the input needed to turn the abstract marks above into a finite prime table.

Now attach to each marked line a compatibly presented period system (U_a), with Betti-to-de Rham comparison matrix (c_a). If (G_a) is the identity component of the dyadic Galois closure in a rational Betti marking, the period orbit bound says that every polynomial over (mathbf Q) vanishing at (c_a^{-1}) vanishes on (G_a(\mathbf C)c_a^{-1}), and

\[
        \operatorname{trdeg}_{\mathbf Q}\mathbf Q(c_a)\ge\dim G_a.
\]

Consequently a period mark that is invariant under the (V)-action is a function of the same marked line orbit recovered above, while a non-invariant period mark must be retained as the third leg of the observation tensor. The period theorem prevents silently collapsing that leg to an algebraic scalar whenever (G_a) has positive dimension.

## The three-leg tensor obstruction

Write (L), (P), and (\Pi) for the line, synchronized-prime, and period legs. For (d\ge3), let (Y=D_{\{L,P,\Pi\}}(d)) be the shared-index tensor with (d) common labels at all three vertices. On an equilateral three-point placement, the arithmetic tensor geometry theorem gives

\[
        w(Y)=\frac32\log_2 d.
\]

More precisely, if

\[
        Y^{\otimes n}=Z_n+G_n+L_n,
\]

with (G_n) divisible by (2^{q_n}), (L_n) having denominator depth at most (b_n), (b_n/q_n\to0), and (\|L_n\|_F/\|Y\|_F^n\to0), then the two-error inequality of *Arithmetic tensor geometry*, Theorem 1.1, gives

\[
        \liminf_{n\to\infty}\frac{P(Z_n)}n\ge\frac32\log_2d.
\]

This is the quantitative cost of retaining one synchronized label across all three legs. Pairwise cut ranks do not see it. The tensor

\[
 U=\sum_{j=2}^{d}
   \bigl(e_1\otimes e_j\otimes e_j
        +e_j\otimes e_1\otimes e_j
        +e_j\otimes e_j\otimes e_1\bigr)
\]

has rank (d) across every nontrivial two-way cut, yet the same theorem gives

\[
        P(U)\le \log_2(d-1)+\frac32\log_2 3,
\]

which is smaller than (\frac32\log_2d) for all sufficiently large (d). Thus all pairwise line/primes/period tests can have the expected cut ranks while still failing to certify the synchronized tensor requirement. The obstruction is exactly the shared third index, not an artifact of naming the three projects.

Finally, the adelic comparison theorem supplies the compatibility condition for an algebraic coefficient tensor (T\) over a totally imaginary number field. For each (\lambda>0) it gives a single geometric functional (H) and local functionals (P_v) satisfying

\[
        P_v(T)\le H(T)+\lambda\log F_v(T),
        \qquad
        \sum_v n_v\,\mathbf E P_v(T)-H(T)\ge0.
\]

Therefore a proposed global replacement of the synchronized prime table by pairwise local data must pass both tests: it must preserve every subgroup mark required by the Lens inversion, and its three-leg tensor certificate must respect the adelic height budget. The first test is sharp at (N(k)); the second has the tripod lower bound above. This completes the combined arithmetic, geometric, and period argument.

## Citations

1. OpenAI, *Arithmetic tensor geometry*, Theorem 1.1, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).
2. OpenAI, *Adelic comparison for tensors and Hodge filtrations*, Theorem A.1, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf).
3. OpenAI, *Monodromy and algebraic relations among periods*, Theorem 7.3, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf).
4. OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).
5. OpenAI, *Effective Zilber-Pink for mixed Shimura varieties*, Theorems 1.1 and 1.2, December 12, 2026: [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). This citation records the available effective period-closure input; no Zilber-Pink consequence is needed for the sharp mark count above.
