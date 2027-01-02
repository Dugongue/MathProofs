# Sharp separation of border and Hilbert–Mumford subrank in order three

## Statement

Write $Q_F(T)$ for subrank over a field $F$. Regard an order-$d$ tensor as a multilinear form, and denote the diagonal form of size $r$ by $\Delta_r(x_1,\ldots,x_d)=\sum_{i=1}^r\prod_j x_{j,i}$. Subrank is the largest size of a diagonal obtainable by independent linear substitutions in the slots. Write $K=\overline F$, and use the following two geometric variants over $K$.

* For **border subrank** $B$ take the Zariski closure of the set of restrictions to the target format before testing for the diagonal.
* For **Hilbert–Mumford subrank** $H$ require a single algebraic one-parameter subgroup in the product of the general linear groups to have a limit equivalent to the diagonal, padded by zeros. Fixed changes of bases are allowed.

Thus $Q_F\le Q_K\le H\le B$. Indeed an exact diagonal restriction uses independent input vectors in each slot by flattening rank. Extend them to bases and give all extra vectors weight one and all selected vectors weight zero. In the other direction one may restrict a padded diagonal to the target format after taking the limit. Write $\oplus$ for direct sum in all slots.

**Theorem.** Fix $d\ge3$. For every sufficiently large $r$ there exists a single integral tensor $T$, with entries in $\{-1,0,1,2\}$, of format

$$
\underbrace{r\times\cdots\times r}_{d-2}\times 2r\times 2r
$$

which is concise and satisfies the following simultaneously over **every field** $F$ after base change, where $a=1/(d-1)$ and the constants depend only on $d$.

$$
\begin{aligned}
c_d r^a &\le Q_F(T)\le Q_K(T)\le H(T)\le C_d r^a,\\
B(T)&=r,\\
r&\le Q_F(T\oplus T)\le H(T\oplus T)\le r+H(T),\\
B(T\oplus T)&=2r.
\end{aligned}
$$

The border restriction is given over $F$ by a curve with error linear in the parameter. Independent fair binary choices for the two free arrays in (1) succeed in all characteristics simultaneously with probability tending to one. Concise means each one-slot flattening has full rank.

Consequently the question of [Biaggi, Chang, Draisma and Rupniewski, §7(3)](https://arxiv.org/pdf/2402.10674#page=13) admits unbounded separation in **every** order starting with three. The ratio $B/H$ grows as $r^{(d-2)/(d-1)}$ in this family. In order three the exponent two in a universal bound of $B$ by a power of $H$ is optimal. Also two copies of the *same* tensor have ordinary subrank of quadratic order in the single-copy Hilbert–Mumford subrank, over the original field. Section 6 gives the matching universal bounds.

The construction combines the coupled substitutions of [Border subrank can strictly exceed Hilbert–Mumford subrank](../TensorAndGraphInvariants/StrictBorder.md) with the cyclic count of [Leading terms for border subrank of ordinary tensors](../BorderSubrankAndGroupActions/OrdinaryBorder.md). The key issue in applying a dimension count is the dependence between two blocks that must cancel on the curve. A triangular change of the proposed diagonal frames exposes a large subframe on which the coefficients vary freely despite that dependence.

## 1. Coupled blocks

Put $E=F^r$, write $z$ for the first $d-2$ arguments in $E$, and let $A,L$ range independently over all $d$-linear forms on $E$. With $D=\Delta_r$ put

$$
T(z,(u,u'),(v,v'))=
D(z,u',v)+A(z,u',v')+L(z,u',v)-L(z,u,v').
\tag{1}
$$

Substitution of $(u,tu)$ and $(v,tv)$ gives $tD+t^2 A$. Absorb $t^{-1}$ in the first argument. Over $K$ this proves $B(T)\ge r$, and the same substitutions on two independent copies give $B(T\oplus T)\ge2r$. The reverse inequalities hold since the first flattening cannot increase rank under restriction or specialization.

For exact recovery from two copies, use $z$ in each. In the first copy use $(0,u),(v,0)$ and in the second $(u,0),(0,v)$. Their contributions $D+L$ and $-L$ add to $D$. This works in all characteristics. More generally (1) gives the same approximate and two-copy exact recovery for **any** prescribed $D$.

We will also use that $A$ itself is a restriction, by taking $(0,u),(0,v)$.

## 2. Weighted frames

For a tensor over $K$, the inequality $H\ge s$ is equivalent to the following condition. In each slot $j$ there are independent input vectors $b_{j,1},\ldots,b_{j,s}$ and integer weights $w_{j,i}$ with $\sum_j w_{j,i}=0$ for each $i$. On these vectors the tensor entries agree with $\Delta_s$ at every tuple $I=(i_1,\ldots,i_d)$ of weight

$$
w(I)=\sum_j w_{j,i_j}\le0.
\tag{2}
$$

Indeed a subgroup fixes its limit, as replacing $t$ by $ct$ for $c\ne0$ leaves the limit unchanged. For a limit equivalent to a padded diagonal of length $h\ge s$, flatten any two slots against the rest. The image on the two-slot side is spanned by the $h$ matched products of the independent linear forms in those slots, since $d\ge3$. The only rank-one lines in this image are the matched lines themselves by matrix rank. The subgroup preserves this finite set and hence fixes every member by connectedness. Each factor line is therefore invariant. Extend the factor forms to eigenbases, absorbing coefficients into the forms, and take dual input vectors. With the sign convention that entries scale by $t^{w(I)}$, all negative-weight entries vanish and the weight-zero entries equal the limit entries. Retain any $s$ matching labels. Conversely, given (2), extend the input frames to bases and give extra vectors weights sufficiently large that every tuple using one has positive weight. This proves the equivalence.

We can assume the weights in each slot are distinct. On the rational space of arrays with column sums zero, distinctness in any row excludes only proper hyperplanes. Make a small rational perturbation preserving strict signs of every tuple, then clear denominators. Previously tied off-diagonal entries already vanished.

**Elimination rule.** In any slot add to a vector any combination of vectors of strictly smaller weight in that slot. This preserves the conditions, since every new contribution to an entry of nonpositive weight comes from an entry of strictly negative weight. Thus for any linear projection of that slot, processing vectors in increasing order of weight allows us to leave an independent set of nonzero projections and set all other projections to zero. Independence of the original frame is preserved by these triangular operations.

One immediate consequence for arbitrary tensors $S,R$ of the same order is

$$
H(S\oplus R)\le H(S)+\min_j\dim R_j,
\tag{3}
$$

where $R_j$ denotes the $j$-th input space of $R$. Apply elimination to the projection onto a smallest slot of $R$. Discard the labels with nonzero projection in this slot from all frames. Every remaining evaluation comes entirely from $S$. Project all remaining vectors onto the slots of $S$. These projected frames are still independent. Indeed in any slot a nonzero relation would express a vector of greatest weight in the relation by cheaper ones. Evaluating at its matching diagonal would give zero instead of one. This proves (3) and the asserted upper bound on two copies.

## 3. Independent variation inside every proposed limit

Fix $q\le r$. If $H(T)\ge 2q-1$, use frames of length $2q-1$ and apply the elimination rule separately to the projections onto $u'$ and $v'$. At each label at least one of these projections must be nonzero, since otherwise (1) vanishes on the matching diagonal. Hence there is a common subset of $q$ labels on which either the $u'$ vectors are independent or the $v'$ vectors are independent. Retain this subset in all slots.

**Claim.** For any fixed frames of length $q$ with this property, variation of $(A,L)$ maps onto the entire space of entries on the frames.

The first $d-2$ frames are independent, so arbitrary variations of the two bilinear forms on the last two slots are available separately for each first tuple. Write $U,U',V,V'$ for the matrices of the last two frames in the indicated components. A matrix $M$ of coefficients annihilating all variations on the last two frames must satisfy

$$
U'M(V')^{\mathsf T}=0,\qquad
U'MV^{\mathsf T}-UM(V')^{\mathsf T}=0.
$$

If $U'$ has full column rank the first equality gives $M(V')^{\mathsf T}=0$ and the second gives $MV^{\mathsf T}=0$. The vertically stacked matrix of $V,V'$ has full column rank, so $M=0$. If $V'$ has full column rank the two equalities give $U'M=UM=0$, again forcing $M=0$. This proves the claim.

For weights with all column sums zero, the sum of the weights of the $d$ cyclic rotations of any tuple is zero. At least one rotation has nonpositive weight. As each rotation permutes the box $[q]^d$, at least

$$
M_0=\lceil q^d/d\rceil
$$

entries are prescribed by (2). There are only finitely many choices of the set of nonpositive entries. For each choice take just the first $M_0$ of these entries in lexicographic order.

The affine parameter space has dimension $N=2r^d$. The allowed frames form a nonempty open subset of affine space of dimension $p=(d+2)rq$, by independence and the disjunction on the two projections. Over each frame the $M_0$ prescriptions are independent affine equations in the parameters. The incidence space is irreducible of dimension $N+p-M_0$. Indeed on opens defined by nonzero maximal minors one can solve for $M_0$ parameters, leaving a product with an affine space, and these opens intersect whenever nonempty. Thus the closure of its projection to parameter space has dimension at most $N+p-M_0$.

Over an infinite field, taking $q=\lfloor(d(d+2)r)^a\rfloor+1$ gives $M_0>p$ and $q\le r$ for large $r$. Outside finitely many proper closed subsets we have $H(T)\le2(q-1)$. The $F$-points of affine space are dense even over $K$, so this supplies the desired upper bound over every infinite field.

## 4. Keeping the geometric obstruction in all characteristics

Simply counting frames over the ground field would miss limits available over extensions. We bound the degree of the projected exceptional loci over $K$.

**Degree estimate.** Suppose an incidence over a nonempty open subset of affine $p$-space of frames is given by $m$ equations affine-linear in $N$ parameters with coefficients of degree at most $d$ in the frames, of rank $m$ everywhere on that open. If $Y$ is the closure of its image in parameter space, then for any positive integer $k$ invertible in $K$,

$$
\deg Y\le (1+d/k)^m k^p.
\tag{4}
$$

Here degree is the degree of projective closure. To prove (4) let $b=\dim Y$ and $f=N+p-m-b$ be the general fiber dimension. Intersect $Y$ with $b$ general affine hyperplanes. This gives $\deg Y$ distinct points in the open over which fibers exist and have dimension $f$. Indeed the image is constructible and dense, and a general complementary linear section avoids the lower dimensional exceptional set and infinity, meeting the smooth locus transversely. In the frame space impose $f$ more general affine hyperplanes, which cut each of these finitely many nonempty fibers to a nonempty finite set. For this assertion take the closures of components of maximal dimension and avoid their boundaries in the general sections.

After affine parametrization of both linear sections there are $h=N-b=m-p+f$ parameter coordinates and $p-f$ frame coordinates left, in total $m$. The selected solutions are isolated even in the full affine system since the frame condition is open. Translate the parameter coordinates so none vanishes at any selected solution. Replace each such coordinate by the $k$-th power of a new variable. The map is finite and every selected point has $k^h$ distinct isolated lifts. The resulting $m$ polynomials have total degrees at most $k+d$. The affine Bézout inequality for isolated solutions yields

$$
(\deg Y) k^h\le(k+d)^m.
$$

This form of the inequality also follows by intersecting successively with the homogenized hypersurfaces and keeping only components of proper intersections, counting degrees with multiplicity. A component failing to drop dimension at any stage could only give a positive-dimensional component through a final point on it, by the dimension theorem. Since $h\ge m-p$, this proves (4).

For a grid with $l\ge2$ distinct choices in each coordinate, an irreducible affine variety of dimension $b$ and degree $\delta$ over $K$ has at most $\delta l^b$ points on the grid. For $b>0$ slice by a nonconstant coordinate taking each of the $l$ values. Each nonempty slice has dimension $b-1$ with sum of component degrees at most $\delta$. Induction from dimension zero proves the assertion without requiring definition over $F$.

Choose $k$ from $16d+1,16d+2$ invertible in $K$. Set $q=\lceil C r^a\rceil$, with $C$ large enough in terms of $d$ that $M_0\ge16p\log_2(16d+2)$. For large $r$ again $q\le r$. Since $\log_2(1+d/k)<1/8$, (4) gives degree at most $2^{M_0/4}$ for each projected closure of Section 3. Its codimension is at least $M_0-p$. The fraction of choices on any such grid lying in any one closure is therefore at most

$$
2^{M_0/4}l^{-M_0+p}\le 2^{-M_0/2}.
$$

There are only $2^{o(M_0)}$ patterns as $r$ grows. To see this, perturb the weights preserving column sums and strict signs to remove all off-diagonal ties. Any off-diagonal tuple has at least two rows using different labels. Varying their weights oppositely in the column used by the first row changes the tuple weight, so its zero hyperplane is proper. Since entries at old ties already agreed with the diagonal, testing the resulting patterns suffices. At most $q^d$ hyperplanes in real dimension at most $dq$ have at most $\sum_{i=0}^{dq}\binom{q^d}{i}$ regions, by induction adding a hyperplane and counting regions of the induced arrangement on it. The logarithm is $O_d(q\log q)$. Thus the union still has vanishing proportion, proving the geometric upper bound.

### One integral choice

Choose all entries of $A,L$ independently and uniformly from $\{0,1\}$. Thus far we have obtained a bound on the probability of a large weighted frame in any one characteristic. The following splitting argument makes the guarantee simultaneous.

Use $q,p,M_0$ as above, increasing $C$ further by a constant depending only on $d$ as needed. Suppose $H(T)\ge4q-1$. Section 3 supplies $2q$ labels with independent projections in one of the two primed slots. In the **first** slot order the vectors by weight and select a set $J$ of $q$ coordinates giving an invertible minor on the cheaper $q$ vectors. Subtract combinations of those vectors from the more expensive $q$ to kill all their $J$ coordinates. The elimination rule allows this, and the independent primed projections are unaffected.

This gives two necessary tests on length-$q$ frames, retaining the matching labels throughout. Both require independent frames in all slots, independence in one primed projection, and agreement with the diagonal on the $M_0$ prescriptions for one of the patterns above.

1. The more expensive frame must pass with the first-slot vectors supported outside $J$.
2. The cheaper frame must pass with the first-slot vectors projecting invertibly onto $J$.

Fix $J$. Reveal all parameters with first index outside $J$. Test 1 depends only on these. For each pattern and primed choice its success probability in characteristic zero is at most $2^{-M_0/2}$ by (4) and the grid count. Indeed deleting the $J$ coordinates of the first frame leaves an open frame domain in affine space of dimension at most $p$, and the independent variation proof applies unchanged. For test 2, condition on the entire revelation. The remaining random parameters are precisely those with first index in $J$. Variation of these parameters still gives arbitrary entries on the frame by invertibility on $J$. The revealed terms only modify the constant terms of the incidence equations, still of degree at most $d$ in the frames. Consequently in **each** characteristic, conditionally, the same probability bound applies to test 2 for each pattern and primed choice.

We explain why the first test, when unsuccessful in characteristic zero, only leaves a controlled number of primes for the second. For a fixed pattern and primed choice express test 1 by integer polynomial equations. Include left inverses as variables for the frame matrices and the chosen primed projection to express independence. Delete the $J$ coordinates in the first slot. There are at most $3p$ variables, the degrees are at most $d$, and the equation count and coefficient sizes are polynomial in $r$ for fixed $d$ and $q\le r$. The system is insoluble over $\mathbb C$. By [Krick, Pardo and Sombra, Theorem 1](https://arxiv.org/pdf/math/9911094#page=2) the integral ideal contains a nonzero integer $b$ with

$$
\log |b|\le d^{3p}\operatorname{poly}_d(r).
$$

In particular a solution in positive characteristic forces that characteristic to divide $b$. The number of possible primes is at most $2^{O_d(p)}$, with an exponent constant independent of $C$. This use of the arithmetic Nullstellensatz requires only the revealed coefficients. Over any algebraically closed field of a fixed characteristic these polynomial solvability tests have the same outcome by the ordinary Nullstellensatz over the algebraic closure of the prime field.

For each $J$, test 1 passes in characteristic zero with probability at most $2^{-M_0/2+o(M_0)}$ after summing over patterns and primed choices. Otherwise it leaves a list of at most $2^{O_d(p)+o(M_0)}$ possible primes. Conditionally the probability of passing test 2 at any listed prime is at most $2^{-M_0/2+O_d(p)+o(M_0)}$ by the union bound. Take $C$ large enough that the $O_d(p)$ term is at most $M_0/4$, possible since $M_0/p\ge C^{d-1}/(d(d+2))$. There are at most $r^q=2^{o(M_0)}$ choices of $J$. Thus with probability tending to one, $H(T)<4q-1$ in every characteristic.

## 5. Subrank and conciseness over all fields

Here is a useful elementary estimate. Take an integral $h$ by $n$ matrix with independent entries each uniform on two consecutive integers in $\{0,1,2\}$, with $h\le n/4$. In any fixed characteristic the probability that its first $\lfloor n/2\rfloor$ columns lack full row rank is at most $h\,2^{h-1-\lfloor n/2\rfloor}$. Expose rows successively. A span of dimension at most $h-1$ intersects the row grid in at most $2^{h-1}$ points by projection onto independent coordinates. In characteristic zero, full row rank gives a nonzero minor of absolute value at most $2^h h!$, so only $O(h\log(h+1))$ primes could lose rank. Conditional on the first block, apply the same estimate to the remaining columns at each of these primes. Hence with probability tending to one as $n$ grows the matrix has full row rank over every field.

Let $s=\lfloor(r/4)^a\rfloor$. Restrict slots two through $d$ of $A$ to the first $s$ coordinates. The first slot maps to a space of dimension $s^{d-1}$ by an $s^{d-1}$ by $r$ matrix of the above type. With simultaneous surjectivity choose, over the field in question, $s$ preimages of the matching elementary products, giving an exact diagonal. This proves $Q_F(T)\ge s$.

Each one-slot flattening of $A,L,D+L$ is also of the above type, with $h=r$ and $n=r^{d-1}$. Require full row rank for them all. The first $d-2$ slots of $T$ are concise by the restriction to $A$. A kernel vector $(u,u')$ in the penultimate slot has $u'=0$ by testing $v'=0$ and using $D+L$, then $u=0$ by $L$. A kernel vector $(v,v')$ in the last slot has $v'=0$ by testing $u'=0$ and using $L$, then $v=0$ by $D+L$. Combining the probability estimates completes the proof.

## 6. Optimal exponents

For every order-three tensor $X$ over $F$, [Chen and Ye, Theorem 1.4 and the inequalities in §1.3](https://arxiv.org/pdf/2506.16132#page=2) give

$$
B(X)\le \mathrm{GR}(X)=O(Q_F(X)^2),\qquad
Q_F(X\oplus X)\le 2\,\mathrm{GR}(X).
$$

Here geometric rank is computed over the algebraic closure and adds under direct sum. In particular over $K$ their infinite-field bound gives $\mathrm{GR}(X)\le 2Q_K(X)^2+3Q_K(X)$. Both $B(X)$ and $Q_F(X\oplus X)$ are thus $O(H(X)^2)$. The theorem attains this exponent simultaneously for both quantities, even with $H$ over the algebraic closure in the denominator. Equivalently, among nonzero three-tensors of smallest side at most $r$, the largest ratios $B/H$ and $Q_F(X\oplus X)/(2H(X))$ both have order $\sqrt r$. For the upper bounds combine the quadratic estimates with the flattening bounds $r$ and $2r$.

For context, [Derksen, Makam and Zuiddam, §5](https://arxiv.org/abs/2205.15168) give large gains for sums of two different tensors. [Prescribing Tensor Subrank Growth under Direct Sums](https://hexagonmath.org/2612.10002v1) treats prescribed excess sequences for repeated copies. Here the quantitative point is the quadratic size of the two-copy gain relative to the stronger single-copy invariant $H$, simultaneously with maximal border subrank. For orders above three the construction forces any universal power bound for either quantity in terms of $H$ to have exponent at least $d-1$. No matching higher-order upper bound is asserted.
