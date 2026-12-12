# Tensor comparison from a moving family with a small common centralizer

**Research draft.** Fix $k=\mathbb F_q$. Supply an explicit extension $E/k$ of polynomial degree, a tuple of $n$-square matrices $A_1,\ldots,A_r$ over $E$, and an affine space of target tuples
$$
         B_i(t)=B_{i0}+\sum_{j=1}^m t_j B_{ij},
                 \qquad t\in E^m,\quad 1\le i\le r .
$$
Require the $m$ tuple directions $(B_{ij})_{i=1}^r$ to be independent. Redundant directions can always be removed. Let
$$
      c=\dim_E\{Z\in M_n(E): Z A_i=A_i Z\ \text{for every }i\}.
$$
All input size bounds are fixed polynomials in $n$. For two ordinary tensor pencils $T,S:k^n\to M_n(k)$ list all invertible ground triples satisfying
$$
      P T(x)=S(fx)Q,\qquad (f A_i f^{-1})_{i=1}^r=(B_i(t))_{i=1}^r
                             \text{ for some }t.
      \tag{1}
$$

**Theorem.** Write $s=m+c$. The possible ground matrices $f$ satisfying the second requirement in (1) can be listed exactly on **every input** within either of the following bounds.

| Bit time | Working space |
| --- | --- |
| $n^{O_q(s)}$ | $n^{O_q(s)}$ |
| $n^{O_q(s^2\log n)}$ | $\operatorname{poly}_q(n)$ |

For the full comparison these bounds hold in mean time for a uniform tensor $T$, with the maximum over presentations, admissible constraints of the specified sizes and targets inside the expectation. The comparison algorithm is exact on all inputs. In particular bounded $m,c$ give polynomial mean time and polynomial working space. No assumption is made about the eigenvalue multiplicities of the $A_i$.

If $f$ must carry a supplied $b$-dimensional space of matrices onto a target space of the same dimension by conjugation, take bases and use $m=b^2$. The first bound is then $n^{O_q(b^2+c)}$. If the allowed basis transformations lie in an affine space of dimension $m<b^2$, use that smaller dimension. The equations force the induced basis transformation to be invertible. Any additional efficiently testable restrictions may be checked on the output.

## 1. Recovering a ground matrix

Vectorize $f$ into $N=n^2$ entries. Let $\mathcal L(t)$ be the $rN$ by $N$ matrix of the system
$$
                   f A_i-B_i(t) f=0 \qquad(1\le i\le r).
                   \tag{2}
$$
At every solution with invertible $f$ the rank is $a=N-c$, since multiplication on the left by $f$ identifies the common centralizer with the solution space of (2) at this parameter. We work over $E$, enlarging it for polynomial-size grids when needed by [the field construction in growing image spaces, §4](../TensorTraceExtensions/Growing.md). In that case the original affine-space membership is checked over $E$ before output. Extension preserves ranks.

Try each set $J$ of $a$ column positions, at most $N^c$ choices of complement. Put $M=\mathcal L(t)_{*,J}$ and $D(z)=\operatorname{diag}(z,z^2,\ldots,z^{rN})$. At a true solution some $M$ has independent columns. Then
$$
                        \det(M^{\mathsf T} D(z) M)
$$
is a nonzero polynomial of degree at most $arN$. Indeed by Cauchy–Binet the basis of rows selected greedily in index order contributes the square of a nonzero minor with uniquely least sum of indices. Each greedy index is no later than the corresponding index in any other basis. Try $arN+1$ distinct values of $z$. At least one makes the pivot determinant $\Delta$ nonzero. When $a=0$ use the empty determinant one.

Keep the $c$ entries $w$ of the vectorized matrix outside $J$ as variables. With the chosen $J,z$, define the entries on $J$ by
$$
             -\big(M^{\mathsf T}D(z)M\big)^{-1}
                   M^{\mathsf T}D(z)\mathcal L(t)_{*,\bar J}\,w .
             \tag{3}
$$
This is a rational parametrization in $s$ variables of a containing family for the solutions on that chart. Retain **all** equations (2), and impose the entrywise ground-field equations
$$
                             f_{\alpha\beta}^{\,q}=f_{\alpha\beta}.
                             \tag{4}
$$
After substitution of (3) clear denominators. All degrees are polynomial in $n$ since $q$ is fixed, and all values can be computed by determinants, adjugates and multiplication even at $\Delta=0$.

At a genuine point with $\Delta\ne0$, consider a variation killing these differentials. Clearing denominators at a zero with nonzero denominator preserves the common differential kernel. In (4) the first term has derivative zero, so $\dot f=0$. Thus $\dot w=0$. Equations (2) give
$$
                        \left(\sum_j\dot t_j B_{ij}\right)f=0
                                \qquad(1\le i\le r).
$$
Since $f$ is invertible, independence of the target tuple directions forces every $\dot t_j=0$. This gives full differential rank in all $s$ variables. In particular a square subsystem has this point as a simple zero. No assumption about the dimension of the solution set away from verified invertible ground matrices is needed.

Try all square subsystems, at most $n^{O_q(s)}$ choices. The [simple-root algorithm and polynomial-space version, §§2–5](../TensorTraceExtensions/Growing.md) give exactly the bounds in the theorem for a list containing every such point. Their estimates use only polynomial degree bounds, polynomially many coefficients in the input descriptions, and polynomial-cost evaluation of the cleared equations. In particular monomial coefficients may be obtained individually by interpolation, so no dense polynomial representation is needed for the second bound. The variable count here is at most polynomial in $n$, and thus the deformation and degree bounds there still have logarithmic size $O_q(s\log n)$.

For each candidate check $\Delta\ne0$, evaluate (3), and verify invertibility, field membership and the original tuple condition. Deduplicate by regenerating earlier candidates and retaining the first occurrence of each matrix. This at most squares the time within either bound. All outputs solve the ground problem and every required matrix was captured on some chart.

## 2. Exact tensor completion

Use the [fixed-map linear equations for tensor comparison, §1](../TensorFieldActions/Factor.md). We spell out the averaging so that the algorithm can also handle every atypical source. For each candidate $f$, solve the linear equations $P T(x)=S(fx)Q$ on ground basis labels. Put
$$
          \mathcal E(T)=\{(R,H):R T(x)=T(x)H\ \text{for every }x\}
$$
over the ground field. A single invertible solution identifies the entire linear solution space with $\mathcal E(T)$ by division. If dimensions differ, skip this $f$. Otherwise enumerate the linear solution space and keep exactly the invertible solutions. Each candidate costs at most $|\mathcal E(T)|\operatorname{poly}_q(n)$, using polynomial working space.

For completeness $\mathbb E|\mathcal E(T)|=q+q^{-\Omega_q(n^2)}$. For an $n$-square matrix let its defect be $n$ minus the largest geometric eigenspace dimension. At most $q^{1+2nd}$ matrices have defect $d$. When $d<n/2$ the eigenvalue with largest eigenspace is rational by Frobenius, and the difference from that scalar factors through dimension $d$. For larger $d$ the count is trivial. If a pair has maximum defect $d>0$, the equation $R X=XH$ has codimension at least $nd$ on one matrix. For example when $R$ has defect $d$, triangularize $H$ over the algebraic closure and solve column by column with at most $n-d$ free dimensions per column. Transpose in the other case. Summing over the pairs for $n$ independent matrix slices costs at most
$$
                     \sum_{d=1}^n(d+1)^2q^{2+4nd-n^2d}.
$$
Unequal scalar pairs require the zero tensor, and equal scalar pairs always contribute $q$. Finally $|\mathcal E(T)|$ is unchanged under all three ground basis changes. The candidate bound is uniform, so this proves the mean assertion with the stated maxima. $\square$

## 3. Propagating one matrix through intrinsic linear maps

Here is a way to keep the parameter count small when many matrices are available. Work in direct tensor coordinates. Suppose a finite collection of linear maps between the matrix spaces of the three modes has the covariance law
$$
             \Psi'(f_i C f_i^{-1})
                   =a_\Psi f_j\Psi(C)f_j^{-1}
                   \qquad(\Psi:i\to j)
$$
for every transporter $(f_1,f_2,f_3)$. The scalars are known after trying a polynomial list of global choices. The maps may include endomorphisms and all their arrows can be used repeatedly. In characteristic two the [partial contractions, §4](../TensorTraceExtensions/Orthogonal.md) give such maps between the modes with weight the determinant product. Their construction costs $2^n\operatorname{poly}_q(n)$ time in polynomial space.

Take a single matrix $A$ on a mode and an affine target family $B(t)$ of dimension $m$ containing its conjugate under each transporter in the selected branch. For example $A$ can be an eigenmatrix of an intrinsic operator on that mode's matrix space, with the target family the corresponding eigenspace, as in the eigenmatrix application. Starting from $(A,B(t))$, apply all paths by the rule
$$
                    (C,D(t))\longmapsto
                         (\Psi(C),\, a_\Psi^{-1}\Psi'(D(t))).
$$
The paired entries along every path must correspond by conjugation for the same $t$. All target matrices are affine in the original parameters. At each mode take the linear span of the pairs, representing each affine function by its constant matrix and its $m$ coefficient matrices. Closing the spans under all arrows by a basis queue takes polynomial time after the arrows are supplied. The total dimension is at most $3(m+2)n^2$. Linear dependence in this representation persists under every further arrow.

Choose a mode on which the source matrices obtained in this way have small common centralizer of dimension $c$. The projection onto source matrices of the span computed on that mode is precisely the span of the source path matrices, independently of the target arrows. Take a basis of pairs on that mode as the tuple in §1. The affine dimension of its target tuples is at most $m$, even when there are many more than $m$ matrices. Remove any dependent parameter directions and apply the theorem. Complete at this mode and verify the actual tensor equations and branch conditions, discarding repeated outputs. Dualizing the mode for label coordinates merely transposes the conjugated matrices and replaces the basis change by its inverse transpose.

Consequently $m+c$ controls this comparison, without a multiplicity condition on the initial matrix $A$. For unmarked comparison one needs necessary initial constraints covering every transporter. The probability that an intrinsic starting space with small $m$ and such a propagated centralizer exists remains open.

## 4. Nonlinear propagation, including a change of mode

Return to an initial affine target tuple with $m$ independent directions. Allow it to be transported to a tuple on **any** mode by a list of polynomial equivariant operations. This means that for each genuine transporter and the corresponding initial parameter $t$, the resulting source matrices and target values satisfy
$$
                          f_j C_i = D_i(t) f_j
                          \qquad(1\le i\le l)
                          \tag{5}
$$
on the selected mode $j$. Here $D_i(t)$ are matrices of polynomials of bounded polynomial degree, evaluable in polynomial time over the working field and its polynomial-degree extensions after the operations are supplied. The source matrices $C_i$ are fixed in the branch, and $l$ is polynomially bounded. We allow a polynomial list of choices for the weights in the operations, requiring that the true choices cover all transporters. For an action on the dual of a mode, transpose both matrices in the intertwining equations to use the corresponding direct map.

**Nonlinear propagation theorem.** Put $c=\dim_E\{Z:Z C_i=C_i Z\text{ for every }i\}$ on this selected mode. The full comparison has the two mean bounds in the theorem with $s=m+c$. It suffices that the initial tuple controls the parameters. The differential of the polynomial map $t\mapsto (D_i(t))_i$ may have a kernel, even the entire parameter space.

Use the full endomorphism test for the three orientations from [restricted comparison, §1](../TensorFieldActions/Factor.md). Require each endomorphism algebra of a fully specified label pencil to consist of matching scalar pairs. The simultaneous failure probability is $q^{-\Omega_q(n^2)}$ by §2 above and changing orientations. On failure use [the total fallback, §3](../TensorFieldActions/Factor.md), filtering by the initial constraints. Its scan has negligible mean when charged on this event, and its last stage already has negligible unconditional contribution.

Orient (1) with mode $j$ as the label map $f$ and transpose the matrices of (5) if the label coordinates are dual. Use §1 on (5) to express $f$ rationally in $t$ and $c$ free entries, retaining the full system and the entrywise equations $f^q=f$ where the power denotes Frobenius. At a genuine point some chart has nonzero denominator and the differential of these ground equations forces $\dot f=0$.

Now also use the linear system in the two remaining matrices $P,Q$ given by
$$
                               P T(x)=S(fx)Q
                               \qquad\text{on a ground basis of labels}.
                               \tag{6}
$$
At a genuine point it has a one-dimensional solution space by the full endomorphism test. Try each matrix entry as a normalization coordinate, setting that entry to one by a common scaling. This scaling does not change any conjugation conditions. For some choice the other $2n^2-1$ columns in the system matrix are independent, since the unique solution line has nonzero normalization coordinate. Apply the same weighted Gram pivot of §1 to those columns to express the remaining entries as rational functions of $f$. Clear initial denominators before forming this second pivot. Use a grid of more points than the degree of this new Gram determinant in its weight variable. The number of choices remains polynomial.

Retain the full system (6), the normalization, and the **original** affine tuple condition on the starting mode. In these coordinates the initial intertwiner is one of $f,P,Q$ or its inverse transpose. In the latter case one transposes the source and target matrices in the intertwining condition. Since the starting equations use conjugation, common scalar adjustments to the other two factors have no effect. The two successive rational substitutions have polynomial degrees. Every genuine point has nonzero denominators on some chart. Polynomial evaluation after clearing denominators uses adjugates and common-denominator multiplication. For operations supplied only by polynomial evaluation, homogenization at a zero denominator can also be evaluated by interpolation on a line in the homogenizing coordinate using more than the polynomial degree many nonzero values.

At a variation annihilating the differentials, $\dot f=0$ as above. Differentiating (6) puts $(\dot P,\dot Q)$ on the original solution line. Its normalization coordinate is zero, so both variations vanish. Hence the initial intertwiner has zero variation, up to the immaterial common scaling. The differential of the initial affine tuple equations now forces $\dot t=0$ by independence, regardless of the ranks of the propagated coefficient derivatives. This is exactly the missing implication if one tries to use (5) alone after changing modes.

Apply the square subsystem and simple-root procedure of §1 on the $m+c$ variables. For each candidate verify the ground tensor and initial constraints, allowing all nonzero common scalar multiples of the normalized remaining pair. Deduplicate as before. This proves the theorem. $\square$

### A supply of polynomial operations

Along with the arrows of §3 one may take matrix products, commutators and linear combinations within a mode. Identities are available at every mode. At each step retain only a basis of the **source** spans, keeping a circuit for the corresponding target polynomial with each retained matrix. Every retained pair still satisfies the required law on the true branch. Source dependence is preserved by conjugation at genuine parameter values, which is all that is needed. Closing under linear arrows costs at most $3n^2$ independent insertions. Between successive linear closures take the products of all pairs of retained matrices within each mode, again reducing source spans. After $a$ such product layers the target degrees are at most $2^a$ starting with affine inputs, and shared circuits have polynomial size for $a=O(\log n)$. These operations therefore fit the nonlinear theorem. The centralizer criterion can be tested by linear algebra on the reached source spans.
