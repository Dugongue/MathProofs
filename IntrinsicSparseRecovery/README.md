# Intrinsic recovery under degenerate errors with no spread assumption

Let $A$ be a symmetric matrix of order $n$ over any field. An explanation consists of a symmetric ideal $L$ of rank at most $r\ge1$ and a set of at most $p$ corrupted sites. Outside that set the off-diagonal discrepancies form a $d$-degenerate graph. The diagonal is unrestricted. The three bounds are public.

**Theorem.** There is a deterministic polynomial procedure, counting exact field operations and elementary discrete operations, returning a permutation-equivariant marked principal set $S$ and a symmetric form $P$ of rank at most $r$ supported on $S\times S$. For every explanation there is a subset of $S$ missing at most $10K_r$ original sites on which $P=L$ as principal matrices. Here $K_r$ depends only on the three bounds and is specified below. No field-size or minimum-support parameter is required.

The price of this version is a very large deletion bound, which can be vacuous on small inputs. Its purpose is to obtain **both** polynomial time and equivariance over arbitrary fields. [Polynomial recovery by nested spans](../PolynomialSiteRecovery/README.md) gives a much smaller deletion bound with order-dependent choices. [Principal agreement cores](../PrincipalAgreementCores/AgreementCore31.md) motivates requiring a canonical final set. Our approach uses the principal partition of a linear matroid, a gap in the distribution of row errors and a fractional test on the original observation.

## 1. Intrinsic weights

For row vectors $v_i$ spanning dimension $s$ on an index set $I$, let $\rho$ be their rank function. Give index $i$ weight $w_i$ equal to the first $\lambda\in[0,1]$ at which it belongs to the largest minimizer of
$$\rho(X)-\lambda |X|,\qquad X\subseteq I.$$

These are the usual principal-partition weights. We record the needed properties.

1. Largest minimizers exist by closure under unions. They increase with $\lambda$ and also with enlargement of the ground set. Indeed, if $X$ minimizes on the smaller domain at the smaller parameter and $Y$ is the largest minimizer on the larger domain at the larger parameter, compare $X$ with $X\cap Y$ and $Y$ with $X\cup Y$. Submodularity and the parameter order force equality of both comparisons. At one the entire domain minimizes. All breakpoints are ratios of integer rank and size differences. One can scan these polynomially many ratios, favoring larger minimizers by a small rational perturbation, using [submodular function minimization](https://arxiv.org/abs/math/0004089).
2. The weights sum to $s$. At each jump the rank gained equals the entering weight times the number entering, by equality of objective values. The initial set consists of loops. Moreover $w(X)\le\rho(X)$ by applying the sum statement to the restriction to $X$, where weights can only increase.
3. A nonzero functional on the span is nonzero on vectors of total weight at least one by the preceding rank inequality on its kernel. If the largest weight is $a>0$, removing fewer than $1/a$ indices preserves spanning. Conversely some nonzero functional has support of cardinality at most $s/a$. Take one vanishing on the set just before the last jump. This set has rank below $s$ and the last jump adds at most $s/a$ indices.
4. Upon deletion preserving rank, the total absolute change in weights, with zeros on deleted indices, equals twice the deleted weight. This follows from monotonicity and constant total mass.

For a symmetric rank-$s$ form on $I$ write $P=VJV^{\mathsf T}$ with $V$ of full column rank and $J$ nonsingular and symmetric. Take a basis of the column space and use a left inverse to obtain $J$. Use rows $v_i$ of $V$ for the preceding weights. A spanning restriction has principal rank $s$ and its weights are exactly the restricted matroid's weights. Two such factorizations agreeing as principal forms on a shared set of full rank can be aligned there, with identical $J$, since the restricted column spaces coincide and left inversion identifies the pairing. For $s=0$ all weights are zero and there is only one coefficient, the empty vector.

## 2. Scores and the certificate

For $R=r+1$ set
$$K_0=10^6R^8(p+d+1),\qquad \epsilon=1/(100R).$$
At a scale $K=K_i$ put
$$g=\epsilon/(16(K+1)),\qquad \eta=1/(10^8R^5(K+1)^2),\qquad K_{i+1}=K+\lceil 16R^2/\eta\rceil.$$
Use scales $i=0,\ldots,r$. At each scale consider the $K+1$ thresholds $\tau=\epsilon+8jg$ for $0\le j\le K$.

For a reference form $VJV^{\mathsf T}$ on $I$ the score of a row $i$ at a coefficient $x$ is the weight of indices $j\in I$ with $A_{ij}\ne xJv_j^{\mathsf T}$. A threshold below $1/2$ admits at most one coefficient, since two distinct predictions differ on weight at least one. Existence and recovery at any threshold through $2\epsilon$ take polynomial time. Remove zero weights, then repeatedly take a minimal inconsistent set of at most $s+1$ equations and subtract its minimum remaining weight from each member, dropping exhausted equations. At consistency solve what remains. Each subtraction amount is charged at least once to any fixed solution's original error weight, with no overcharge because the weights decrease. Thus total exhausted original weight is at most $(s+1)$ times the optimum. If some coefficient meets the threshold, the returned coefficient differs from it on weight at most $(s+2)2\epsilon<1$, hence equals it. Test its score exactly.

At a specified scale, threshold and rank $s\le r$, a certificate is a form $P=VJV^{\mathsf T}$ on $S$, extended by zero elsewhere, satisfying the following conditions.

- At most $K$ sites are absent. The rank is $s$ and the maximum intrinsic weight is at most $\eta$.
- Each included site has score at most $\tau-g$ at its own vector. No omitted site has any coefficient with score at most $\tau+g$ against this form.
- On each unordered off-diagonal disagreement of $A$ and $P$ within $S$ require
$$z_i+z_j+f_{ij}+f_{ji}\ge1,\qquad \sum_i z_i\le K,\qquad \sum_j f_{ij}\le d.$$
Here the last two constraints are global and per site respectively, with nonnegative variables. Feasibility is a polynomial rational linear program.

All conditions depend only on the labeled input and proposed output up to simultaneous renaming. No basis or linear-program witness belongs to the output.

## 3. Agreement and recovery of a certificate

Fix one explanation. Every certificate agrees with $L$ on a principal set inside $S$ missing at most $7K$ sites overall. First exclude absent sites, corruptions and all sites with $z_i\ge1/4$, costing at most $5K+p$. On the rest every induced subset $X$ has at most $2d|X|$ unordered off-diagonal disagreements with $A$ by summing the fractional constraints, hence at most $3d|X|$ between $L$ and $P$.

Take a maximal collection of disjoint nonzero positions of $P-L$ there, allowing loops, with disjointness on endpoint sets. If there are $m$ positions, orient each once and use their first endpoints as rows and second as columns. The resulting square has nonzero diagonal and rank at most $2r$. Join two position indices when either cross entry differs from zero. There are at most $6dm$ edges because there are at most $2m$ sites. An independent set has size at least $m/(12d+1)$ by the random-order bound, yet at most $2r$ by diagonal rank. Removing all endpoints therefore costs at most $4r(12d+1)$. Maximality leaves agreement. The scale covers the claimed total.

Run [polynomial recovery](../PolynomialSiteRecovery/README.md) once, obtaining a possibly noncanonical matrix $M$ agreeing with this same $L$ off at most $K_0$ indices by the explicit constants in that proof. Thus any certificate and $M$ agree off at most $8K$ indices, counting omissions. To search for one at rank $s$, remove from $M$ all indices in the rows and columns of any nonsingular minor of order $s+1$, repeatedly until the remaining principal matrix has rank at most $s$. Each step must hit the preceding exception set, so if a certificate exists the total loss is at most $16RK$. Reject a larger loss. Denote the remaining matrix by $M'$ on $I$.

If a certificate exists, $M'$ agrees with it on a common set $G$ missing at most $24RK$ sites. This restriction still spans for the certificate since $24RK\eta<1$. Hence $M'$ has rank exactly $s$. Align its coordinates with those of the certificate on $G$. Every nonzero functional has at least $1/\eta-24RK\ge1/(2\eta)$ nonzeros there. By the last-jump estimate the maximum weight for $M'$ is at most $2R\eta$.

Scores at any fixed coefficient computed using $M'$ and the certificate differ by at most
$$2(24RK)(1+2R)\eta<g.$$
Indeed, compare each to the common restriction on $G$ using the total absolute change of weights under a rank-preserving deletion. This works for every observed row, even outside $G$.

Consequently the certificate is recovered by fitting every site against $M'$ at threshold $\tau$, retaining precisely the successful sites and pairing their coefficients by the middle matrix of $M'$. Check all original certificate conditions on that answer. If the rank test fails or verification fails there was no certificate. For fixed $K,\tau,s$ the result is unique whenever it exists, independently of the preliminary repair and minor choices.

## 4. Existence of a gap

Start with $I$ the uncorrupted sites and the true principal form. Maintain at scale $K$ at most $K/4$ omissions. If the largest weight exceeds $\eta/(4R)$, remove the support of a nonzero functional of size at most $4R^2/\eta$ by the last-jump estimate. The principal rank drops, because the vectors left no longer span. Pass to the next scale. This is an existence argument and uses no knowledge in the algorithm. There are at most $r$ such drops. We reach a scale where the true restriction on $I$ has maximum weight at most $\eta/(4R)$.

Orient its off-diagonal errors by a degeneracy order with outdegree at most $d$. At each site of $I$ the score of its own true vector is at most $(d+1)\eta/(4R)$ plus the sum of the weights of the sources of incoming errors. The latter sums total at most $dr$. Since the first term is at most $\epsilon/4$, all but at most $4dr/\epsilon$ sites have true score at most $\epsilon/2$. Let $H$ consist of these low-score true sites. It misses at most $K/2$ sites in the entire input by the constants.

Relative to this reference on $I$, consider the minimum score of each site in the whole input. A minimum exists as there are finitely many possible disagreement sets. Sites of $H$ cannot meet any interval $[\tau-3g,\tau+3g]$. These intervals are disjoint, so one of the $K+1$ thresholds avoids every minimum by more than $3g$. At that threshold retain the sites of minimum score below $\tau$, with their unique fitting vectors. This gives $S$ containing $H$, with the true vectors on $H$. Use the same middle matrix as on $I$.

The set $H$ still spans. In positive rank, every nonzero functional has at least $4R/\eta-K\ge2R/\eta$ nonzeros on $H$. Hence the new maximum weight on $S$ is at most $\eta$ by the last-jump estimate. In rank zero the same bound is immediate. Scores change by at most $2K(\eta+\eta/(4R))<g$ through comparison with $H$. This proves both score requirements, including exclusion of every alternative coefficient on the omitted sites. The fractional constraint holds by taking $z_i=1$ on $S\setminus H$ and zero elsewhere and using the orientation on $H$ for $f$. Thus a certificate exists.

Search in fixed order of scale, threshold and rank. If the current scale reaches $n$, one may instead stop with the empty set and zero form, since the deletion bound then covers the whole input. Earlier decisions are invariant by uniqueness. Otherwise every loop has polynomial length, and the next scale can be capped at $n$ before any further iteration. The test of the first available certificate is intrinsic. Its principal agreement was proved in Section 3, completing the theorem. $\square$
