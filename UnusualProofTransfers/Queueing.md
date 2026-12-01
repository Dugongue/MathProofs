# Recovering multiclass queue demands from small-population throughput probes

The measurement used here is the coefficient of the logarithm of the normalizing series. Its higher coefficients are moments of the unknown service-center demand vectors. A decreasing sequence of monomial interpolation bases turns those moments into actual closed-network experiments of bounded total population.

## Input model and theorems

There are \(m\ge1\) labelled customer classes and at most \(N\ge1\) load-independent single-server centers. A center has a nonnegative vector \(a_i\in\mathbb R^m\) of service demands. There may also be infinite-server delay centers, with aggregate demand vector \(d\in\mathbb R_{\ge0}^m\). The stationary normalization is the product form
\[
G(z)=\sum_{\nu\ge0}G_\nu z^\nu
     =\exp(d\cdot z)\prod_{i=1}^N(1-a_i\cdot z)^{-1}.
\]
Use zero demand vectors as padding. Assume each class has some positive demand and that class throughputs are in known reference-visit units. A scalar probe chooses an integer population \(\nu\ge0\) and a class \(j\) with \(\nu_j>0\). It returns \(X_j(\nu)=G_{\nu-e_j}/G_\nu\), the reference class throughput. The identity is the usual product-form throughput identity; one can also take this series and ratio as the exact observation model. Each \(G_\nu\) is positive under the stated hypothesis. This model includes the stated BCMP single-server and infinite-server factors. The unknowns are the demand vectors and total delay, with service and visit rates appearing only through their products. A zero row has no effect, and several delay centers with the same sum give identical data. [Baskett, Chandy, Muntz and Palacios, product-form networks](https://doi.org/10.1145/321879.321887)

**Theorem 1.** With \(d\) unknown, at most \(2mN\) adaptive scalar probes, each with total population at most \(N+1\), identify the entire multiset of nonzero demand vectors, with multiplicities, and \(d\). The statement includes tied and zero coordinates, and repeated whole vectors. For rational demands there is a deterministic polynomial-bit-time algorithm in \(m,N\) and the bit lengths of the probe replies. One can use at most \(m(N+1)\) additional pure-class probes to obtain this bit bound directly. All experiments still have population at most \(N+1\). Over real demands the identification uses exact real polynomial coefficients and roots.

**Theorem 2.** The maximum population \(N+1\) is sharp in the worst case with unknown delay. When \(d\) is supplied, the sharp bound is \(N\), and exactly \(mN\) scalar probes are necessary and sufficient in the worst case for identification. The same design attains both bounds simultaneously. At most \(mN\) additional pure-class probes suffice for the polynomial bit bound. With unknown delay, any exact deterministic identification protocol takes at least \(m(N+1)\) scalar replies on some input even if arbitrary populations are allowed. The lower bounds hold for positive real single-server demands. The unknown-delay lower bound allows strictly positive aggregate delays.

## 1. From scalar ratios to higher moments

Whenever the probed exponents form a growing lower set, query any class with nonzero exponent in a new population \(\nu\). A previously reconstructed neighbor of lower population and the throughput ratio recover \(G_\nu\). Start with \(G_0=1\). If \(\nu\ne0\), expanding the finite part of the formal logarithm over the divisor box \(\{\alpha:\alpha\le\nu\}\) recovers its coefficient by polynomial arithmetic in the box size and \(|\nu|\). Terms outside a lower set cannot contribute to any coefficient retained in the set.

For \(|\nu|\ge2\), the product form gives
\[
P_\nu:=\sum_i a_i^\nu
  =\frac{\nu!}{(|\nu|-1)!}\,[z^\nu]\log G(z),
\qquad
\nu!=\prod_j\nu_j!.
\]
The linear coefficient is \(d_j+\sum_i a_{ij}\). If \(d\) is known, the degree-one moments are available too. Thus unknown delay is exactly the missing family of homogeneous moments of degree one, while the padded count \(N\) remains available.

## 2. Equal-weight univariate inversion with the first moment missing

A multiset of \(g\) nonnegative real numbers, including zeros, is uniquely determined by its power sums \(p_2,\ldots,p_{g+1}\). To prove this, compare two lists and let \(D(t)\) be the difference in the counts strictly greater than \(t\). Its nonzero intervals have at most \(g-1\) sign changes. Indeed, sweep through the combined lists, expanding simultaneous jumps into unit jumps. The walk starts and ends at zero and uses \(g\) jumps of each sign. Each excursion from zero back to zero uses at least one of each. Each observed nonzero sign block in order must use an excursion, so there are at most \(g\) sign blocks. Simultaneous jumps can be processed in either order, since the walk before and after a group of simultaneous jumps gives the actual counts on the adjacent intervals.

For \(k\ge2\), equality of the \(k\)-th powers says that \(\int_0^\infty t^{k-1}D(t)\,dt=0\). If \(D\) is not zero on the positive intervals, take a polynomial with one root at every sign change and multiply by \(t\), to give degree at most \(g\) and zero constant coefficient. Choose its overall sign so its product with \(D\) is nonnegative and positive on at least one interval. Its integral contradicts the stated moments. Thus both lists have identical positive entries and the same zero multiplicity.

For construction, let \(h\) be the missing \(p_1\). Expand
\[
E_h(z)=\exp\!\left(-hz-\sum_{k=2}^{g+1}p_kz^k/k\right)
           \pmod {z^{g+2}}.
\]
The \(z^{g+1}\) coefficient is a nonzero polynomial in \(h\) of degree \(g+1\). On its roots, retain those for which \(t^gE_h(1/t)\), using the terms through \(z^g\), has \(g\) nonnegative roots counted with multiplicity. The true \(p_1\) occurs, since \(\prod_{\ell}(1-a_\ell z)\) agrees with that exponential. Any retained candidate gives the stated moments by taking its formal logarithm through degree \(g+1\), hence the candidate and list are unique. If the parameters are rational it suffices to factor rational univariate polynomials, find rational candidates, and check the roots. With all the moments \(p_1,\ldots,p_g\), ordinary Newton identities replace this step.

## 3. Nested interpolation makes the total number of experiments linear

Recover successive coordinate prefixes of the demand vectors. Initially the empty prefix is one point of multiplicity \(N\). At a general stage the distinct prefixes \(u\) and their multiplicities \(g_u\) are known. The next class coordinate is still unknown at each prefix. The algorithm obtains its multiset at that prefix, with its zero multiplicity, and then appends the coordinate. After all classes have been processed, discard all-zero padded vectors and recover the delays from the linear coefficients.

For a finite set of distinct prefix points, order monomials lexicographically with the newest variable first and take the standard monomials \(B\) for the vanishing ideal of the points. They form a lower set of cardinality the number of points. Construct them starting with \(1\), testing the smallest candidate in the frontier for independence of the retained evaluation columns, and inserting its variable multiples of the next degree if it is retained. Discard all multiples of a rejected monomial. Indeed, a rejected monomial is congruent to a combination of earlier monomials, so the same holds for each multiple by compatibility of the order with multiplication. All proper divisors of a standard monomial are standard and earlier in the order, so the smallest untested standard monomial is always available in the frontier. The number of candidates is at most one plus the number of prefix coordinates times the number of retained monomials. If a point set shrinks, its vanishing ideal grows and its initial ideal grows. Its standard monomials therefore shrink by inclusion. This gives nested bases even when values collide on every individual coordinate. A lower set of size \(s\) has maximum total degree at most \(s-1\), since a monomial of degree \(q\) contributes a chain of \(q+1\) distinct divisors. [Buchberger and Möller, ideal of points](https://doi.org/10.1016/0747-7171(82)90007-7)

At moment level \(k=2,\ldots,1+\max_u g_u\), call a prefix unresolved if \(g_u\ge k-1\). All prefixes outside this set have already had their next-coordinate lists identified. Let \(B_k\) be the lower monomial basis on the unresolved subset, with cardinality \(s_k\). The exponents \((\beta,k)\) for \(\beta\in B_k\) give the moments
\[
\sum_{u}u^\beta \sum_{\ell=1}^{g_u}a_{u,\ell}^k.
\]
Subtract contributions from already resolved prefixes. The evaluation matrix of \(B_k\) on the unresolved points is square and invertible, so the remaining vector gives the \(k\)-th power sum at every unresolved prefix. Resolve all groups of size \(k-1\) immediately by the univariate theorem, using their power sums at levels \(2,\ldots,k\).

At the first level reconstruct \(G\) on \(B_2\times\{0,1,2\}\) by querying any missing populations in increasing total degree. At each later level append only \(B_k\times\{k\}\). These are lower sets throughout because \(B_{k+1}\subseteq B_k\). Thus the requested moments only use already acquired coefficients and newly acquired populations, with no missing large divisor boxes.

The slice at last-coordinate exponent zero has already been measured by the preceding stage. To see the required induction, let \(\ell_u\) be the number of distinct new entries recovered at prefix \(u\), and let \(U_j=\{u:\ell_u>j\}\). The standard monomials on all extended prefixes are precisely the union of \(B(U_j)\times\{j\}\). If \(\beta\notin B(U_j)\), take a polynomial \(q\) with leading monomial \(\beta\) that vanishes on \(U_j\). At each other prefix the values of \(q(u)y^j\) on the fiber can be interpolated by a polynomial of degree less than \(j\), since its fiber has at most \(j\) distinct entries. Use the zero polynomial at prefixes in \(U_j\). For \(j=0\) all prefixes lie in \(U_0\), and the correction is simply zero. Interpolating the correction coefficients across the distinct prefixes produces a polynomial in \(x,y\) with last-variable degree less than \(j\). Subtracting it from \(q(x)y^j\) gives a vanishing polynomial with leading monomial \((\beta,j)\) in the prescribed lexicographic order. This excludes all monomials outside the proposed union. The union has \(\sum_j |U_j|=\sum_u\ell_u\) monomials, the dimension of the coordinate ring of the extended prefixes. That proves the formula.

Whenever \(u\in U_j\), \(g_u\ge j+1\). The indicated basis on \(U_j\) is therefore contained in the stage's measured basis at level \(j\), including the initial base slices. This is also true for the known-delay design below. The whole next standard basis is already covered, proving the reuse induction, starting with \(G_0=1\). There are at most
\[
2s_2+\sum_{k\ge3}s_k=N+s_2\le2N
\]
new scalar probes per stage. Every requested population satisfies
\[
|\beta|+k\le s_k+k-1\le N+1.
\]
For the second inequality, \(N\ge s_k(k-1)\) and \(s_k(k-1)\ge s_k+k-2\). In the initial level the lower degree experiments satisfy the same bound. This proves the \(2mN\) bound.

If \(d\) is known, start at level \(k=1\), use the unresolved condition \(g_u\ge k\), and resolve each group from its first \(g_u\) moments. The first lower set is \(B_1\times\{0,1\}\), whose exponent-zero slice is already measured. The new probe count per class is \(\sum_{k\ge1}s_k=N\). The population bound is \(s_k+k-1\le N\), since \(N\ge s_k k\). Subtract the prescribed \(d_j\) on the single population where the linear coefficient is used.

For rational bit complexity, one can independently query all \(m\) pure-class sequences up to \(N+1\), or up to \(N\) with \(d\) known. The univariate algorithm on each marginal bounds the bit length of every demand coordinate by a polynomial in the sizes of those replies. For example, after clearing denominators the numerator and denominator of each rational root divide the constant and leading coefficients of an integer polynomial. Apply this once to the polynomial for \(p_1\), then to its reciprocal-factor polynomial. Each \(G_\nu\) used later comes from at most \(N+1\) ratio operations along a population chain. The truncated log can be computed by powers of \(G-1\) only through \(N+1\), so its degrees, denominators and coefficients have polynomial bit length in the acquired data. Evaluation and the linear solves have polynomial bit bounds by the determinant estimates applied to entries of bounded bit length. The grouped univariate reconstruction can use rational factorization, and all the returned coordinates belong to the prebounded marginal lists. This proves the stated polynomial bit bound without a generic separation assumption. The polynomial-size recovery differs from using an entire multivariate moment grid. Multivariate Prony theory provides the related viewpoint of recovering a support from its moments. [Kunis, Peter, Römer and von der Ohe](https://doi.org/10.1016/j.laa.2015.10.023)

## 4. Sharp population cutoffs and an adaptive scalar-query lower bound

Work first with one class and \(N\) strictly positive distinct demands. The map from the demands to \((p_2,\ldots,p_N)\) has rank \(N-1\) by the Vandermonde matrix after factoring out one nonzero demand per column. This includes the empty moment list at \(N=1\). A level through any such tuple contains a nonconstant local curve by the implicit function theorem. Choose a strictly positive delay, then adjust it along the curve to keep \(d+p_1\) fixed. Staying in a small neighborhood preserves positivity and ordering. All logarithm coefficients through \(N\), and hence all ratios at populations at most \(N\), are identical. With delay supplied use the map \((p_1,\ldots,p_{N-1})\) instead. It again has rank \(N-1\). Thus populations at most \(N-1\) are insufficient. Embed either one-class example into a multiclass model by substituting \(v\cdot z\) for the one variable, with \(v\in\mathbb R_{>0}^m\). This makes every demand coordinate positive and preserves equality of the coefficients through the excluded total degree. With delay known one may also multiply both series by the same \(\exp(d\cdot z)\) from the prescribed aggregate delay.

For the total scalar-reply lower bound, put all finite demands in a connected open positive region with the first coordinate of the \(N\) centers strictly ordered. Its dimension is \(D=m(N+1)\) with unknown positive delay, and \(D=mN\) with delay fixed. The class ratios at all fixed integer populations are real analytic functions on this open region. For each finite tuple of queries of length less than \(D\), the resulting reply map has a dense open maximal-rank locus, since it is analytic on a connected domain. There are only countably many such tuples, even with arbitrarily large population counts. Choose a parameter in the intersection of these loci by the Baire category theorem. If a deterministic protocol stops at that parameter after fewer than \(D\) probes, the constant rank theorem gives a positive-dimensional local fiber of the fixed query tuple it used. A distinct point on that fiber gives exactly the same transcript, so the deterministic protocol follows the same adaptive choices, stops, and gives the same answer. The imposed ordering excludes relabelings. Thus every correct protocol needs at least \(D\) replies in the worst case. This lower bound concerns exact scalar throughput replies with discrete population interventions.

All statements concern exact steady-state probes of the declared product form. The proofs do not supply stability at nonzero observation noise. Priority beyond the references examined is provisional.
