# Determinant conditions and permutations move two tensor moment transitions by the same factor

*Research note with informal proofs*

Fix a finite field $k=\mathbb F_q$, order $d\ge3$ and $C\ge1$. Let $n=\min_i n_i\to\infty$, $m=\max_i n_i\le Cn$, $N=\prod n_i$, $D=\sum n_i^2$, $B=N/D$, $w_i=n_i^2/D$ and $P_j=\prod_{a=1}^j(1-q^{-a})$. Choose a uniform tensor in $\bigotimes_i k^{n_i}$. Put $G=\prod_i\mathrm{GL}_{n_i}(q)$ and let $K$ be its scalar kernel, the tuples of scalars with product one. Write $S$ for the order of its stabilizer divided by $|K|$.

Let $\Pi$ permute equal-dimensional modes and let $A=(k^\times)^d$. Take **any** subgroup $\Delta\le A\rtimes\Pi$ projecting onto $\Pi$, and let $\Gamma$ be its inverse image in $G\rtimes\Pi$ under the determinant and permutation map. This allows a determinant rule depending on the permutation. Set
$$
 \Delta_0=\Delta\cap A,\qquad K_D=\det K,\qquad
 c=\frac{|\Pi|}{|A/(\Delta_0 K_D)|},\qquad
 Y=\frac{|\Gamma_T|}{|K\cap\Gamma|}.
$$

The same factor $c$ regulates both exceptional orbits regardless of how the conditions are coupled. In contrast, single-mode rank deficiencies see separate coordinate subgroups and can distinguish rules with identical $c$.

## 1. The two laws

Write
$$
 p_0=q^{-N},\quad s_0=|G|/|K|,\qquad
 p_1=q^{-N}\prod_i(q^{n_i}-1)/(q-1)^{d-1},\qquad
 s_1=q^{D-\sum n_i}\prod_i P_{n_i-1}.
$$
Then uniformly for real $b\ge0$,
$$
 \mathbb E Y^b=(1+p_0(cs_0)^b)(1+O(q^{-\Omega(N/n)})),
$$
$$
 \mathbb E[Y^b\mid T\ne0]=(1+p_1(cs_1)^b/(1-p_0))(1+O(q^{-\Omega(N/n)})).
$$
For the corresponding probability coefficient $p$ and size $s=cs_i$, the center is $\log_q(1/p)/\log_q s$. At an offset $u/\log_q s$ from this center the moment tends to $1+q^u$ for fixed $u$. Thus a bounded multiplier can shift a transition by many window widths. Weighting the law by $Y^b$ gives a distinguished-orbit probability tending to $q^u/(1+q^u)$.

For $1\le b\le B$ put $\lambda=(1-(b/B)m^2/D)/m$ and let $l_i$ be the number of $t\in k^\times$ with the tuple equal to $t$ in position $i$ and one elsewhere lying in $\Delta_0K_D$. Then

$$
 \mathbb E Y^b-1-p_0((cs_0)^b-1)
 =\sum_i\frac{q^{n_i}-1}{q-1}q^{-N/n_i}
 \left((q^{n_i-1}l_i)^b-1\right)
 +O(q^{-N\lambda-\Omega(N/n)}).
$$

For example, over $\mathbb F_3$ take three equal even sides and allow the transposition of modes two and three. Then $K_D$ is trivial. The rule $\det g_1=1$ and the rule $\prod_i\det g_i=\operatorname{sgn}(\pi)$ both have $c=1$. Their triples $(l_1,l_2,l_3)$ are $(1,2,2)$ and $(1,1,1)$. They have the same two leading profiles as unrestricted labeled tensors and different first corrections.

## 2. Exact determinant fibers

For a fixed permutation, ordinary maps realizing it on a tensor form an empty set or a coset of its labeled stabilizer. Thus their determinant tuples, when present, form a coset of one common subgroup with equal multiplicities. One must intersect this coset with the allowed determinant tuples for that very permutation before summing. This is the finite counting rule behind the result.

At zero all determinant permutations occur. On a nonzero pure tensor, all determinant permutations also occur since in each mode a prescribed nonzero vector can be sent to another with arbitrary determinant in dimension at least two. The pure tensors form one labeled orbit of size $\prod_i(q^{n_i}-1)/(q-1)^{d-1}$ by counting product presentations. The sizes $s_0,s_1$ follow by orbit-stabilizer. Intersecting the equal fibers with $\Delta$ and dividing by $|K\cap\Gamma|$ gives exactly $cs_0,cs_1$ since $|K|/|K\cap\Gamma|=[K_D:K_D\cap\Delta_0]$.

For a single missing dimension in mode $i$ and scalar-only symmetry on the remaining support, the labeled stabilizer consists of arbitrary product-one scalars on the supports, an additional multiplier $t$ relative to that scalar on the missing line and $q^{n_i-1}$ shear choices. With no nonidentity permutation symmetry the same fiber count gives $Y=q^{n_i-1}l_i$. On all tensors we have $Y\le O_{q,d}(1) S$ by counting permutation cosets.

A nonidentity permutation symmetry occurs with probability at most $q^{-\Omega(N)}$. Here is a direct argument valid even in characteristics dividing the permutation order. For a twisted permutation of tensor factors, choose bases over the algebraic closure along each cycle so all but one maps become identity and the remaining cycle product is triangular. Order the product basis by the sum of the indices. On each associated graded piece the operator is a weighted permutation, with fixed dimension at most one per orbit of the index tuples. There are at most $N/n$ fixed indices and all other orbits have length at least two. Thus the fixed-space codimension is at least $(N-N/n)/2$. Union over at most $d!q^D$ choices. The bound on its own is insufficient for large moments. We next control the labeled exceptional strata separately.

## 3. Support and counting

For nonzero tensors let the mode images obtained by contracting all other modes have dimensions $a_i$. The tensor lies in their product and is concise there, meaning all its mode images are full. Its normalized stabilizer $S'$ on these spaces satisfies

$$
 S=S' q^{\sum n_i(n_i-a_i)}\prod_i P_{n_i-a_i}.
$$

Indeed each invertible restriction has $q^{a_i(n_i-a_i)}|\mathrm{GL}_{n_i-a_i}(q)|$ extensions. A concise stabilizing tuple is determined by any $d-1$ components, since a transformation in just one mode must fix every contraction.

For a component of size $a_i$ write $c_i$ for its centralizer dimension and $z_i=1-c_i/a_i^2$. If $r_i$ is the codimension of its largest geometric eigenspace, then $z_i\ge r_i/a_i$. Indeed $c_i$ is the sum of squares of the counts of Jordan blocks of each eigenvalue of length at least $j$, summed over eigenvalues and $j$, since intertwiners between two blocks have dimension the smaller length at equal eigenvalue and zero otherwise. The counts sum to $a_i$ and are bounded by $a_i-r_i$. Similarly the nullity of the tensor product of two components minus any nonzero scalar is at most $\sqrt{c_i c_j}$ by applying Cauchy–Schwarz to the block counts against a rescaled inverse transpose. Triangularize all other components and solve successively. The fixed-space codimension as a fraction of the support product dimension is therefore at least $(z_i+z_j)/2$ for every pair.

For a given $z_i$ the number of matrices is at most $q^{a_i^2 z_i+O(n)}$. Rational canonical forms number at most $2^{a_i}q^{a_i}$ by listing degrees and monic polynomials. The centralizer has at least $q^{c_i-a_i}$ invertible elements because its determinant restricted to coordinates is nonzero at identity. After reduction by $x^q=x$, a nonzero polynomial of total degree at most $e$ in $c$ variables has at least $q^{c-e}$ nonzero evaluations by induction on the leading coefficient in the last variable, using $q-j\ge q^{1-j}$ for last degree $j$.

## 4. The unequal weights

Put $x_i=a_i/n_i$, $v=\prod x_i$, $J=\sum w_i(x_i-v)$ and $\mu=\min w_i$. Let $Z$ be the maximum pair average $(z_i+z_j)/2$ over concise stabilizers and pairs. Choosing the supports and one attaining tuple costs $q^{O(n^2)}$, so the probability at these parameters is at most $q^{-N(1-v+vZ)+O(n^2)}$.

For each stabilizing tuple put $y_i=w_i x_i^2 z_i$. Dropping the largest $z_i$ leaves a sum of the remaining $y_j$ at most $J+(1-\mu)vZ$ since $z_j\le Z$ there and $x_j^2 z_j\le x_j-v+v z_j$. Dropping the largest $y_i$ instead leaves at most $(1-1/d)(J+2vZ)$ since each $z_i\le2Z$. Take the better bound, which is at most their weighted average with weight $\mu/4$ on the second. It is at most

$$
 (1-\mu/(4d))(J+vZ).
$$

Sum the counts of the remaining components over the dropped index and polynomially many possible centralizer dimensions. By injectivity and the support formula,

$$
 \log_q S\le D\left(1-\sum w_i x_i+(1-\mu/(4d))(J+vZ)\right)+O(n).
$$

At $b=B$ the contribution is therefore at most $q^{-\mu N(J+vZ)/(4d)+O(N/n)}$. The same estimate holds up to $B(1+K'/n)$ for any fixed $K'$, changing the error constant since $S\le q^D$. Choose $K'$ large enough to include the second center. For a sufficiently large constant $M$, all strata with $J+vZ>M/n$ together contribute at most $q^{-10N/n}$, since $\mu\ge1/(dC^2)$ and the number of strata is polynomial.

In the other strata either all $a_i$ are bounded or all $h_i=n_i-a_i$ and all defects $r_i$ are bounded. Indeed if $x_i<1/2$, for every other index $j$ one has $x_j-v\ge x_j/2$, so all ratios are $O(1/n)$ by taking $i$ smallest. Otherwise $x_j-v\ge(1-x_i)/2$ for $j\ne i$ and $v\ge2^{-d}$.

## 5. Near-full and small supports

Write $\beta=b/B$. On near-full supports a tuple with given defects costs at least

$$
 N\sum_i(h_i+r_i)/n_i-O(N/n^2)
$$

equations on the original entries for fixed supports and tuple. The missing dimensions alone cost $N-\prod a_i$. On support the dominant eigenvalues are rational by uniqueness and Frobenius. If their product differs from one use the tensor product of their eigenspaces. Otherwise the image of the action minus identity contains each product with the image of the shifted matrix in one slot and dominant eigenspaces in the others. Use bases adapted to both spaces in each factor. Adding dimensions and subtracting pair intersections gives the bound. The choices of supports and tuples cost $q^{O(n)}$ by listing annihilator bases and factoring scalar differences through bounded ranks.

If a nonscalar tuple exists, at least two components are nonscalar by concision. For each tuple drop a nonscalar component of largest ambient dimension and let $U$ be the maximum of $\sum_{\rm remaining} n_i r_i$ over tuples with this convention. Use one attaining tuple in the probability bound. Counting by the remaining components gives $\log_q S\le\sum n_i h_i+2U+O(1)$ by rank factorization. At $0\le\beta\le1$ each missing dimension costs at least $N\lambda$ in the net exponent since $1/n_i-\beta n_i/D\ge\lambda$. The omitted nonscalar costs at least $N/m$ and every remaining nonscalar at least $\mu N/m$ because $2w_i\le1-\mu$ for those indices. Hence there is a fixed additional loss of order $N/n$ beyond $N\lambda$. If only scalar symmetries exist on support then $S'=1$. Two or more missing dimensions still have the extra loss. These positive margins persist through $\beta=1+K'/n$.

A single missing dimension in mode $i$ with trivial normalized support stabilizer gives $S=q^{n_i}(1-q^{-1})$. There are $(q^{n_i}-1)/(q-1)$ hyperplanes, each with probability $q^{-N/n_i}$. To justify replacing the single-deficiency probability by this sum, two distinct hyperplane conditions cost at least $2N/m-O(N/n^2)$ equations by intersecting product spaces. The multiplicity of the sum is at most $q^{O(n)}$. Any extra support symmetry in a single-deficiency event was bounded above with its full weight, which dominates the weight used in the replacement.

For bounded supports the probability is at most $q^{-N+O(n)}$ by choosing bases and all core entries and $\log_q S\le D-\sum n_i a_i+O(1)$. Up to $\beta=1$ the loss divided by $N$ is at least $1-\beta+\beta\sum n_i/D-O(n^{-2})$. This exceeds $\lambda$ by $\Omega(1/n)$, by comparing both endpoints using $\sum n_i/D\ge1/m$. 

## 6. Transferring the exceptional estimates

The preceding bounds through $B(1+K'/n)$ for fixed sufficiently large $K'$ are stable under multiplying the stabilizer size by a bounded factor. This costs $q^{O(N/n^2)}$, absorbed by every fixed margin of order $N/n$. In the bulk choose the cutoff large enough as in §4. Near full support, with zero or one missing dimension and scalar-only support symmetry, the labeled size is at most $q^m$. Hence even after weighting, nonidentity permutations on these strata contribute at most $q^{-\Omega(N)+O(N/n)}$ by §2. Without such permutations the exact sizes are one and $q^{n_i-1}l_i$. This gives the first correction.

The conditional center is $B(1+\sum n_i/D+O(n^{-2}))$. At that center every bounded nonzero support other than rank one still incurs an additional loss $\Omega(N/n)$ since $\sum n_i(a_i-1)\ge n$. Beyond it the nonzero exceptional contribution is bounded by its value at the center multiplied by $(cs_1)$ raised to the additional moment order. Indeed $Y\le cs_1$ eventually for nonzero inputs. Dropping the largest support dimension gives $\log_q S\le D-\sum n_i a_i/d$, sufficient when $\sum a_i$ exceeds a large fixed constant. For bounded supports the sharper estimate in §5 gives a gap growing at least linearly in $n$ unless the tensor is pure. This absorbs the bounded multiplier from §2. For the unconditional formula use the same extension at $B$ since $p_0(cs_0)^B=q^{-O(N/n^2)}$ and $Y\le cs_0$ by definition of the group. In each case the ordinary stratum of size one has mass $1-O(q^{-\Omega(N/n)})$, completing the proof.

## 7. Finite calibration

For format $2$ by $2$ by $2$ over $\mathbb F_3$, the eight labeled orbits have sizes $1,128,192,192,192,1536,3456,864$. A finite check compared the joint determinant counts for each orbit representative and all six permutations with enumeration of all $48^3$ basis triples. All 48 histograms agreed. For identity permutation the unrestricted and determinant-one stabilizer orders before scalar normalization are $(110592,13824)$ at zero and $(864,108)$ at rank one. This checks the finite fiber calculation, independently of the large-dimension estimates.
