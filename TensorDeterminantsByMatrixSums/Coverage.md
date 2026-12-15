# Certifying the determinant set from an incomplete family

Fix $k=\mathbb F_q$ and a tensor pair. Work with genuine comparisons, optionally subject to additional fixed isomorphism data. Put $m=q-1$. For $m=1$ ordinary comparison suffices. Let $D$ denote the joint determinant map. The following sufficient condition allows the computation on [unions and sums](Sums.md) to omit comparisons, even when its descriptions have unequal multiplicities.

**Theorem.** Let $U$ be an upper bound on the number of comparisons. Suppose a sound nonempty circuit of paired maps has $M$ derivations and there are $C$ ordered pairs of derivations producing the same output. Write $dH$ for the computed determinant hull and $P$ for the ambient determinant group $(k^\times)^3$, or any known subgroup with the actual determinant set contained in $dP$. Take $\ell$ to be the smallest prime dividing $|P|/|H|$. If $H=P$ accept the hull directly. Otherwise the test
$$
\ell M^2 > U C
$$
certifies that the computed hull is the **entire** determinant set. One may use a lower bound on $M$ and an upper bound on $C$. Even if only the determinant triples are of interest, equality in the definition of $C$ compares the full maps.

**Proof.** Let $S$ be the set of distinct outputs. If $m_s$ counts derivations of $s$, then
$$
 M^2=\left(\sum_s m_s\right)^2\le |S|\sum_s m_s^2=|S|C .
$$
The full determinant set has the form $dK$ with $H\le K\le P$ by soundness and the coset property. Every determinant fiber has the same size, since composition by a source automorphism translates any one to any other. If $K$ strictly contains $H$, its index over $H$ is at least $\ell$. At most $U/\ell$ comparisons can then map into $dH$, contradicting the hypothesis. Products of relative comparisons as in [Theorem 1](Sums.md) still give witnesses. The argument works for the projected problem too if $U$ counts distinct projected comparisons and $C$ tests equality of those projections.

Strictness matters. Over $\mathbb F_3$ the zero tensor on three lines has eight comparisons with eight distinct determinant triples. The four comparisons whose first determinant is one have $M=C=4$ if represented once each, giving equality with $U=8$.

## Obtaining the bounds

The test has several deterministic implementations.

* For an unambiguous description $C=M$. With multiplicity bounded by $b$ one has $C\le bM$. For a finite-domain presentation with assignments as derivations, take two copies and add equations equating their map entries. Count its solutions by summing over alternatives and multiplying over independent choices. For affine entries and quadratic equations, [the cut construction](Cuts.md) suffices when applied to this doubled system. Each solution gives a unique state on every edge, so counting sums and products counts parameter assignments exactly. Costs depend on both widths.
* For $U$ use the order of the source group, or an upper bound. Pin basis vectors on all modes successively in the source self-comparison, always choosing the identity image. The group order is the product of the successive orbit sizes, since the final stabilizer is trivial. At each step take the affine superset of the orbit computed by the truncated equations in [Section 6 of the flag argument](Flags.md), in the relevant mode. Multiply its size bounds. One can intersect with any additional necessary conditions on the image and count the resulting candidates. A finite-domain count with auxiliary choices upper bounds the number of images as long as each actual image has at least one choice. For a projection stop after pinning the projected modes. The final stabilizer is then the kernel, so the same product bounds the projected order.
* A useful tighter version fixes one entire mode by the basis chain. Count the remaining group exactly using the algebra $R$ of [Section 4 of the flag argument](Flags.md). For radical $I$ and factors $\operatorname{Mat}_{t_j}(E_j)$ the multiplier is
$$
 q^{\dim_k I}\prod_j\prod_{a=0}^{t_j-1}(|E_j|^{t_j}-|E_j|^a).
$$
Indeed each quotient unit has $|I|$ lifts, all units, and the other factors count ordered bases. Exact counts are of polynomial bit length for polynomially many finite-domain variables over a fixed field.

For example let the two tensors both be the zero tensor on positive dimensions. Restrict one matrix to its open triangular cell of matrices with all leading principal minors nonzero. By unique lower unitriangular, invertible diagonal and upper unitriangular factorization this cell in dimension two has size $q^2(q-1)^2$. Its fraction of $\mathrm{GL}_2(k)$ is $q/(q+1)$. In dimension two the cell can simply be listed. To allow the other dimensions to grow without listing their matrices, apply the projected test on this two-dimensional mode. It certifies its full determinant set. For this example the other determinants are independent. In general a projection alone would not determine their correlation.

## A version for many stages

At a stage of a stabilizer chain fix a feasible next value at the target by ordinary TI. Relative to any one lift, the further choices constitute the next source subgroup. Suppose that for the **self** problem we can cover a fraction greater than $1/\ell$ of the possible next values by a list of feasible values, where $\ell$ is the smallest prime divisor of $m$. Then **one arbitrary lift of each listed value** suffices together with the child determinant image. Indeed the full fibers over values have equal cardinality by orbit-stabilizer and each fiber's determinant set is one translate of the child image. The union of the represented fibers has fraction greater than $1/\ell$, so its determinant hull is the full image by the preceding proof.

This last observation allows deterministic partial enumeration. It even permits omission of the most expensive branches when the count proves enough branches have been covered. Feasibility of a base cross-comparison is a separate requirement. There is no claim of a uniform density bound.

