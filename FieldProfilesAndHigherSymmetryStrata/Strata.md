# Beyond the first symmetry stratum of concise tensors

Let $n\ge6$, $d\ge3$ and choose a uniform concise tensor of side $n$ over $\mathbf F_q$. Concise means that all individual mode supports are full. Let $p_q$ be the probability that its line has a nontrivial geometric stabilizer **scheme** in $\mathrm{PGL}_n^d$. Put
$$
L=n^{d-2},\quad k=2(n-1)(L-2),\quad
\delta=(n-2)^2 n^{d-3}-2(n-1),\quad P_j=\sum_{i=0}^j q^i.
$$

**Theorem.** For fixed $n,d$,
$$
\begin{aligned}
p_q={}&\binom d2 P_{n-1}^2(P_{2n-2}-2P_{n-2})
 q^{-2(n-1)L}(1-q^{-L})\\
&+c\binom d3 q^{-k-\delta}+O_{n,d}(q^{-k-\delta-1}),
\end{aligned}
$$
where $c=2$ if the characteristic is two and $d\ge4$, and $c=1$ otherwise. In particular the first four coefficients after removing $\binom d2 q^{-k}$ are $1,3,6,10$ in increasing powers of $q^{-1}$.

The first line counts a single incidence including a nilpotent divisor. The second line distinguishes three-mode symmetries. In characteristic two an infinitesimal diagonal symmetry and a geometric unipotent symmetry have to be treated separately.

## 1. The rank-one pair incidence

Choose two modes. Write the $L$ slices as maps $M_s:W\to V$. Take nonzero rank-one maps $X=u\alpha$, $Y=v\beta$ with equal trace, modulo **joint** scaling, and impose $XM_s=M_sY$. Each such pair gives a projective symmetry, by scaling the matched lines if the trace is nonzero and by $I+tX,I+tY$ acting on the two sides of the equation otherwise. Over the two image lines the parameters form a projective space of dimension $2n-2$ by one nonzero linear equation on the two covectors. Remove the two disjoint zero-map loci, each of dimension $n-2$. The number of parameters is therefore
$$
P_{n-1}^2(P_{2n-2}-2P_{n-2}).
$$

In both cases the solution space for each slice has dimension $(n-1)^2+1$. Normalize nonzero trace to one, obtaining diagonal blocks $a_s,B_s$. At zero trace choose bases with $X=Y=E_{1n}$, giving
$$
M_s=\begin{pmatrix}a_s&p_s&b_s\\0&B_s&r_s\\0&0&a_s\end{pmatrix}.
$$
In either description $\alpha M_s=a_s\beta$ and $M_sv=a_s u$ in the corresponding bases. Remove the row selected by $\alpha$ and the column selected by $v$. What remains is a free square of side $n-1$, independent of $a_s$. In the nilpotent case this means the first $n-1$ rows and last $n-1$ columns. The zero list $a=0$ violates conciseness and must be removed exactly.

Here are bounds on all remaining losses in this incidence. For another covector line $\alpha'$ the rows $\alpha'M_s$ must span dimension at most one if that line is to play the role of $\alpha$. Projecting off the designated column leaves an arbitrary array of size $(n-1)\times L$ for fixed $a$, by the free square. The same reasoning applies to a different line $v'$. Varying the proposed line costs at most $n-1$ dimensions, so either exception costs at least
$$
(n-2)(L-1)-(n-1)>\delta .
$$
This also excludes rank loss in either selected mode. With $\alpha,v$ fixed projectively, any nonzero $a_s$ recovers the other two lines and relative scale from $\alpha M_s$ and $M_sv$.

For a different pair there must be an outside mode with a nonzero covector whose contraction has rank at most one in its partner mode. Project onto the free square. Evaluation at a fixed outside covector is onto the remaining array. The matrix rank bound costs, after allowing the covector to vary, at least
$$
(n-2)(n-1)n^{d-3}-(2n-3)
\quad\text{or}\quad
(n-1)^3n^{d-4}-2(n-1)
$$
according as the partner is selected or outside. The second case requires $d\ge4$. Both exceed $\delta$. Rank loss in an outside mode is covered too.

Thus apart from the stated losses the geometric parameter is unique and descends by Frobenius at rational points. Multiplication by the fiber probability gives the first line of the theorem, up to error $O(q^{-k-\delta-1})$ for the union of these pair images.

## 2. Which other witnesses can contribute?

We recall the incidence argument in *The first symmetry stratum among concise tensors*. A nonidentity geometric point or a nonzero tangent vector gives a multiplicative or additive eigenline equation. Taking Jordan parts separately in every mode suffices because the parts commute and preserve the eigenline. It is enough to consider semisimple tuples or tuples entirely unipotent or entirely nilpotent, modulo scalars.

For each mode sort the lengths of the columns of all Jordan partitions into a list $c_i$ of total $n$, with largest column $n-x$. The cost of choosing the witness data in that mode is at most
$$
n^2-\sum_i c_i^2\le f_x=x(2n-x-1).
$$
For unipotents and nilpotents this is the dimension of a conjugacy orbit by the Jordan centralizer formula. For semisimple elements choose the eigenspace decomposition only. The possible combined eigenspaces are sums of subsets of joint blocks, so no eigenvalue parameters are needed. The largest eigenspace of a pair has dimension at most the sorted dot product of the two lists. Indeed the matrix intertwiner equation pairs eigenvalues by quotient or difference, and the sum of minima of matched block sizes is the paired column product. With only a cap and total known, fill successive columns to the cap and then the remaining size for an upper bound by partial sums.

Write $x\ge y\ge z\ge\cdots$ for the defects. Conciseness rules out only one active mode. Codimension is bounded below by eigenspace codimension less total cost. The target for the second line is
$$
D=k+\delta=(3n^2-6n+4)n^{d-3}-6(n-1).
$$
The following checks leave just three active defects one in addition to Section 1.

* For $s$ active defects one, iterating the dot product with $(n-1,1)$ gives cap $(n^s+(n-2)^s)/2$ on their product space. The resulting bound equals $D$ at three. Each step to $s\ge4$ increases it by $(n-2)^{s-1}n^{d-s}-2(n-1)>0$. With just two active modes the semisimple eigenvalue match must be a perfect matching by conciseness. Matching unequal dimensions gives eigenspace dimension $2(n-1)L$, already too small after costs. Equal matching gives the pair incidence. Two rank-one nilpotents or unipotents likewise give it, by moving one operator to the other side and using $(I+X)^{-1}=I-X$.
* For $d\ge4,x\ge3$ use $3nL-df_3$ since $xnL-df_x$ increases. For $x=2$ use $(3n-4)L-df_2$ by the pair bound with $y\ge1$. Both exceed $D$. The differences are respectively $(6n-4)n^{d-3}-df_3+6(n-1)$ and $(2n-4)n^{d-3}-df_2+6(n-1)$, positive already at $d=4$ and increasing.
* For cubes and $x\ge4$, the bound $xn^2-3f_x$ exceeds $k$ by at least $2n^2-18n+56>\delta$. For $x=3,n\ge7$, apply the pair bound with $y=1,2,3$ and cost $f_3+2f_y$. The excess over $k$ is at least $n^2+8+y(n^2-10n+2)+2y^2>\delta$. At $n=6,x=3,y\le2$ use $108-24-36=48>46$. For $x=y=3$ a profile other than $(3,3)$ in the leading pair gives pair cap at most 15. Otherwise those two profiles save twelve cost dimensions.
* For cubes with $x=y=2,n\ge7$ use $4n(n-2)-3f_2>D$. At six, a profile $(4,1,1)$ paired with another defect two gives cap at most 18. Two $(4,2)$ with $z\le1$ give $96-32-10$, and three give $96-48$. For $x=2,y=1$ the bound $n(3n-4)-f_2-2f_1$ equals $D$, but $(n-2,2)$ saves two cost dimensions and $(n-2,1,1)$ improves the pair cap by one.

## 3. Three defects one

Write $a=n-1$ temporarily. The cap on three active modes is $a^3+3a$. For a semisimple witness decompose each mode into a hyperplane $H_i$ and a line. The all-hyperplane block must occur to attain the cap since the sum of all other dimensions is smaller. No block with a single line then occurs. Equality requires all three doubletons, since a triple line block cannot coexist with any doubleton. In the multiplicative case this requires all eigenvalue ratios to be $-1$ in odd characteristic. In the additive case it requires three equal nonzero differences in characteristic two. Both give the same even-parity support, with the all-hyperplane block and three doubletons arbitrary.

An additive nilpotent triple loses at least one dimension to simultaneous scaling. In odd characteristic a unipotent triple cannot attain the cap. On the first two factors the square of the difference from identity is $2X_1\otimes X_2$ for square-zero rank-one increments. Hence a third Jordan column is present, and the dot product against $(n-1,1)$ strictly decreases even if the first column reaches the pair cap.

### Recovering the even-parity data

After a fixed nonzero contraction of the outside tensor space, write the three doubletons as vectors $u_i\in H_i$ in the remaining hyperplane mode, using line generators $e_i$. Generically all are nonzero. Contracting in an active mode by the covector vanishing on its hyperplane produces a matrix of rank two on the other two modes. Any covector nonzero on that hyperplane instead gives an arbitrary projected $a$ by $a$ matrix from the free all-hyperplane block. Rank at most two costs $(n-3)^2>n-1$ conditions, so generically there is no such second covector even after varying it. Thus the hyperplanes are intrinsic.

Changing line generators to $e_i+h_i$ with $h_i\in H_i$ requires the singleton coefficients to vanish. This gives
$$
h_j\otimes u_k+u_j\otimes h_k=0
$$
for each pair. Therefore $h_i=b_i u_i$ and $b_j+b_k=0$ for every pair. In odd characteristic all vanish. In characteristic two with $d\ge4$, use a second independent contraction. Generically its vectors are not proportional to the first ones, so again all shifts vanish. For $d=3$ in characteristic two there is instead a one-dimensional family of shifts $h_i=b u_i$. Every such shift preserves the support condition because the triple line coefficient is zero and the singleton equations are sufficient. Thus this incidence image loses at least one dimension there.

### Geometric unipotents in characteristic two

Write $X_i e_i=u_i\ne0$, $H_i=\ker X_i$, with $X_i$ rank one and square zero. For fixed $X_i$ consider the invariants of $\bigotimes_{i=1}^3(I+X_i)$, initially on three modes. The triple line coefficient is zero by the doubleton equations. The singleton equations say that the doubleton vectors are $t u_i$ with a common scalar $t$. Write $B_i$ for the singleton coefficient in the other two hyperplanes. The remaining equation in the all-hyperplane space is
$$
\sum_i u_i\otimes B_i=t\,u_1\otimes u_2\otimes u_3,
$$
with factors placed in their named modes. Indeed the three contributions of the doubletons add to one copy in characteristic two. The all-hyperplane coefficient itself is free.

The map on the left has image the sum of the three spaces with one prescribed line. Its rank is $a^3-(a-1)^3$, so the kernel on the $B_i$ has dimension $3a-1$. The equation is solvable for every $t$, giving total dimension $a^3+3a$ as required. With additional modes these formulas apply independently to every slice. For a generic fixed contraction $t\ne0$.

Projecting the equation in modes $j,k$ modulo $u_j,u_k$ gives $B_i\in u_j\otimes H_k+H_j\otimes u_k$. Consequently contraction by the covector annihilating $H_i$ gives rank exactly two. Its matrix has two independent contributions involving $t u_j,t u_k$ in the line column and row, and the remaining entries are supported in the corresponding two strips. The previous dimension argument recovers each $H_i$. Fix arbitrary complements $e_i$ after this recovery. The observed doubletons determine the $u_i$ up to one common scale. Replacing them by $b u_i$ forces $t$ to become $t/b$. In the last displayed equation the left side scales by $b$ and the right side by $b^2$. As $t\ne0$, equality forces $b=1$. Thus the full geometric unipotent tuple is recovered uniquely.

These tensors generically admit no even-parity presentation on the same modes. In the chosen complements insert the doubleton vectors $t u_i$ in place of $u_i$ in the sum on the left. This gives the nonzero tensor $t^2 u_1\otimes u_2\otimes u_3$. Shifting complements changes the sum by terms occurring twice, hence leaves it unchanged. An even-parity presentation would give zero.

## 4. Distinctness and rational counts

In all maximal triple families the all-hyperplane block is free. A different triple would involve an outside mode and a covector there giving rank at most two in the two remaining active modes of the proposed triple, after contracting the other factors. Project each of those two modes to its old hyperplane if it had one, and choose fixed contractions on discarded modes nonzero on the corresponding old hyperplanes. For each fixed outside covector the projected matrix is arbitrary from the free block, with both dimensions at least $n-1$. The same codimension $(n-3)^2>n-1$ rules this out generically. A pair witness involving an outside mode is excluded by the same argument with rank at most one, retaining its partner and any other mode. A pair among the active modes would require a rank-one contraction, excluded by the intrinsic rank-two test. Generic conciseness follows from the same tests on active modes and the full outside ranks of the free block.

Each ordered choice of a hyperplane and complementary line in one mode has $q^{2(n-1)}(1+O(q^{-1}))$ rational possibilities. A nonzero rank-one square-zero map has the same leading count by choosing its kernel, an image line in the kernel and an isomorphism from the quotient to that line. For each triple of modes the respective incidence fibers have dimension $(a^3+3a)n^{d-3}$. On the unique-parameter open rational points descend by Frobenius. Thus each surviving family contributes $q^{-D}$ with coefficient one. For $d=3$ in characteristic two only the geometric unipotent family survives at this order. For higher orders in that characteristic both survive. In odd characteristic only the even-parity family survives.

All discarded incidences and bundle exceptions have bounded degrees at fixed format, uniformly over characteristics. As in *The first symmetry stratum among concise tensors*, one can impose the specified block and rank conditions on finitely many charts with inverse variables for nonvanishing, apply affine Bézout and project. A degree-bounded locus of dimension $h$ has $O_{n,d}(q^h)$ rational points by coordinate slicing. This applies to the image as well as the parameter space and justifies dropping nonunique or nonrational parameters on the indicated exceptional subsets. Conditioning on conciseness changes probabilities by a relative $O(q^{-(n^{d-1}-n+1)})$ by the flattening rank bound, smaller than the required relative error. Expansion of the projective-space counts gives the four coefficients stated above.
