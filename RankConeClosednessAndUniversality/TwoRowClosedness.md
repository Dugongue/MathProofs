# Two-row closedness for a fixed characteristic-zero rank cone is Σ₃⁰-complete

Write $\mathcal R_n(K)$ for the closed conic hull of the vectors
$r(S)=\dim\sum_{i\in S}U_i$ of finite-dimensional subspace arrangements over $K$, indexed by nonempty subsets of $[n]$. Take the image **after** closing the source.

**Theorem.** There is a fixed $n$ such that, for every field $K$ of characteristic zero, closedness of the image of $\mathcal R_n(K)$ under a two-row integer matrix is $\Sigma^0_3$-complete under computable many-one reductions. The first row may be fixed and the second given by fixed integer polynomials of degree at most two in a single natural number. The same holds for the closed cone of idempotent packing ranks including ambient dimension of one fixed 2-degenerate graph of maximum degree 27, which may be chosen to have arbitrarily large prescribed girth.

This addresses the two-row question of [Chen, *Universal linear images of entropy and rank cones*, Theorem 6](https://arxiv.org/pdf/2612.24922#page=16) on the characteristic-zero rank side. We do not claim the lower bound for the entropy cone or in positive characteristic.

Fix an acceptable enumeration $W_i$ of the computably enumerable sets, starting at zero. The reduction is from $\mathrm{COF}=\{i : \mathbb N\setminus W_i\text{ is finite}\}$, using its standard completeness (Soare, *Recursively Enumerable Sets and Degrees*). For parameter $e$ the image will contain the downward vertical ray, lie in $X\ge0,\ Y\le X$, and have slopes approaching one. It will contain $(1,1)$ exactly for $e\in\mathrm{COF}$.

We run a stream of table tests with a common chosen mass. A second, smaller space can pay for a failed test, with relative size tending to zero. Any finite set of failures can be covered by choosing a sufficiently small positive mass. Infinitely many failures preclude every positive mass at the optimal slope. A second stream gives a quadratic selector for the row of the enumeration.

## 1. Upper bound

Both source cones have computably enumerable dense lists of rational points. Finite polynomial conditions on matrices with specified ranks realized in characteristic zero have a solution over a number field by the weak Nullstellensatz. Restriction of scalars multiplies all dimensions and ranks by the same factor. Enumerate rational conic combinations of rational witnesses. This argument also makes the cones identical over all fields of characteristic zero.

For a two-row map $L$ and dense list $w_j$ put $u_j=Lw_j/\|Lw_j\|_\infty$ when the denominator is nonzero. Closedness is equivalent to
$$
 \exists M\in\mathbb N\ \forall j,k\ge1\ \exists l\quad
 \|w_l\|_\infty\le M,\qquad\|Lw_l-u_j\|_\infty<1/k,
$$
ignoring zero images and numbering the list from one. Indeed every closed planar convex cone is polyhedral. Choose lifts of finitely many generators. Every unit direction is a nonnegative combination of a linearly independent subset of these generators, with uniformly bounded coefficients by finiteness. This gives bounded lifts, permitting slack for approximation. Conversely compactness in the bounded part of the source supplies lifts for all limiting directions. This proves the $\Sigma^0_3$ upper bound, also for Chen's entropy cone by his dense-list result.

## 2. A fixed system of matrix equations

We work with complex matrices of arbitrary order $N$. The defect $\delta$ is the maximum of the unnormalized ranks of the equation residuals. The system has finitely many noncommuting variables and integer coefficients. The reduction parameter $e$ never enters this system.

Use [Grenfell, *A finite graph with a noncomputable fractional Haemers bound*, Proposition 2 and §§3–4](https://hexagonmath.org/pdf/2701.00550v1#page=6), hereafter G. We use the multiplication-table gap in Proposition 2 with a fixed choice of its external repetition parameter, as in the [scope clarification](https://github.com/macklpgr/fractional-haemers/tree/v1.0.1). In particular a table for membership $n\in W_i$ is always produced. A positive instance has an exact invertible complex solution and a negative instance has G's uniform normalized rank gap with the two prescribed labels. The result below is conditional on these preprint inputs, including the input from [Fu, Yu, Zhang and Zhao](https://arxiv.org/abs/2612.47621) used by G. An unspecified fixed sufficient integer does not impair existence of a many-one reduction.

Use (11)–(14) of G with the following changes.

* Add a ninth counter for $i$ to (11)–(12), with all the same commutation requirements. The four grid shifts keep $i$ fixed, as do all cell variables. In addresses write the other eight coordinates as $(x_j,y_j)_{0\le j\le3}$. The base of level $h$ has $(x_0,y_0)=(h,0)$ and $(x_j,y_j)=(0,h)$ for $1\le j\le3$. Denote the joint eigenspace at this address and index $i$ by $D_{i,h}$.
* Give the local program the static mark $x_1=i$ by the affine zero test of (11) in its initial symbols. A head finds the mark on the first axis, records its distance, and then prints the successive tables for $(i,n)$, $n=0,1,\ldots$, as in G §3.1. The mark is read only by the head. Each table has one distinct output tick with the signal at the origin. Through time $h$ the box of side $h+1$ gives the correct history, including when the head has not reached the mark, since no action travels faster than one cell per step. No common timing across indices is necessary.

For each address $a\in\mathbb N^9$ its joint eigenspace $V_a$ has dimension $2^{-9-\sum a_j}N+O(\delta)$ with an absolute constant, by the proof of G Lemma 6. Indeed adjoining a zero coordinate halves the dimension up to a bounded multiple of the defect, using at most nine commuting kernel conditions. Stepping a coordinate up by one halves it again with a bounded additive error by the two inverse maps in (12), so these errors sum geometrically. In particular
$$
 \dim D_{i,h}=2^{-9-i}16^{-h}N+O(\delta).
$$

Write $O,E$ for the signal and selected table idempotent variable of G and put $A=I-O+EO$. At a tick $h$ for a negative table of index $i$,
$$
 \operatorname{rank}(A|_{D_{i,h}})\le C_{i,h}\delta . \tag{1}
$$
This is the fixed-level content of G Lemmas 7–8. The signal reads as identity and $EO$ has small rank. The new affine test costs at most $\delta$ on any joint eigenspace by (11). The extra counter adds a single commutator error per projected step or cell variable. Thus for fixed $i,h$ all substitutions in the finite grid proof still have bounded cost times $\delta$, and the table gap gives (1). We will **never sum** these constants. In G's finite models we may take $A$ equal to identity at every base except negative ticks by using the zero table corner on nonticks and exact solutions at positive ticks.

## 3. Relations between ranks at different cells

We detail the finite equations implementing all recurrences. A cell idempotent supported on bases commutes with all counters and equals itself multiplied on the right by the base mask. This mask is the product of G's equal-pair-sum mask $M$ and the zero tests on $y_0,x_1,x_2,x_3$. Support at $h=0$ uses instead the product of zero tests on all eight grid counters. All products have fixed order.

To require the rank of a block list $P$ at address $a$ to be at most the sum of ranks of a block list of targets $Q_j$ at addresses $f_j(a)$, impose
$$
 P=\sum_j B_j Q_j H_j,\qquad
 C_b H_j=H_j(f_j(C))_b .
$$
Here lists on the source side are block diagonals, target summands may be repeated, $B_j,H_j$ are fresh block matrices and counters act diagonally on block copies. The address maps used are integral affine injections. These are polynomial equations on fixed-size blocks, imposed entry by entry. In a comparison restricted to a subset of cells multiply the source $P$ on the right by the corresponding scalar test mask in block form. No other support of the fresh maps is required.

Indeed on the source eigenspace each $H_j$ lands in its target up to rank cost $O(\delta)$ by the nine kernel conditions. Project there along any complement. On an active cell the mask equals identity up to $O(\delta)$. Consequently the comparison holds up to $O(\delta)$, uniformly in the address. Conversely on diagonal counter models with cell-preserving $P,Q_j$, all valid comparisons are realized simultaneously by ordinary rank factorization through the indicated direct sum of targets. Choose $H_j$ cell by cell and $B_j$ back on each target cell. Injectivity for each $j$ prevents collisions. On inactive or discarded source cells take zero maps, with residual rank at most a fixed multiple of the discarded source dimensions. The address equations then still hold.

Use base-supported idempotents $X_*,Y_*$ and let $x_{i,h},y_{i,h}$ denote their restriction ranks on $D_{i,h}$, counting images in the ambient space. In the following displays relations mean imposed comparisons as just defined, and $i$ is held fixed.
$$
 \begin{aligned}
 x_{i,h}&=16x_{i,h+1},\\
 2y_{i,h}&\le x_{i,h}+y_{i,h+1},\\
 2y_{i,h}&\le \operatorname{rank}(A|_{D_{i,h}})+\dim D_{i,2h}+y_{i,h+1}.
 \end{aligned} \tag{2}
$$
To go up one level add one at $x_0,y_1,y_2,y_3$. For the reverse half of the equality start at the higher level and subtract that vector, masking the source to positive $x_0$ by the complement of its zero test. For the dimension use identity as target and double the eight grid coordinates. These instructions involve only fixed matrices of equations.

For actual assignments the first two comparisons, with uniform error, imply
$$
 x_{i,h}=16^{-h}x_{i,0}+O(\delta),\qquad
 y_{i,0}\le c x_{i,0}+O(\delta),\qquad c=16/31.
$$
Indeed divide the equality error by sixteen and iterate. Discount the second inequality by $2^{-h-1}$ and sum, using $y_{i,h}\le N$.

Consider limits of all these ranks divided by $N$ as $\delta/N\to0$, passing to a diagonal subsequence. Use the same lower-case symbols for the limits. If $y_{i,0}=c x_{i,0}$ then **every** second inequality is tight, since their nonnegative slacks have weighted sum zero. At any negative tick the third comparison and (1) therefore force
$$
 16^{-h}x_{i,0}\le 2^{-9-i}16^{-2h}.
$$
Thus equality with $x_{i,0}>0$ requires $W_i$ cofinite.

## 4. A quadratic selector

For a source supported at grid level zero, with ranks $b_i$ at $(i,0)$, add another similarly supported idempotent with ranks $u_i$ and impose
$$
 2u_i=b_i+u_{i+1}.
$$
Use §3 for the forward inequality. For the reverse comparison the two source terms must be brought to the **same** source address. To do this introduce a level-zero idempotent with ranks $v_i=u_{i+1}$ via two comparisons, translating just the ninth coordinate and using the positive-index mask for the downward comparison. Then compare the block diagonal of the original source and this new idempotent with two copies of the output at the same address. The same substitution may also be used for the forward comparison. All the needed $v_i$ fit since the next base is half as large in the finite models.

Read $u_0$ as a polynomial matrix rank by multiplying the output on the right by the product of the nine zero tests. This changes the reading by $O(\delta)$ compared with restriction to the joint kernel. Indeed the product acts there as identity up to this error, and lands there up to the same error by commuting each counter up to its own test and using (11). Similarly obtain the initial level-zero sources by multiplying $X_*,Y_*$ by the eight grid zero tests, imposing idempotence and commutation on those source variables linked by these product equations.

Iterate this operation three times starting from $x_{i,0}$, giving readouts $U_1,U_2,U_3$ at index zero. Apply it once to $y_{i,0}$, giving $V$. Put $\omega_i=2^{-i-1}$. Unrolling the uniform-error recurrence, the three kernels are $\omega_i$, $(i+1)\omega_i/2$ and $(i+1)(i+2)\omega_i/8$, with $O(\delta)$ errors since each averaging operator has norm one. Thus put
$$
 X=U_1,\qquad M_1=2U_2-U_1,\qquad M_2=8U_3-6U_2+U_1 .
$$
Up to $O(\delta)$ these are the moments of orders zero, one and two of $\omega_i x_{i,0}$, and $V$ is the average of $y_{i,0}$.

Let $D$ be the sum of the ranks of all residuals of the fixed system. Take an integer $B$ sufficiently large, fixed independently of $e$. Then
$$
 Y_e=c^{-1}V-M_2+2eM_1-e^2 X-B(1+e)^2D
 \ \le\ X-(1+e)^2D . \tag{3}
$$
Indeed before the penalty the expression is bounded above by $X-\sum_i\omega_i(i-e)^2 x_{i,0}+O((1+e)^2\delta)$ and $\delta\le D$. All readouts including $D$ are linear combinations of ranks of a fixed list of noncommutative polynomial matrices.

Take the closure of the set of these rank vectors normalized by $N$, including the size coordinate one. The set is bounded and its closure convex by direct sums. At $Y_e=X>0$, the normalized defect vanishes by (3). Pass to a subsequence as in §3. The limiting moment expressions are exact by summable domination. Thus $x_{i,0}=0$ off $i=e$ and $y_{e,0}=c x_{e,0}$ with $x_{e,0}>0$. By §3 this implies $e\in\mathrm{COF}$.

## 5. Finite witnesses for the limiting rays

Fix $e$. We describe models with only this index active in (2). Use G §5.2 on the nine-dimensional box $[0,L]^9$, cell dimensions
$$
 m_L 2^{9L-\sum a_j},\qquad N=m_L(2^{L+1}-1)^9 .
$$
Take $L>e$. Use the scalar counters, zero tests, doubling maps, shifts and actual computations of G with the indicated static mark. Work on all complete grids $h\le L$, including all indices through $L$, and use exact table assignments at positive ticks. At every other complete level take the zero corner. As there, only upper cutoff slices and incomplete grids can contribute defects to these equations. Their relative sizes vanish by the geometric tails (the ninth coordinate adds an independent geometric factor). The number $m_L$ can be any sufficiently divisible integer, including simultaneous divisibility for all finite table solutions used.

Choose a positive rational $a\le1$ and an output horizon $H$. On bases of index $e$ take $x_{e,h}$ equal to $a$ times the base dimension for $0\le h\le L$. Require $a\le16^{-h}$ for each negative tick $h\le H$. Take $y_{e,h}=0$ for $h>H$ and use
$$
 2y_{e,h}=x_{e,h}+y_{e,h+1}\quad(0\le h\le H).
$$
If $W_e$ is cofinite, choose $a$ once using all finitely many negative ticks and take $H=\lfloor L/2\rfloor$. Otherwise choose any fixed $H$ and suitable $a$ for that horizon, then let $L$ tend to infinity with $L\ge 2H$. These ranks fit by the geometric bound and are integral by increasing $m_L$. At negative ticks through $H$ the doubled cell has dimension $16^{-h}$ times the base and supplies the required space. Elsewhere through $H$ the available matrix is identity on the base. Thus (2) is valid except for the forward $x$ comparison at the upper cutoff, of vanishing relative cost. Use zero ranks on every other index.

Implement all outer recurrences backwards with zero terminal data. Their ranks fit since the next base is half as large and the current source fits. Use coordinate projections throughout, increasing divisibility again. The rank comparisons lift by §3. All new equations have vanishing relative error, including any missing upper boundary terms. For fixed $a$ the limiting normalized $X$ is $\omega_e a\,2^{-9-e}>0$. In that limit the slope $Y_e/X$ is
$$
 c^{-1}\sum_{h=0}^H 2^{-h-1}16^{-h}
$$
with the infinite sum for growing horizons. Hence the slope one occurs in the cofinite case, and in all cases slopes approach one. For the latter assertion $a$ may tend to zero **between** limiting profiles.

## 6. Removing the equations and the face

Apply [A graph normal form for noncommutative rank optimization, Theorem 1 and §4a](RankBodies.md) to the fixed list with denominator $N$. Write $J$ for its sparse graph, $q$ for the maximum normalized rank sum, $T$ for the scaled coordinate selection. For the closed cone of packing vectors $(d,p)$, with ambient dimension $d$ and unnormalized ranks $p$, put $g=qd-\sum_v p_v$. On $g=0$ the values $Tp$ give precisely the closed normalized profiles of §4 scaled by $d$. For $g>0$ they are within $C g$ in maximum norm of such a vector, by the quantitative bound and compactness. This applies to the entire cone by homogeneity, since normalized profiles are closed under rational convex combinations.

Now use as outputs
$$
 X(Tp),\qquad Y_e(Tp)-B'(1+e)^2g ,
$$
where $B'$ is a fixed integer large enough. The first coordinate is nonnegative since it selects a rank. By (3) and the bound on $Tp$ the second is at most the first minus $(1+e)^2g$, since the coefficient norm of $Y_e-X$ grows at most quadratically. Equality at positive first coordinate therefore occurs exactly as in §4. Taking all idempotents zero in positive dimension gives the negative vertical ray. By §5 and conic scaling the image contains every $(1,t)$ with $t<1$, and contains $(1,1)$ exactly for $e\in\mathrm{COF}$. This proves the graph assertion.

Finally the entire closed packing cone is a fixed integer linear image of a closed subspace rank cone. Use one subspace per vertex and one extra ambient subspace. Read $d$ as the rank of the full list and
$$
 p_v=r(N_v\cup\{v\})-r(N_v)
$$
where $N_v$ is the neighborhood and $r(\varnothing)=0$. For actual subspaces take in each vertex space a complement of its intersection with the sum of its neighbors. Project onto the complement with kernel containing the neighbor sum, in the total span. This realizes every readout as a packing. Conversely take the images of a packing with the extra subspace the entire ambient space. Passing to the closed cones preserves equality since on the normalized section $d=1$ the source is compact and the zero section contains only zero. Composing the rows and clearing fixed denominators gives the theorem. $\square$

*Status.* Informal proof using the cited preprints. The table gap is used only at fixed levels after passing to a limit. The uniform linear error bound on the slope comes entirely from the finite comparisons and geometric recurrences.
