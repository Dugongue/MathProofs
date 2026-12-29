# Integral incidence charts for restrictions, products and heights

We give the exact coordinate interface between tensor comparison, the arithmetic two-error test, and planes. The chart is essential. It also separates a local-global obstruction in the earlier integer work from the asymptotic comparison problem.

## 1. A fixed cubic for the space of witnesses

Fix finitely many legs $i$, and source and target free modules on each leg. Write $E_i$ for the matrix module of local maps. In
$$
          W=\bigotimes_i (\mathbb Z\oplus E_i)
$$
take the Segre scheme with coordinates $w$, pivot $w_\varnothing$, and homogeneous quadratic equations $q_j(w)$ given by single-index exchanges. On the chart $w_\varnothing=1$ these say exactly
$$
                       w=\bigotimes_i(1,M_i).
$$
Indeed the exchanges peel one matrix entry at a time off each coordinate, leaving its product of single entries. This works over every ring. The Segre equations also suffice on the other projective charts by changing the pivot in each factor.

For a selected column $w$ of coordinates take another $z$ of equal length. Take columns $A,B$ of equal sufficiently large length, distinct $a_j$ in $A$ and mixed monomials $m_l=A_{u_l}A_{v_l}$ on disjoint fresh pairs for all $z_l$. Use the integral equation
$$
 F=\sum_i(A_i^2B_i-B_i^2 A_i)+\sum_l(w_l^2z_l-z_l^2w_l)
                  +\sum_l m_l z_l+\sum_j a_j q_j(w).
$$
It is smooth modulo two. The $B$ derivatives first kill $A$, then the $z$ derivatives give $w=0$, the $w$ derivatives give $z=0$ and the $A$ derivatives give $B=0$. Properness of the relative singular locus gives smoothness over $\mathbb Q$. Pad for the Fano range. Color $w$ blue, $z$ red, $a_j$ red and both factors of $m_l$ blue, with paired coordinates opposite. Both mixed bidegrees occur, and the two complementary planes give a rational parametrization by the residual point of a general secant. This proves rationality over $\mathbb Q$ and $\mathbb F_2$. No smoothness at all other primes is required.

Mark the $A$ plane. On extension by one direction, the coefficient linear in that direction forces its $B,z$ entries to vanish, against independent pure and mixed monomials in $A$. Modulo the marked plane the direction now consists of $w$. The quadratic coefficient gives the $q_j(w)$ separately. This identifies the whole extension scheme with the Segre over $\mathbb Z$, with no restriction on test rings. On the unit chart the Plücker coordinates of the extending plane are just $w$ up to signs and zero entries, by wedging with the standard basis of the marked plane. Thus all chart coordinates are genuine ratios of Plücker coordinates. There is no Veronese exponent to divide out in this construction.

## 2. An exact monoidal category of incidence witnesses

Fix the number of legs. Objects are tensors in based free modules. A morphism from $T$ to $S$ is a tuple of local maps with $(\bigotimes M_i)T=S$. There is a fixed linear contraction $C_T$ on $W$ using the block in which every factor is a matrix, giving this output. Thus the entire morphism scheme over a ring with these tensors is the chart of the corresponding plane incidence cut by
$$
                           C_T(w)=w_\varnothing S .
$$
This holds scheme-theoretically, including on base change to rings with nilpotents. Within equal formats the invertible locus uses the single-entry blocks to test each determinant.

Composition has an ambient bilinear formula. Regroup two witness tensors legwise, then apply
$$
            ((b,N),(a,M))\longmapsto (ba,NM)
$$
on each pair by linearization. For the tensor product use $(ba,N\otimes M)$ instead, with the fixed regrouping of bases. Thus the two operations extend to separately linear maps on the Plücker-coordinate modules. On the charts they preserve the unit pivot, give the ordinary composition and grouped product, and satisfy interchange, symmetry and unit laws, since the single-entry projections recover the local matrices over every test ring. They yield an isomorphism of the tensor restriction category with this category of **marked open incidences and specified operations**. It does not identify arbitrary maps of cubic hypersurfaces with tensor maps.

For each power and copy budget use the source $\langle J\rangle\otimes T^{\otimes n}$, where $\langle J\rangle$ is the diagonal copy tensor, and target format of $S^{\otimes n}$. All local maps on the grouped powers occur. Taking only products of one-copy maps would lose this property.

## 3. Arithmetic costs

At any non-Archimedean place with the coordinate sup norm, or an Archimedean place with sup or Euclidean norm, write $\mathcal P$ for the Plücker vector in unit-pivot coordinates. Then
$$
                  \|\mathcal P\|_v=\prod_i\|(1,M_i)\|_v.
$$
For the Euclidean norm this is multiplication of sums of squares, and for the sup norm it follows by choosing maximizing coordinates independently. Thus logarithmic heights for the indicated metrics add exactly, including the weighted sum over places of a number field. At a dyadic rational point the two quantities
$$
    \log_2\|\mathcal P\|_\infty,\qquad \log_2\|\mathcal P\|_2
$$
using sup norms at the real and 2-adic places are the sums of the individual nonnegative log-size and log-denominator budgets. For fixed leg count these are $O(n)$ exactly when each local entry has dyadic height $O(n)$ in [Eto, Definition 4.1](https://arxiv.org/pdf/2612.39031#page=20). Integrality away from two is likewise read off exactly.

The residual vector $w_\varnothing S^{\otimes n}-C_{\langle J\rangle\otimes T^{\otimes n}}(w)$ on the normalized chart is tested entrywise for membership in $2^{cn}\mathbb Z+[-2^{-cn},2^{-cn}]$. Thus the entire quantifier pattern and linear height rate of two-error comparison carry over with no rescaling of the precision. The real and congruence tests are added arithmetic conditions. They do not follow from the projective incidence alone. In particular [the star rate theorem](Stars.md) gives an exact comparison criterion for these chart sequences.

## 4. Local tests can all succeed on an undecidable family

As input take the earlier [partial-restriction theorem](../TensorPowersAndArithmeticUniversality/Powers.md), in its written mathematical form. Its assertion for a fixed nonsimple integral multilinear tensor and any fixed grouped power at least two gives a fixed array format, a fixed pattern of observed coordinates and a single variable prescribed value $cn$. Feasibility is computably enumerable complete even with rational, real and compatible profinite solutions. The one-copy version requires a mode rank at least three. The following is a transfer of that result.

For each such choice there is **one smooth rational Fano cubic over the rationals**, with an integral model smooth at two, one marked plane and one Plücker chart, such that integral enlargement with fixed linear observations and one prescribed varying value is computably enumerable complete. All instances in the reduction have solutions in the same chart over $\mathbb Q,\mathbb R$ and every $\mathbb Z_p$, including a compatible family of congruence solutions. Indeed use Section 1 with the fixed local lists as matrices and retain only the indicated rows of $C_T(w)$ in Section 2. Over integers the pivot must be a unit and the normalization is unique. The two directions are inverse on integral solutions as well as on every local solution.

There is no computable uniform upper bound in the input on the minimum log-size of such normalized integral Plücker vectors on the positive instances. Any such bound permits a finite decision by searching the bounded coordinate box, contradicting completeness. This concerns partial observations and an integral unit chart, separate from decision of full tensor isomorphism or the two-error preorder. No conjecture on rational Diophantine equations is needed for this implication.

## 5. Additional copies of the same witness scheme

For a finite list of morphism problems over a prime field, use a common matrix format by adding zero padding with equations setting unused coordinates to zero. The homogeneous Segre relations and the linear contraction conditions define projective schemes. Linear equations may be replaced by all products with a coordinate without changing the ideal sheaf on projective space. They therefore fit the simultaneous list construction of [the varying-scheme theorem](Varying.md), which gives actual extension schemes on one smooth host for this finite list. The pivot and the linear or bilinear operations remain specified data. Each resulting projective scheme also has the independent [rank-three transport interpretation](Shtukas.md), with all its finite-extension counts on one Frobenius sequence. In particular the count of the affine witness chart is the difference between the counts of the projective incidence and of its pivot-zero subscheme, each realized by a fixed one-leg object.
